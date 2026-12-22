/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#if !defined(_WIN32) && !defined(_POSIX_C_SOURCE)
#define _POSIX_C_SOURCE 200809L /* NOLINT(bugprone-reserved-identifier,cert-dcl37-c,cert-dcl51-cpp) */
#endif
#if !defined(_WIN32) && !defined(_DEFAULT_SOURCE)
#define _DEFAULT_SOURCE 1 /* NOLINT(bugprone-reserved-identifier,cert-dcl37-c,cert-dcl51-cpp) */
#endif

#include "ohqc_oml.h"
#include "ohqc_oml_internal.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#if defined(_WIN32)
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>
#define OHQC_OML_HAS_PTHREAD_TEST 0
#else
#include <pthread.h>
#define OHQC_OML_HAS_PTHREAD_TEST 1
#endif

/* =========================================================================
 * SUPERCOP & PQClean C99 Wrapper Includes (Macro-Aliased for Testing)
 * ========================================================================= */

#define crypto_kem_keypair supercop_ohqcoml1_keypair
#define crypto_kem_enc     supercop_ohqcoml1_enc
#define crypto_kem_dec     supercop_ohqcoml1_dec
#include "supercop/crypto_kem/ohqcoml1/ref/kem.c" /* NOLINT(bugprone-suspicious-include) */
#undef crypto_kem_keypair
#undef crypto_kem_enc
#undef crypto_kem_dec
#undef CRYPTO_SECRETKEYBYTES
#undef CRYPTO_PUBLICKEYBYTES
#undef CRYPTO_CIPHERTEXTBYTES
#undef CRYPTO_BYTES
#undef CRYPTO_VERSION

#define crypto_kem_keypair supercop_ohqcoml3_keypair
#define crypto_kem_enc     supercop_ohqcoml3_enc
#define crypto_kem_dec     supercop_ohqcoml3_dec
#include "supercop/crypto_kem/ohqcoml3/ref/kem.c" /* NOLINT(bugprone-suspicious-include) */
#undef crypto_kem_keypair
#undef crypto_kem_enc
#undef crypto_kem_dec
#undef CRYPTO_SECRETKEYBYTES
#undef CRYPTO_PUBLICKEYBYTES
#undef CRYPTO_CIPHERTEXTBYTES
#undef CRYPTO_BYTES
#undef CRYPTO_VERSION

#define crypto_kem_keypair supercop_ohqcoml5_keypair
#define crypto_kem_enc     supercop_ohqcoml5_enc
#define crypto_kem_dec     supercop_ohqcoml5_dec
#include "supercop/crypto_kem/ohqcoml5/ref/kem.c" /* NOLINT(bugprone-suspicious-include) */
#undef crypto_kem_keypair
#undef crypto_kem_enc
#undef crypto_kem_dec
#undef CRYPTO_SECRETKEYBYTES
#undef CRYPTO_PUBLICKEYBYTES
#undef CRYPTO_CIPHERTEXTBYTES
#undef CRYPTO_BYTES
#undef CRYPTO_VERSION

#include "pqclean/crypto_kem/ohqc-oml-1/clean/kem.c" /* NOLINT(bugprone-suspicious-include) */
#include "pqclean/crypto_kem/ohqc-oml-3/clean/kem.c" /* NOLINT(bugprone-suspicious-include) */
#include "pqclean/crypto_kem/ohqc-oml-5/clean/kem.c" /* NOLINT(bugprone-suspicious-include) */

/* =========================================================================
 * Test Utilities & Compact Self-Contained FIPS 180-4 SHA-256
 * ========================================================================= */

static int g_failures = 0;
static volatile uint8_t g_bench_sink = 0U;

static void check_true(const char *label, int cond) {
    if (!cond) {
        (void)fprintf(stderr, "FAIL: %s\n", label);
        g_failures++;
    }
}

static uint8_t hex_nibble(char c) {
    if (c >= '0' && c <= '9') {
        return (uint8_t)(c - '0');
    }
    if (c >= 'a' && c <= 'f') {
        return (uint8_t)(c - 'a' + 10);
    }
    if (c >= 'A' && c <= 'F') {
        return (uint8_t)(c - 'A' + 10);
    }
    return 0U;
}

static void decode_hex(uint8_t *out, const char *hex, size_t n_bytes) {
    size_t i;
    for (i = 0U; i < n_bytes; i++) {
        uint32_t hi = (uint32_t)hex_nibble(hex[2U * i]);
        uint32_t lo = (uint32_t)hex_nibble(hex[2U * i + 1U]);
        out[i] = (uint8_t)((hi << 4U) | lo);
    }
}

static uint32_t rotr32(uint32_t x, unsigned int r) {
    return (x >> r) | (x << (32U - r));
}

static void sha256_compress(uint32_t h[8], const uint8_t block[64]) {
    static const uint32_t k256[64] = {
        0x428a2f98U, 0x71374491U, 0xb5c0fbcfU, 0xe9b5dba5U, 0x3956c25bU, 0x59f111f1U, 0x923f82a4U, 0xab1c5ed5U,
        0xd807aa98U, 0x12835b01U, 0x243185beU, 0x550c7dc3U, 0x72be5d74U, 0x80deb1feU, 0x9bdc06a7U, 0xc19bf174U,
        0xe49b69c1U, 0xefbe4786U, 0x0fc19dc6U, 0x240ca1ccU, 0x2de92c6fU, 0x4a7484aaU, 0x5cb0a9dcU, 0x76f988daU,
        0x983e5152U, 0xa831c66dU, 0xb00327c8U, 0xbf597fc7U, 0xc6e00bf3U, 0xd5a79147U, 0x06ca6351U, 0x14292967U,
        0x27b70a85U, 0x2e1b2138U, 0x4d2c6dfcU, 0x53380d13U, 0x650a7354U, 0x766a0abbU, 0x81c2c92eU, 0x92722c85U,
        0xa2bfe8a1U, 0xa81a664bU, 0xc24b8b70U, 0xc76c51a3U, 0xd192e819U, 0xd6990624U, 0xf40e3585U, 0x106aa070U,
        0x19a4c116U, 0x1e376c08U, 0x2748774cU, 0x34b0bcb5U, 0x391c0cb3U, 0x4ed8aa4aU, 0x5b9cca4fU, 0x682e6ff3U,
        0x748f82eeU, 0x78a5636fU, 0x84c87814U, 0x8cc70208U, 0x90befffaU, 0xa4506cebU, 0xbef9a3f7U, 0xc67178f2U
    };
    uint32_t w[64];
    uint32_t a = h[0], b = h[1], c = h[2], d = h[3];
    uint32_t e = h[4], f = h[5], g = h[6], hh = h[7];
    size_t i;

    for (i = 0U; i < 16U; i++) {
        w[i] = ((uint32_t)block[4U * i] << 24U) |
               ((uint32_t)block[4U * i + 1U] << 16U) |
               ((uint32_t)block[4U * i + 2U] << 8U) |
               ((uint32_t)block[4U * i + 3U]);
    }
    for (i = 16U; i < 64U; i++) {
        uint32_t s0 = rotr32(w[i - 15U], 7U) ^ rotr32(w[i - 15U], 18U) ^ (w[i - 15U] >> 3U);
        uint32_t s1 = rotr32(w[i - 2U], 17U) ^ rotr32(w[i - 2U], 19U) ^ (w[i - 2U] >> 10U);
        w[i] = w[i - 16U] + s0 + w[i - 7U] + s1;
    }
    for (i = 0U; i < 64U; i++) {
        uint32_t s1 = rotr32(e, 6U) ^ rotr32(e, 11U) ^ rotr32(e, 25U);
        uint32_t ch = (e & f) ^ ((~e) & g);
        uint32_t t1 = hh + s1 + ch + k256[i] + w[i];
        uint32_t s0 = rotr32(a, 2U) ^ rotr32(a, 13U) ^ rotr32(a, 22U);
        uint32_t maj = (a & b) ^ (a & c) ^ (b & c);
        uint32_t t2 = s0 + maj;
        hh = g;
        g = f;
        f = e;
        e = d + t1;
        d = c;
        c = b;
        b = a;
        a = t1 + t2;
    }
    h[0] += a;
    h[1] += b;
    h[2] += c;
    h[3] += d;
    h[4] += e;
    h[5] += f;
    h[6] += g;
    h[7] += hh;
}

static void test_sha256(uint8_t out[32], const uint8_t *in, size_t len) {
    uint32_t h[8] = {
        0x6a09e667U, 0xbb67ae85U, 0x3c6ef372U, 0xa54ff53aU,
        0x510e527fU, 0x9b05688cU, 0x1f83d9abU, 0x5be0cd19U
    };
    uint8_t tail[128];
    uint64_t bit_len = (uint64_t)len * 8ULL;
    size_t full = len / 64U;
    size_t rem = len - full * 64U;
    size_t pad_len = (rem < 56U) ? 64U : 128U;
    size_t i;

    for (i = 0U; i < full; i++) {
        sha256_compress(h, &in[i * 64U]);
    }
    memset(tail, 0, sizeof(tail));
    if (rem > 0U) {
        memcpy(tail, &in[full * 64U], rem);
    }
    tail[rem] = 0x80U;
    for (i = 0U; i < 8U; i++) {
        tail[pad_len - 1U - i] = (uint8_t)(bit_len >> (i * 8U));
    }
    sha256_compress(h, tail);
    if (pad_len == 128U) {
        sha256_compress(h, tail + 64U);
    }
    for (i = 0U; i < 8U; i++) {
        out[4U * i + 0U] = (uint8_t)(h[i] >> 24U);
        out[4U * i + 1U] = (uint8_t)(h[i] >> 16U);
        out[4U * i + 2U] = (uint8_t)(h[i] >> 8U);
        out[4U * i + 3U] = (uint8_t)(h[i]);
    }
}

/* =========================================================================
 * Canonical KAT Vectors (All 10 ML-KEM + All 15 OHQC-OML)
 * ========================================================================= */

typedef struct {
    int k;
    int index;
    const char *seed_hex;
    const char *m_hex;
    const char *ek_sha256_hex;
    const char *ek_head32_hex;
    const char *ek_tail32_hex;
    const char *h_ek_hex;
    const char *ct_sha256_hex;
    const char *ct_head32_hex;
    const char *ct_tail16_hex;
    const char *ss_hex;
    const char *rej_ss_hex;
} mlkem_kat_vec_t;

static const mlkem_kat_vec_t g_mlkem_kats[10] = {
    /* ML-KEM-768 #0..#4 */
    {
        3, 0,
        "17eb7406b91fe404feac527fb0f777148371c110aa9929c8e20b88588c38a37253abcad35096b83a1e3dbdd9154b5d7e021a5073a8c58fbd3eeaf5dc08f72d38",
        "45eda360193df05b046d8e2d95e73da11eeec80ca6f3309115aca05f6c1f5a42",
        "4dfb6281539b28de9250e4ff67c37e81ef484432d206f327a727190335624f46",
        "e1bbb71097032971c6d72bbf01a11e462061d7564ed79a561261b61e7b49103c",
        "69f067b3bb82b688f45995c6c65a6113bbf7387ffe27bf824930db90e3ca7068",
        "e9946d69e0e6d0c4fd574a9a6a9af3c2ce0d6b69bf7d2164d2ed4e4eeba67f0b",
        "ca63de09e952ab6a68578f81d804dd22a0546f903a4f3488fe05a53dc710cb2d",
        "46bb4a243ac83f73b15e1a52df67d5f1b4c3cf6665c3ce8b867e8e784eb1e369",
        "e69ab0757732e6f908ebf84fc8c6d253",
        "2ab5c83221e5c34af9f6311eeee77dab3a5c008ef4e819921db4207cc584b88e",
        "50fa3bd697b6137b27b92fe46d33085d90c73e756853574e819d792ee96f1f04"
    },
    {
        3, 1,
        "eb8f4074ecea2025f781e7216c7109b82d2187d0d91ce529c669fbda143872aaadf7abe2dd9f4cdd77ad12e732c8ecd9e2386cbdfcae9147665457c3cfeaaad0",
        "11d5b87537d34fb1eb180976c3797c322726f8418ae3c4d0996abd8fbe967427",
        "4f8d391d23848b50b4714ffa96ac0e55eba96dca651768a3aa5e9c8da0bf2350",
        "5e574d2fbcb2cd1226cb95cc75f26d8c660924233a16a881844b00f07211b04c",
        "b42c28825990cb0fdcbe262c0af6a472702d49177ecb44943814ec9bd128405e",
        "f58bf6691a18a8cc1c8e5f6a1108665a960b03eb49628ba206a3c782e7825a9f",
        "0366591a24a63099c90fd36095849a04475130eeb073f0d52da945618c79f092",
        "0ccfa7fcd600157eb88e5ed4f2b45965aa764483ab8d79ae0fc39f7b6f1e7b58",
        "fb5f947f7f6170928e0bf75e55a821d1",
        "e7bec5cd2051a8df29b2bc048c4927158b2c2c746284d56d4392e3f23d6f747f",
        "6e77e893012e95021434166f89484a63ccb957847ddd24bbc2f9a7f6129bda9f"
    },
    {
        3, 2,
        "4688392139be0cc2f007777ceb0537b06671ae86185257948ab06db5b35efecaf89b50d81c7de071023f11b31e690d57bc31020d4a8a9618182997ef157bd2b0",
        "dac6b3f6e3e9f3b87587fbd51356264d50505eef27b8849f2d48bdf35b89530e",
        "eabd764a0322382379307980d8f472b802417c003f0da3b629e785c67a5a5bee",
        "ae95a357a3540169afd9b31218ea6432cbc792cb72f9aa7654216eba277166d1",
        "896275c51b4d2aab916a87c6ddf9295695fc364b61252a2711b67f0d18e69ca4",
        "8f4cea992a2130b02db21741d2fef19ca049448858c3f97ab9e07b5ec7046105",
        "015b0400186560f085e05cd02a3a0d9f15f1cfec99c300db2e2abbb25d0e8ca8",
        "ce53ea58672c648464224409ddcfd89f0affae7d0eeea102366bab91ca196623",
        "329d90c16700868f2fc6e2169473fbdb",
        "2ce7954a8bade6f4f0ebd86f8b2dfdbef3f716d6c0abaa596dee533365105e7b",
        "0a49696b93cd06e32f7a939994a8081f81c7db4dfcb704aa27d9ca3d5f5b466c"
    },
    {
        3, 3,
        "7bb832bb1dec26564d09256b92657d388393ca7a95b29f6112f1c5e581ddab3a270722e007bc1ecbef9604e88ab0e42fbafdbd41ccf6614bc4d1f07177cd3cc8",
        "6a1a326c7ed462b293a11756be19f0c46c48bf825abff2bb240944448bc7d498",
        "523e3c3f4fb3acacc6cb5817f5c8f0454d1b069d912d8af9cdee1d9a749349b9",
        "c4c10b5f617ff2eb5f2f9460f9e774d56187312b6406775c1f06c06433a24443",
        "6686934412af787f39077d41f182c29dfb29b2b876f847343e9c3cd7e8bb58a3",
        "efe4bc9742ab77ab2de61eac114a6c56f64421a644f668a36d6eb92633cb99dd",
        "56ff882ad44b478fc5acfeb5224a909d48c2c4b62034987269f32ab08883453d",
        "2e4fa17a1a4deacca2436c769c3049216e4bfc3a8162d545c6d694630a3c60c9",
        "eb0facc50a4c319c4b498820ce7cb55c",
        "d0eed49c0b124d38aaf239f8fc5293f337d88da758290cdcdcb2dff7c1df8807",
        "c8bb79636893254cb01d2389cf2d082950bb86b619153dfe028a0f0f3c184bca"
    },
    {
        3, 4,
        "37b54489ee6c96069acff9a0c043c4e5dc3fedb7682ba7131514f5c4817759f3f97b94f339c91bd0e3afec22ba52511e8d41f77b1444167e238fa7c6cea4b8b4",
        "e6700a3014fe875195ee233058813510f4b582d42b48bad37bfe4ba5b2fb8c30",
        "2150ed8639e23e14e9124bad1ab39ec380e9826b7b42a94bfeae8e7a8763374b",
        "7f4c6f3c556663f9a9ec2a042c018ce45084de948516ebaf4a459d4a676bd770",
        "01d8262350ac7aa93d1025ae0c88d8a388cf41f23cc675f801f2c20074f92b0d",
        "a9f4aaf8fea0edd754c28c71fc1c6d8fd166ee644ab4819ab5769b628f989760",
        "af5d6dc22af3a35dc03a41f0abd9b5b55f63247503b29ed813d52b6449a3a568",
        "6b6af48db7663802c2938bdd715621b2b7d197e88f4a46084896420e818e0db7",
        "1bcfb59bcb51d37d37c526e5dd9f360b",
        "5dffcb1f49b9193c4ad931cdc6aeeda1d0692086aba7ef606f554163366c0db9",
        "d812a52c6e945bf2be72de6afee82711f04fcd0d44fc81489b32dd785cfd5b42"
    },
    /* ML-KEM-1024 #0..#4 */
    {
        4, 0,
        "72e4727524692004248cde8c11c343ad9051e0dcda6dad160cf7226db1d0ced65a0fbaed00819dff58f4b727c53d1c46c83a9bdb68446183b9f50ecc759f5937",
        "012a2a52e77699378580afefdbc2c29650fe6b4571f1a666097ff3c681b62dcc",
        "d8594a5bf241c6a4cb14219e6dc467bf6c53ac58c300a09ebf3bcc899fea162f",
        "9ca71efdaa1a7cc968ed21c14d656934841f4c8298522227ccbc7bff4229b7b4",
        "5f34d2e1dec78403f82e5e88715e5a8f00557748b45bff06203205efc4e615e5",
        "810b259819dff957bd0085ac3ba9723b770929b533c4210b1d869d081dc2ee3a",
        "43e36684333586f2fa59d276e2420fe1f638d47526ed1b5088c4162164cf9a9a",
        "41afe66f98c4e3b4dd3d98e710f8fe14288bbfbc9aec7d8c593f1dbc38d53fc5",
        "a6da2c251e99a522ed024ce23609200e",
        "2e2987e2e36556d364f29f1074680e73653902e3dce56fbb9490e1ebd6ccfbfd",
        "f3eea090a4c1606d178227c028c97d750190437b0c9374af0cd79cf2e5afb34b"
    },
    {
        4, 1,
        "874745d1a7cb151897cb0c04d082d72f15e8342b8e6fe451ad9432d16ee13218094fbe58ad1b96d360f8fc8370ab382d669626bcdf2dee5ff049baef11f3c111",
        "5fa6fe81b9a7210820f4ce1ed428cb6337e17a9f9a09d0fa76788fa66cb42bfc",
        "1053594c7cf76e9f0c7905f593a858acdaad70964c5424ec77e5475a7279912d",
        "42252686a93912c96da53b1899933d80706300c3c5a8a1238ba23e49b0a6f39c",
        "12fbe5f090b4c33c34c9206b192b3048c5af4a0ec9b69b954aa038becde95cec",
        "a47c69a1bff17f7fe571c0a5e702fbfbaa0cb31bf0ffe38722f4b8a24511ba72",
        "418efb8bd1c36fb669b8f1e5d0ec310c25f015c30c5cc51dc78f5ca80d880ea9",
        "7f6aaa479f2990d79c2c83e803e8f7d04b73831e7c63901a806cd9514bae05b0",
        "e75557f748b9f5b1eefe98b2a47cad65",
        "383c339983ff2e74e1f36c5d51cfac0016e8289e792dbc6e3a1fba35510b5fb8",
        "4d2c5ca22416791013519a0de30e78e4de8affe0df6b8d14ef53a383c03d46e4"
    },
    {
        4, 2,
        "e5bc62cfb3248d2558b6218198768f2fcc4dad6230ca7d7127c2aa268b4f2d0be7b8c6cb66ce86c14dd8a0e67671c01c3b11972960ba413299b9f5cfab27caca",
        "6ec44c1d00e58a3d66ceb054a76cbaaeec301e06416d4e33620bf7d968a4f867",
        "e1ecb611e02d30ea8ab4a04d4acecf66d23ce7cd02a5f917631792fd3ae498c6",
        "9e465031c1a817559bf58c5aedf88dd171c8f30b68001521a2683e72140b3a5b",
        "66eaf5e13873db49422d68906c7096fdb79611de533d223bd03bce2c808929dd",
        "4d5d722f77657d570d6e9c55b941488c6978216dac2aef68175b1720054a543d",
        "065c346a947000df9a593cb05aaabd44bd2f09c7f9d56815efcd800d2b1c0133",
        "f7f6e81e413eabe6e5aa04efa4aff1255db679f3b93a233cdbc609c44173eaf6",
        "9bad23e1d083032c291fea6abae259a4",
        "bf0aa0c3cb773a5adf37def84968bf25b3633226cb5351e9df562e7641fb07db",
        "81ba845886bfd7e6c6a92f300bd293d60387047b7cbc00173359b72ed4badd09"
    },
    {
        4, 3,
        "49e685483e81c27c40b9e4e87c64c4df34d72b90480d1e659b58a3dfd78653120b1525257a2ec13744ac6813716e03db601e9f41bcc964822f17006c4ef31a76",
        "2cdec256a5617d442bcbf4840604cf33bd7451e43402d181df88a599b5cea765",
        "1647095d0e42e56384efe1366f0b10e6f3f82f1d17d33bb7f81fa921900e9277",
        "4d0052cd77b64242070a836d63c69b3d951c28b18b0d64ac5c246bb3acbe3145",
        "2e660c9039c3009473da35276b9101060b2a9ec0ad9475bcc4363f46b0caed22",
        "59f3abbfc0d93b7bfdc3f1a528514d281238578f54bba61097c2c06296a7fd09",
        "06f8784798b595ababb33645c38190ac5fc3e3ffc4455a85d9fd00ddc8711663",
        "50b29087f513592d4821406efd8708fdb833f60c1c0f76be7c5e19ef1f7f226e",
        "0a4eb30613f757d407009269144b0c70",
        "49692f454c7b02d16ed960d9bcd25c24418e0854b8efded5a4b6d0036bd88b54",
        "c3c52e5738c1c8c5e26dab12d72b602a98001bf3b224db8843e15dbffd37f61f"
    },
    {
        4, 4,
        "d5620ffd72095db6faf5aaf18dee17d8e06764394ef9349eeb6cd3069917df74cf81a671bf4263725be7af4792ed0b7110a120fadebe36592c9bdf866b0c12ba",
        "aecd59a5730aa5f2aafbb06d629b8869321d2bf621bcf3571c625f788f5927b8",
        "96f58074d45820514f781c83ee076ec254660912b17b65c28b6982c288df4079",
        "c7a131dee810c1d580e5512a5391943921752d282be9c5c11495c91951c219d9",
        "ae40fffa66b3a8ec6023dd992edcdd78df167ea2da63b90ac2d55e538ac5a73e",
        "f2109523c01211746199500f293313ada7cc7b752d4302fdab1de3673132dde1",
        "c2210417e28eb64e1a97e3475c0384d6cd45544cb450ca2d44db0447e951d667",
        "d8776089e41ff6846eb82b151c2643fbd5629096c883add1fce995f7aa999147",
        "5f8d18ad5bc0e98cb037e82c1228b210",
        "bd6a1f0eb0f8e5bd7f600850f7ae527276642f4ed2d1d8f3383b0e842dac94e4",
        "0f1ed981af9d69358f7c9ba2474bbb643019912990e6f090515f62483f82675b"
    }
};

