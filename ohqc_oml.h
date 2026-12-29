/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#ifndef OHQC_OML_H
#define OHQC_OML_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#if defined(__clang__) && !defined(__cplusplus) && (!defined(__STDC_VERSION__) || __STDC_VERSION__ < 199901L)
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wc99-extensions"
#endif

#if !defined(OHQC_OML_API)
#if defined(_WIN32) || defined(__CYGWIN__)
#if defined(OHQC_OML_SHARED_EXPORTS)
#define OHQC_OML_API __declspec(dllexport)
#else
#define OHQC_OML_API
#endif
#elif (defined(__GNUC__) && __GNUC__ >= 4) || defined(__clang__)
#define OHQC_OML_API __attribute__((visibility("default")))
#else
#define OHQC_OML_API
#endif
#endif

/* =========================================================================
 * 1. Version & Size Constants
 * ========================================================================= */

#define OHQC_OML_VERSION                "0.2.1"
#define OHQC_OML_VERSION_STRING         "0.2.1"
#define OHQC_OML_VERSION_MAJOR          0
#define OHQC_OML_VERSION_MINOR          2
#define OHQC_OML_VERSION_PATCH          1

/* Common seed, digest, and shared-secret sizes (bytes) */
#define OHQC_OML_SECRET_KEY_SEED_SIZE   96
#define OHQC_OML_DK_SEED_SIZE           96
#define OHQC_OML_SHARED_SECRET_SIZE     32
#define OHQC_OML_SS_SIZE                32
#define OHQC_OML_PK_DIGEST_SIZE         32

/* OHQC-OML-1 (NIST Security Category 1: OHQC-1 [n=17669, weights 73/76,76,
 * 320-bit Floyd, Soft-Margin GMD-RS DFR <= 2^-138.52] + Cloaked ML-KEM-768; 0 B overhead) */
#define OHQC_OML1_PARAM_ID              1
#define OHQC_OML1_MLKEM_K               3
#define OHQC_OML1_OHQC_PK_SIZE          2241
#define OHQC_OML1_MLKEM_PK_SIZE         1184
#define OHQC_OML1_PUBLIC_KEY_SIZE       3425
#define OHQC_OML1_PK_SIZE               3425
#define OHQC_OML1_OHQC_CT_SIZE          4433
#define OHQC_OML1_MLKEM_CT_SIZE         1088
#define OHQC_OML1_CIPHERTEXT_SIZE       5521
#define OHQC_OML1_CT_SIZE               5521
#define OHQC_OML1_SECRET_KEY_SEED_SIZE  96
#define OHQC_OML1_DK_SEED_SIZE          96
#define OHQC_OML1_SHARED_SECRET_SIZE    32
#define OHQC_OML1_SS_SIZE               32
#define OHQC_OML1_OHQC_COINS_SIZE       32
#define OHQC_OML1_MLKEM_COINS_SIZE      32
#define OHQC_OML1_COINS_SIZE            64
#define OHQC_OML1_ENCAPS_COINS_SIZE     64

/* OHQC-OML-3 (NIST Security Category 3: OHQC-3 [n=35851, weights 109/116,116,
 * 320-bit Floyd, Soft-Margin GMD-RS DFR <= 2^-204.57] + Cloaked ML-KEM-1024; 0 B overhead) */
#define OHQC_OML3_PARAM_ID              3
#define OHQC_OML3_MLKEM_K               4
#define OHQC_OML3_OHQC_PK_SIZE          4514
#define OHQC_OML3_MLKEM_PK_SIZE         1568
#define OHQC_OML3_PUBLIC_KEY_SIZE       6082
#define OHQC_OML3_PK_SIZE               6082
#define OHQC_OML3_OHQC_CT_SIZE          8978
#define OHQC_OML3_MLKEM_CT_SIZE         1568
#define OHQC_OML3_CIPHERTEXT_SIZE       10546
#define OHQC_OML3_CT_SIZE               10546
#define OHQC_OML3_SECRET_KEY_SEED_SIZE  96
#define OHQC_OML3_DK_SEED_SIZE          96
#define OHQC_OML3_SHARED_SECRET_SIZE    32
#define OHQC_OML3_SS_SIZE               32
#define OHQC_OML3_OHQC_COINS_SIZE       40
#define OHQC_OML3_MLKEM_COINS_SIZE      32
#define OHQC_OML3_COINS_SIZE            72
#define OHQC_OML3_ENCAPS_COINS_SIZE     72