typedef struct {
    int level;
    int index;
    const char *seed_hex;
    const char *coins_hex;
    const char *pk_sha256_hex;
    const char *pk1_sha256_hex;
    const char *pk2_sha256_hex;
    const char *ct_sha256_hex;
    const char *ct1_sha256_hex;
    const char *ct2_cloaked_sha256_hex;
    const char *pk_digest_hex;
    const char *ss_hex;
    const char *rej_ct1_hex;
    const char *rej_ct2_hex;
} oml_kat_vec_t;

static const oml_kat_vec_t g_oml_kats[15] = {
    /* OHQC-OML-1 #0..#4 */
    {
        1, 0,
        "6a3fe5f4541dd321936966e19e156af4dacddd163d2f52db6bde918591a9bd1ed8b6dcad034d4809fff57bd73f316f774eb91753236e65bd7822c0e8336ec1bd6099852d36049c48cb5f5777ded570ffdfc1a1739da6ea0bb8ad30a3854a7a6e",
        "7578d22f445a7c203518eb262acd0f7ee9b15d6f51af3384cdeeafe9c8631abf821926eb9ddc53db59f3f6abe4d4aed685f4c339fa5b822fb4f91c75e0375c97",
        "cbb29b1d846cacd854a25e199facc51f6472760168092e1b4439f668d467bf9d",
        "75aeaa8fa27be533aecf45bfb70ebd49657159f46f1232beb8759b12e49cc163",
        "428ae83b6756a6fc772884e5cbe1d33777a282cce2ef0a499ed462a48c1f8a09",
        "0fb37de60d55012c224f99f5c1d8a4026df7eb092d75f7f6e14d5c7ac3543f65",
        "b18a7f9dc786f2b4b56cd48b1712f44cf439624a1aede62219b6940bdb3536e1",
        "308bb6805e2bfcfe8f178ccf4925ade51c4a6b59af2a2e8ed9561c70b4d99fee",
        "f85a3fdf1d9cd082994c4b4113b89f7fe32e86ff40c81d3e251cedf504fc971f",
        "710e5c56724d050a44c6898aa11c050081709756543a5b42c528d6fc0f55d03b",
        "5791abe5dcb8f092d27246b63f77c48fb0798b624b7e4f85644a4b6f6e677b4b",
        "91c4fb5d1c9b96a77322fa78314a39bfc22b1b56bc6466ce0afcd4a0b828df85"
    },
    {
        1, 1,
        "87098c9ca61dfe365b2e7a8a7bf0036dbf6b6ece3d535ff31b1546a1631fee3c33d6555ef5799c06b986609341dc759cad8c65f6357a6b14e5e1554dc745079950739a2768da9ae524fdbbba3df94aa1db51afa2e1ea6f0bd73a8e56d0a04520",
        "93f7ed9b208421d9d05cf776b4b11199cb3a279a40a0acf0668664b557d30ec120a9ffa51008d9d02444029e57a7767d24d607c2942a10a2b623e83cc4095756",
        "83a6efcd69d5d73917323f760352c87429c6332be5270878c10ae76579da307f",
        "194a447466a5ef2bac7ca8b2696c504708957bc889c5acce96346b8cd478d98e",
        "e6d561c11d27683d108d33781b12d6635fdf8ed0d438a208e4d24b403f2b9738",
        "b64876f6363c58daf09d48bcbf2f65898e8d4846506b8b24b1b9d1bf5e8ee7a7",
        "30aa6018d36b669cbf4e079bdb3779b00a61bf43e2354d91ab6d49fc1728bf99",
        "e4a5200918332ce009239741fb51991caa0704ac134ab8f4575e4b365cdb582a",
        "d11ed421bf174a6785e6a90cc8b88e949fe5c5bed98b79c426a3c722e743ad4e",
        "f30d658de6275f450da06ffb41326920fac58957d38cb81bb326c1371bfe397a",
        "eeed1546a3c144e74f5009b8e24f35830c7b98a024c06f87b3d8c2c0c5d08294",
        "c08a2690574c4f47788ea8127f6519a14c72ff6529231897306cf029e712ca87"
    },
    {
        1, 2,
        "746952503887ec4dcf4e6d3de0d72575c3fee9f83c4b9efb8c393613d9925e741b7c190c8276552446644edcfc987e0c2e3e7ffa8cbca3e680c07f4440f357fa6b86208add290ca9fff592ab4d508523aa60927c1021c0f9dce7cde67e4adca0",
        "c4b27415402ffee0faae7b96f3e31f947f0617def253773a184ae8a159fa31f1e032504f45673761cbcadf731bca67069b13cc8aee10dad0b5f7d10ca7f9c825",
        "3f57355ac2371c66dd8b816fdd151898977a00663441baff4d5e0c981f560d63",
        "24a50ec19d91a1751225ac1f3f16cccee2877caf0648934c49cabc6a5671e365",
        "dd18d82d0cc5fea9f43ffbf2eaa2679794a662238df5c9eda00c3dc0d7dc3341",
        "bf089f8644535354d59f046692131f06553a4dc34ba6c66cc73b212059cf357f",
        "77a62fe46451d73a07e3084a78436a18f4f06ff4f88c4c70b525aea8f67ef45d",
        "0121dec0ca1cf420f7e189b995f3542ef79f33e877624ca2b95fc7a0726c3a0b",
        "4e9c55dd0c1dc11df19bab359aa7c542e1575bd04e790982fff369aa71471ea1",
        "b8fbcbbef5f796158aaa0e6aca2229505de9b9abc4109ae256a4c485374b0678",
        "300ed6a1ad3a4d5e9bc6afdd2da17104568673e470821df230fc3b80c26ee6d6",
        "43b2b7b4b70860f7d324408469c8f52801b0e72a71eaa74ff7b37206212b646b"
    },
    {
        1, 3,
        "d0ec7c447eb5f72b4ea9851dfb701f97afaf2a7981bf84ee834513c731777c174e412320c4beec64ab601ca7f212b7a239caeedc4c208f01bf15ad261097bd9f9406d07778773643eb472c2f6d24be419bdf415f3ea8359e079ecbdf92a8c47a",
        "73c9c703ae2e59d3f47b1eebe3da243f8adfc681b4808c78a68225125d56b565f3bd75c473d5d76882a8a3923c15d4b786666b4d366bd67193fcff0b084da7c0",
        "cd8105c272e203216bb750d7a8da3fe26b2c9e36bb721bfb73cc577f453cbcd4",
        "cc32d1898f898e1c2b9043195907907b482ee7ae0725b0862d25887d13c93bfa",
        "11294d8fcd16b9244bdc504c908c9f03e73f9b16091dc1f1eb1c5b7c9ffcfd4d",
        "ad91b97862e31498c37e634e4c776f9f9ce6851c8a566acbb50cc337e792dc0a",
        "50602a1796204c1645b7351841d1cb4e3a4d6a54baa1d66b2ec498bba2860eb4",
        "7ef85c6f63fea8f6e49863e7c65336f2fe1f977d7ac783f3e4c181081fd9f5ec",
        "6978fcce8ab6ef45159672ffca60016cd6270817c766653eba0625152849baf9",
        "0b4823b89cd268210721a27d515b7fe476e38f0c2d8dc89d9060138f1c53844c",
        "50701860b3cebc6cea5e1742a11c70165379607057f0c33830185e085f602cd3",
        "f1a0af036c319c7068d8239d8fb987e5d178d36924bd27d2df6fe8728d84a8de"
    },
    {
        1, 4,
        "13ba956e93f0591ea42a8e0cbff60f6fa7085ec05ee7e5189bc82523a34120be7334cf8c453fb3fe3dced3130707ca83a8fbdc877bbbed3c7199b3c2cc57a5160b6583b2a1a81222544218aa4d55bb7d587a794851e01fabd708298af39cd8aa",
        "3e6ff7d5846ae8749c689b2aad8512dfac4744f4f89dfb331c73ea021e1fcfc04255a9035fc456c442941de7abff305371aff66bc58c94252ba9b137b14193d1",
        "b500b1e7ff307ef814c47c9afb5a65a18fbda57ccee7b8ffd46324db5aeace72",
        "f0ff71aee396c74cb7d5bb2fe82bd63062d4d76080ca0c46b000379868a5b6b1",
        "a004d2e789f7b483379a4a6cc5c1c2acd6cc1004bac6fc0e83921fb34d966843",
        "7eb5b8237483a7eed3ff768cd158d7d59facef1576bf16c222d79dde2aa032bd",
        "d57ca78e488b0f855386517298fe0149671413c79ffa24ee3346122dd1ea2793",
        "7e48e40ce8f2bf625ea2cee51b8acaf7530f881f6e89270088d0949613883a58",
        "bfd451dfb35a8e8ba8a4efd7b35ddfc4e55be22b8586dad8ddba1cf5cd402f2e",
        "2ce8635cf8bbef026c30c5b500c392ab2dab816826d2de0674d4c32cd3b1046a",
        "4d147d688a47ba5032ae019aa28145667b0a0b75bc0efbb6707cee05755bb312",
        "cd5449e8a3fd67d0000e2923a761d9de744f1d49c0b1494aa68684ff140e0473"
    },
    /* OHQC-OML-3 #0..#4 */
    {
        3, 0,
        "3af954593b5ecf016f51a99e4ba16d70addc45ffc371cb87519f3399dd0c49d6cb6cc40050c341509cdd22ee87c73264865572065f2b7e66c7ed74b9bb41029742512f5dba38e634e56a9f0f4c2a1f540d755d9e4895b9bd4855f8487595599c",
        "b32c4d961fb28ecfec78f63702eed12c59c596f0fbb8ab4e06916b98902f6d7f494d98dc9507850eefa0d62a2e576f0b8a01aa48b1ee410ffb3d848aa7ea563448c7d66889fe23c5",
        "2ae7c37909b15c88b8a45a13dd9d74c28a89e762d48918f2537300592fbba068",
        "e33cb5863a9a3bd8bc5d714dc7a95f035a659c7741ce844e13a6ed859705a580",
        "9aae88ba342546882efadb1a65956bad45e7d247e65132289c74626102315729",
        "d032bf280dd7845f3a88f1f8f485052a418b56a66698e55ccef552ab1f59ffaa",
        "781f167eef6ac75e7081c2c2b5688fd7651046fadaebefe73a6cc66817282520",
        "b5a2a67f93034d4299d69a341fe98d0cdd95aaede1495d2a47169d10f54408df",
        "9cf4362ab6f62293cd7bbc798e743ab0cf640c1a6a71abdaeb02b6733b7cc049",
        "474a4c90dd704b6abb55f8358e655fe2ecdba23f8e9ff069a57544afa1851917",
        "1a7c3bf510df3b9449c66a1ee29c06fdbc597d0b2d19e9ae1ae334210e350a96",
        "f2cf664ee26c0ff6480df95eabca13af2f404a057857eb26b21bcf41772a2f16"
    },
    {
        3, 1,
        "621cbf98246afd7768ab4a34da34ff70e96028703a2dc6c08f46e3aee3af6d5921f1ee649e4aa595fd561fe141cac48648024816808c6d100c5c8b634d05af30ad79b96b58eec596018f00695d804316634fb4341d5524e7361ee961fa7c4fff",
        "cdc514cf157533e6716fb972d5a0d7fba40b2c14ef43d675d8d6be87f45e46da06a52d59c99fcb4f1bffdae7b75de6acf7261ab89794b82f491f05296017cad71961f472fb18c496",
        "3ab1dce38e642212215978095ad88387e803dce6b1568c4dae7f9a67cddaa4c9",
        "3f60784c388df7e6a6d4af3a6ffb8718d4270d0687252d217c0a94de088ba348",
        "16336f7889cac93780ab622a7499f4d8a7f6e2abe6189b4f46326f17837070cb",
        "ecdfea1f136d6666f87b66012a57ba30f8213102627809cf85ad4b705b15fc1b",
        "390c9cdac8c86e9033b10913796dd6ef275492c0e21a641a54fa78dca0964748",
        "5b91afbb59644f7a5d132d887f0b0b39863e37f77c65f3caac8bf84474bcd8d5",
        "3dcb8eb3962b162c4ef872a1562110334ff395cfc0ac3645a6e5f41970669f19",
        "8ebb1c24f9ae20bc631a8c35e74487ebbeb96298cac7d171654264676dd23bf8",
        "2bef071dcd1a2cae18f6b246096755a4d856d22d186d8d755d7dbb88ba612cd3",
        "51a6dbc2a00be0db9d94ff7698e7051212a1b988caab15ae28750b40bb047969"
    },
    {
        3, 2,
        "a8208778ca4847bd7c929a638391632afbd8f53873d9dc6ea5e3d7dd7df90226830a81b80538db2bcd5bbb71a908b4d72136e08f3b05fb047d3fca268c741c53d09c3d52eed3d0cb7e1f74a1374b1604a68f17e2a4d60d645fe333c4827f907f",
        "0c9cd4b9afbda8029b4342cc7bec05c2364b912238a27ae228e63060be94e4810e41754848863c52ea1e2daad79d75657403bedce36ceffe50007db3801210012f6258f262c10fe7",
        "912a6d8ceb391726cd34838bfee3c28027e2cd978e4153bf53e8fc3634769572",
        "7104b5d317718e86bd9c41750a942a8e3a87b729f398bd3d8b4969fd608d3baf",
        "eafe17c24a62a0a6e2d14ccbbf6dcbc2e5cb796429b6fc30339501a4644bdd93",
        "cb19bf9bfb2e4fc277f43d4e61888fc31ee5ae602b6ce379bae11b1a44389a20",
        "627b2a35c8aa85d2118658845cf593afd44104e7a2eab97be04e0729aa2eda04",
        "ef8b80e08e482b2dbbcdd2e23eaa60fbe6661623fc42e292275bea55cffa0449",
        "1a688135a9059620f85838b35a850f624a22f3f04fff7bc34e31ae454b27a0ea",
        "f5a3c0dea85206adb47ca2d71cec8d55075bcad4f8f06a0e86d047b7948c6e23",
        "805b707a309bb7c43cb0c08ebaf4be87b468511c13eeec20f470ea94dd9d6f05",
        "5bb8ff32ac04481bf99b86166c434a880aa6b026b54cb58e1c19cf797b1603b0"
    },
    {
        3, 3,
        "413157e21b658a43d717274dead349ef4363ebcef1a115274888ac85484ace2241604aa99ade1708d5dd1cfa13a816bdaec2fd4c1e12df3217aa199c728ca6f595c2f9416b3e78343fe681ed8c3b95eeba481a66c7dedfe789c75ef3b5b3b878",
        "6153607d99ef90c63856050ee195e43f58f620b85ccbf5a8269490cbe371197f89f85ce0439d4c93b175904627c5839a2b3ce807d083bc7e65c648de8c80ade37e6e913dcfa11ce8",
        "116e9be8f635f835e6869cb16d61bc06eafbbcaa3b4edb9a19b20cacd3f6d86e",
        "d6c00c24f9ced3469b81264a5ebd812ad527449b51f1856077efba74624f9695",
        "5f76401ae1a6f91646c4e54c3ca80b4f7cbfb7a8eae155fd32e819c3ba75cefb",
        "b5e7747d7b7feb3cbcf103e96d769aa6be7687827dd7893adb27adf6d087985b",
        "0d8e6dbdcd84b26f448704cdb9478a85e05807ce673572e0feb48887eed0e7f6",
        "b3037ec27032222380b380d45090b9c08d4397c2fc80ddbc01d460d3e8459b49",
        "77f7984f9f05530e3e332a8df3280ec1fd6ffc6327055a1bb875420a9bbc29ed",
        "6e78ad1e5ea0c33b39717a88bdada678d028ac3574161310db098e1e1792c24c",
        "d6bb0b0914ad81d10efd7e1d360aebe4f080eb2724950ff5414e84a631dbb810",
        "b1f2fd1f0419c1351cec13846aef272bb47274a3f97c845a2e70ddebe51f9ef7"
    },
    {
        3, 4,
        "d707324c3a2390667a1384ec6f24ac1bd3ab5318be93f5bf8104880a18fc14c1729f4159ea30345f835db492b5e3b8f27062f2da013a4a333d27efbd18838928feb683f8330b4ba7b501a66afff84a71b1b566487c5bfe9eee6c7926776bcfdf",
        "116ee5c72d4c2e030a22009bb2e12b8232e6ab94af52cb64ce206e0ffd4d81f79a8fc1fe25f867b4c752e9ee5f90001e47ee29238085fa436ecdfb68c1bc83d041782a4ca2219183",
        "25ee88107d23208f4642c7e8347af9fc11ba3ff5cf6e795662a32899d886b6eb",
        "218f4d8083c68058d96c88aaf984eb8c56c82601592d6b10df03466beab8fb20",
        "abc4c9fe56c09760653a6e4391f0e4a9309256e22cee1a1f255a547beea049fd",
        "7eb212436f01e7dbb45cf642815df691dd204500f65d22112fe467717ff6c519",
        "e6ec44f09057138c7b7520f0b0f6adb2ddde1291b648ee98fc720b1550f6d445",
        "5e4997e5f33ec45453f19e755f228ea82bad94066ef77cf374cae1a3d598f11d",
        "472c28432c7ce65595ce80bcbf272b3233ae87474913965fc6a67d5a466c769e",
        "494e8349bd54114d8badaa3e42d301e5a2aac21365cac6e7dede5e7e1db290c5",
        "2248666f3f22745dafa3903724598c79ea40fa1d7ca8f9f74d14c657c4aca179",
        "2f64a194ee4726b91675ebf26e8cb793b2acf39d1f27e9caa5a9b13d086fa6eb"
    },
    /* OHQC-OML-5 #0..#4 */
    {
        5, 0,
        "021401f126aa23794078c7dc4f8cce1b209a67e8704ac8cc07ca39720a8f3cd6dddb890b4f57dbc6cf8b95b0ca74d59afea755653dfc70af7323540b6c78598ea262d5091ba4600e98757c28bbdfabdc8f931c97ae12a8f1107904eb35954b2e",
        "bd4f83881fd3ad59b0a341fc701114085755e6c2d71721257afe24bd3e1afb893bc587a23d3e12ac87c2af5a1227f2d49fd1920e536d36302163e2e83e305c67bd96874236db3044cc9eea53ebfa88a1",
        "348479efcd2632c7e72a90f475f238a1b66b57cad882fa8fa2c80d21bf1cc44e",
        "a0d1dffc93a240b1597f8e7d0856c7681e9c83642e9926b0dbdaa98f8eb6f6fd",
        "1f94393966ed6be791746165c349256da144bad70c75bb8dfbcc4801cd1490ba",
        "e6e42ece79a2ee6e5b52bc70d368e74c6032664ddf675c50784e68666de7eb1f",
        "209daecd8c374d81af069dc2814de8267de065baf1be8922d756eeab79b654bf",
        "f68af14e99fab556fab149ae750ce63f8709f7d0903b6d1a96d8b54ef10f55c8",
        "34f35a789d4cc80d3b9077dd2e7afaebecc228b1e8376d33a4a64e50bb3a150b",
        "06a168f1ad4eda0868208da340066f37f0616c8306eec57c4d4e330b05c0681a",
        "70b396e766d72f4cbf6be9db662e28b7165c91f4bf23a03e3e1ed574807eaa5c",
        "a79a3ea151b03e2b34ee17123b67f6792ecec0cad827f8ba94fd125a0be78c85"
    },
    {
        5, 1,
        "7071f1701789ca1251fc13dc80233053f17aebe5df8c43b7097555f04699d17a3e4485aac410c32de3d54467f413e432184738b0debce65f4ac17c87f2df27c8f9327483b9bd317a2aafaede3404ad11e48008d57ba66adb766948764cfb398c",
        "ab16253ea4bd806c148c52f2a656853752f5f8d8a3100fb3a5ddb6647834b887730d4bde0e2537f5285f46e19a724063fedeb6f48c2fb44b7a6c72b9d65ff6da03877e3d2e0f9df60d25f18156f6553a",
        "78788a1aca78209b353677a6cafe564e428dc3c487efc965fedf22918d3501a9",
        "158d4efb84e575bcd955dccc62b4c5188836a9fb544f218e6d41744fc2a8db46",
        "42f320464d3d5252e703b45502e61fe49e68b3016e188415219a0705a39e3bfe",
        "b42f48654c470868ac053a8bd21668192dc42d3b4b606a940b65def1a6103975",
        "81726448df18a1198642717abcba957d6567bb7b6ca84b8f93d17b7ffe63e090",
        "aed73991216040fd08a99da7a114a5441149cc82422517c406e0c2b49f4502c6",
        "8e0da322f6ac39eabf0611d90dec168d2cc6d7be01f0cee492d99a0c0de9fdb2",
        "9784dcac701f0f4903db2bc8eb3a1bd29a4043b61d2521f4b447a6030926d693",
        "7643422a05d84743ab9f20d3fd246e9adcb416b628aebe8981299e14c32917a4",
        "75fb511a22e8d9e2701434b88418623c43b5b44278dce5eb4895f50bf7e9d121"
    },
    {
        5, 2,
        "eac60435815a9be0da9ce0cd1bb91c7c39509739461543d1ac54c41e9de5c932c857f55b4faa5f06f85c4164f072d68aacfc8501897743c47e290fe9dfb2332fd876d2c35acdd649feb4f7269c5434a1565a7864d7f4061f6f1c9e4c42e27f04",
        "ffb42f1c68fe83cc83667c2ddfaca44bcc0ee3b8f4fa739721894ef467297c91a8de0e660aa8866ace5c1b8195c6e25bcd223351842a9e28386bba1d4220880dc19d2b502130f54e74f5dfa7b41dd91c",
        "dfa66eeb0e2d4ee5e650bb226c485c2d64bfad171616217c73b4e4578f59109e",
        "358f4951efab0aac6752f5cbd73a6b5e826faabb5c22e5b89e9136a8f4f39e22",
        "5e92a601c7844475a26b8ed0a59e73f7975f0d0844802ff07297ce9da3fee7d0",
        "be0974ab1d747239ce899aa403d4b033a4b6316957577a327f513576ba3f59ae",
        "3d97406628f5d726ce3547fc8f7d41a99ec6566e6105d7f0902bae1a743789cb",
        "122ce895ecfe37dfabc983985a2aaae1165079ecc2e6cd7a761eea94db264984",
        "11feb0f629056172ab6a130de024fcdea13509db37be13dcddbe67f9cf913de0",
        "d96639703feac2cdbb1575dc6af0f645a17fb97368ed863bf20ce703cfe18840",
        "d5bafcc3bacdc9671fc93778516155743b090a2949729dbfb5dc039e39b5306b",
        "7d342491014e1e670113940812205e99adb5b48737e72b77e4fedf74cbce3737"
    },
    {
        5, 3,
        "75407e88a8032c286e4b8bf47790ca6b2b77d0fdc13f267bac31bcdf7a471caa0451dc1d500940b76c6035722f87c5a828408b0192b32e4788e5114a2e5c68648b33bf358aaaaf0c015a7a8d134cd6e0c31949564afa88e67c7d813d2408e2b9",
        "2a1e443140cb35196ecd78e730fe8402c6282633a5a25254e40629fec472c6ba1d05e47201edb6d66630716884b5da4cf49339d6deb4459d5981573c1f6beee9bf2d2053c3f6a4861e12fad77d92ce1d",
        "d7e4bedc8b1316a1b88f3cc6c49f759dd4f340e4aba11383969eb282cd52174d",
        "aa7616b713469a95b7cba5bad942e7d9b72c6e461b8def6fd637d136de15dfff",
        "0d5bfd475d447df3b99f68098dc36d024432776ac6c74be709bd6a4cdc343783",
        "41dc007e9c59eab538ffdec8931e10c2beb1878dcc1dfd37171386100aa42f9b",
        "c0021ccf91e8671c5c4b9c6b94ae4579fcd0f1d3ae7af21fcd00d41946707d45",
        "524cc48e5f20c9948fa0cf40a249f7c734da396c25ffd350c5fcdec32c47e04e",
        "039ff3f782b8b064b68da50cfd12ecb09350fcf51eb3b43d92fe8a13989d2f48",
        "036ea81ac8e5acc06b28d67388121b9bcea28e1e1a51a793275391bd3e5ef8a8",
        "cd9e7af171763b3bcd28a4f5e61aff2367ae76b90f876fe631ca33408cbd66be",
        "998db0d96d07d587fa25e6deeb4bb98eb0a181b9965122b5243c13763cb79ef6"
    },
    {
        5, 4,
        "35eda04adccc6475b637821b9c638e851506eaa95457c23fc3ce53f233a9d7cb737f60ab9b0da6ebb540322e4ee0993d773dfbc6dcad9ce08c7baffa89a19e952e77afe8a5c2bb3c50c96c0d2f98a220f4d9bfd5682b059eb6bc73c7812af984",
        "5a69bc40de94da6f44a4c6ac5b651d82cb1c0244ac3e939bf4ef6f9343e604d76e0956640a66349403db376836adafdecd6647dc045d524a939b07399e41aaffb1d93ff379064fcbd85cf26d624a95bf",
        "b7ea8b8d39d7fb3c435e7e02cb8ef966c03daff9dd2ffd86ba0920b44a27693b",
        "1f770504f4c23813d862556a763aecfb10e01dabbc2b9066c3f3d9a149356a03",
        "03e404e006593a636f250411936d13caf3a983b97216f3a0243c042b4a4d7ecd",
        "8962207994c4c8830212eb9e25912f0bb89190c86b6008b6d7a645cec6c08a56",
        "dc9e02825bc07484990799cb195e8c5ba01eeab86ab06e50f9faa71b04e9d945",
        "2eff06faf54ad5a3be1818d7e1621864f5ec014bc2a05b4978d321afca546e15",
        "814fef43487a94621dc1c39d949c196e02a7d4598bb53336cc42f05956addbff",
        "4b8a4ba99b1ebb378b0cce26862108f6b40da6cd06dfdc9a3fffbd0869edfab8",
        "2d73b38c320733b7d9dff09c5cd41eab3248bb84396db735e80ddda480c8cda2",
        "a22e508a16a5919e1f4c4cef28c56db422126f3abf658aad7a98c176017d561d"
    }
};

/* =========================================================================
 * 1. Element-by-Element [256]int16 Kernel Parity & Negacyclic Ring Oracle
 * ========================================================================= */

/* Independent O(N^2) schoolbook negacyclic reference oracle over
 * R_q = Z_3329[X] / (X^256 + 1) (zero NTT/Barrett shortcuts). */
static void ref_negacyclic_mul_acc_oracle(
    int16_t out[256], const int16_t a[][256], const int16_t b[][256], size_t k) {
    int64_t acc[256];
    size_t m, i, j;

    for (i = 0U; i < 256U; i++) {
        acc[i] = 0;
    }
    for (m = 0U; m < k; m++) {
        for (i = 0U; i < 256U; i++) {
            int64_t ai = ((int64_t)a[m][i] % 3329 + 3329) % 3329;
            for (j = 0U; j < 256U; j++) {
                int64_t bj = ((int64_t)b[m][j] % 3329 + 3329) % 3329;
                if (i + j < 256U) {
                    acc[i + j] += ai * bj;
                } else {
                    acc[i + j - 256U] -= ai * bj;
                }
            }
        }
    }
    for (i = 0U; i < 256U; i++) {
        int64_t r = acc[i] % 3329;
        if (r < 0) {
            r += 3329;
        }
        out[i] = (int16_t)r;
    }
}