/* OHQC-OML-5 (NIST Security Category 5: OHQC-5 [n=57637, weights 141/152,152,
 * 320-bit Floyd, Soft-Margin GMD-RS DFR <= 2^-263.31] + Cloaked ML-KEM-1024; 0 B overhead) */
#define OHQC_OML5_PARAM_ID              5
#define OHQC_OML5_MLKEM_K               4
#define OHQC_OML5_OHQC_PK_SIZE          7237
#define OHQC_OML5_MLKEM_PK_SIZE         1568
#define OHQC_OML5_PUBLIC_KEY_SIZE       8805
#define OHQC_OML5_PK_SIZE               8805
#define OHQC_OML5_OHQC_CT_SIZE          14421
#define OHQC_OML5_MLKEM_CT_SIZE         1568
#define OHQC_OML5_CIPHERTEXT_SIZE       15989
#define OHQC_OML5_CT_SIZE               15989
#define OHQC_OML5_SECRET_KEY_SEED_SIZE  96
#define OHQC_OML5_DK_SEED_SIZE          96
#define OHQC_OML5_SHARED_SECRET_SIZE    32
#define OHQC_OML5_SS_SIZE               32
#define OHQC_OML5_OHQC_COINS_SIZE       48
#define OHQC_OML5_MLKEM_COINS_SIZE      32
#define OHQC_OML5_COINS_SIZE            80
#define OHQC_OML5_ENCAPS_COINS_SIZE     80

/* Standalone NIST FIPS 203 ML-KEM-768 and ML-KEM-1024 sizes */
#define OHQC_OML_MLKEM_N                256
#define OHQC_OML_MLKEM_Q                3329
#define OHQC_OML_MLKEM_SEED_SIZE        64
#define OHQC_OML_MLKEM_MSG_SIZE         32
#define OHQC_OML_MLKEM_SHARED_SECRET_SIZE 32
#define OHQC_OML_MLKEM768_PUBLIC_KEY_SIZE 1184
#define OHQC_OML_MLKEM768_CIPHERTEXT_SIZE 1088
#define OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE 1568
#define OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE 1568

/* =========================================================================
 * 2. CPU Dispatch, Tier Control, SelfTest, CSPRNG & Zeroize
 * ========================================================================= */

typedef enum {
    OHQC_OML_TIER_AUTO   = 0,
    OHQC_OML_TIER_PUREC  = 1,
    OHQC_OML_TIER_PCLMUL = 2,
    OHQC_OML_TIER_AVX2   = 3,
    OHQC_OML_TIER_AVX512 = 4,
    OHQC_OML_TIER_ARM64  = 5
} ohqc_oml_tier_t;

/* Returns the library semantic version string ("0.2.1"). */
OHQC_OML_API const char *ohqc_oml_version(void);

/* Returns the name of the active dispatch tier ("avx512", "avx2", "pclmul",
 * "arm64", or "purec"). */
OHQC_OML_API const char *ohqc_oml_tier(void);

/* Returns the active dispatch tier enum value. */
OHQC_OML_API ohqc_oml_tier_t ohqc_oml_tier_code(void);

/* Populates out[0..count-1] with the names of all tiers supported on the
 * current CPU (up to max_out entries) and returns the total number of
 * supported tiers. Safe to call with out == NULL to query the count. */
OHQC_OML_API size_t ohqc_oml_available_tiers(const char **out, size_t max_out);