static int check_poly_range_and_eq_mod_q(
    const int16_t got[256], const int16_t exp_norm[256], int require_canonical) {
    int16_t tmp[256];
    size_t i;
    for (i = 0U; i < 256U; i++) {
        if (require_canonical) {
            if (got[i] < 0 || got[i] >= 3329) {
                return 0;
            }
            if (got[i] != exp_norm[i]) {
                return 0;
            }
        } else {
            if (got[i] < -3328 || got[i] > 6657) {
                return 0;
            }
        }
        tmp[i] = got[i];
    }
    ohqc_oml_poly_normalize_purec(tmp);
    return memcmp(tmp, exp_norm, sizeof(tmp)) == 0;
}

static void test_kernels_and_sponges(void) {
    /* NIST FIPS 202 empty-message KAT anchors */
    static const char *sha3_256_empty_hex =
        "a7ffc6f8bf1ed76651c14756a061d662f580ff4de43b49fa82d80a4b80f8434a";
    static const char *sha3_512_empty_hex =
        "a69f73cca23a9ac5c8b567dc185a756e97c982164fe25859e0d1dcc1475c80a6"
        "15b2123af1f5f94c11e3e9402c3ac558f500199d95b6d3e301758586281dcd26";
    static const char *shake128_empty_hex =
        "7f9c2ba4e88f827d616045507605853ed73b8093f6efbc88eb1a6eacfa66ef26";
    static const char *shake256_empty_hex =
        "46b9dd2b0ba88d13233b3feb743eeb243fcd52ea62b81b82b50c27646ed5762f";

    uint8_t h_got[64], h_exp[64];
    uint64_t st_ref[25], st_disp[25];
    int16_t p_ref[256], p_disp[256], p_orig[256];
    int16_t a_time[4][256], b_time[4][256], a_ntt[4][256], b_ntt[4][256];
    int16_t acc_ref[256], acc_disp[256], acc_oracle[256];
    int16_t x4_ref[4][256], x4_disp[4][256];
    uint8_t cbd_in[128];
    uint8_t enc_ref[384], enc_disp[384];
    uint8_t rho[32], sigma[32];
    uint8_t coords[4][2] = {{0U, 0U}, {1U, 2U}, {3U, 1U}, {2U, 3U}};
    uint8_t nonces[4] = {0U, 1U, 5U, 8U};
    uint8_t x_a[1600], x_b[1600];
    size_t i, j;

    /* 1. FIPS 202 SHA3-256, SHA3-512, SHAKE128, SHAKE256 + Keccak-f[1600] parity */
    ohqc_oml_sha3_256(h_got, (const uint8_t *)"", 0U);
    decode_hex(h_exp, sha3_256_empty_hex, 32U);
    check_true("SHA3-256 empty KAT", memcmp(h_got, h_exp, 32U) == 0);

    ohqc_oml_sha3_512(h_got, (const uint8_t *)"", 0U);
    decode_hex(h_exp, sha3_512_empty_hex, 64U);
    check_true("SHA3-512 empty KAT", memcmp(h_got, h_exp, 64U) == 0);

    ohqc_oml_shake128(h_got, 32U, (const uint8_t *)"", 0U);
    decode_hex(h_exp, shake128_empty_hex, 32U);
    check_true("SHAKE128 empty KAT", memcmp(h_got, h_exp, 32U) == 0);

    ohqc_oml_shake256(h_got, 32U, (const uint8_t *)"", 0U);
    decode_hex(h_exp, shake256_empty_hex, 32U);
    check_true("SHAKE256 empty KAT", memcmp(h_got, h_exp, 32U) == 0);

    {
        ohqc_oml_sponge_ctx_t sctx;
        uint8_t msg300[300];
        uint8_t sq_oneshot[300], sq_stream[300];
        size_t off;
        for (i = 0U; i < sizeof(msg300); i++) {
            msg300[i] = (uint8_t)((i * 37U + 11U) & 0xFFU);
        }
        ohqc_oml_shake256(sq_oneshot, sizeof(sq_oneshot), msg300, sizeof(msg300));
        ohqc_oml_sponge_init(&sctx, OHQC_OML_SHAKE256_RATE, 0x1FU);
        for (off = 0U; off < sizeof(msg300); ) {
            size_t step = (off % 13U) + 1U;
            if (off + step > sizeof(msg300)) {
                step = sizeof(msg300) - off;
            }
            ohqc_oml_sponge_absorb(&sctx, msg300 + off, step);
            off += step;
        }
        ohqc_oml_sponge_finalize(&sctx);
        for (off = 0U; off < sizeof(sq_stream); ) {
            size_t step = (off % 17U) + 1U;
            if (off + step > sizeof(sq_stream)) {
                step = sizeof(sq_stream) - off;
            }
            ohqc_oml_sponge_squeeze(&sctx, sq_stream + off, step);
            off += step;
        }
        ohqc_oml_sponge_zeroize(&sctx);
        check_true("SHAKE256 streaming sponge chunk parity",
                   memcmp(sq_oneshot, sq_stream, sizeof(sq_oneshot)) == 0);
    }

    for (i = 0U; i < 25U; i++) {
        st_ref[i] = 0x0123456789ABCDEFULL ^ ((uint64_t)(i + 1U) * 0x9E3779B97F4A7C15ULL);
        st_disp[i] = st_ref[i];
    }
    ohqc_oml_keccak_f1600_purec(st_ref);
    ohqc_oml_keccak_f1600_dispatch(st_disp);
    check_true("keccak_f1600_dispatch == purec", memcmp(st_ref, st_disp, sizeof(st_ref)) == 0);

    /* 2. Exhaustive Compress_d formula check against integer division across [0..3328] */
    {
        static const unsigned int ds[5] = {1U, 4U, 5U, 10U, 11U};
        int comp_ok = 1;
        size_t d_idx;
        uint32_t x;
        for (d_idx = 0U; d_idx < 5U; d_idx++) {
            unsigned int d = ds[d_idx];
            uint32_t mask = (1U << d) - 1U;
            for (x = 0U; x < 3329U; x++) {
                uint32_t divd = (x << d) + 1664U;
                uint32_t quot = (uint32_t)(((uint64_t)divd * 5039ULL) >> 24U);
                uint32_t rem = divd - quot * 3329U;
                uint32_t got = (quot + ((3328U - rem) >> 31U)) & mask;
                uint32_t exp = (divd / 3329U) & mask;
                if (got != exp) {
                    comp_ok = 0;
                }
            }
        }
        check_true("Compress_d exact across all x in [0..3328] & d in {1,4,5,10,11}", comp_ok);
    }

    /* 3. poly_normalize_dispatch across entire [-3328..6657] range */
    {
        int norm_ok = 1;
        int32_t base;
        for (base = -3328; base <= 6657; base += 256) {
            for (i = 0U; i < 256U; i++) {
                int32_t v = base + (int32_t)i;
                if (v > 6657) {
                    v = 6657;
                }
                p_ref[i] = (int16_t)v;
                p_disp[i] = (int16_t)v;
            }
            ohqc_oml_poly_normalize_purec(p_ref);
            ohqc_oml_poly_normalize_dispatch(p_disp);
            if (!check_poly_range_and_eq_mod_q(p_disp, p_ref, 1)) {
                norm_ok = 0;
            }
        }
        check_true("poly_normalize_dispatch exact [0..3328] across [-3328..6657]", norm_ok);
    }

    /* 4. NTT, InvNTT, and NTT->InvNTT identity parity */
    for (i = 0U; i < 256U; i++) {
        p_orig[i] = (int16_t)((i * 173U + 29U) % 3329U);
        p_ref[i] = p_orig[i];
        p_disp[i] = p_orig[i];
    }
    ohqc_oml_ntt_purec(p_ref);
    ohqc_oml_ntt_dispatch(p_disp);
    check_true("ntt_dispatch [256]int16 canonical [0..3328] parity",
               check_poly_range_and_eq_mod_q(p_disp, p_ref, 1));

    ohqc_oml_invntt_purec(p_ref);
    ohqc_oml_invntt_dispatch(p_disp);
    check_true("invntt_dispatch [256]int16 canonical [0..3328] parity",
               check_poly_range_and_eq_mod_q(p_disp, p_ref, 1));
    check_true("InvNTT(NTT(p)) == p", check_poly_range_and_eq_mod_q(p_disp, p_orig, 1));

    /* 5. polyvec_basemul_acc_dispatch (k = 3 and k = 4) vs purec AND schoolbook ring oracle */
    for (j = 0U; j < 4U; j++) {
        for (i = 0U; i < 256U; i++) {
            a_time[j][i] = (int16_t)(((i * 97U + j * 533U + 11U) % 3329U));
            b_time[j][i] = (int16_t)(((i * 211U + j * 719U + 43U) % 3329U));
            a_ntt[j][i] = a_time[j][i];
            b_ntt[j][i] = b_time[j][i];
        }
        ohqc_oml_ntt_dispatch(a_ntt[j]);
        ohqc_oml_ntt_dispatch(b_ntt[j]);
    }
    for (j = 3U; j <= 4U; j++) {
        ohqc_oml_polyvec_basemul_acc_purec(
            acc_ref, (const int16_t (*)[256])a_ntt, (const int16_t (*)[256])b_ntt, j);
        ohqc_oml_polyvec_basemul_acc_dispatch(
            acc_disp, (const int16_t (*)[256])a_ntt, (const int16_t (*)[256])b_ntt, j);
        check_true("polyvec_basemul_acc_dispatch == purec canonical [0..3328]",
                   check_poly_range_and_eq_mod_q(acc_disp, acc_ref, 1));

        ohqc_oml_invntt_dispatch(acc_disp);
        ref_negacyclic_mul_acc_oracle(
            acc_oracle, (const int16_t (*)[256])a_time, (const int16_t (*)[256])b_time, j);
        check_true("InvNTT(basemul_acc) == schoolbook Z_3329[X]/(X^256+1)",
                   check_poly_range_and_eq_mod_q(acc_disp, acc_oracle, 1));
    }

    /* 6. cbd2_dispatch, encode12_dispatch, decode12_check_dispatch (all 256 positions >= 3329) */
    for (i = 0U; i < 128U; i++) {
        cbd_in[i] = (uint8_t)(0xA5U ^ (i * 37U + 7U));
    }
    ohqc_oml_cbd2_purec(p_ref, cbd_in);
    ohqc_oml_cbd2_dispatch(p_disp, cbd_in);
    check_true("cbd2_dispatch [256]int16 canonical [0..3328] parity",
               check_poly_range_and_eq_mod_q(p_disp, p_ref, 1));

    ohqc_oml_encode12_purec(enc_ref, p_orig);
    ohqc_oml_encode12_dispatch(enc_disp, p_orig);
    check_true("encode12_dispatch == purec", memcmp(enc_ref, enc_disp, 384U) == 0);

    check_true("decode12_check_dispatch valid",
               ohqc_oml_decode12_check_dispatch(p_disp, enc_disp) == 1U &&
               check_poly_range_and_eq_mod_q(p_disp, p_orig, 1));
    {
        int reject_all_ok = 1;
        for (i = 0U; i < 256U; i++) {
            uint8_t bad_enc[384];
            size_t grp = i / 2U;
            memcpy(bad_enc, enc_ref, 384U);
            /* Set coefficient i to 3329 = 0xD01 */
            if ((i & 1U) == 0U) {
                bad_enc[3U * grp + 0U] = 0x01U;
                bad_enc[3U * grp + 1U] = (uint8_t)((bad_enc[3U * grp + 1U] & 0xF0U) | 0x0DU);
            } else {
                bad_enc[3U * grp + 1U] = (uint8_t)((bad_enc[3U * grp + 1U] & 0x0FU) | 0x10U);
                bad_enc[3U * grp + 2U] = 0xD0U;
            }
            if (ohqc_oml_decode12_check_purec(p_ref, bad_enc) != 0U ||
                ohqc_oml_decode12_check_dispatch(p_disp, bad_enc) != 0U) {
                reject_all_ok = 0;
            }
        }
        check_true("decode12_check rejects 3329 at every index 0..255", reject_all_ok);
    }

    /* 7. sample_ntt_x4_dispatch & prf_cbd2_x4_dispatch [4][256]int16 parity */
    for (i = 0U; i < 32U; i++) {
        rho[i] = (uint8_t)(0x19U + i * 13U);
        sigma[i] = (uint8_t)(0xE3U ^ (i * 29U));
    }
    ohqc_oml_sample_ntt_x4_purec(x4_ref, rho, (const uint8_t (*)[2])coords);
    ohqc_oml_sample_ntt_x4_dispatch(x4_disp, rho, (const uint8_t (*)[2])coords);
    for (j = 0U; j < 4U; j++) {
        check_true("sample_ntt_x4_dispatch exact [256]int16 parity",
                   check_poly_range_and_eq_mod_q(x4_disp[j], x4_ref[j], 1));
    }

    ohqc_oml_prf_cbd2_x4_purec(x4_ref, sigma, nonces);
    ohqc_oml_prf_cbd2_x4_dispatch(x4_disp, sigma, nonces);
    for (j = 0U; j < 4U; j++) {
        check_true("prf_cbd2_x4_dispatch [256]int16 canonical [0..3328] parity",
                   check_poly_range_and_eq_mod_q(x4_disp[j], x4_ref[j], 1));
    }

    /* 8. xor_bytes_dispatch across aligned, unaligned, and odd lengths */
    for (i = 0U; i < sizeof(x_a); i++) {
        x_a[i] = (uint8_t)((i * 71U + 19U) & 0xFFU);
        x_b[i] = (uint8_t)((i * 131U + 53U) & 0xFFU);
    }
    {
        static const size_t lens[7] = {0U, 1U, 15U, 31U, 65U, 1088U, 1568U};
        uint8_t x_ref[1600], x_disp[1600];
        int xor_ok = 1;
        for (j = 0U; j < 7U; j++) {
            size_t n = lens[j];
            memset(x_ref, 0xCCU, sizeof(x_ref));
            memset(x_disp, 0xCCU, sizeof(x_disp));
            ohqc_oml_xor_bytes_purec(x_ref + 3U, x_a + 1U, x_b + 5U, n);
            ohqc_oml_xor_bytes_dispatch(x_disp + 3U, x_a + 1U, x_b + 5U, n);
            if (memcmp(x_ref, x_disp, sizeof(x_ref)) != 0) {
                xor_ok = 0;
            }
        }
        check_true("xor_bytes_dispatch == purec across sizes & unaligned offsets", xor_ok);
    }
}

/* =========================================================================
 * 2. All 10 ML-KEM-{768,1024} & All 15 OHQC-OML-{1,3,5} KATs + Wrappers
 * ========================================================================= */

static void test_mlkem_kats(void) {
    uint8_t ek[OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE] = {0U};
    uint8_t bad_ek[OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE] = {0U};
    uint8_t ct[OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE] = {0U};
    uint8_t ct_tamper[OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE] = {0U};
    uint8_t seed[64] = {0U}, m[32] = {0U}, ss_enc[32] = {0U}, ss_dec[32] = {0U};
    uint8_t exp32[32], exp16[16], sha[32], h_ek[32];
    size_t idx;

    check_true("mlkem768 NULL check",
               ohqc_oml_mlkem768_keygen_derand(NULL, seed) == -1 &&
               ohqc_oml_mlkem768_encaps_derand(NULL, ss_enc, ek, m) == -1 &&
               ohqc_oml_mlkem768_decaps_seed(NULL, ct, seed) == -1);
    check_true("mlkem1024 NULL check",
               ohqc_oml_mlkem1024_keygen_derand(NULL, seed) == -1 &&
               ohqc_oml_mlkem1024_encaps_derand(NULL, ss_enc, ek, m) == -1 &&
               ohqc_oml_mlkem1024_decaps_seed(NULL, ct, seed) == -1);

    for (idx = 0U; idx < 10U; idx++) {
        const mlkem_kat_vec_t *v = &g_mlkem_kats[idx];
        size_t ek_len = (v->k == 3) ? OHQC_OML_MLKEM768_PUBLIC_KEY_SIZE : OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE;
        size_t ct_len = (v->k == 3) ? OHQC_OML_MLKEM768_CIPHERTEXT_SIZE : OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE;

        check_true("mlkem kat index", v->index == (int)(idx % 5U));
        decode_hex(seed, v->seed_hex, 64U);
        decode_hex(m, v->m_hex, 32U);

        if (v->k == 3) {
            check_true("mlkem768_keygen_derand", ohqc_oml_mlkem768_keygen_derand(ek, seed) == 0);
            check_true("mlkem768_encaps_derand", ohqc_oml_mlkem768_encaps_derand(ct, ss_enc, ek, m) == 0);
            check_true("mlkem768_decaps_seed", ohqc_oml_mlkem768_decaps_seed(ss_dec, ct, seed) == 0);
        } else {
            check_true("mlkem1024_keygen_derand", ohqc_oml_mlkem1024_keygen_derand(ek, seed) == 0);
            check_true("mlkem1024_encaps_derand", ohqc_oml_mlkem1024_encaps_derand(ct, ss_enc, ek, m) == 0);
            check_true("mlkem1024_decaps_seed", ohqc_oml_mlkem1024_decaps_seed(ss_dec, ct, seed) == 0);
        }

        test_sha256(sha, ek, ek_len);
        decode_hex(exp32, v->ek_sha256_hex, 32U);
        check_true("ML-KEM ek_sha256", memcmp(sha, exp32, 32U) == 0);

        decode_hex(exp32, v->ek_head32_hex, 32U);
        check_true("ML-KEM ek_head32", memcmp(ek, exp32, 32U) == 0);

        decode_hex(exp32, v->ek_tail32_hex, 32U);
        check_true("ML-KEM ek_tail32", memcmp(ek + ek_len - 32U, exp32, 32U) == 0);

        ohqc_oml_sha3_256(h_ek, ek, ek_len);
        decode_hex(exp32, v->h_ek_hex, 32U);
        check_true("ML-KEM h_ek", memcmp(h_ek, exp32, 32U) == 0);

        test_sha256(sha, ct, ct_len);
        decode_hex(exp32, v->ct_sha256_hex, 32U);
        check_true("ML-KEM ct_sha256", memcmp(sha, exp32, 32U) == 0);

        decode_hex(exp32, v->ct_head32_hex, 32U);
        check_true("ML-KEM ct_head32", memcmp(ct, exp32, 32U) == 0);

        decode_hex(exp16, v->ct_tail16_hex, 16U);
        check_true("ML-KEM ct_tail16", memcmp(ct + ct_len - 16U, exp16, 16U) == 0);

        decode_hex(exp32, v->ss_hex, 32U);
        check_true("ML-KEM ss_enc", memcmp(ss_enc, exp32, 32U) == 0);
        check_true("ML-KEM ss_dec", memcmp(ss_dec, exp32, 32U) == 0);

        /* Ciphertext tamper implicit rejection */
        memcpy(ct_tamper, ct, ct_len);
        ct_tamper[0] ^= 0x01U;
        if (v->k == 3) {
            check_true("mlkem768 tamper decaps rc", ohqc_oml_mlkem768_decaps_seed(ss_dec, ct_tamper, seed) == 0);
        } else {
            check_true("mlkem1024 tamper decaps rc", ohqc_oml_mlkem1024_decaps_seed(ss_dec, ct_tamper, seed) == 0);
        }
        decode_hex(exp32, v->rej_ss_hex, 32U);
        check_true("ML-KEM rej_ss_tamper_ct", memcmp(ss_dec, exp32, 32U) == 0);

        /* Non-canonical ek (>= 3329) rejection on first and last polynomial */
        memcpy(bad_ek, ek, ek_len);
        bad_ek[0] = 0x01U;
        bad_ek[1] = (uint8_t)((bad_ek[1] & 0xF0U) | 0x0DU); /* coeff 0 = 3329 */
        if (v->k == 3) {
            check_true("mlkem768 bad ek first coeff rejected",
                       ohqc_oml_mlkem768_encaps_derand(ct, ss_enc, bad_ek, m) == -1);
        } else {
            check_true("mlkem1024 bad ek first coeff rejected",
                       ohqc_oml_mlkem1024_encaps_derand(ct, ss_enc, bad_ek, m) == -1);
        }

        memcpy(bad_ek, ek, ek_len);
        bad_ek[ek_len - 32U - 2U] = (uint8_t)((bad_ek[ek_len - 32U - 2U] & 0x0FU) | 0xF0U);
        bad_ek[ek_len - 32U - 1U] = 0xFFU; /* last coeff = 4095 */
        if (v->k == 3) {
            check_true("mlkem768 bad ek last coeff rejected",
                       ohqc_oml_mlkem768_encaps_derand(ct, ss_enc, bad_ek, m) == -1);
        } else {
            check_true("mlkem1024 bad ek last coeff rejected",
                       ohqc_oml_mlkem1024_encaps_derand(ct, ss_enc, bad_ek, m) == -1);
        }
    }
}

static void test_oml_kats_and_wrappers(void) {
    static uint8_t pk_buf[OHQC_OML5_PUBLIC_KEY_SIZE];
    static uint8_t bad_pk[OHQC_OML5_PUBLIC_KEY_SIZE];
    static uint8_t ct_buf[OHQC_OML5_CIPHERTEXT_SIZE];
    static uint8_t ct_mod[OHQC_OML5_CIPHERTEXT_SIZE];
    static uint8_t ct_exp2[OHQC_OML5_CIPHERTEXT_SIZE];
    static ohqc_oml1_pk_t pk1_exp;
    static ohqc_oml1_sk_t sk1_exp;
    static ohqc_oml3_pk_t pk3_exp;
    static ohqc_oml3_sk_t sk3_exp;
    static ohqc_oml5_pk_t pk5_exp;
    static ohqc_oml5_sk_t sk5_exp;

    uint8_t seed[96] = {0U}, dk_out[96] = {0U}, coins[80] = {0U};
    uint8_t ss_enc[32] = {0U}, ss_dec[32] = {0U}, ss2[32] = {0U}, exp32[32], sha[32];
    size_t idx;

    /* NULL argument guards */
    ohqc_oml_zeroize(NULL, 0U);
    ohqc_oml_zeroize(ss_enc, 0U);
    ohqc_oml1_sk_zeroize(NULL);
    ohqc_oml3_sk_zeroize(NULL);
    ohqc_oml5_sk_zeroize(NULL);
    (void)ohqc_oml_cpu_has_pclmul();
    (void)ohqc_oml_cpu_has_avx2();
    (void)ohqc_oml_cpu_has_avx512();
    (void)ohqc_oml_cpu_has_arm64_pmull();
    check_true("oml1 NULL checks",
               ohqc_oml1_keygen_derand(NULL, dk_out, seed) == -1 &&
               ohqc_oml1_keygen(NULL, dk_out) == -1 &&
               ohqc_oml1_encaps_derand(NULL, ss_enc, pk_buf, coins) == -1 &&
               ohqc_oml1_encaps(NULL, ss_enc, pk_buf) == -1 &&
               ohqc_oml1_decaps_seed(NULL, ct_buf, seed) == -1 &&
               ohqc_oml1_pk_parse(NULL, pk_buf) == -1 &&
               ohqc_oml1_sk_expand(NULL, seed) == -1 &&
               ohqc_oml1_encaps_pk(NULL, ss_enc, &pk1_exp) == -1 &&
               ohqc_oml1_encaps_pk_derand(NULL, ss_enc, &pk1_exp, coins) == -1 &&
               ohqc_oml1_decaps(NULL, ct_buf, &sk1_exp) == -1);
    check_true("oml3 NULL checks",
               ohqc_oml3_keygen_derand(NULL, dk_out, seed) == -1 &&
               ohqc_oml3_keygen(NULL, dk_out) == -1 &&
               ohqc_oml3_encaps_derand(NULL, ss_enc, pk_buf, coins) == -1 &&
               ohqc_oml3_encaps(NULL, ss_enc, pk_buf) == -1 &&
               ohqc_oml3_decaps_seed(NULL, ct_buf, seed) == -1 &&
               ohqc_oml3_pk_parse(NULL, pk_buf) == -1 &&
               ohqc_oml3_sk_expand(NULL, seed) == -1 &&
               ohqc_oml3_encaps_pk(NULL, ss_enc, &pk3_exp) == -1 &&
               ohqc_oml3_encaps_pk_derand(NULL, ss_enc, &pk3_exp, coins) == -1 &&
               ohqc_oml3_decaps(NULL, ct_buf, &sk3_exp) == -1);
    check_true("oml5 NULL checks",
               ohqc_oml5_keygen_derand(NULL, dk_out, seed) == -1 &&
               ohqc_oml5_keygen(NULL, dk_out) == -1 &&
               ohqc_oml5_encaps_derand(NULL, ss_enc, pk_buf, coins) == -1 &&
               ohqc_oml5_encaps(NULL, ss_enc, pk_buf) == -1 &&
               ohqc_oml5_decaps_seed(NULL, ct_buf, seed) == -1 &&
               ohqc_oml5_pk_parse(NULL, pk_buf) == -1 &&
               ohqc_oml5_sk_expand(NULL, seed) == -1 &&
               ohqc_oml5_encaps_pk(NULL, ss_enc, &pk5_exp) == -1 &&
               ohqc_oml5_encaps_pk_derand(NULL, ss_enc, &pk5_exp, coins) == -1 &&
               ohqc_oml5_decaps(NULL, ct_buf, &sk5_exp) == -1);
    check_true("ohqc_oml_randombytes checks",
               ohqc_oml_randombytes(ss_enc, 32U) == 0 &&
               ohqc_oml_randombytes(NULL, 0U) == 0 &&
               ohqc_oml_randombytes(NULL, 8U) == -1);

    /* All 15 OHQC-OML-{1,3,5} KAT vectors */
    for (idx = 0U; idx < 15U; idx++) {
        const oml_kat_vec_t *v = &g_oml_kats[idx];
        size_t pk1_len = (v->level == 1) ? OHQC_OML1_OHQC_PK_SIZE :
                         ((v->level == 3) ? OHQC_OML3_OHQC_PK_SIZE : OHQC_OML5_OHQC_PK_SIZE);
        size_t pk2_len = (v->level == 1) ? OHQC_OML1_MLKEM_PK_SIZE : OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE;
        size_t pk_len  = pk1_len + pk2_len;
        size_t ct1_len = (v->level == 1) ? OHQC_OML1_OHQC_CT_SIZE :
                         ((v->level == 3) ? OHQC_OML3_OHQC_CT_SIZE : OHQC_OML5_OHQC_CT_SIZE);
        size_t ct2_len = (v->level == 1) ? OHQC_OML1_MLKEM_CT_SIZE : OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE;
        size_t ct_len  = ct1_len + ct2_len;
        size_t c_len   = (v->level == 1) ? OHQC_OML1_COINS_SIZE :
                         ((v->level == 3) ? OHQC_OML3_COINS_SIZE : OHQC_OML5_COINS_SIZE);

        check_true("oml kat index", v->index == (int)(idx % 5U));
        decode_hex(seed, v->seed_hex, 96U);
        decode_hex(coins, v->coins_hex, c_len);

        if (v->level == 1) {
            check_true("oml1_keygen_derand", ohqc_oml1_keygen_derand(pk_buf, dk_out, seed) == 0);
            check_true("oml1_encaps_derand", ohqc_oml1_encaps_derand(ct_buf, ss_enc, pk_buf, coins) == 0);
            check_true("oml1_decaps_seed", ohqc_oml1_decaps_seed(ss_dec, ct_buf, dk_out) == 0);
        } else if (v->level == 3) {
            check_true("oml3_keygen_derand", ohqc_oml3_keygen_derand(pk_buf, dk_out, seed) == 0);
            check_true("oml3_encaps_derand", ohqc_oml3_encaps_derand(ct_buf, ss_enc, pk_buf, coins) == 0);
            check_true("oml3_decaps_seed", ohqc_oml3_decaps_seed(ss_dec, ct_buf, dk_out) == 0);
        } else {
            check_true("oml5_keygen_derand", ohqc_oml5_keygen_derand(pk_buf, dk_out, seed) == 0);
            check_true("oml5_encaps_derand", ohqc_oml5_encaps_derand(ct_buf, ss_enc, pk_buf, coins) == 0);
            check_true("oml5_decaps_seed", ohqc_oml5_decaps_seed(ss_dec, ct_buf, dk_out) == 0);
        }

        check_true("dk_seed == seed", memcmp(dk_out, seed, 96U) == 0);

        test_sha256(sha, pk_buf, pk_len);
        decode_hex(exp32, v->pk_sha256_hex, 32U);
        check_true("OML pk_sha256", memcmp(sha, exp32, 32U) == 0);

        test_sha256(sha, pk_buf, pk1_len);
        decode_hex(exp32, v->pk1_sha256_hex, 32U);
        check_true("OML pk1_sha256", memcmp(sha, exp32, 32U) == 0);

        test_sha256(sha, pk_buf + pk1_len, pk2_len);
        decode_hex(exp32, v->pk2_sha256_hex, 32U);
        check_true("OML pk2_sha256", memcmp(sha, exp32, 32U) == 0);

        test_sha256(sha, ct_buf, ct_len);
        decode_hex(exp32, v->ct_sha256_hex, 32U);
        check_true("OML ct_sha256", memcmp(sha, exp32, 32U) == 0);

        test_sha256(sha, ct_buf, ct1_len);
        decode_hex(exp32, v->ct1_sha256_hex, 32U);
        check_true("OML ct1_sha256", memcmp(sha, exp32, 32U) == 0);

        test_sha256(sha, ct_buf + ct1_len, ct2_len);
        decode_hex(exp32, v->ct2_cloaked_sha256_hex, 32U);
        check_true("OML ct2_cloaked_sha256", memcmp(sha, exp32, 32U) == 0);

        decode_hex(exp32, v->ss_hex, 32U);
        check_true("OML ss_enc", memcmp(ss_enc, exp32, 32U) == 0);
        check_true("OML ss_dec", memcmp(ss_dec, exp32, 32U) == 0);

        /* Pre-expanded pk_t / sk_t, pk_digest, ct1/ct2 tampers, and pk1/pk2 canonicality */
        if (v->level == 1) {
            check_true("oml1_pk_parse", ohqc_oml1_pk_parse(&pk1_exp, pk_buf) == 0);
            check_true("oml1_sk_expand", ohqc_oml1_sk_expand(&sk1_exp, dk_out) == 0);
            decode_hex(exp32, v->pk_digest_hex, 32U);
            check_true("oml1 pk_digest",
                       memcmp(pk1_exp.pk_digest, exp32, 32U) == 0 &&
                       memcmp(sk1_exp.pk.pk_digest, exp32, 32U) == 0 &&
                       memcmp(sk1_exp.pk.pk_bytes, pk_buf, pk_len) == 0);
            check_true("oml1_encaps_pk_derand",
                       ohqc_oml1_encaps_pk_derand(ct_exp2, ss2, &pk1_exp, coins) == 0 &&
                       memcmp(ct_exp2, ct_buf, ct_len) == 0 &&
                       memcmp(ss2, ss_enc, 32U) == 0);
            check_true("oml1_decaps",
                       ohqc_oml1_decaps(ss2, ct_buf, &sk1_exp) == 0 &&
                       memcmp(ss2, ss_enc, 32U) == 0);

            /* Tamper ct1 */
            memcpy(ct_mod, ct_buf, ct_len);
            ct_mod[0] ^= 0x01U;
            decode_hex(exp32, v->rej_ct1_hex, 32U);
            check_true("oml1 tamper ct1",
                       ohqc_oml1_decaps(ss_dec, ct_mod, &sk1_exp) == 0 &&
                       memcmp(ss_dec, exp32, 32U) == 0);

            /* Tamper ct2 */
            memcpy(ct_mod, ct_buf, ct_len);
            ct_mod[ct1_len] ^= 0x01U;
            decode_hex(exp32, v->rej_ct2_hex, 32U);
            check_true("oml1 tamper ct2",
                       ohqc_oml1_decaps(ss_dec, ct_mod, &sk1_exp) == 0 &&
                       memcmp(ss_dec, exp32, 32U) == 0);

            /* Non-canonical pk1 (high bit) */
            memcpy(bad_pk, pk_buf, pk_len);
            bad_pk[pk1_len - 1U] ^= 0x80U;
            check_true("oml1 bad pk1 rejected",
                       ohqc_oml1_pk_parse(&pk1_exp, bad_pk) == -1 &&
                       ohqc_oml1_encaps_derand(ct_mod, ss_dec, bad_pk, coins) == -1 &&
                       PQCLEAN_OHQCOML1_CLEAN_crypto_kem_enc(ct_mod, ss_dec, bad_pk) == -1);

            /* Non-canonical pk2 (ML-KEM coeff == 3329) */
            memcpy(bad_pk, pk_buf, pk_len);
            bad_pk[pk1_len] = 0x01U;
            bad_pk[pk1_len + 1U] = (uint8_t)((bad_pk[pk1_len + 1U] & 0xF0U) | 0x0DU);
            check_true("oml1 bad pk2 >= 3329 rejected",
                       ohqc_oml1_pk_parse(&pk1_exp, bad_pk) == -1 &&
                       ohqc_oml1_encaps_derand(ct_mod, ss_dec, bad_pk, coins) == -1 &&
                       PQCLEAN_OHQCOML1_CLEAN_crypto_kem_enc(ct_mod, ss_dec, bad_pk) == -1);

            ohqc_oml1_sk_zeroize(&sk1_exp);
        } else if (v->level == 3) {
            check_true("oml3_pk_parse", ohqc_oml3_pk_parse(&pk3_exp, pk_buf) == 0);
            check_true("oml3_sk_expand", ohqc_oml3_sk_expand(&sk3_exp, dk_out) == 0);
            decode_hex(exp32, v->pk_digest_hex, 32U);
            check_true("oml3 pk_digest",
                       memcmp(pk3_exp.pk_digest, exp32, 32U) == 0 &&
                       memcmp(sk3_exp.pk.pk_digest, exp32, 32U) == 0 &&
                       memcmp(sk3_exp.pk.pk_bytes, pk_buf, pk_len) == 0);
            check_true("oml3_encaps_pk_derand",
                       ohqc_oml3_encaps_pk_derand(ct_exp2, ss2, &pk3_exp, coins) == 0 &&
                       memcmp(ct_exp2, ct_buf, ct_len) == 0 &&
                       memcmp(ss2, ss_enc, 32U) == 0);
            check_true("oml3_decaps",
                       ohqc_oml3_decaps(ss2, ct_buf, &sk3_exp) == 0 &&
                       memcmp(ss2, ss_enc, 32U) == 0);

            memcpy(ct_mod, ct_buf, ct_len);
            ct_mod[0] ^= 0x01U;
            decode_hex(exp32, v->rej_ct1_hex, 32U);
            check_true("oml3 tamper ct1",
                       ohqc_oml3_decaps(ss_dec, ct_mod, &sk3_exp) == 0 &&
                       memcmp(ss_dec, exp32, 32U) == 0);

            memcpy(ct_mod, ct_buf, ct_len);
            ct_mod[ct1_len] ^= 0x01U;
            decode_hex(exp32, v->rej_ct2_hex, 32U);
            check_true("oml3 tamper ct2",
                       ohqc_oml3_decaps(ss_dec, ct_mod, &sk3_exp) == 0 &&
                       memcmp(ss_dec, exp32, 32U) == 0);

            memcpy(bad_pk, pk_buf, pk_len);
            bad_pk[pk1_len - 1U] ^= 0x80U;
            check_true("oml3 bad pk1 rejected",
                       ohqc_oml3_pk_parse(&pk3_exp, bad_pk) == -1 &&
                       ohqc_oml3_encaps_derand(ct_mod, ss_dec, bad_pk, coins) == -1 &&
                       PQCLEAN_OHQCOML3_CLEAN_crypto_kem_enc(ct_mod, ss_dec, bad_pk) == -1);

            memcpy(bad_pk, pk_buf, pk_len);
            bad_pk[pk1_len] = 0x01U;
            bad_pk[pk1_len + 1U] = (uint8_t)((bad_pk[pk1_len + 1U] & 0xF0U) | 0x0DU);
            check_true("oml3 bad pk2 >= 3329 rejected",
                       ohqc_oml3_pk_parse(&pk3_exp, bad_pk) == -1 &&
                       ohqc_oml3_encaps_derand(ct_mod, ss_dec, bad_pk, coins) == -1 &&
                       PQCLEAN_OHQCOML3_CLEAN_crypto_kem_enc(ct_mod, ss_dec, bad_pk) == -1);

            ohqc_oml3_sk_zeroize(&sk3_exp);
        } else {
            check_true("oml5_pk_parse", ohqc_oml5_pk_parse(&pk5_exp, pk_buf) == 0);
            check_true("oml5_sk_expand", ohqc_oml5_sk_expand(&sk5_exp, dk_out) == 0);
            decode_hex(exp32, v->pk_digest_hex, 32U);
            check_true("oml5 pk_digest",
                       memcmp(pk5_exp.pk_digest, exp32, 32U) == 0 &&
                       memcmp(sk5_exp.pk.pk_digest, exp32, 32U) == 0 &&
                       memcmp(sk5_exp.pk.pk_bytes, pk_buf, pk_len) == 0);
            check_true("oml5_encaps_pk_derand",
                       ohqc_oml5_encaps_pk_derand(ct_exp2, ss2, &pk5_exp, coins) == 0 &&
                       memcmp(ct_exp2, ct_buf, ct_len) == 0 &&
                       memcmp(ss2, ss_enc, 32U) == 0);
            check_true("oml5_decaps",
                       ohqc_oml5_decaps(ss2, ct_buf, &sk5_exp) == 0 &&
                       memcmp(ss2, ss_enc, 32U) == 0);

            memcpy(ct_mod, ct_buf, ct_len);
            ct_mod[0] ^= 0x01U;
            decode_hex(exp32, v->rej_ct1_hex, 32U);
            check_true("oml5 tamper ct1",
                       ohqc_oml5_decaps(ss_dec, ct_mod, &sk5_exp) == 0 &&
                       memcmp(ss_dec, exp32, 32U) == 0);

            memcpy(ct_mod, ct_buf, ct_len);
            ct_mod[ct1_len] ^= 0x01U;
            decode_hex(exp32, v->rej_ct2_hex, 32U);
            check_true("oml5 tamper ct2",
                       ohqc_oml5_decaps(ss_dec, ct_mod, &sk5_exp) == 0 &&
                       memcmp(ss_dec, exp32, 32U) == 0);

            memcpy(bad_pk, pk_buf, pk_len);
            bad_pk[pk1_len - 1U] ^= 0x80U;
            check_true("oml5 bad pk1 rejected",
                       ohqc_oml5_pk_parse(&pk5_exp, bad_pk) == -1 &&
                       ohqc_oml5_encaps_derand(ct_mod, ss_dec, bad_pk, coins) == -1 &&
                       PQCLEAN_OHQCOML5_CLEAN_crypto_kem_enc(ct_mod, ss_dec, bad_pk) == -1);

            memcpy(bad_pk, pk_buf, pk_len);
            bad_pk[pk1_len] = 0x01U;
            bad_pk[pk1_len + 1U] = (uint8_t)((bad_pk[pk1_len + 1U] & 0xF0U) | 0x0DU);
            check_true("oml5 bad pk2 >= 3329 rejected",
                       ohqc_oml5_pk_parse(&pk5_exp, bad_pk) == -1 &&
                       ohqc_oml5_encaps_derand(ct_mod, ss_dec, bad_pk, coins) == -1 &&
                       PQCLEAN_OHQCOML5_CLEAN_crypto_kem_enc(ct_mod, ss_dec, bad_pk) == -1);

            ohqc_oml5_sk_zeroize(&sk5_exp);
        }
    }

    /* PQClean & SUPERCOP randomized round-trips across all 3 levels */
    {
        static const int16_t a9[9][256] = {{7}};
        static const int16_t b9[9][256] = {{11}};
        static int16_t r_acc[256], r_ref[256];
        static int16_t ntt4[4][256], ntt4_ref[4][256];
        static const uint8_t dup_coords[4][2] = {{0U, 1U}, {1U, 0U}, {0U, 1U}, {1U, 0U}};
        ohqc_oml_sponge_ctx_t sp_ctx;

        ohqc_oml_sponge_init(&sp_ctx, OHQC_OML_SHAKE256_RATE, 0x1FU);
        ohqc_oml_sponge_absorb(&sp_ctx, NULL, 0U);
        ohqc_oml_sponge_squeeze(&sp_ctx, ss_enc, 8U);
        ohqc_oml_sponge_finalize(&sp_ctx);
        ohqc_oml_sponge_zeroize(&sp_ctx);

        ohqc_oml_polyvec_basemul_acc_purec(r_ref, a9, b9, 9U);
        ohqc_oml_polyvec_basemul_acc_dispatch(r_acc, a9, b9, 9U);
        check_true("basemul_acc k=9 fallback parity", memcmp(r_acc, r_ref, sizeof(r_acc)) == 0);

        ohqc_oml_sample_ntt_x4_purec(ntt4_ref, seed, dup_coords);
        ohqc_oml_sample_ntt_x4_dispatch(ntt4, seed, dup_coords);
        check_true("sample_ntt_x4 pair-dup parity", memcmp(ntt4, ntt4_ref, sizeof(ntt4)) == 0);

        check_true("oml1_encaps_pk roundtrip",
                   ohqc_oml1_sk_expand(&sk1_exp, dk_out) == 0 &&
                   ohqc_oml1_pk_parse(&pk1_exp, sk1_exp.pk.pk_bytes) == 0 &&
                   ohqc_oml1_encaps_pk(ct_buf, ss_enc, &pk1_exp) == 0 &&
                   ohqc_oml1_decaps(ss_dec, ct_buf, &sk1_exp) == 0 &&
                   memcmp(ss_enc, ss_dec, 32U) == 0);
        ohqc_oml1_sk_zeroize(&sk1_exp);

        check_true("oml3_encaps_pk roundtrip",
                   ohqc_oml3_sk_expand(&sk3_exp, dk_out) == 0 &&
                   ohqc_oml3_pk_parse(&pk3_exp, sk3_exp.pk.pk_bytes) == 0 &&
                   ohqc_oml3_encaps_pk(ct_buf, ss_enc, &pk3_exp) == 0 &&
                   ohqc_oml3_decaps(ss_dec, ct_buf, &sk3_exp) == 0 &&
                   memcmp(ss_enc, ss_dec, 32U) == 0);
        ohqc_oml3_sk_zeroize(&sk3_exp);

        check_true("oml5_encaps_pk roundtrip",
                   ohqc_oml5_sk_expand(&sk5_exp, dk_out) == 0 &&
                   ohqc_oml5_pk_parse(&pk5_exp, sk5_exp.pk.pk_bytes) == 0 &&
                   ohqc_oml5_encaps_pk(ct_buf, ss_enc, &pk5_exp) == 0 &&
                   ohqc_oml5_decaps(ss_dec, ct_buf, &sk5_exp) == 0 &&
                   memcmp(ss_enc, ss_dec, 32U) == 0);
        ohqc_oml5_sk_zeroize(&sk5_exp);
    }
    check_true("PQClean OHQC-OML-1 roundtrip",
               PQCLEAN_OHQCOML1_CLEAN_crypto_kem_keypair(pk_buf, dk_out) == 0 &&
               PQCLEAN_OHQCOML1_CLEAN_crypto_kem_enc(ct_buf, ss_enc, pk_buf) == 0 &&
               PQCLEAN_OHQCOML1_CLEAN_crypto_kem_dec(ss_dec, ct_buf, dk_out) == 0 &&
               memcmp(ss_enc, ss_dec, 32U) == 0);
    check_true("PQClean OHQC-OML-3 roundtrip",
               PQCLEAN_OHQCOML3_CLEAN_crypto_kem_keypair(pk_buf, dk_out) == 0 &&
               PQCLEAN_OHQCOML3_CLEAN_crypto_kem_enc(ct_buf, ss_enc, pk_buf) == 0 &&
               PQCLEAN_OHQCOML3_CLEAN_crypto_kem_dec(ss_dec, ct_buf, dk_out) == 0 &&
               memcmp(ss_enc, ss_dec, 32U) == 0);
    check_true("PQClean OHQC-OML-5 roundtrip",
               PQCLEAN_OHQCOML5_CLEAN_crypto_kem_keypair(pk_buf, dk_out) == 0 &&
               PQCLEAN_OHQCOML5_CLEAN_crypto_kem_enc(ct_buf, ss_enc, pk_buf) == 0 &&
               PQCLEAN_OHQCOML5_CLEAN_crypto_kem_dec(ss_dec, ct_buf, dk_out) == 0 &&
               memcmp(ss_enc, ss_dec, 32U) == 0);

    check_true("SUPERCOP OHQC-OML-1 roundtrip",
               supercop_ohqcoml1_keypair(pk_buf, dk_out) == 0 &&
               supercop_ohqcoml1_enc(ct_buf, ss_enc, pk_buf) == 0 &&
               supercop_ohqcoml1_dec(ss_dec, ct_buf, dk_out) == 0 &&
               memcmp(ss_enc, ss_dec, 32U) == 0);
    check_true("SUPERCOP OHQC-OML-3 roundtrip",
               supercop_ohqcoml3_keypair(pk_buf, dk_out) == 0 &&
               supercop_ohqcoml3_enc(ct_buf, ss_enc, pk_buf) == 0 &&
               supercop_ohqcoml3_dec(ss_dec, ct_buf, dk_out) == 0 &&
               memcmp(ss_enc, ss_dec, 32U) == 0);
    check_true("SUPERCOP OHQC-OML-5 roundtrip",
               supercop_ohqcoml5_keypair(pk_buf, dk_out) == 0 &&
               supercop_ohqcoml5_enc(ct_buf, ss_enc, pk_buf) == 0 &&
               supercop_ohqcoml5_dec(ss_dec, ct_buf, dk_out) == 0 &&
               memcmp(ss_enc, ss_dec, 32U) == 0);
}