/* Overrides the active dispatch tier by name ("auto", "purec", "purego",
 * "scalar", "gpr", "pclmul", "sse41", "avx2", "vex", "vpclmulavx2",
 * "avx512", "arm64", "neon", "pmull", "sve", "sve2") and synchronizes the
 * underlying OHQC backbone tier in lockstep.
 * Returns 0 on success, -1 if unsupported or invalid. */
OHQC_OML_API int ohqc_oml_set_tier(const char *name);

/* Overrides the active dispatch tier by enum code and synchronizes the
 * underlying OHQC backbone tier in lockstep.
 * Returns 0 on success, -1 if unsupported or invalid. */
OHQC_OML_API int ohqc_oml_set_tier_code(ohqc_oml_tier_t id);

/* Returns true if the specified tier is supported on the current CPU. */
OHQC_OML_API bool ohqc_oml_tier_supported(ohqc_oml_tier_t tier);

/* Returns true if hardware acceleration is available and currently active
 * (i.e. ohqc_oml_tier_code() != OHQC_OML_TIER_PUREC). */
OHQC_OML_API bool ohqc_oml_use_hardware_acceleration(void);

/* Runs deterministic Known-Answer Tests (KATs) across ML-KEM-768, ML-KEM-1024,
 * OHQC-1/3/5, and OHQC-OML-1 on the active dispatch tier and zeroizes all
 * temporary buffers before returning. Returns 0 on success, -1 on failure. */
OHQC_OML_API int ohqc_oml_selftest(void);

/* Scrubs len bytes at ptr with zeros in a manner resistant to dead-store
 * elimination (DSE). Safe to call with ptr == NULL or len == 0. */
OHQC_OML_API void ohqc_oml_zeroize(void *ptr, size_t len);

/* Fills buf[0..len-1] with cryptographically secure random bytes from the OS
 * CSPRNG (getrandom / /dev/urandom, BCryptGenRandom, arc4random_buf).
 * Returns 0 on success, -1 on failure. */
OHQC_OML_API int ohqc_oml_randombytes(uint8_t *buf, size_t len);

/* =========================================================================
 * 3. Pre-Expanded Public & Secret Key Structures (100% Standalone Layout)
 * ========================================================================= */

#define OHQC_OML1_OHQC_WORDS            277
#define OHQC_OML3_OHQC_WORDS            561
#define OHQC_OML5_OHQC_WORDS            901
#define OHQC_OML_OHQC_BLIND_SEED_SIZE   32

typedef struct {
    uint64_t h[OHQC_OML1_OHQC_WORDS];
    uint64_t s[OHQC_OML1_OHQC_WORDS];
    uint8_t pk_bytes[OHQC_OML1_OHQC_PK_SIZE];
    uint8_t pk_digest[OHQC_OML_PK_DIGEST_SIZE];
} ohqc_oml_ohqc1_pk_storage_t;

typedef struct {
    uint64_t h[OHQC_OML1_OHQC_WORDS];
    uint64_t s[OHQC_OML1_OHQC_WORDS];
    uint64_t x[OHQC_OML1_OHQC_WORDS];
    uint64_t y[OHQC_OML1_OHQC_WORDS];
    uint8_t pk_bytes[OHQC_OML1_OHQC_PK_SIZE];
    uint8_t pk_digest[OHQC_OML_PK_DIGEST_SIZE];
    uint8_t z[OHQC_OML_SHARED_SECRET_SIZE];
    uint8_t blind_seed[OHQC_OML_OHQC_BLIND_SEED_SIZE];
} ohqc_oml_ohqc1_sk_storage_t;

typedef struct {
    uint64_t h[OHQC_OML3_OHQC_WORDS];
    uint64_t s[OHQC_OML3_OHQC_WORDS];
    uint8_t pk_bytes[OHQC_OML3_OHQC_PK_SIZE];
    uint8_t pk_digest[OHQC_OML_PK_DIGEST_SIZE];
} ohqc_oml_ohqc3_pk_storage_t;