/* =========================================================================
 * 3. Pairwise Cross-Tier Parity Matrix & ELF Shared-Object Export Check
 * ========================================================================= */

static void test_pairwise_tier_matrix(void) {
    const char *tiers[8];
    size_t n_tiers = ohqc_oml_available_tiers(tiers, 8U);
    static uint8_t pk_a[OHQC_OML5_PUBLIC_KEY_SIZE], pk_b[OHQC_OML5_PUBLIC_KEY_SIZE];
    static uint8_t ct_a[OHQC_OML5_CIPHERTEXT_SIZE], ct_b[OHQC_OML5_CIPHERTEXT_SIZE];
    uint8_t dk_a[96], dk_b[96], ss_a[32], ss_b[32];
    uint8_t seed[96], coins[80];
    size_t i, j;

    for (i = 0U; i < sizeof(seed); i++) {
        seed[i] = (uint8_t)(0x31U + i * 5U);
    }
    for (i = 0U; i < sizeof(coins); i++) {
        coins[i] = (uint8_t)(0x77U + i * 9U);
    }

    for (i = 0U; i < n_tiers; i++) {
        for (j = 0U; j < n_tiers; j++) {
            check_true("set tier A", ohqc_oml_set_tier(tiers[i]) == 0);
            check_true("tier A lockstep sync",
                       (int)ohqc_oml_tier_code() == (int)ohqc_tier_code());
            check_true("tier A keygen5", ohqc_oml5_keygen_derand(pk_a, dk_a, seed) == 0);
            check_true("tier A encaps5", ohqc_oml5_encaps_derand(ct_a, ss_a, pk_a, coins) == 0);

            check_true("set tier B", ohqc_oml_set_tier(tiers[j]) == 0);
            check_true("tier B lockstep sync",
                       (int)ohqc_oml_tier_code() == (int)ohqc_tier_code());
            check_true("tier B keygen5", ohqc_oml5_keygen_derand(pk_b, dk_b, seed) == 0);
            check_true("tier B encaps5", ohqc_oml5_encaps_derand(ct_b, ss_b, pk_a, coins) == 0);

            check_true("cross-tier pk5 match", memcmp(pk_a, pk_b, OHQC_OML5_PUBLIC_KEY_SIZE) == 0);
            check_true("cross-tier ct5 match", memcmp(ct_a, ct_b, OHQC_OML5_CIPHERTEXT_SIZE) == 0);
            check_true("cross-tier ss5 match", memcmp(ss_a, ss_b, 32U) == 0);
            check_true("cross-tier decaps5 match",
                       ohqc_oml5_decaps_seed(ss_b, ct_a, dk_a) == 0 && memcmp(ss_a, ss_b, 32U) == 0);
        }
    }
}

static int is_permitted_elf_export(const char *sym) {
    if (sym[0] == '_') {
        if (strcmp(sym, "_init") == 0 || strcmp(sym, "_fini") == 0 ||
            strcmp(sym, "__bss_start") == 0 || strcmp(sym, "_edata") == 0 ||
            strcmp(sym, "_end") == 0) {
            return 1;
        }
        sym++;
    }
    if (strncmp(sym, "ohqc_oml", 8U) != 0) {
        return 0;
    }
    if (sym[8] == '_') {
        return 1;
    }
    if ((sym[8] == '1' || sym[8] == '3' || sym[8] == '5') && sym[9] == '_') {
        return 1;
    }
    return 0;
}

static uint16_t elf_rd16(const uint8_t *p, int is_le) {
    return is_le ? (uint16_t)((uint32_t)p[0] | ((uint32_t)p[1] << 8U))
                 : (uint16_t)(((uint32_t)p[0] << 8U) | (uint32_t)p[1]);
}

static uint32_t elf_rd32(const uint8_t *p, int is_le) {
    return is_le ? ((uint32_t)p[0] | ((uint32_t)p[1] << 8U) | ((uint32_t)p[2] << 16U) | ((uint32_t)p[3] << 24U))
                 : (((uint32_t)p[0] << 24U) | ((uint32_t)p[1] << 16U) | ((uint32_t)p[2] << 8U) | (uint32_t)p[3]);
}

static uint64_t elf_rd64(const uint8_t *p, int is_le) {
    if (is_le) {
        return (uint64_t)elf_rd32(p, 1) | ((uint64_t)elf_rd32(p + 4U, 1) << 32U);
    }
    return ((uint64_t)elf_rd32(p, 0) << 32U) | (uint64_t)elf_rd32(p + 4U, 0);
}