typedef struct {
    uint64_t h[OHQC_OML3_OHQC_WORDS];
    uint64_t s[OHQC_OML3_OHQC_WORDS];
    uint64_t x[OHQC_OML3_OHQC_WORDS];
    uint64_t y[OHQC_OML3_OHQC_WORDS];
    uint8_t pk_bytes[OHQC_OML3_OHQC_PK_SIZE];
    uint8_t pk_digest[OHQC_OML_PK_DIGEST_SIZE];
    uint8_t z[OHQC_OML_SHARED_SECRET_SIZE];
    uint8_t blind_seed[OHQC_OML_OHQC_BLIND_SEED_SIZE];
} ohqc_oml_ohqc3_sk_storage_t;

typedef struct {
    uint64_t h[OHQC_OML5_OHQC_WORDS];
    uint64_t s[OHQC_OML5_OHQC_WORDS];
    uint8_t pk_bytes[OHQC_OML5_OHQC_PK_SIZE];
    uint8_t pk_digest[OHQC_OML_PK_DIGEST_SIZE];
} ohqc_oml_ohqc5_pk_storage_t;

typedef struct {
    uint64_t h[OHQC_OML5_OHQC_WORDS];
    uint64_t s[OHQC_OML5_OHQC_WORDS];
    uint64_t x[OHQC_OML5_OHQC_WORDS];
    uint64_t y[OHQC_OML5_OHQC_WORDS];
    uint8_t pk_bytes[OHQC_OML5_OHQC_PK_SIZE];
    uint8_t pk_digest[OHQC_OML_PK_DIGEST_SIZE];
    uint8_t z[OHQC_OML_SHARED_SECRET_SIZE];
    uint8_t blind_seed[OHQC_OML_OHQC_BLIND_SEED_SIZE];
} ohqc_oml_ohqc5_sk_storage_t;

typedef struct {
    ohqc_oml_ohqc1_pk_storage_t pk1;
    int16_t t_hat[OHQC_OML1_MLKEM_K][OHQC_OML_MLKEM_N];
    int16_t a_hat_t[OHQC_OML1_MLKEM_K][OHQC_OML1_MLKEM_K][OHQC_OML_MLKEM_N];
    uint8_t ek_hash[32];
    uint8_t pk_digest[OHQC_OML_PK_DIGEST_SIZE];
    uint8_t pk_bytes[OHQC_OML1_PUBLIC_KEY_SIZE];
} ohqc_oml1_pk_t;

typedef struct {
    ohqc_oml_ohqc1_sk_storage_t sk1;
    ohqc_oml1_pk_t pk;
    int16_t s_hat[OHQC_OML1_MLKEM_K][OHQC_OML_MLKEM_N];
    uint8_t z[32];
} ohqc_oml1_sk_t;

typedef struct {
    ohqc_oml_ohqc3_pk_storage_t pk1;
    int16_t t_hat[OHQC_OML3_MLKEM_K][OHQC_OML_MLKEM_N];
    int16_t a_hat_t[OHQC_OML3_MLKEM_K][OHQC_OML3_MLKEM_K][OHQC_OML_MLKEM_N];
    uint8_t ek_hash[32];
    uint8_t pk_digest[OHQC_OML_PK_DIGEST_SIZE];
    uint8_t pk_bytes[OHQC_OML3_PUBLIC_KEY_SIZE];
} ohqc_oml3_pk_t;

typedef struct {
    ohqc_oml_ohqc3_sk_storage_t sk1;
    ohqc_oml3_pk_t pk;
    int16_t s_hat[OHQC_OML3_MLKEM_K][OHQC_OML_MLKEM_N];
    uint8_t z[32];
} ohqc_oml3_sk_t;

typedef struct {
    ohqc_oml_ohqc5_pk_storage_t pk1;
    int16_t t_hat[OHQC_OML5_MLKEM_K][OHQC_OML_MLKEM_N];
    int16_t a_hat_t[OHQC_OML5_MLKEM_K][OHQC_OML5_MLKEM_K][OHQC_OML_MLKEM_N];
    uint8_t ek_hash[32];
    uint8_t pk_digest[OHQC_OML_PK_DIGEST_SIZE];
    uint8_t pk_bytes[OHQC_OML5_PUBLIC_KEY_SIZE];
} ohqc_oml5_pk_t;