/* Direct pure-C99 ELF64 .dynsym/.dynstr inspector for ./libohqc_oml.so (when present). */
static void test_shared_library_exports_if_present(void) {
    FILE *fp = fopen("./libohqc_oml.so", "rb"); /* Flawfinder: ignore */
    uint8_t ehdr[64];
    int is_le;
    uint64_t shoff;
    uint16_t shentsize, shnum;
    uint16_t i;

    if (fp == NULL) {
        return;
    }
    if (fread(ehdr, 1U, 64U, fp) != 64U ||
        ehdr[0] != 0x7FU || ehdr[1] != 'E' || ehdr[2] != 'L' || ehdr[3] != 'F' ||
        ehdr[4] != 2U /* ELFCLASS64 */) {
        (void)fclose(fp);
        return;
    }
    is_le = (ehdr[5] == 1U) ? 1 : 0;
    shoff = elf_rd64(ehdr + 40U, is_le);
    shentsize = elf_rd16(ehdr + 58U, is_le);
    shnum = elf_rd16(ehdr + 60U, is_le);
    if (shoff == 0ULL || shentsize < 64U || shnum == 0U || shnum > 256U) {
        (void)fclose(fp);
        return;
    }

    for (i = 0U; i < shnum; i++) {
        uint8_t sh[64];
        uint32_t sh_type, sh_link;
        uint64_t sym_off, sym_sz, sym_entsz;
        if (fseek(fp, (long)(shoff + (uint64_t)i * (uint64_t)shentsize), SEEK_SET) != 0 ||
            fread(sh, 1U, 64U, fp) != 64U) {
            break;
        }
        sh_type = elf_rd32(sh + 4U, is_le);
        if (sh_type != 11U /* SHT_DYNSYM */) {
            continue;
        }
        sh_link = elf_rd32(sh + 40U, is_le);
        sym_off = elf_rd64(sh + 24U, is_le);
        sym_sz = elf_rd64(sh + 32U, is_le);
        sym_entsz = elf_rd64(sh + 56U, is_le);
        if (sh_link < shnum && sym_entsz >= 24U && sym_sz <= 65536ULL) {
            uint8_t str_sh[64];
            static char strtab[65536];
            uint64_t str_off, str_sz, n_syms, s;
            size_t exported_count = 0U;
            if (fseek(fp, (long)(shoff + (uint64_t)sh_link * (uint64_t)shentsize), SEEK_SET) != 0 ||
                fread(str_sh, 1U, 64U, fp) != 64U) {
                break;
            }
            str_off = elf_rd64(str_sh + 24U, is_le);
            str_sz = elf_rd64(str_sh + 32U, is_le);
            if (str_sz == 0ULL || str_sz >= sizeof(strtab)) {
                break;
            }
            if (fseek(fp, (long)str_off, SEEK_SET) != 0 ||
                fread(strtab, 1U, (size_t)str_sz, fp) != (size_t)str_sz) {
                break;
            }
            strtab[str_sz] = '\0';
            n_syms = sym_sz / sym_entsz;
            for (s = 1ULL; s < n_syms; s++) {
                uint8_t sym[24];
                uint32_t st_name;
                uint8_t st_info, st_bind;
                uint16_t st_shndx;
                if (fseek(fp, (long)(sym_off + s * sym_entsz), SEEK_SET) != 0 ||
                    fread(sym, 1U, 24U, fp) != 24U) {
                    break;
                }
                st_name = elf_rd32(sym, is_le);
                st_info = sym[4];
                st_bind = (uint8_t)((uint32_t)st_info >> 4U);
                st_shndx = elf_rd16(sym + 6U, is_le);
                if (st_shndx == 0U /* SHN_UNDEF */ || (st_bind != 1U && st_bind != 2U) ||
                    st_name == 0U || (uint64_t)st_name >= str_sz ||
                    (size_t)st_name >= sizeof(strtab)) {
                    continue;
                }
                {
                    size_t safe_idx = (size_t)st_name & 0xFFFFU;
                    if (safe_idx >= (size_t)str_sz) {
                        continue;
                    }
                    if (!is_permitted_elf_export(&strtab[safe_idx])) {
                        (void)fprintf(stderr, "FAIL: unexpected exported symbol in libohqc_oml.so: %s\n",
                                      &strtab[safe_idx]);
                        g_failures++;
                    } else if (strncmp(&strtab[safe_idx], "ohqc_oml", 8U) == 0) {
                        exported_count++;
                    }
                }
            }
            check_true("libohqc_oml.so exports >= 45 ohqc_oml* symbols", exported_count >= 45U);
        }
        break;
    }

    (void)fclose(fp);
}

/* =========================================================================
 * 4. Multi-Threaded pthread Concurrency Test
 * ========================================================================= */

#if OHQC_OML_HAS_PTHREAD_TEST
typedef struct {
    const ohqc_oml1_pk_t *shared_pk;
    const ohqc_oml1_sk_t *shared_sk;
    uint32_t tid;
    int failed;
} thread_ctx_t;

static void *worker_thread_fn(void *arg) {
    thread_ctx_t *ctx = (thread_ctx_t *)arg;
    uint8_t coins[OHQC_OML1_COINS_SIZE];
    uint8_t ct[OHQC_OML1_CIPHERTEXT_SIZE];
    uint8_t ss1[32], ss2[32];
    size_t iter, k;

    for (iter = 0U; iter < 6U; iter++) {
        for (k = 0U; k < sizeof(coins); k++) {
            coins[k] = (uint8_t)(((size_t)ctx->tid * 37U) ^ (iter * 13U) ^ (k * 7U));
        }
        if (ohqc_oml1_encaps_pk_derand(ct, ss1, ctx->shared_pk, coins) != 0) {
            ctx->failed = 1;
            return NULL;
        }
        if (ohqc_oml1_decaps(ss2, ct, ctx->shared_sk) != 0 || memcmp(ss1, ss2, 32U) != 0) {
            ctx->failed = 1;
            return NULL;
        }
        ct[0] ^= 0x01U;
        if (ohqc_oml1_decaps(ss2, ct, ctx->shared_sk) != 0 || memcmp(ss1, ss2, 32U) == 0) {
            ctx->failed = 1;
            return NULL;
        }
        ct[0] ^= 0x01U;
        ct[OHQC_OML1_OHQC_CT_SIZE] ^= 0x01U;
        if (ohqc_oml1_decaps(ss2, ct, ctx->shared_sk) != 0 || memcmp(ss1, ss2, 32U) == 0) {
            ctx->failed = 1;
            return NULL;
        }
    }
    return NULL;
}

static void test_multithreaded_concurrency(void) {
    static ohqc_oml1_pk_t shared_pk;
    static ohqc_oml1_sk_t shared_sk;
    uint8_t seed[96];
    pthread_t th[4];
    thread_ctx_t ctx[4];
    pthread_attr_t attr;
    size_t i;

    for (i = 0U; i < sizeof(seed); i++) {
        seed[i] = (uint8_t)(0x42U + i);
    }
    check_true("mt sk_expand", ohqc_oml1_sk_expand(&shared_sk, seed) == 0);
    check_true("mt pk_parse", ohqc_oml1_pk_parse(&shared_pk, shared_sk.pk.pk_bytes) == 0);

    (void)pthread_attr_init(&attr);
    (void)pthread_attr_setstacksize(&attr, (size_t)1024U * 1024U);

    for (i = 0U; i < 4U; i++) {
        ctx[i].shared_pk = &shared_pk;
        ctx[i].shared_sk = &shared_sk;
        ctx[i].tid = (uint32_t)i;
        ctx[i].failed = 0;
        check_true("pthread_create", pthread_create(&th[i], &attr, worker_thread_fn, &ctx[i]) == 0);
    }
    for (i = 0U; i < 4U; i++) {
        (void)pthread_join(th[i], NULL);
        check_true("mt worker ok", ctx[i].failed == 0);
    }
    (void)pthread_attr_destroy(&attr);
    ohqc_oml1_sk_zeroize(&shared_sk);
}
#endif

/* =========================================================================
 * 5. Cross-KAT Dumper (--dump-kat [tier])
 * ========================================================================= */

static void print_hex_kv(const char *label, const uint8_t *buf, size_t len) {
    static const char hex_chars[16] = {
        '0', '1', '2', '3', '4', '5', '6', '7',
        '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'
    };
    size_t i;
    printf("%s=", label);
    for (i = 0U; i < len; i++) {
        uint32_t b = (uint32_t)buf[i];
        (void)putchar(hex_chars[(b >> 4U) & 0x0FU]);
        (void)putchar(hex_chars[b & 0x0FU]);
    }
    (void)putchar('\n');
}

static int dump_kat_for_tier(const char *tier_arg, int full_mode) {
    static uint8_t pk[OHQC_OML5_PUBLIC_KEY_SIZE];
    static uint8_t ct[OHQC_OML5_CIPHERTEXT_SIZE];
    uint8_t seed96[96], dk96[96], coins[80], seed64[64], m32[32], ss[32], rej[32], rej2[32], sha[32];
    size_t ml_count = full_mode ? 5U : 2U;
    size_t oml_count = full_mode ? 20U : 2U;
    static const int levels[3] = {1, 3, 5};
    size_t idx, s_idx;

    if (tier_arg != NULL && tier_arg[0] != '\0') {
        if (ohqc_oml_set_tier(tier_arg) != 0) {
            return 2;
        }
    }

    for (idx = 0U; idx < ml_count; idx++) {
        char label[96], key[64];
        (void)snprintf(label, sizeof(label), "OHQC-OML-KAT-MLKEM-SEED-ML-KEM-768-%zu", idx);
        ohqc_oml_shake256(seed64, 64U, (const uint8_t *)label, strlen(label));
        (void)snprintf(label, sizeof(label), "OHQC-OML-KAT-MLKEM-MSG-ML-KEM-768-%zu", idx);
        ohqc_oml_shake256(m32, 32U, (const uint8_t *)label, strlen(label));

        (void)ohqc_oml_mlkem768_keygen_derand(pk, seed64);
        (void)ohqc_oml_mlkem768_encaps_derand(ct, ss, pk, m32);
        ct[0] ^= 0x01U;
        (void)ohqc_oml_mlkem768_decaps_seed(rej, ct, seed64);
        ct[0] ^= 0x01U;

        test_sha256(sha, pk, OHQC_OML_MLKEM768_PUBLIC_KEY_SIZE);
        (void)snprintf(key, sizeof(key), "MLKEM768_%zu_EK_SHA256", idx);
        print_hex_kv(key, sha, 32U);

        test_sha256(sha, ct, OHQC_OML_MLKEM768_CIPHERTEXT_SIZE);
        (void)snprintf(key, sizeof(key), "MLKEM768_%zu_CT_SHA256", idx);
        print_hex_kv(key, sha, 32U);

        (void)snprintf(key, sizeof(key), "MLKEM768_%zu_SS", idx);
        print_hex_kv(key, ss, 32U);

        (void)snprintf(key, sizeof(key), "MLKEM768_%zu_REJ_SS", idx);
        print_hex_kv(key, rej, 32U);
    }

    for (idx = 0U; idx < ml_count; idx++) {
        char label[96], key[64];
        (void)snprintf(label, sizeof(label), "OHQC-OML-KAT-MLKEM-SEED-ML-KEM-1024-%zu", idx);
        ohqc_oml_shake256(seed64, 64U, (const uint8_t *)label, strlen(label));
        (void)snprintf(label, sizeof(label), "OHQC-OML-KAT-MLKEM-MSG-ML-KEM-1024-%zu", idx);
        ohqc_oml_shake256(m32, 32U, (const uint8_t *)label, strlen(label));

        (void)ohqc_oml_mlkem1024_keygen_derand(pk, seed64);
        (void)ohqc_oml_mlkem1024_encaps_derand(ct, ss, pk, m32);
        ct[0] ^= 0x01U;
        (void)ohqc_oml_mlkem1024_decaps_seed(rej, ct, seed64);
        ct[0] ^= 0x01U;

        test_sha256(sha, pk, OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE);
        (void)snprintf(key, sizeof(key), "MLKEM1024_%zu_EK_SHA256", idx);
        print_hex_kv(key, sha, 32U);

        test_sha256(sha, ct, OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE);
        (void)snprintf(key, sizeof(key), "MLKEM1024_%zu_CT_SHA256", idx);
        print_hex_kv(key, sha, 32U);

        (void)snprintf(key, sizeof(key), "MLKEM1024_%zu_SS", idx);
        print_hex_kv(key, ss, 32U);

        (void)snprintf(key, sizeof(key), "MLKEM1024_%zu_REJ_SS", idx);
        print_hex_kv(key, rej, 32U);
    }

    for (s_idx = 0U; s_idx < 3U; s_idx++) {
        int lvl = levels[s_idx];
        size_t pk_len = (lvl == 1) ? OHQC_OML1_PUBLIC_KEY_SIZE :
                        ((lvl == 3) ? OHQC_OML3_PUBLIC_KEY_SIZE : OHQC_OML5_PUBLIC_KEY_SIZE);
        size_t ct_len = (lvl == 1) ? OHQC_OML1_CIPHERTEXT_SIZE :
                        ((lvl == 3) ? OHQC_OML3_CIPHERTEXT_SIZE : OHQC_OML5_CIPHERTEXT_SIZE);
        size_t ct1_len = (lvl == 1) ? OHQC_OML1_OHQC_CT_SIZE :
                         ((lvl == 3) ? OHQC_OML3_OHQC_CT_SIZE : OHQC_OML5_OHQC_CT_SIZE);
        size_t c_len  = (lvl == 1) ? OHQC_OML1_COINS_SIZE :
                        ((lvl == 3) ? OHQC_OML3_COINS_SIZE : OHQC_OML5_COINS_SIZE);

        for (idx = 0U; idx < oml_count; idx++) {
            char label[96], key[64];
            (void)snprintf(label, sizeof(label), "OHQC-OML-KAT-SEED-OHQC-OML-%d-%zu", lvl, idx);
            ohqc_oml_shake256(seed96, 96U, (const uint8_t *)label, strlen(label));
            (void)snprintf(label, sizeof(label), "OHQC-OML-KAT-COINS-OHQC-OML-%d-%zu", lvl, idx);
            ohqc_oml_shake256(coins, c_len, (const uint8_t *)label, strlen(label));

            if (lvl == 1) {
                (void)ohqc_oml1_keygen_derand(pk, dk96, seed96);
                (void)ohqc_oml1_encaps_derand(ct, ss, pk, coins);
                ct[0] ^= 0x01U;
                (void)ohqc_oml1_decaps_seed(rej, ct, dk96);
                ct[0] ^= 0x01U;
                ct[ct1_len] ^= 0x01U;
                (void)ohqc_oml1_decaps_seed(rej2, ct, dk96);
                ct[ct1_len] ^= 0x01U;
            } else if (lvl == 3) {
                (void)ohqc_oml3_keygen_derand(pk, dk96, seed96);
                (void)ohqc_oml3_encaps_derand(ct, ss, pk, coins);
                ct[0] ^= 0x01U;
                (void)ohqc_oml3_decaps_seed(rej, ct, dk96);
                ct[0] ^= 0x01U;
                ct[ct1_len] ^= 0x01U;
                (void)ohqc_oml3_decaps_seed(rej2, ct, dk96);
                ct[ct1_len] ^= 0x01U;
            } else {
                (void)ohqc_oml5_keygen_derand(pk, dk96, seed96);
                (void)ohqc_oml5_encaps_derand(ct, ss, pk, coins);
                ct[0] ^= 0x01U;
                (void)ohqc_oml5_decaps_seed(rej, ct, dk96);
                ct[0] ^= 0x01U;
                ct[ct1_len] ^= 0x01U;
                (void)ohqc_oml5_decaps_seed(rej2, ct, dk96);
                ct[ct1_len] ^= 0x01U;
            }

            test_sha256(sha, pk, pk_len);
            (void)snprintf(key, sizeof(key), "OHQCOML%d_%zu_PK_SHA256", lvl, idx);
            print_hex_kv(key, sha, 32U);

            test_sha256(sha, ct, ct_len);
            (void)snprintf(key, sizeof(key), "OHQCOML%d_%zu_CT_SHA256", lvl, idx);
            print_hex_kv(key, sha, 32U);

            (void)snprintf(key, sizeof(key), "OHQCOML%d_%zu_SS", lvl, idx);
            print_hex_kv(key, ss, 32U);

            (void)snprintf(key, sizeof(key), "OHQCOML%d_%zu_REJ_CT1", lvl, idx);
            print_hex_kv(key, rej, 32U);

            (void)snprintf(key, sizeof(key), "OHQCOML%d_%zu_REJ_CT2", lvl, idx);
            print_hex_kv(key, rej2, 32U);
        }
    }

    printf("_meta_tier=%s\n", ohqc_oml_tier());
    printf("_meta_tier_code=%d\n", (int)ohqc_oml_tier_code());
    return 0;
}

/* =========================================================================
 * 6. Benchmark Suite (--bench [--tier=<name>])
 * ========================================================================= */

static double bench_now_ns(void) {
#if defined(_WIN32)
    LARGE_INTEGER freq, cnt;
    (void)QueryPerformanceFrequency(&freq);
    (void)QueryPerformanceCounter(&cnt);
    return ((double)cnt.QuadPart * 1e9) / (double)freq.QuadPart;
#else
    struct timespec ts;
    (void)clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec * 1e9 + (double)ts.tv_nsec;
#endif
}

#if defined(__x86_64__) || defined(_M_X64)
#define OHQC_OML_HAS_RDTSC 1
static uint64_t bench_cycles(void) {
#if defined(_MSC_VER)
    _mm_lfence();
    return __rdtsc();
#else
    uint32_t lo, hi;
    __asm__ __volatile__("lfence\n\trdtsc" : "=a"(lo), "=d"(hi) : : "memory");
    return ((uint64_t)hi << 32U) | (uint64_t)lo;
#endif
}
#else
#define OHQC_OML_HAS_RDTSC 0
static uint64_t bench_cycles(void) {
    return 0ULL;
}
#endif

#define OHQC_OML_BENCH_OP(label, min_iters, call_expr) \
    do { \
        size_t iters_ = (min_iters); \
        double ns_elapsed_ = 0.0; \
        uint64_t cyc_elapsed_ = 0ULL; \
        for (;;) { \
            size_t i_; \
            double t0_ = bench_now_ns(); \
            uint64_t c0_ = bench_cycles(); \
            for (i_ = 0U; i_ < iters_; i_++) { \
                call_expr; \
            } \
            cyc_elapsed_ = bench_cycles() - c0_; \
            ns_elapsed_ = bench_now_ns() - t0_; \
            if (ns_elapsed_ >= 1.5e8 || iters_ >= (1U << 24U)) { \
                break; \
            } \
            if (ns_elapsed_ < 1.5e7) { \
                iters_ *= 8U; \
            } else { \
                iters_ *= 2U; \
            } \
        } \
        if (ns_elapsed_ > 0.0) { \
            double ns_op_ = ns_elapsed_ / (double)iters_; \
            double ops_s_ = 1e9 / ns_op_; \
            if (OHQC_OML_HAS_RDTSC) { \
                double cyc_op_ = (double)cyc_elapsed_ / (double)iters_; \
                printf("  %-26s : %10.2f ns/op | %10.1f cycles/op | %9.1f ops/s\n", \
                       (label), ns_op_, cyc_op_, ops_s_); \
            } else { \
                double est_cyc_ = ns_op_ * 3.0; \
                printf("  %-26s : %10.2f ns/op | %10.1f cycles/op (3.0GHz) | %9.1f ops/s\n", \
                       (label), ns_op_, est_cyc_, ops_s_); \
            } \
        } \
    } while (0)

static void run_benchmarks(void) {
    static uint8_t pk1[OHQC_OML1_PUBLIC_KEY_SIZE], ct1[OHQC_OML1_CIPHERTEXT_SIZE];
    static uint8_t pk3[OHQC_OML3_PUBLIC_KEY_SIZE], ct3[OHQC_OML3_CIPHERTEXT_SIZE];
    static uint8_t pk5[OHQC_OML5_PUBLIC_KEY_SIZE], ct5[OHQC_OML5_CIPHERTEXT_SIZE];
    static ohqc_oml1_pk_t epk1;
    static ohqc_oml1_sk_t esk1;
    static ohqc_oml3_pk_t epk3;
    static ohqc_oml3_sk_t esk3;
    static ohqc_oml5_pk_t epk5;
    static ohqc_oml5_sk_t esk5;
    static int16_t poly_a[4][256], poly_b[4][256], poly_r[256];
    static uint8_t cloak_a[1568], cloak_b[1568], cloak_dst[1568];

    uint8_t seed[96] = {0x11U};
    uint8_t dk[96] = {0U};
    uint8_t coins[80] = {0x22U};
    uint8_t ss[32] = {0U};
    size_t i, j;

    for (j = 0U; j < 4U; j++) {
        for (i = 0U; i < 256U; i++) {
            poly_a[j][i] = (int16_t)((i * 37U + j * 113U) % 3329U);
            poly_b[j][i] = (int16_t)((i * 53U + j * 197U) % 3329U);
        }
    }
    memcpy(poly_r, poly_a[0], sizeof(poly_r));
    for (i = 0U; i < sizeof(cloak_a); i++) {
        cloak_a[i] = (uint8_t)(i & 0xFFU);
        cloak_b[i] = (uint8_t)((i * 7U) & 0xFFU);
    }

    (void)ohqc_oml1_keygen_derand(pk1, dk, seed);
    (void)ohqc_oml1_pk_parse(&epk1, pk1);
    (void)ohqc_oml1_sk_expand(&esk1, seed);
    (void)ohqc_oml1_encaps_pk_derand(ct1, ss, &epk1, coins);

    (void)ohqc_oml3_keygen_derand(pk3, dk, seed);
    (void)ohqc_oml3_pk_parse(&epk3, pk3);
    (void)ohqc_oml3_sk_expand(&esk3, seed);
    (void)ohqc_oml3_encaps_pk_derand(ct3, ss, &epk3, coins);

    (void)ohqc_oml5_keygen_derand(pk5, dk, seed);
    (void)ohqc_oml5_pk_parse(&epk5, pk5);
    (void)ohqc_oml5_sk_expand(&esk5, seed);
    (void)ohqc_oml5_encaps_pk_derand(ct5, ss, &epk5, coins);

    printf("Benchmarking OHQC-OML v%s [active tier: %s]\n", ohqc_oml_version(), ohqc_oml_tier());

    OHQC_OML_BENCH_OP("MLKEM_NTT", 16384U, ohqc_oml_ntt_dispatch(poly_r));
    OHQC_OML_BENCH_OP("MLKEM_InvNTT", 16384U, ohqc_oml_invntt_dispatch(poly_r));
    OHQC_OML_BENCH_OP("MLKEM_BaseMulAcc", 8192U,
                      ohqc_oml_polyvec_basemul_acc_dispatch(
                          poly_r, (const int16_t (*)[256])poly_a, (const int16_t (*)[256])poly_b, 4U));
    OHQC_OML_BENCH_OP("CloakXOR", 32768U,
                      ohqc_oml_xor_bytes_dispatch(cloak_dst, cloak_a, cloak_b, sizeof(cloak_dst)));

    OHQC_OML_BENCH_OP("OHQC-OML-1_KeyGen", 32U, (void)ohqc_oml1_keygen_derand(pk1, dk, seed));
    OHQC_OML_BENCH_OP("OHQC-OML-1_EncapsPK", 32U, (void)ohqc_oml1_encaps_pk_derand(ct1, ss, &epk1, coins));
    OHQC_OML_BENCH_OP("OHQC-OML-1_Encaps", 32U, (void)ohqc_oml1_encaps_derand(ct1, ss, pk1, coins));
    OHQC_OML_BENCH_OP("OHQC-OML-1_Decaps", 32U, (void)ohqc_oml1_decaps(ss, ct1, &esk1));
    OHQC_OML_BENCH_OP("OHQC-OML-1_DecapsSeed", 16U, (void)ohqc_oml1_decaps_seed(ss, ct1, seed));

    OHQC_OML_BENCH_OP("OHQC-OML-3_KeyGen", 16U, (void)ohqc_oml3_keygen_derand(pk3, dk, seed));
    OHQC_OML_BENCH_OP("OHQC-OML-3_EncapsPK", 16U, (void)ohqc_oml3_encaps_pk_derand(ct3, ss, &epk3, coins));
    OHQC_OML_BENCH_OP("OHQC-OML-3_Encaps", 16U, (void)ohqc_oml3_encaps_derand(ct3, ss, pk3, coins));
    OHQC_OML_BENCH_OP("OHQC-OML-3_Decaps", 16U, (void)ohqc_oml3_decaps(ss, ct3, &esk3));
    OHQC_OML_BENCH_OP("OHQC-OML-3_DecapsSeed", 8U, (void)ohqc_oml3_decaps_seed(ss, ct3, seed));

    OHQC_OML_BENCH_OP("OHQC-OML-5_KeyGen", 8U, (void)ohqc_oml5_keygen_derand(pk5, dk, seed));
    OHQC_OML_BENCH_OP("OHQC-OML-5_EncapsPK", 8U, (void)ohqc_oml5_encaps_pk_derand(ct5, ss, &epk5, coins));
    OHQC_OML_BENCH_OP("OHQC-OML-5_Encaps", 8U, (void)ohqc_oml5_encaps_derand(ct5, ss, pk5, coins));
    OHQC_OML_BENCH_OP("OHQC-OML-5_Decaps", 8U, (void)ohqc_oml5_decaps(ss, ct5, &esk5));
    OHQC_OML_BENCH_OP("OHQC-OML-5_DecapsSeed", 4U, (void)ohqc_oml5_decaps_seed(ss, ct5, seed));

    g_bench_sink = (uint8_t)((uint32_t)g_bench_sink ^ (uint32_t)(uint16_t)poly_r[0] ^
                             (uint32_t)cloak_dst[0] ^ (uint32_t)ss[0]);
    ohqc_oml1_sk_zeroize(&esk1);
    ohqc_oml3_sk_zeroize(&esk3);
    ohqc_oml5_sk_zeroize(&esk5);
}

/* =========================================================================
 * 7. Main Entry Point
 * ========================================================================= */

int main(int argc, char **argv) {
    static const ohqc_oml_tier_t all_tiers[5] = {
        OHQC_OML_TIER_PUREC,
        OHQC_OML_TIER_PCLMUL,
        OHQC_OML_TIER_AVX2,
        OHQC_OML_TIER_AVX512,
        OHQC_OML_TIER_ARM64
    };
    const char *avail[8];
    size_t num_avail, t;
    int i;

    (void)setvbuf(stdout, NULL, _IONBF, 0);

    if (argc >= 2 && strcmp(argv[1], "--dump-kat") == 0) {
        const char *tier_arg = NULL;
        int full_mode = 0;
        for (i = 2; i < argc; i++) {
            if (strcmp(argv[i], "--full") == 0) {
                full_mode = 1;
            } else if (strncmp(argv[i], "--", 2) != 0 && tier_arg == NULL) {
                tier_arg = argv[i];
            }
        }
        return dump_kat_for_tier(tier_arg, full_mode);
    }

    if (argc >= 2 && strcmp(argv[1], "--bench") == 0) {
        for (i = 2; i < argc; i++) {
            const char *tname = argv[i];
            if (strncmp(tname, "--tier=", 7) == 0) {
                tname += 7;
            }
            if (strncmp(tname, "--", 2) != 0) {
                if (ohqc_oml_set_tier(tname) != 0) {
                    (void)fprintf(stderr, "Unsupported tier: %s\n", tname);
                    return 2;
                }
            }
        }
        run_benchmarks();
        return 0;
    }

    if (argc >= 2 && strncmp(argv[1], "--tier=", 7) == 0) {
        if (ohqc_oml_set_tier(argv[1] + 7) != 0) {
            return 2;
        }
        run_benchmarks();
        return 0;
    }

    /* 1. Version & Tier Introspection Checks */
    check_true("ohqc_oml_version == 0.1.3", strcmp(ohqc_oml_version(), "0.1.3") == 0);
    check_true("OHQC_OML_VERSION == 0.1.3", strcmp(OHQC_OML_VERSION, "0.1.3") == 0);
    check_true("OHQC_OML_VERSION_MAJOR == 0", OHQC_OML_VERSION_MAJOR == 0);
    check_true("OHQC_OML_VERSION_MINOR == 1", OHQC_OML_VERSION_MINOR == 1);
    check_true("OHQC_OML_VERSION_PATCH == 3", OHQC_OML_VERSION_PATCH == 3);

    num_avail = ohqc_oml_available_tiers(avail, 8U);
    check_true("ohqc_oml_available_tiers >= 1",
               num_avail >= 1U && ohqc_oml_available_tiers(NULL, 0U) == num_avail);

    for (i = 0; i <= 5; i++) {
        ohqc_oml_tier_t tc = (ohqc_oml_tier_t)i;
        int rc = ohqc_oml_set_tier_code(tc);
        if (ohqc_oml_tier_supported(tc)) {
            check_true("ohqc_oml_set_tier_code supported", rc == 0);
        } else {
            check_true("ohqc_oml_set_tier_code unsupported", rc == -1);
        }
    }
    check_true("ohqc_oml_set_tier_code(-1)", ohqc_oml_set_tier_code((ohqc_oml_tier_t)-1) == -1);
    check_true("ohqc_oml_set_tier_code(99)", ohqc_oml_set_tier_code((ohqc_oml_tier_t)99) == -1);
    check_true("ohqc_oml_set_tier(purec)",
               ohqc_oml_set_tier("purec") == 0 && strcmp(ohqc_oml_tier(), "purec") == 0 &&
               ohqc_tier_code() == OHQC_TIER_PUREC);
    check_true("ohqc_oml_set_tier(purego)",
               ohqc_oml_set_tier("purego") == 0 && strcmp(ohqc_oml_tier(), "purec") == 0);
    check_true("ohqc_oml_set_tier(SCALAR)",
               ohqc_oml_set_tier("  SCALAR ") == 0 && strcmp(ohqc_oml_tier(), "purec") == 0);
    check_true("ohqc_oml_use_hardware_acceleration(purec) == false",
               !ohqc_oml_use_hardware_acceleration());
    check_true("ohqc_oml_set_tier(invalid)", ohqc_oml_set_tier("nonexistent") == -1);
    check_true("ohqc_oml_set_tier(too_long)",
               ohqc_oml_set_tier("0123456789012345678901234567890123456789") == -1);
    (void)ohqc_oml_set_tier("arm64");
    check_true("ohqc_oml_set_tier(NULL)", ohqc_oml_set_tier(NULL) == -1);
    check_true("ohqc_oml_set_tier(whitespace)", ohqc_oml_set_tier("  \t\n ") == -1);
    check_true("ohqc_oml_check_tier_supported(PUREC)",
               ohqc_oml_check_tier_supported(OHQC_OML_TIER_PUREC));

#if !defined(_WIN32)
    (void)setenv("OHQC_OML_FORCE_TIER", "purec", 1);
    check_true("env OHQC_OML_FORCE_TIER=purec",
               ohqc_oml_set_tier("auto") == 0 &&
               ohqc_oml_tier_code() == OHQC_OML_TIER_PUREC &&
               ohqc_tier_code() == OHQC_TIER_PUREC);
    (void)setenv("OHQC_OML_FORCE_TIER", "invalid_tier_xyz", 1);
    check_true("env OHQC_OML_FORCE_TIER=invalid fallback", ohqc_oml_set_tier("auto") == 0);
    if (!ohqc_oml_tier_supported(OHQC_OML_TIER_ARM64)) {
        (void)setenv("OHQC_OML_FORCE_TIER", "arm64", 1);
        check_true("env OHQC_OML_FORCE_TIER=arm64 unsupported fallback", ohqc_oml_set_tier("auto") == 0);
    }
    (void)unsetenv("OHQC_OML_FORCE_TIER");

    (void)setenv("OHQC_OML_TIER", "purec", 1);
    check_true("env OHQC_OML_TIER=purec",
               ohqc_oml_set_tier("auto") == 0 &&
               ohqc_oml_tier_code() == OHQC_OML_TIER_PUREC);
    (void)unsetenv("OHQC_OML_TIER");
#endif

    (void)ohqc_oml_set_tier("auto");
    printf("OHQC-OML v%s | Active hardware tier: %s (hw_accel=%d)\n",
           ohqc_oml_version(), ohqc_oml_tier(), ohqc_oml_use_hardware_acceleration() ? 1 : 0);

    test_shared_library_exports_if_present();

    /* 2. Full KAT + Kernel Parity + Wrapper Suite Across Every Available Tier */
    for (t = 0U; t < sizeof(all_tiers) / sizeof(all_tiers[0]); t++) {
        ohqc_oml_tier_t tier = all_tiers[t];
        if (!ohqc_oml_tier_supported(tier)) {
            continue;
        }
        check_true("set tier", ohqc_oml_set_tier_code(tier) == 0);
        printf("Testing tier: %-8s ... ", ohqc_oml_tier());
        (void)fflush(stdout);
        check_true("ohqc_oml_selftest", ohqc_oml_selftest() == 0);
        test_kernels_and_sponges();
        test_mlkem_kats();
        test_oml_kats_and_wrappers();
        printf("OK\n");
    }

    /* 3. Pairwise Cross-Tier Matrix & Multi-Threaded Concurrency */
    test_pairwise_tier_matrix();

#if OHQC_OML_HAS_PTHREAD_TEST
    (void)ohqc_oml_set_tier_code(OHQC_OML_TIER_AUTO);
    test_multithreaded_concurrency();
    printf("Multi-threaded pthread concurrency ... OK\n");
#endif

    (void)ohqc_oml_set_tier_code(OHQC_OML_TIER_AUTO);
    if (g_failures != 0) {
        (void)fprintf(stderr, "FAILED: %d check(s) failed.\n", g_failures);
        return 1;
    }
    printf("ALL TESTS PASSED.\n");
    return 0;
}