typedef struct {
    ohqc_oml_ohqc5_sk_storage_t sk1;
    ohqc_oml5_pk_t pk;
    int16_t s_hat[OHQC_OML5_MLKEM_K][OHQC_OML_MLKEM_N];
    uint8_t z[32];
} ohqc_oml5_sk_t;

/* =========================================================================
 * 4. OHQC-OML-1, OHQC-OML-3, and OHQC-OML-5 Key-Encapsulation Mechanism APIs
 *    All int-returning KEM functions return 0 on success and -1 on error.
 * ========================================================================= */

/* OHQC-OML-1 */
OHQC_OML_API int ohqc_oml1_keygen_derand(
    uint8_t pk[OHQC_OML1_PUBLIC_KEY_SIZE],
    uint8_t dk_seed[OHQC_OML1_SECRET_KEY_SEED_SIZE],
    const uint8_t seed[OHQC_OML1_SECRET_KEY_SEED_SIZE]);
OHQC_OML_API int ohqc_oml1_keygen(
    uint8_t pk[OHQC_OML1_PUBLIC_KEY_SIZE],
    uint8_t dk_seed[OHQC_OML1_SECRET_KEY_SEED_SIZE]);
OHQC_OML_API int ohqc_oml1_encaps_derand(
    uint8_t ct[OHQC_OML1_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML1_SHARED_SECRET_SIZE],
    const uint8_t pk[OHQC_OML1_PUBLIC_KEY_SIZE],
    const uint8_t coins[OHQC_OML1_COINS_SIZE]);
OHQC_OML_API int ohqc_oml1_encaps(
    uint8_t ct[OHQC_OML1_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML1_SHARED_SECRET_SIZE],
    const uint8_t pk[OHQC_OML1_PUBLIC_KEY_SIZE]);
OHQC_OML_API int ohqc_oml1_decaps_seed(
    uint8_t ss[OHQC_OML1_SHARED_SECRET_SIZE],
    const uint8_t ct[OHQC_OML1_CIPHERTEXT_SIZE],
    const uint8_t dk_seed[OHQC_OML1_SECRET_KEY_SEED_SIZE]);

OHQC_OML_API int ohqc_oml1_pk_parse(
    ohqc_oml1_pk_t *out_pk,
    const uint8_t pk_bytes[OHQC_OML1_PUBLIC_KEY_SIZE]);
OHQC_OML_API int ohqc_oml1_sk_expand(
    ohqc_oml1_sk_t *out_sk,
    const uint8_t dk_seed[OHQC_OML1_SECRET_KEY_SEED_SIZE]);
OHQC_OML_API int ohqc_oml1_encaps_pk(
    uint8_t ct[OHQC_OML1_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML1_SHARED_SECRET_SIZE],
    const ohqc_oml1_pk_t *pk);
OHQC_OML_API int ohqc_oml1_encaps_pk_derand(
    uint8_t ct[OHQC_OML1_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML1_SHARED_SECRET_SIZE],
    const ohqc_oml1_pk_t *pk,
    const uint8_t coins[OHQC_OML1_COINS_SIZE]);
OHQC_OML_API int ohqc_oml1_decaps(
    uint8_t ss[OHQC_OML1_SHARED_SECRET_SIZE],
    const uint8_t ct[OHQC_OML1_CIPHERTEXT_SIZE],
    const ohqc_oml1_sk_t *sk);
OHQC_OML_API void ohqc_oml1_sk_zeroize(ohqc_oml1_sk_t *sk);

/* OHQC-OML-3 */
OHQC_OML_API int ohqc_oml3_keygen_derand(
    uint8_t pk[OHQC_OML3_PUBLIC_KEY_SIZE],
    uint8_t dk_seed[OHQC_OML3_SECRET_KEY_SEED_SIZE],
    const uint8_t seed[OHQC_OML3_SECRET_KEY_SEED_SIZE]);
OHQC_OML_API int ohqc_oml3_keygen(
    uint8_t pk[OHQC_OML3_PUBLIC_KEY_SIZE],
    uint8_t dk_seed[OHQC_OML3_SECRET_KEY_SEED_SIZE]);
OHQC_OML_API int ohqc_oml3_encaps_derand(
    uint8_t ct[OHQC_OML3_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML3_SHARED_SECRET_SIZE],
    const uint8_t pk[OHQC_OML3_PUBLIC_KEY_SIZE],
    const uint8_t coins[OHQC_OML3_COINS_SIZE]);
OHQC_OML_API int ohqc_oml3_encaps(
    uint8_t ct[OHQC_OML3_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML3_SHARED_SECRET_SIZE],
    const uint8_t pk[OHQC_OML3_PUBLIC_KEY_SIZE]);
OHQC_OML_API int ohqc_oml3_decaps_seed(
    uint8_t ss[OHQC_OML3_SHARED_SECRET_SIZE],
    const uint8_t ct[OHQC_OML3_CIPHERTEXT_SIZE],
    const uint8_t dk_seed[OHQC_OML3_SECRET_KEY_SEED_SIZE]);

OHQC_OML_API int ohqc_oml3_pk_parse(
    ohqc_oml3_pk_t *out_pk,
    const uint8_t pk_bytes[OHQC_OML3_PUBLIC_KEY_SIZE]);
OHQC_OML_API int ohqc_oml3_sk_expand(
    ohqc_oml3_sk_t *out_sk,
    const uint8_t dk_seed[OHQC_OML3_SECRET_KEY_SEED_SIZE]);
OHQC_OML_API int ohqc_oml3_encaps_pk(
    uint8_t ct[OHQC_OML3_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML3_SHARED_SECRET_SIZE],
    const ohqc_oml3_pk_t *pk);
OHQC_OML_API int ohqc_oml3_encaps_pk_derand(
    uint8_t ct[OHQC_OML3_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML3_SHARED_SECRET_SIZE],
    const ohqc_oml3_pk_t *pk,
    const uint8_t coins[OHQC_OML3_COINS_SIZE]);
OHQC_OML_API int ohqc_oml3_decaps(
    uint8_t ss[OHQC_OML3_SHARED_SECRET_SIZE],
    const uint8_t ct[OHQC_OML3_CIPHERTEXT_SIZE],
    const ohqc_oml3_sk_t *sk);
OHQC_OML_API void ohqc_oml3_sk_zeroize(ohqc_oml3_sk_t *sk);

/* OHQC-OML-5 */
OHQC_OML_API int ohqc_oml5_keygen_derand(
    uint8_t pk[OHQC_OML5_PUBLIC_KEY_SIZE],
    uint8_t dk_seed[OHQC_OML5_SECRET_KEY_SEED_SIZE],
    const uint8_t seed[OHQC_OML5_SECRET_KEY_SEED_SIZE]);
OHQC_OML_API int ohqc_oml5_keygen(
    uint8_t pk[OHQC_OML5_PUBLIC_KEY_SIZE],
    uint8_t dk_seed[OHQC_OML5_SECRET_KEY_SEED_SIZE]);
OHQC_OML_API int ohqc_oml5_encaps_derand(
    uint8_t ct[OHQC_OML5_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML5_SHARED_SECRET_SIZE],
    const uint8_t pk[OHQC_OML5_PUBLIC_KEY_SIZE],
    const uint8_t coins[OHQC_OML5_COINS_SIZE]);
OHQC_OML_API int ohqc_oml5_encaps(
    uint8_t ct[OHQC_OML5_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML5_SHARED_SECRET_SIZE],
    const uint8_t pk[OHQC_OML5_PUBLIC_KEY_SIZE]);
OHQC_OML_API int ohqc_oml5_decaps_seed(
    uint8_t ss[OHQC_OML5_SHARED_SECRET_SIZE],
    const uint8_t ct[OHQC_OML5_CIPHERTEXT_SIZE],
    const uint8_t dk_seed[OHQC_OML5_SECRET_KEY_SEED_SIZE]);

OHQC_OML_API int ohqc_oml5_pk_parse(
    ohqc_oml5_pk_t *out_pk,
    const uint8_t pk_bytes[OHQC_OML5_PUBLIC_KEY_SIZE]);
OHQC_OML_API int ohqc_oml5_sk_expand(
    ohqc_oml5_sk_t *out_sk,
    const uint8_t dk_seed[OHQC_OML5_SECRET_KEY_SEED_SIZE]);
OHQC_OML_API int ohqc_oml5_encaps_pk(
    uint8_t ct[OHQC_OML5_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML5_SHARED_SECRET_SIZE],
    const ohqc_oml5_pk_t *pk);
OHQC_OML_API int ohqc_oml5_encaps_pk_derand(
    uint8_t ct[OHQC_OML5_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML5_SHARED_SECRET_SIZE],
    const ohqc_oml5_pk_t *pk,
    const uint8_t coins[OHQC_OML5_COINS_SIZE]);
OHQC_OML_API int ohqc_oml5_decaps(
    uint8_t ss[OHQC_OML5_SHARED_SECRET_SIZE],
    const uint8_t ct[OHQC_OML5_CIPHERTEXT_SIZE],
    const ohqc_oml5_sk_t *sk);
OHQC_OML_API void ohqc_oml5_sk_zeroize(ohqc_oml5_sk_t *sk);

/* =========================================================================
 * 5. Standalone NIST FIPS 203 ML-KEM-768 & ML-KEM-1024 Deterministic APIs
 *    All functions return 0 on success and -1 on invalid arguments / ek >= 3329.
 * ========================================================================= */

OHQC_OML_API int ohqc_oml_mlkem768_keygen_derand(
    uint8_t ek[OHQC_OML_MLKEM768_PUBLIC_KEY_SIZE],
    const uint8_t seed[OHQC_OML_MLKEM_SEED_SIZE]);
OHQC_OML_API int ohqc_oml_mlkem768_encaps_derand(
    uint8_t ct[OHQC_OML_MLKEM768_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML_MLKEM_SHARED_SECRET_SIZE],
    const uint8_t ek[OHQC_OML_MLKEM768_PUBLIC_KEY_SIZE],
    const uint8_t m[OHQC_OML_MLKEM_MSG_SIZE]);
OHQC_OML_API int ohqc_oml_mlkem768_decaps_seed(
    uint8_t ss[OHQC_OML_MLKEM_SHARED_SECRET_SIZE],
    const uint8_t ct[OHQC_OML_MLKEM768_CIPHERTEXT_SIZE],
    const uint8_t seed[OHQC_OML_MLKEM_SEED_SIZE]);

OHQC_OML_API int ohqc_oml_mlkem1024_keygen_derand(
    uint8_t ek[OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE],
    const uint8_t seed[OHQC_OML_MLKEM_SEED_SIZE]);
OHQC_OML_API int ohqc_oml_mlkem1024_encaps_derand(
    uint8_t ct[OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML_MLKEM_SHARED_SECRET_SIZE],
    const uint8_t ek[OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE],
    const uint8_t m[OHQC_OML_MLKEM_MSG_SIZE]);
OHQC_OML_API int ohqc_oml_mlkem1024_decaps_seed(
    uint8_t ss[OHQC_OML_MLKEM_SHARED_SECRET_SIZE],
    const uint8_t ct[OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE],
    const uint8_t seed[OHQC_OML_MLKEM_SEED_SIZE]);

#if defined(__clang__) && !defined(__cplusplus) && (!defined(__STDC_VERSION__) || __STDC_VERSION__ < 199901L)
#pragma clang diagnostic pop
#endif

#ifdef __cplusplus
}
#endif

#endif /* OHQC_OML_H */
