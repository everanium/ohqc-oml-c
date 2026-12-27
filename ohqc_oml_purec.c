/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#include "ohqc_oml_internal.h"
#include <stddef.h>
#include <string.h>

/* =========================================================================
 * Compile-Time Standalone Key-Storage Layout Verification (ohqc_oml.h vs ohqc.h)
 * ========================================================================= */

#if defined(__GNUC__) || defined(__clang__)
#define OHQC_OML_STATIC_ASSERT(name, cond) \
    typedef char ohqc_oml_sa_##name[(cond) ? 1 : -1] __attribute__((unused))
#else
#define OHQC_OML_STATIC_ASSERT(name, cond) \
    typedef char ohqc_oml_sa_##name[(cond) ? 1 : -1]
#endif

#define OHQC_OML_ALIGNOF_CHECK(name, T1, T2) \
    struct ohqc_oml_al1_##name { char c; T1 v; }; \
    struct ohqc_oml_al2_##name { char c; T2 v; }; \
    OHQC_OML_STATIC_ASSERT(align_##name, \
        offsetof(struct ohqc_oml_al1_##name, v) == offsetof(struct ohqc_oml_al2_##name, v))

OHQC_OML_STATIC_ASSERT(pk1_size, sizeof(ohqc_oml_ohqc1_pk_storage_t) == sizeof(ohqc1_pk_t));
OHQC_OML_STATIC_ASSERT(sk1_size, sizeof(ohqc_oml_ohqc1_sk_storage_t) == sizeof(ohqc1_sk_t));
OHQC_OML_STATIC_ASSERT(pk3_size, sizeof(ohqc_oml_ohqc3_pk_storage_t) == sizeof(ohqc3_pk_t));
OHQC_OML_STATIC_ASSERT(sk3_size, sizeof(ohqc_oml_ohqc3_sk_storage_t) == sizeof(ohqc3_sk_t));
OHQC_OML_STATIC_ASSERT(pk5_size, sizeof(ohqc_oml_ohqc5_pk_storage_t) == sizeof(ohqc5_pk_t));
OHQC_OML_STATIC_ASSERT(sk5_size, sizeof(ohqc_oml_ohqc5_sk_storage_t) == sizeof(ohqc5_sk_t));

OHQC_OML_ALIGNOF_CHECK(pk1, ohqc_oml_ohqc1_pk_storage_t, ohqc1_pk_t);
OHQC_OML_ALIGNOF_CHECK(sk1, ohqc_oml_ohqc1_sk_storage_t, ohqc1_sk_t);
OHQC_OML_ALIGNOF_CHECK(pk3, ohqc_oml_ohqc3_pk_storage_t, ohqc3_pk_t);
OHQC_OML_ALIGNOF_CHECK(sk3, ohqc_oml_ohqc3_sk_storage_t, ohqc3_sk_t);
OHQC_OML_ALIGNOF_CHECK(pk5, ohqc_oml_ohqc5_pk_storage_t, ohqc5_pk_t);
OHQC_OML_ALIGNOF_CHECK(sk5, ohqc_oml_ohqc5_sk_storage_t, ohqc5_sk_t);

OHQC_OML_STATIC_ASSERT(pk1_off_digest,
    offsetof(ohqc_oml_ohqc1_pk_storage_t, pk_digest) == offsetof(ohqc1_pk_t, pk_digest));
OHQC_OML_STATIC_ASSERT(sk1_off_blind,
    offsetof(ohqc_oml_ohqc1_sk_storage_t, blind_seed) == offsetof(ohqc1_sk_t, blind_seed));
OHQC_OML_STATIC_ASSERT(pk3_off_digest,
    offsetof(ohqc_oml_ohqc3_pk_storage_t, pk_digest) == offsetof(ohqc3_pk_t, pk_digest));
OHQC_OML_STATIC_ASSERT(sk3_off_blind,
    offsetof(ohqc_oml_ohqc3_sk_storage_t, blind_seed) == offsetof(ohqc3_sk_t, blind_seed));
OHQC_OML_STATIC_ASSERT(pk5_off_digest,
    offsetof(ohqc_oml_ohqc5_pk_storage_t, pk_digest) == offsetof(ohqc5_pk_t, pk_digest));
OHQC_OML_STATIC_ASSERT(sk5_off_blind,
    offsetof(ohqc_oml_ohqc5_sk_storage_t, blind_seed) == offsetof(ohqc5_sk_t, blind_seed));

/* =========================================================================
 * 1. OS CSPRNG & Stack Scrubbing
 * ========================================================================= */

int ohqc_oml_randombytes(uint8_t *buf, size_t len) {
    return ohqc_randombytes(buf, len);
}

static OHQC_OML_ALWAYS_INLINE void oml_copy_bytes_ct(uint8_t *dst, const uint8_t *src, size_t len) {
    uint32_t v = 0U;
    size_t i;
    for (i = 0U; i < len; i++) {
        v = (uint32_t)src[i];
#if defined(__GNUC__) || defined(__clang__)
        __asm__ __volatile__("" : "+r"(v));
#endif
        dst[i] = (uint8_t)v;
    }
    v = 0U;
#if defined(__GNUC__) || defined(__clang__)
    __asm__ __volatile__("" : "+r"(v));
#else
    {
        volatile uint32_t csink = v;
        (void)csink;
    }
#endif
}

static OHQC_OML_NOINLINE OHQC_OML_NO_STACK_PROTECTOR void ohqc_oml_wipe_stack_noinline(void) {
    uint64_t frame[5120];
#if defined(__GNUC__) || defined(__clang__)
    const void *fp = __builtin_frame_address(0);
    memset(frame, 0, sizeof(frame));
    __asm__ __volatile__("" : : "r"(frame), "r"(fp) : "memory");
#else
    ohqc_oml_secure_wipe(frame, sizeof(frame));
#endif
}

static OHQC_OML_ALWAYS_INLINE void ohqc_oml_wipe_stack(void) {
    ohqc_oml_clobber_scratch_regs();
    ohqc_oml_wipe_stack_noinline();
    ohqc_oml_compiler_barrier();
}

static OHQC_OML_NOINLINE OHQC_OML_NO_STACK_PROTECTOR void ohqc_oml_wipe_leaf_stack_noinline(void) {
    uint64_t frame[1152];
#if defined(__GNUC__) || defined(__clang__)
    const void *fp = __builtin_frame_address(0);
    memset(frame, 0, sizeof(frame));
    __asm__ __volatile__("" : : "r"(frame), "r"(fp) : "memory");
#else
    ohqc_oml_secure_wipe(frame, sizeof(frame));
#endif
}

static OHQC_OML_ALWAYS_INLINE void ohqc_oml_wipe_leaf_stack(void) {
    ohqc_oml_clobber_scratch_regs();
    ohqc_oml_wipe_leaf_stack_noinline();
    ohqc_oml_compiler_barrier();
}

OHQC_OML_NOINLINE OHQC_OML_NO_STACK_PROTECTOR void ohqc_oml_wipe_spill_stack_noinline(void) {
    uint64_t frame[1024];
#if defined(__GNUC__) || defined(__clang__)
    const void *fp = __builtin_frame_address(0);
    memset(frame, 0, sizeof(frame));
    __asm__ __volatile__("" : : "r"(frame), "r"(fp) : "memory");
#else
    ohqc_oml_secure_wipe(frame, sizeof(frame));
#endif
}

/* =========================================================================
 * 2. Portable Keccak-f[1600] & FIPS 202 Sponges (SHA3-256/512, SHAKE128/256)
 * ========================================================================= */

void ohqc_oml_keccak_f1600_purec(uint64_t state[25]) {
    static const uint8_t pi_lane[24] = {
        10U,  7U, 11U, 17U, 18U,  3U,  5U, 16U,
         8U, 21U, 24U,  4U, 15U, 23U, 19U, 13U,
        12U,  2U, 20U, 14U, 22U,  9U,  6U,  1U
    };
    static const uint8_t rho_rot[24] = {
         1U,  3U,  6U, 10U, 15U, 21U, 28U, 36U,
        45U, 55U,  2U, 14U, 27U, 41U, 56U,  8U,
        25U, 43U, 62U, 18U, 39U, 61U, 20U, 44U
    };

    static const uint8_t mod5[10] = {0U, 1U, 2U, 3U, 4U, 0U, 1U, 2U, 3U, 4U};
    uint64_t bc[5];
    uint64_t t;
    size_t rnd, i, j;

    for (rnd = 0U; rnd < 24U; rnd++) {
        for (i = 0U; i < 5U; i++) {
            bc[i] = state[i] ^ state[i + 5U] ^ state[i + 10U] ^ state[i + 15U] ^ state[i + 20U];
        }
        for (i = 0U; i < 5U; i++) {
            t = bc[mod5[i + 4U]] ^ ohqc_oml_rotl64(bc[mod5[i + 1U]], 1U);
            for (j = 0U; j < 25U; j += 5U) {
                state[j + i] ^= t;
            }
        }

        t = state[1U];
        for (i = 0U; i < 24U; i++) {
            size_t dst = (size_t)pi_lane[i];
            uint64_t next = state[dst];
            state[dst] = ohqc_oml_rotl64(t, (unsigned int)rho_rot[i]);
            t = next;
        }

        for (j = 0U; j < 25U; j += 5U) {
            for (i = 0U; i < 5U; i++) {
                bc[i] = state[j + i];
            }
            for (i = 0U; i < 5U; i++) {
                state[j + i] ^= (~bc[mod5[i + 1U]]) & bc[mod5[i + 2U]];
            }
        }

        state[0U] ^= ohqc_oml_keccak_rc[rnd];
    }

    ohqc_oml_secure_wipe(bc, sizeof(bc));
    t = 0ULL;
#if defined(__GNUC__) || defined(__clang__)
    __asm__ __volatile__("" : "+r"(t));
#endif
    (void)t;
}

void ohqc_oml_sponge_init(ohqc_oml_sponge_ctx_t *ctx, size_t rate, uint8_t dom_pad) {
    memset(ctx, 0, sizeof(*ctx));
    ctx->rate = rate;
    ctx->dom_pad = dom_pad;
}

void ohqc_oml_sponge_absorb(ohqc_oml_sponge_ctx_t *ctx, const uint8_t *in, size_t in_len) {
    size_t rate = ctx->rate;
    size_t rate_words = rate / 8U;
    size_t off = 0U;
    size_t w;

    if (in_len == 0U || ctx->finalized != 0) {
        return;
    }

    if (ctx->pos > 0U) {
        size_t take = rate - ctx->pos;
        if (take > in_len) {
            take = in_len;
        }
        memcpy(&ctx->buf[ctx->pos], in, take);
        ctx->pos += take;
        off += take;
        if (ctx->pos == rate) {
            for (w = 0U; w < rate_words; w++) {
                ctx->state[w] ^= ohqc_oml_load_le64(&ctx->buf[w * 8U]);
            }
            ohqc_oml_keccak_f1600_dispatch(ctx->state);
            ctx->pos = 0U;
        }
    }

    while (off + rate <= in_len) {
        for (w = 0U; w < rate_words; w++) {
            ctx->state[w] ^= ohqc_oml_load_le64(&in[off + w * 8U]);
        }
        ohqc_oml_keccak_f1600_dispatch(ctx->state);
        off += rate;
    }

    if (off < in_len) {
        size_t rem = in_len - off;
        memcpy(ctx->buf, &in[off], rem);
        ctx->pos = rem;
    }
}

void ohqc_oml_sponge_finalize(ohqc_oml_sponge_ctx_t *ctx) {
    size_t rate = ctx->rate;
    size_t rate_words = rate / 8U;
    size_t w;

    if (ctx->finalized != 0) {
        return;
    }
    memset(&ctx->buf[ctx->pos], 0, rate - ctx->pos);
    ctx->buf[ctx->pos] ^= ctx->dom_pad;
    ctx->buf[rate - 1U] ^= 0x80U;

    for (w = 0U; w < rate_words; w++) {
        ctx->state[w] ^= ohqc_oml_load_le64(&ctx->buf[w * 8U]);
    }
    ohqc_oml_keccak_f1600_dispatch(ctx->state);
    for (w = 0U; w < rate_words; w++) {
        ohqc_oml_store_le64(&ctx->buf[w * 8U], ctx->state[w]);
    }
    ctx->pos = 0U;
    ctx->finalized = 1;
}

void ohqc_oml_sponge_squeeze(ohqc_oml_sponge_ctx_t *ctx, uint8_t *out, size_t out_len) {
    size_t rate = ctx->rate;
    size_t rate_words = rate / 8U;
    size_t off = 0U;
    size_t w;

    if (ctx->finalized == 0) {
        ohqc_oml_sponge_finalize(ctx);
    }
    while (off < out_len) {
        size_t avail = rate - ctx->pos;
        size_t rem = out_len - off;
        size_t take = (avail < rem) ? avail : rem;
        if (take > 0U) {
            memcpy(&out[off], &ctx->buf[ctx->pos], take);
            ctx->pos += take;
            off += take;
        }
        if (off < out_len && ctx->pos == rate) {
            ohqc_oml_keccak_f1600_dispatch(ctx->state);
            for (w = 0U; w < rate_words; w++) {
                ohqc_oml_store_le64(&ctx->buf[w * 8U], ctx->state[w]);
            }
            ctx->pos = 0U;
        }
    }
}

void ohqc_oml_sponge_zeroize(ohqc_oml_sponge_ctx_t *ctx) {
    ohqc_oml_secure_wipe(ctx, sizeof(*ctx));
}

void ohqc_oml_sha3_256(uint8_t out[32], const uint8_t *in, size_t in_len) {
    ohqc_oml_sponge_ctx_t ctx;
    ohqc_oml_sponge_init(&ctx, OHQC_OML_SHA3_256_RATE, 0x06U);
    ohqc_oml_sponge_absorb(&ctx, in, in_len);
    ohqc_oml_sponge_finalize(&ctx);
    ohqc_oml_sponge_squeeze(&ctx, out, 32U);
    ohqc_oml_sponge_zeroize(&ctx);
}

void ohqc_oml_sha3_512(uint8_t out[64], const uint8_t *in, size_t in_len) {
    ohqc_oml_sponge_ctx_t ctx;
    ohqc_oml_sponge_init(&ctx, OHQC_OML_SHA3_512_RATE, 0x06U);
    ohqc_oml_sponge_absorb(&ctx, in, in_len);
    ohqc_oml_sponge_finalize(&ctx);
    ohqc_oml_sponge_squeeze(&ctx, out, 64U);
    ohqc_oml_sponge_zeroize(&ctx);
}

void ohqc_oml_shake128(uint8_t *out, size_t out_len, const uint8_t *in, size_t in_len) {
    ohqc_oml_sponge_ctx_t ctx;
    ohqc_oml_sponge_init(&ctx, OHQC_OML_SHAKE128_RATE, 0x1FU);
    ohqc_oml_sponge_absorb(&ctx, in, in_len);
    ohqc_oml_sponge_finalize(&ctx);
    ohqc_oml_sponge_squeeze(&ctx, out, out_len);
    ohqc_oml_sponge_zeroize(&ctx);
}

void ohqc_oml_shake256(uint8_t *out, size_t out_len, const uint8_t *in, size_t in_len) {
    ohqc_oml_sponge_ctx_t ctx;
    ohqc_oml_sponge_init(&ctx, OHQC_OML_SHAKE256_RATE, 0x1FU);
    ohqc_oml_sponge_absorb(&ctx, in, in_len);
    ohqc_oml_sponge_finalize(&ctx);
    ohqc_oml_sponge_squeeze(&ctx, out, out_len);
    ohqc_oml_sponge_zeroize(&ctx);
}

/* =========================================================================
 * 3. Portable Constant-Time FIPS 203 ML-KEM Kernels (q = 3329)
 * ========================================================================= */

/* Constant-time unsigned Barrett reduction for 0 <= a <= 23,419,514 (> 2*q^2).
 * Zero hardware DIV/REM instructions and zero branches. */
static inline int16_t mlkem_barrett_u32(uint32_t a) {
    uint32_t q = (uint32_t)(((uint64_t)a * 5039ULL) >> 24U);
    uint32_t r = a - q * 3329U;
    uint32_t d = r - 3329U;
    uint32_t mask = 0U - (d >> 31U);
    return (int16_t)((r & mask) | (d & ~mask));
}

/* Constant-time canonicalization of any int16_t in [-32768..32767] to [0..3328]. */
static inline int16_t mlkem_norm_coeff(int16_t x) {
    uint32_t shifted = (uint32_t)((int32_t)x + 33290);
    return mlkem_barrett_u32(shifted);
}

void ohqc_oml_poly_normalize_purec(int16_t p[256]) {
    size_t i;
    for (i = 0U; i < 256U; i++) {
        p[i] = mlkem_norm_coeff(p[i]);
    }
}

void ohqc_oml_ntt_purec(int16_t p[256]) {
    size_t len, start, j;
    size_t idx = 1U;

    for (len = 128U; len >= 2U; len >>= 1U) {
        for (start = 0U; start < 256U; start += 2U * len) {
            uint32_t zeta = (uint32_t)(uint16_t)ohqc_oml_mlkem_zetas[idx++];
            for (j = start; j < start + len; j++) {
                uint32_t fj = (uint32_t)(uint16_t)p[j];
                uint32_t fjl = (uint32_t)(uint16_t)p[j + len];
                uint32_t t = (uint32_t)(uint16_t)mlkem_barrett_u32(zeta * fjl);
                p[j + len] = mlkem_barrett_u32(fj + 3329U - t);
                p[j] = mlkem_barrett_u32(fj + t);
            }
        }
    }
}

void ohqc_oml_invntt_purec(int16_t p[256]) {
    size_t len, start, j, i;
    size_t idx = 127U;

    for (len = 2U; len <= 128U; len <<= 1U) {
        for (start = 0U; start < 256U; start += 2U * len) {
            uint32_t zeta = (uint32_t)(uint16_t)ohqc_oml_mlkem_zetas[idx--];
            for (j = start; j < start + len; j++) {
                uint32_t t = (uint32_t)(uint16_t)p[j];
                uint32_t fjl = (uint32_t)(uint16_t)p[j + len];
                p[j] = mlkem_barrett_u32(t + fjl);
                p[j + len] = mlkem_barrett_u32(zeta * (fjl + 3329U - t));
            }
        }
    }
    for (i = 0U; i < 256U; i++) {
        p[i] = mlkem_barrett_u32((uint32_t)(uint16_t)p[i] * 3303U);
    }
}

void ohqc_oml_polyvec_basemul_acc_purec(
    int16_t r[256], const int16_t a[][256], const int16_t b[][256], size_t k) {
    size_t i, m;

    for (i = 0U; i < 128U; i++) {
        uint32_t gamma = (uint32_t)(uint16_t)ohqc_oml_mlkem_gammas[i];
        uint32_t acc0 = 0U;
        uint32_t acc1 = 0U;

        for (m = 0U; m < k; m++) {
            uint32_t a0 = (uint32_t)(uint16_t)a[m][2U * i + 0U];
            uint32_t a1 = (uint32_t)(uint16_t)a[m][2U * i + 1U];
            uint32_t b0 = (uint32_t)(uint16_t)b[m][2U * i + 0U];
            uint32_t b1 = (uint32_t)(uint16_t)b[m][2U * i + 1U];
            uint32_t a1b1 = (uint32_t)(uint16_t)mlkem_barrett_u32(a1 * b1);
            uint32_t p0 = (uint32_t)(uint16_t)mlkem_barrett_u32(a0 * b0 + a1b1 * gamma);
            uint32_t p1 = (uint32_t)(uint16_t)mlkem_barrett_u32(a0 * b1 + a1 * b0);
            acc0 += p0;
            acc1 += p1;
        }

        r[2U * i + 0U] = mlkem_barrett_u32(acc0);
        r[2U * i + 1U] = mlkem_barrett_u32(acc1);
    }
}

void ohqc_oml_cbd2_purec(int16_t r[256], const uint8_t buf[128]) {
    size_t m;
    for (m = 0U; m < 128U; m++) {
        uint32_t b = (uint32_t)buf[m];
        uint32_t x0 = (b & 1U) + ((b >> 1U) & 1U);
        uint32_t y0 = ((b >> 2U) & 1U) + ((b >> 3U) & 1U);
        uint32_t x1 = ((b >> 4U) & 1U) + ((b >> 5U) & 1U);
        uint32_t y1 = ((b >> 6U) & 1U) + ((b >> 7U) & 1U);
        r[2U * m + 0U] = mlkem_barrett_u32(x0 + 3329U - y0);
        r[2U * m + 1U] = mlkem_barrett_u32(x1 + 3329U - y1);
    }
}

void ohqc_oml_encode12_purec(uint8_t out[384], const int16_t p[256]) {
    size_t i;
    for (i = 0U; i < 128U; i++) {
        uint32_t c0 = (uint32_t)(uint16_t)mlkem_norm_coeff(p[2U * i + 0U]);
        uint32_t c1 = (uint32_t)(uint16_t)mlkem_norm_coeff(p[2U * i + 1U]);
        out[3U * i + 0U] = (uint8_t)(c0 & 0xFFU);
        out[3U * i + 1U] = (uint8_t)(((c0 >> 8U) & 0x0FU) | ((c1 & 0x0FU) << 4U));
        out[3U * i + 2U] = (uint8_t)((c1 >> 4U) & 0xFFU);
    }
}

uint32_t ohqc_oml_decode12_check_purec(int16_t out[256], const uint8_t in[384]) {
    uint32_t bad = 0U;
    size_t i;
    for (i = 0U; i < 128U; i++) {
        uint32_t b0 = (uint32_t)in[3U * i + 0U];
        uint32_t b1 = (uint32_t)in[3U * i + 1U];
        uint32_t b2 = (uint32_t)in[3U * i + 2U];
        uint32_t c0 = b0 | ((b1 & 0x0FU) << 8U);
        uint32_t c1 = (b1 >> 4U) | (b2 << 4U);
        bad |= (3328U - c0) >> 31U;
        bad |= (3328U - c1) >> 31U;
        out[2U * i + 0U] = (int16_t)c0;
        out[2U * i + 1U] = (int16_t)c1;
    }
    return 1U ^ bad;
}

static void mlkem_sample_ntt_single(
    int16_t out[256], const uint8_t rho[32], uint8_t c0, uint8_t c1) {
    ohqc_oml_sponge_ctx_t ctx;
    uint8_t in[34];
    uint8_t block[OHQC_OML_SHAKE128_RATE];
    size_t count = 0U;

    memcpy(in, rho, 32U);
    in[32] = c0;
    in[33] = c1;

    ohqc_oml_sponge_init(&ctx, OHQC_OML_SHAKE128_RATE, 0x1FU);
    ohqc_oml_sponge_absorb(&ctx, in, sizeof(in));
    ohqc_oml_sponge_finalize(&ctx);

    while (count < 256U) {
        size_t pos;
        ohqc_oml_sponge_squeeze(&ctx, block, sizeof(block));
        for (pos = 0U; pos + 3U <= sizeof(block) && count < 256U; pos += 3U) {
            uint32_t b0 = (uint32_t)block[pos + 0U];
            uint32_t b1 = (uint32_t)block[pos + 1U];
            uint32_t b2 = (uint32_t)block[pos + 2U];
            uint16_t d1 = (uint16_t)(b0 | ((b1 & 0x0FU) << 8U));
            uint16_t d2 = (uint16_t)((b1 >> 4U) | (b2 << 4U));
            if (d1 < 3329U) {
                out[count++] = (int16_t)d1;
            }
            if (count < 256U && d2 < 3329U) {
                out[count++] = (int16_t)d2;
            }
        }
    }

    ohqc_oml_sponge_zeroize(&ctx);
}

void ohqc_oml_sample_ntt_x4_purec(
    int16_t out[4][256], const uint8_t rho[32], const uint8_t coords[4][2]) {
    size_t lane;
    for (lane = 0U; lane < 4U; lane++) {
        mlkem_sample_ntt_single(out[lane], rho, coords[lane][0], coords[lane][1]);
    }
}

static OHQC_OML_NOINLINE void prf_cbd2_x4_purec_impl(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]) {
    uint8_t in[33];
    uint8_t buf[128];
    size_t lane;

    memcpy(in, sigma, 32U);
    for (lane = 0U; lane < 4U; lane++) {
        in[32] = nonces[lane];
        ohqc_oml_shake256(buf, sizeof(buf), in, sizeof(in));
        ohqc_oml_cbd2_purec(out[lane], buf);
    }

    ohqc_oml_secure_wipe(in, sizeof(in));
    ohqc_oml_secure_wipe(buf, sizeof(buf));
}

void ohqc_oml_prf_cbd2_x4_purec(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]) {
    prf_cbd2_x4_purec_impl(out, sigma, nonces);
    ohqc_oml_wipe_spill_stack();
    ohqc_oml_clobber_scratch_regs();
}

void ohqc_oml_xor_bytes_purec(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) {
    size_t i = 0U;
    for (; i + 8U <= len; i += 8U) {
        uint64_t va = ohqc_oml_load_le64(&a[i]);
        uint64_t vb = ohqc_oml_load_le64(&b[i]);
        ohqc_oml_store_le64(&dst[i], va ^ vb);
    }
    for (; i < len; i++) {
        dst[i] = (uint8_t)(a[i] ^ b[i]);
    }
}

/* =========================================================================
 * 4. Constant-Time Compression, Decompression, & Serialization Helpers
 * ========================================================================= */

static inline uint16_t mlkem_compress(int16_t x, unsigned int d) {
    uint32_t ux = (uint32_t)(uint16_t)x;
    uint32_t divd = (ux << d) + 1664U;
    uint32_t quot = (uint32_t)(((uint64_t)divd * 5039ULL) >> 24U);
    uint32_t rem = divd - quot * 3329U;
    quot += (3328U - rem) >> 31U;
    return (uint16_t)(quot & ((1U << d) - 1U));
}

static inline int16_t mlkem_decompress(uint16_t y, unsigned int d) {
    uint32_t val = ((uint32_t)y * 3329U + (1U << (d - 1U))) >> d;
    return (int16_t)val;
}

static void mlkem_compress_encode1(uint8_t out[32], const int16_t p[256]) {
    size_t i, j;
    for (i = 0U; i < 32U; i++) {
        uint32_t acc = 0U;
        for (j = 0U; j < 8U; j++) {
            uint32_t bit = (uint32_t)mlkem_compress(p[8U * i + j], 1U);
            acc |= (bit << j);
        }
        out[i] = (uint8_t)acc;
    }
}

static void mlkem_compress_encode4(uint8_t out[128], const int16_t p[256]) {
    size_t i;
    for (i = 0U; i < 128U; i++) {
        uint32_t c0 = (uint32_t)mlkem_compress(p[2U * i + 0U], 4U);
        uint32_t c1 = (uint32_t)mlkem_compress(p[2U * i + 1U], 4U);
        out[i] = (uint8_t)(c0 | (c1 << 4U));
    }
}

static void mlkem_decode_decompress4(int16_t out[256], const uint8_t in[128]) {
    size_t i;
    for (i = 0U; i < 128U; i++) {
        uint16_t c0 = (uint16_t)((uint32_t)in[i] & 0x0FU);
        uint16_t c1 = (uint16_t)(((uint32_t)in[i] >> 4U) & 0x0FU);
        out[2U * i + 0U] = mlkem_decompress(c0, 4U);
        out[2U * i + 1U] = mlkem_decompress(c1, 4U);
    }
}

static void mlkem_compress_encode5(uint8_t out[160], const int16_t p[256]) {
    size_t i;
    for (i = 0U; i < 32U; i++) {
        uint32_t t0 = (uint32_t)mlkem_compress(p[8U * i + 0U], 5U);
        uint32_t t1 = (uint32_t)mlkem_compress(p[8U * i + 1U], 5U);
        uint32_t t2 = (uint32_t)mlkem_compress(p[8U * i + 2U], 5U);
        uint32_t t3 = (uint32_t)mlkem_compress(p[8U * i + 3U], 5U);
        uint32_t t4 = (uint32_t)mlkem_compress(p[8U * i + 4U], 5U);
        uint32_t t5 = (uint32_t)mlkem_compress(p[8U * i + 5U], 5U);
        uint32_t t6 = (uint32_t)mlkem_compress(p[8U * i + 6U], 5U);
        uint32_t t7 = (uint32_t)mlkem_compress(p[8U * i + 7U], 5U);

        out[5U * i + 0U] = (uint8_t)(t0 | (t1 << 5U));
        out[5U * i + 1U] = (uint8_t)((t1 >> 3U) | (t2 << 2U) | (t3 << 7U));
        out[5U * i + 2U] = (uint8_t)((t3 >> 1U) | (t4 << 4U));
        out[5U * i + 3U] = (uint8_t)((t4 >> 4U) | (t5 << 1U) | (t6 << 6U));
        out[5U * i + 4U] = (uint8_t)((t6 >> 2U) | (t7 << 3U));
    }
}

static void mlkem_decode_decompress5(int16_t out[256], const uint8_t in[160]) {
    size_t i;
    for (i = 0U; i < 32U; i++) {
        uint32_t b0 = (uint32_t)in[5U * i + 0U];
        uint32_t b1 = (uint32_t)in[5U * i + 1U];
        uint32_t b2 = (uint32_t)in[5U * i + 2U];
        uint32_t b3 = (uint32_t)in[5U * i + 3U];
        uint32_t b4 = (uint32_t)in[5U * i + 4U];

        out[8U * i + 0U] = mlkem_decompress((uint16_t)(b0 & 0x1FU), 5U);
        out[8U * i + 1U] = mlkem_decompress((uint16_t)(((b0 >> 5U) | (b1 << 3U)) & 0x1FU), 5U);
        out[8U * i + 2U] = mlkem_decompress((uint16_t)((b1 >> 2U) & 0x1FU), 5U);
        out[8U * i + 3U] = mlkem_decompress((uint16_t)(((b1 >> 7U) | (b2 << 1U)) & 0x1FU), 5U);
        out[8U * i + 4U] = mlkem_decompress((uint16_t)(((b2 >> 4U) | (b3 << 4U)) & 0x1FU), 5U);
        out[8U * i + 5U] = mlkem_decompress((uint16_t)((b3 >> 1U) & 0x1FU), 5U);
        out[8U * i + 6U] = mlkem_decompress((uint16_t)(((b3 >> 6U) | (b4 << 2U)) & 0x1FU), 5U);
        out[8U * i + 7U] = mlkem_decompress((uint16_t)((b4 >> 3U) & 0x1FU), 5U);
    }
}

static void mlkem_compress_encode10(uint8_t out[320], const int16_t p[256]) {
    size_t i;
    for (i = 0U; i < 64U; i++) {
        uint32_t t0 = (uint32_t)mlkem_compress(p[4U * i + 0U], 10U);
        uint32_t t1 = (uint32_t)mlkem_compress(p[4U * i + 1U], 10U);
        uint32_t t2 = (uint32_t)mlkem_compress(p[4U * i + 2U], 10U);
        uint32_t t3 = (uint32_t)mlkem_compress(p[4U * i + 3U], 10U);

        out[5U * i + 0U] = (uint8_t)(t0);
        out[5U * i + 1U] = (uint8_t)((t0 >> 8U) | (t1 << 2U));
        out[5U * i + 2U] = (uint8_t)((t1 >> 6U) | (t2 << 4U));
        out[5U * i + 3U] = (uint8_t)((t2 >> 4U) | (t3 << 6U));
        out[5U * i + 4U] = (uint8_t)(t3 >> 2U);
    }
}

static void mlkem_decode_decompress10(int16_t out[256], const uint8_t in[320]) {
    size_t i;
    for (i = 0U; i < 64U; i++) {
        uint32_t b0 = (uint32_t)in[5U * i + 0U];
        uint32_t b1 = (uint32_t)in[5U * i + 1U];
        uint32_t b2 = (uint32_t)in[5U * i + 2U];
        uint32_t b3 = (uint32_t)in[5U * i + 3U];
        uint32_t b4 = (uint32_t)in[5U * i + 4U];

        out[4U * i + 0U] = mlkem_decompress((uint16_t)((b0 | (b1 << 8U)) & 0x3FFU), 10U);
        out[4U * i + 1U] = mlkem_decompress((uint16_t)(((b1 >> 2U) | (b2 << 6U)) & 0x3FFU), 10U);
        out[4U * i + 2U] = mlkem_decompress((uint16_t)(((b2 >> 4U) | (b3 << 4U)) & 0x3FFU), 10U);
        out[4U * i + 3U] = mlkem_decompress((uint16_t)(((b3 >> 6U) | (b4 << 2U)) & 0x3FFU), 10U);
    }
}

static void mlkem_compress_encode11(uint8_t out[352], const int16_t p[256]) {
    size_t i;
    for (i = 0U; i < 32U; i++) {
        uint32_t t0 = (uint32_t)mlkem_compress(p[8U * i + 0U], 11U);
        uint32_t t1 = (uint32_t)mlkem_compress(p[8U * i + 1U], 11U);
        uint32_t t2 = (uint32_t)mlkem_compress(p[8U * i + 2U], 11U);
        uint32_t t3 = (uint32_t)mlkem_compress(p[8U * i + 3U], 11U);
        uint32_t t4 = (uint32_t)mlkem_compress(p[8U * i + 4U], 11U);
        uint32_t t5 = (uint32_t)mlkem_compress(p[8U * i + 5U], 11U);
        uint32_t t6 = (uint32_t)mlkem_compress(p[8U * i + 6U], 11U);
        uint32_t t7 = (uint32_t)mlkem_compress(p[8U * i + 7U], 11U);

        out[11U * i + 0U]  = (uint8_t)(t0);
        out[11U * i + 1U]  = (uint8_t)((t0 >> 8U) | (t1 << 3U));
        out[11U * i + 2U]  = (uint8_t)((t1 >> 5U) | (t2 << 6U));
        out[11U * i + 3U]  = (uint8_t)(t2 >> 2U);
        out[11U * i + 4U]  = (uint8_t)((t2 >> 10U) | (t3 << 1U));
        out[11U * i + 5U]  = (uint8_t)((t3 >> 7U) | (t4 << 4U));
        out[11U * i + 6U]  = (uint8_t)((t4 >> 4U) | (t5 << 7U));
        out[11U * i + 7U]  = (uint8_t)(t5 >> 1U);
        out[11U * i + 8U]  = (uint8_t)((t5 >> 9U) | (t6 << 2U));
        out[11U * i + 9U]  = (uint8_t)((t6 >> 6U) | (t7 << 5U));
        out[11U * i + 10U] = (uint8_t)(t7 >> 3U);
    }
}

static void mlkem_decode_decompress11(int16_t out[256], const uint8_t in[352]) {
    size_t i;
    for (i = 0U; i < 32U; i++) {
        uint32_t b0  = (uint32_t)in[11U * i + 0U];
        uint32_t b1  = (uint32_t)in[11U * i + 1U];
        uint32_t b2  = (uint32_t)in[11U * i + 2U];
        uint32_t b3  = (uint32_t)in[11U * i + 3U];
        uint32_t b4  = (uint32_t)in[11U * i + 4U];
        uint32_t b5  = (uint32_t)in[11U * i + 5U];
        uint32_t b6  = (uint32_t)in[11U * i + 6U];
        uint32_t b7  = (uint32_t)in[11U * i + 7U];
        uint32_t b8  = (uint32_t)in[11U * i + 8U];
        uint32_t b9  = (uint32_t)in[11U * i + 9U];
        uint32_t b10 = (uint32_t)in[11U * i + 10U];

        out[8U * i + 0U] = mlkem_decompress((uint16_t)((b0 | (b1 << 8U)) & 0x7FFU), 11U);
        out[8U * i + 1U] = mlkem_decompress((uint16_t)(((b1 >> 3U) | (b2 << 5U)) & 0x7FFU), 11U);
        out[8U * i + 2U] = mlkem_decompress((uint16_t)(((b2 >> 6U) | (b3 << 2U) | (b4 << 10U)) & 0x7FFU), 11U);
        out[8U * i + 3U] = mlkem_decompress((uint16_t)(((b4 >> 1U) | (b5 << 7U)) & 0x7FFU), 11U);
        out[8U * i + 4U] = mlkem_decompress((uint16_t)(((b5 >> 4U) | (b6 << 4U)) & 0x7FFU), 11U);
        out[8U * i + 5U] = mlkem_decompress((uint16_t)(((b6 >> 7U) | (b7 << 1U) | (b8 << 9U)) & 0x7FFU), 11U);
        out[8U * i + 6U] = mlkem_decompress((uint16_t)(((b8 >> 2U) | (b9 << 6U)) & 0x7FFU), 11U);
        out[8U * i + 7U] = mlkem_decompress((uint16_t)(((b9 >> 5U) | (b10 << 3U)) & 0x7FFU), 11U);
    }
}

/* =========================================================================
 * 5. NIST FIPS 203 ML-KEM-768 (k = 3) & ML-KEM-1024 (k = 4) Core Routines
 * ========================================================================= */

/* Expands matrix A_hat (transposed == 0: out[i][j] = A_hat[i][j] = SampleNTT(XOF(rho, j, i)))
 * or pre-transposed A_hat^T (transposed != 0: out[i][j] = A_hat[j][i] = SampleNTT(XOF(rho, i, j))). */
static void mlkem_expand_matrix(
    int16_t (*a_out)[256], size_t k, const uint8_t rho[32], int transposed) {
    int16_t batch[4][256];
    uint8_t coords[4][2];
    size_t total = k * k;
    size_t base = 0U;
    size_t cur_row = 0U;
    size_t cur_col = 0U;

    while (base < total) {
        size_t rem = total - base;
        size_t take = (rem < 4U) ? rem : 4U;
        size_t base_row = cur_row;
        size_t base_col = cur_col;
        size_t lane;

        for (lane = 0U; lane < 4U; lane++) {
            size_t row;
            size_t col;
            if (lane < take) {
                row = cur_row;
                col = cur_col;
                cur_col++;
                if (cur_col == k) {
                    cur_col = 0U;
                    cur_row++;
                }
            } else {
                row = base_row;
                col = base_col;
            }
            if (transposed != 0) {
                /* a_hat_t[row][col] = A_hat[col][row] = SampleNTT(XOF(rho, row, col)) */
                coords[lane][0] = (uint8_t)row;
                coords[lane][1] = (uint8_t)col;
            } else {
                /* a_hat[row][col] = A_hat[row][col] = SampleNTT(XOF(rho, col, row)) */
                coords[lane][0] = (uint8_t)col;
                coords[lane][1] = (uint8_t)row;
            }
        }
        ohqc_oml_sample_ntt_x4_dispatch(batch, rho, (const uint8_t (*)[2])coords);
        for (lane = 0U; lane < take; lane++) {
            memcpy(a_out[base + lane], batch[lane], sizeof(int16_t) * 256U);
        }
        base += take;
    }
}

static OHQC_OML_NOINLINE void mlkem_keygen_core(
    uint8_t *ek_out,
    int16_t (*s_hat_out)[256],
    int16_t (*t_hat_out)[256],
    int16_t (*a_hat_t_out)[256],
    uint8_t ek_hash_out[32],
    const uint8_t d[32],
    size_t k) {
    uint8_t g_in[33];
    uint8_t g_out[64];
    int16_t s_local[4][256];
    int16_t t_local[4][256];
    int16_t a_local[16][256];
    int16_t row_i[4][256];
    int16_t e_hat[4][256];
    int16_t batch[4][256];
    int16_t (*s_hat)[256] = (s_hat_out != NULL) ? s_hat_out : s_local;
    int16_t (*t_hat)[256] = (t_hat_out != NULL) ? t_hat_out : t_local;
    size_t i, j, c;

    memcpy(g_in, d, 32U);
    g_in[32] = (uint8_t)k;
    ohqc_oml_sha3_512(g_out, g_in, sizeof(g_in));

    /* g_out[0..31] = rho (public), g_out[32..63] = sigma (secret) */
    if (a_hat_t_out != NULL) {
        mlkem_expand_matrix(a_hat_t_out, k, g_out, 1);
    } else {
        mlkem_expand_matrix(a_local, k, g_out, 0);
    }

    if (k == 3U) {
        static const uint8_t nonces0[4] = {0U, 1U, 2U, 3U};
        static const uint8_t nonces1[4] = {4U, 5U, 5U, 5U};
        ohqc_oml_prf_cbd2_x4_dispatch(batch, g_out + 32U, nonces0);
        memcpy(s_hat[0], batch[0], sizeof(int16_t) * 256U);
        memcpy(s_hat[1], batch[1], sizeof(int16_t) * 256U);
        memcpy(s_hat[2], batch[2], sizeof(int16_t) * 256U);
        memcpy(e_hat[0], batch[3], sizeof(int16_t) * 256U);
        ohqc_oml_prf_cbd2_x4_dispatch(batch, g_out + 32U, nonces1);
        memcpy(e_hat[1], batch[0], sizeof(int16_t) * 256U);
        memcpy(e_hat[2], batch[1], sizeof(int16_t) * 256U);
    } else {
        static const uint8_t nonces0[4] = {0U, 1U, 2U, 3U};
        static const uint8_t nonces1[4] = {4U, 5U, 6U, 7U};
        ohqc_oml_prf_cbd2_x4_dispatch(s_hat, g_out + 32U, nonces0);
        ohqc_oml_prf_cbd2_x4_dispatch(e_hat, g_out + 32U, nonces1);
    }

    for (i = 0U; i < k; i++) {
        ohqc_oml_ntt_dispatch(s_hat[i]);
        ohqc_oml_ntt_dispatch(e_hat[i]);
    }

    for (i = 0U; i < k; i++) {
        if (a_hat_t_out != NULL) {
            for (j = 0U; j < k; j++) {
                memcpy(row_i[j], a_hat_t_out[j * k + i], sizeof(int16_t) * 256U);
            }
            ohqc_oml_polyvec_basemul_acc_dispatch(
                t_hat[i],
                (const int16_t (*)[256])row_i,
                (const int16_t (*)[256])s_hat,
                k);
        } else {
            ohqc_oml_polyvec_basemul_acc_dispatch(
                t_hat[i],
                (const int16_t (*)[256])(&a_local[i * k]),
                (const int16_t (*)[256])s_hat,
                k);
        }
        for (c = 0U; c < 256U; c++) {
            t_hat[i][c] = (int16_t)(t_hat[i][c] + e_hat[i][c]);
        }
        ohqc_oml_poly_normalize_dispatch(t_hat[i]);
        ohqc_oml_encode12_dispatch(ek_out + 384U * i, t_hat[i]);
    }
    memcpy(ek_out + 384U * k, g_out, 32U);

    if (ek_hash_out != NULL) {
        ohqc_oml_sha3_256(ek_hash_out, ek_out, 384U * k + 32U);
    }

    ohqc_oml_secure_wipe(g_in, sizeof(g_in));
    ohqc_oml_secure_wipe(g_out, sizeof(g_out));
    ohqc_oml_secure_wipe(e_hat, sizeof(e_hat));
    ohqc_oml_secure_wipe(batch, sizeof(batch));
    if (s_hat_out == NULL) {
        ohqc_oml_secure_wipe(s_local, sizeof(s_local));
    }
    ohqc_oml_wipe_leaf_stack();
}

/* Validates ek[0..384*k-1] (< 3329 across all 256*k coefficients in constant time),
 * expands pre-transposed A_hat^T from rho = ek[384*k..384*k+31], and computes ek_hash = SHA3-256(ek). */
static int mlkem_parse_ek(
    int16_t (*t_hat_out)[256],
    int16_t (*a_hat_t_out)[256],
    uint8_t ek_hash_out[32],
    const uint8_t *ek,
    size_t k) {
    uint32_t ok = 1U;
    size_t i;

    for (i = 0U; i < k; i++) {
        ok &= ohqc_oml_decode12_check_dispatch(t_hat_out[i], ek + 384U * i);
    }
    if (ok == 0U) {
        return -1;
    }

    mlkem_expand_matrix(a_hat_t_out, k, ek + 384U * k, 1);
    ohqc_oml_sha3_256(ek_hash_out, ek, 384U * k + 32U);
    return 0;
}

static OHQC_OML_NOINLINE void mlkem_kpke_encrypt(
    uint8_t *ct_out,
    const int16_t (*t_hat)[256],
    const int16_t (*a_hat_t)[256],
    const uint8_t m[32],
    const uint8_t r[32],
    size_t k) {
    int16_t y_hat[4][256];
    int16_t e1[4][256];
    int16_t e2[256];
    int16_t batch[4][256];
    int16_t poly[256];
    size_t u_poly_bytes = (k == 3U) ? 320U : 352U;
    size_t i, j, c;

    if (k == 3U) {
        static const uint8_t nonces0[4] = {0U, 1U, 2U, 3U};
        static const uint8_t nonces1[4] = {4U, 5U, 6U, 6U};
        ohqc_oml_prf_cbd2_x4_dispatch(batch, r, nonces0);
        memcpy(y_hat[0], batch[0], sizeof(int16_t) * 256U);
        memcpy(y_hat[1], batch[1], sizeof(int16_t) * 256U);
        memcpy(y_hat[2], batch[2], sizeof(int16_t) * 256U);
        memcpy(e1[0], batch[3], sizeof(int16_t) * 256U);
        ohqc_oml_prf_cbd2_x4_dispatch(batch, r, nonces1);
        memcpy(e1[1], batch[0], sizeof(int16_t) * 256U);
        memcpy(e1[2], batch[1], sizeof(int16_t) * 256U);
        memcpy(e2, batch[2], sizeof(int16_t) * 256U);
    } else {
        static const uint8_t nonces0[4] = {0U, 1U, 2U, 3U};
        static const uint8_t nonces1[4] = {4U, 5U, 6U, 7U};
        uint8_t prf_in[33];
        uint8_t prf_buf[128];
        ohqc_oml_prf_cbd2_x4_dispatch(y_hat, r, nonces0);
        ohqc_oml_prf_cbd2_x4_dispatch(e1, r, nonces1);
        memcpy(prf_in, r, 32U);
        prf_in[32] = 8U;
        ohqc_oml_shake256(prf_buf, sizeof(prf_buf), prf_in, sizeof(prf_in));
        ohqc_oml_cbd2_dispatch(e2, prf_buf);
        ohqc_oml_secure_wipe(prf_in, sizeof(prf_in));
        ohqc_oml_secure_wipe(prf_buf, sizeof(prf_buf));
    }

    for (i = 0U; i < k; i++) {
        ohqc_oml_ntt_dispatch(y_hat[i]);
    }

    /* u[i] = InvNTT(sum_(j=0..k-1) MultiplyNTTs(A_hat[j][i], y_hat[j])) + e1[i]
     * Because a_hat_t[i][j] == A_hat[j][i], row i of a_hat_t is already contiguous. */
    for (i = 0U; i < k; i++) {
        ohqc_oml_polyvec_basemul_acc_dispatch(
            poly,
            (const int16_t (*)[256])(&a_hat_t[i * k]),
            (const int16_t (*)[256])y_hat,
            k);
        ohqc_oml_invntt_dispatch(poly);
        for (c = 0U; c < 256U; c++) {
            poly[c] = (int16_t)(poly[c] + e1[i][c]);
        }
        ohqc_oml_poly_normalize_dispatch(poly);
        if (k == 3U) {
            mlkem_compress_encode10(ct_out + i * u_poly_bytes, poly);
        } else {
            mlkem_compress_encode11(ct_out + i * u_poly_bytes, poly);
        }
    }

    /* v = InvNTT(sum_(i=0..k-1) MultiplyNTTs(t_hat[i], y_hat[i])) + e2 + Decompress_1(m) */
    ohqc_oml_polyvec_basemul_acc_dispatch(
        poly, t_hat, (const int16_t (*)[256])y_hat, k);
    ohqc_oml_invntt_dispatch(poly);
    for (c = 0U; c < 256U; c++) {
        poly[c] = (int16_t)(poly[c] + e2[c]);
    }
    ohqc_oml_poly_normalize_dispatch(poly);
    for (i = 0U; i < 32U; i++) {
        uint32_t mb = (uint32_t)m[i];
        for (j = 0U; j < 8U; j++) {
            int16_t mu_c = (int16_t)(((mb >> j) & 1U) * 1665U);
            poly[8U * i + j] = (int16_t)(poly[8U * i + j] + mu_c);
        }
    }
    ohqc_oml_poly_normalize_dispatch(poly);
    if (k == 3U) {
        mlkem_compress_encode4(ct_out + k * u_poly_bytes, poly);
    } else {
        mlkem_compress_encode5(ct_out + k * u_poly_bytes, poly);
    }

    ohqc_oml_secure_wipe(y_hat, sizeof(y_hat));
    ohqc_oml_secure_wipe(e1, sizeof(e1));
    ohqc_oml_secure_wipe(e2, sizeof(e2));
    ohqc_oml_secure_wipe(batch, sizeof(batch));
    ohqc_oml_secure_wipe(poly, sizeof(poly));
    ohqc_oml_wipe_leaf_stack();
}

static OHQC_OML_NOINLINE void mlkem_encaps_preparsed(
    uint8_t *ct_out,
    uint8_t ss_out[32],
    const int16_t (*t_hat)[256],
    const int16_t (*a_hat_t)[256],
    const uint8_t ek_hash[32],
    const uint8_t m[32],
    size_t k) {
    uint8_t g_in[64];
    uint8_t kr[64];

    memcpy(g_in, m, 32U);
    memcpy(g_in + 32U, ek_hash, 32U);
    ohqc_oml_sha3_512(kr, g_in, sizeof(g_in));

    oml_copy_bytes_ct(ss_out, kr, 32U);
    mlkem_kpke_encrypt(ct_out, t_hat, a_hat_t, m, kr + 32U, k);

    ohqc_oml_secure_wipe(g_in, sizeof(g_in));
    ohqc_oml_secure_wipe(kr, sizeof(kr));
}

static OHQC_OML_NOINLINE void mlkem_decaps_preexpanded(
    uint8_t ss_out[32],
    const uint8_t *ct,
    const int16_t (*s_hat)[256],
    const int16_t (*t_hat)[256],
    const int16_t (*a_hat_t)[256],
    const uint8_t ek_hash[32],
    const uint8_t z[32],
    size_t k) {
    int16_t u_hat[4][256];
    int16_t v_poly[256];
    int16_t w_poly[256];
    uint8_t m_prime[32];
    uint8_t g_in[64];
    uint8_t kr[64];
    uint8_t k_bar[32];
    uint8_t ct_prime[OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE];
    ohqc_oml_sponge_ctx_t j_ctx;
    size_t u_poly_bytes = (k == 3U) ? 320U : 352U;
    size_t ct_len = (k == 3U) ? OHQC_OML_MLKEM768_CIPHERTEXT_SIZE : OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE;
    uint8_t eq_mask;
    size_t i, c;

    for (i = 0U; i < k; i++) {
        if (k == 3U) {
            mlkem_decode_decompress10(u_hat[i], ct + i * u_poly_bytes);
        } else {
            mlkem_decode_decompress11(u_hat[i], ct + i * u_poly_bytes);
        }
        ohqc_oml_ntt_dispatch(u_hat[i]);
    }
    if (k == 3U) {
        mlkem_decode_decompress4(v_poly, ct + k * u_poly_bytes);
    } else {
        mlkem_decode_decompress5(v_poly, ct + k * u_poly_bytes);
    }

    ohqc_oml_polyvec_basemul_acc_dispatch(
        w_poly, s_hat, (const int16_t (*)[256])u_hat, k);
    ohqc_oml_invntt_dispatch(w_poly);
    for (c = 0U; c < 256U; c++) {
        w_poly[c] = (int16_t)(v_poly[c] - w_poly[c]);
    }
    ohqc_oml_poly_normalize_dispatch(w_poly);
    mlkem_compress_encode1(m_prime, w_poly);

    memcpy(g_in, m_prime, 32U);
    memcpy(g_in + 32U, ek_hash, 32U);
    ohqc_oml_sha3_512(kr, g_in, sizeof(g_in));

    /* K_bar = J(z || ct) = SHAKE256(z || ct)[0:32] */
    ohqc_oml_sponge_init(&j_ctx, OHQC_OML_SHAKE256_RATE, 0x1FU);
    ohqc_oml_sponge_absorb(&j_ctx, z, 32U);
    ohqc_oml_sponge_absorb(&j_ctx, ct, ct_len);
    ohqc_oml_sponge_finalize(&j_ctx);
    ohqc_oml_sponge_squeeze(&j_ctx, k_bar, 32U);
    ohqc_oml_sponge_zeroize(&j_ctx);

    /* Unconditional Fujisaki-Okamoto re-encryption and constant-time key selection */
    mlkem_kpke_encrypt(ct_prime, t_hat, a_hat_t, m_prime, kr + 32U, k);
    eq_mask = ohqc_oml_ct_eq_mask(ct, ct_prime, ct_len);
    for (i = 0U; i < 32U; i++) {
        uint32_t m_eq = (uint32_t)eq_mask;
        ss_out[i] = (uint8_t)(((uint32_t)kr[i] & m_eq) | ((uint32_t)k_bar[i] & (~m_eq & 0xFFU)));
    }

    ohqc_oml_secure_wipe(u_hat, sizeof(u_hat));
    ohqc_oml_secure_wipe(v_poly, sizeof(v_poly));
    ohqc_oml_secure_wipe(w_poly, sizeof(w_poly));
    ohqc_oml_secure_wipe(m_prime, sizeof(m_prime));
    ohqc_oml_secure_wipe(g_in, sizeof(g_in));
    ohqc_oml_secure_wipe(kr, sizeof(kr));
    ohqc_oml_secure_wipe(k_bar, sizeof(k_bar));
    ohqc_oml_secure_wipe(ct_prime, ct_len);
    ohqc_oml_wipe_leaf_stack();
}

/* =========================================================================
 * 6. Standalone Exported FIPS 203 ML-KEM-768 & ML-KEM-1024 Functions
 * ========================================================================= */

int ohqc_oml_mlkem768_keygen_derand(
    uint8_t ek[OHQC_OML_MLKEM768_PUBLIC_KEY_SIZE],
    const uint8_t seed[OHQC_OML_MLKEM_SEED_SIZE]) {
    uint8_t d[32];
    if (ek == NULL || seed == NULL) {
        return -1;
    }
    memcpy(d, seed, 32U);
    mlkem_keygen_core(ek, NULL, NULL, NULL, NULL, d, 3U);
    ohqc_oml_secure_wipe(d, sizeof(d));
    ohqc_oml_wipe_stack();
    ohqc_oml_clobber_scratch_regs();
    return 0;
}

int ohqc_oml_mlkem768_encaps_derand(
    uint8_t ct[OHQC_OML_MLKEM768_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML_MLKEM_SHARED_SECRET_SIZE],
    const uint8_t ek[OHQC_OML_MLKEM768_PUBLIC_KEY_SIZE],
    const uint8_t m[OHQC_OML_MLKEM_MSG_SIZE]) {
    int16_t t_hat[3][256];
    int16_t a_hat[9][256];
    uint8_t ek_hash[32];

    if (ct == NULL || ss == NULL || ek == NULL || m == NULL) {
        return -1;
    }
    if (mlkem_parse_ek(t_hat, a_hat, ek_hash, ek, 3U) != 0) {
        ohqc_oml_secure_wipe(t_hat, sizeof(t_hat));
        ohqc_oml_clobber_scratch_regs();
        return -1;
    }
    mlkem_encaps_preparsed(
        ct, ss,
        (const int16_t (*)[256])t_hat,
        (const int16_t (*)[256])a_hat,
        ek_hash, m, 3U);
    ohqc_oml_secure_wipe(t_hat, sizeof(t_hat));
    ohqc_oml_secure_wipe(a_hat, sizeof(a_hat));
    ohqc_oml_secure_wipe(ek_hash, sizeof(ek_hash));
    ohqc_oml_wipe_stack();
    ohqc_oml_clobber_scratch_regs();
    return 0;
}

int ohqc_oml_mlkem768_decaps_seed(
    uint8_t ss[OHQC_OML_MLKEM_SHARED_SECRET_SIZE],
    const uint8_t ct[OHQC_OML_MLKEM768_CIPHERTEXT_SIZE],
    const uint8_t seed[OHQC_OML_MLKEM_SEED_SIZE]) {
    uint8_t ek[OHQC_OML_MLKEM768_PUBLIC_KEY_SIZE];
    int16_t s_hat[3][256];
    int16_t t_hat[3][256];
    int16_t a_hat[9][256];
    uint8_t ek_hash[32];
    uint8_t seed_copy[64];

    if (ss == NULL || ct == NULL || seed == NULL) {
        return -1;
    }
    memcpy(seed_copy, seed, 64U);
    mlkem_keygen_core(ek, s_hat, t_hat, a_hat, ek_hash, seed_copy, 3U);
    mlkem_decaps_preexpanded(
        ss, ct,
        (const int16_t (*)[256])s_hat,
        (const int16_t (*)[256])t_hat,
        (const int16_t (*)[256])a_hat,
        ek_hash, seed_copy + 32U, 3U);

    ohqc_oml_secure_wipe(ek, sizeof(ek));
    ohqc_oml_secure_wipe(s_hat, sizeof(s_hat));
    ohqc_oml_secure_wipe(t_hat, sizeof(t_hat));
    ohqc_oml_secure_wipe(a_hat, sizeof(a_hat));
    ohqc_oml_secure_wipe(ek_hash, sizeof(ek_hash));
    ohqc_oml_secure_wipe(seed_copy, sizeof(seed_copy));
    ohqc_oml_wipe_stack();
    ohqc_oml_clobber_scratch_regs();
    return 0;
}

int ohqc_oml_mlkem1024_keygen_derand(
    uint8_t ek[OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE],
    const uint8_t seed[OHQC_OML_MLKEM_SEED_SIZE]) {
    uint8_t d[32];
    if (ek == NULL || seed == NULL) {
        return -1;
    }
    memcpy(d, seed, 32U);
    mlkem_keygen_core(ek, NULL, NULL, NULL, NULL, d, 4U);
    ohqc_oml_secure_wipe(d, sizeof(d));
    ohqc_oml_wipe_stack();
    ohqc_oml_clobber_scratch_regs();
    return 0;
}

int ohqc_oml_mlkem1024_encaps_derand(
    uint8_t ct[OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE],
    uint8_t ss[OHQC_OML_MLKEM_SHARED_SECRET_SIZE],
    const uint8_t ek[OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE],
    const uint8_t m[OHQC_OML_MLKEM_MSG_SIZE]) {
    int16_t t_hat[4][256];
    int16_t a_hat[16][256];
    uint8_t ek_hash[32];

    if (ct == NULL || ss == NULL || ek == NULL || m == NULL) {
        return -1;
    }
    if (mlkem_parse_ek(t_hat, a_hat, ek_hash, ek, 4U) != 0) {
        ohqc_oml_secure_wipe(t_hat, sizeof(t_hat));
        ohqc_oml_clobber_scratch_regs();
        return -1;
    }
    mlkem_encaps_preparsed(
        ct, ss,
        (const int16_t (*)[256])t_hat,
        (const int16_t (*)[256])a_hat,
        ek_hash, m, 4U);
    ohqc_oml_secure_wipe(t_hat, sizeof(t_hat));
    ohqc_oml_secure_wipe(a_hat, sizeof(a_hat));
    ohqc_oml_secure_wipe(ek_hash, sizeof(ek_hash));
    ohqc_oml_wipe_stack();
    ohqc_oml_clobber_scratch_regs();
    return 0;
}

int ohqc_oml_mlkem1024_decaps_seed(
    uint8_t ss[OHQC_OML_MLKEM_SHARED_SECRET_SIZE],
    const uint8_t ct[OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE],
    const uint8_t seed[OHQC_OML_MLKEM_SEED_SIZE]) {
    uint8_t ek[OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE];
    int16_t s_hat[4][256];
    int16_t t_hat[4][256];
    int16_t a_hat[16][256];
    uint8_t ek_hash[32];
    uint8_t seed_copy[64];

    if (ss == NULL || ct == NULL || seed == NULL) {
        return -1;
    }
    memcpy(seed_copy, seed, 64U);
    mlkem_keygen_core(ek, s_hat, t_hat, a_hat, ek_hash, seed_copy, 4U);
    mlkem_decaps_preexpanded(
        ss, ct,
        (const int16_t (*)[256])s_hat,
        (const int16_t (*)[256])t_hat,
        (const int16_t (*)[256])a_hat,
        ek_hash, seed_copy + 32U, 4U);

    ohqc_oml_secure_wipe(ek, sizeof(ek));
    ohqc_oml_secure_wipe(s_hat, sizeof(s_hat));
    ohqc_oml_secure_wipe(t_hat, sizeof(t_hat));
    ohqc_oml_secure_wipe(a_hat, sizeof(a_hat));
    ohqc_oml_secure_wipe(ek_hash, sizeof(ek_hash));
    ohqc_oml_secure_wipe(seed_copy, sizeof(seed_copy));
    ohqc_oml_wipe_stack();
    ohqc_oml_clobber_scratch_regs();
    return 0;
}

/* =========================================================================
 * 7. OHQC-OML-{1,3,5} Transcript Digest, Cloaking, & Interlocking Core
 * ========================================================================= */

static void oml_hash_pk_digest(
    uint8_t out[32],
    uint8_t param_id,
    const uint8_t *pk_bytes,
    size_t pk_len) {
    static const uint8_t tag_pk[14] = {
        'O', 'H', 'Q', 'C', '-', 'O', 'M', 'L', '-', 'v', '1', '-', 'P', 'K'
    };
    ohqc_oml_sponge_ctx_t ctx;
    ohqc_oml_sponge_init(&ctx, OHQC_OML_SHAKE256_RATE, 0x1FU);
    ohqc_oml_sponge_absorb(&ctx, tag_pk, sizeof(tag_pk));
    ohqc_oml_sponge_absorb(&ctx, &param_id, 1U);
    ohqc_oml_sponge_absorb(&ctx, pk_bytes, pk_len);
    ohqc_oml_sponge_finalize(&ctx);
    ohqc_oml_sponge_squeeze(&ctx, out, 32U);
    ohqc_oml_sponge_zeroize(&ctx);
}

static void oml_hash_ct_digest(
    uint8_t out[32],
    const uint8_t tag15[15],
    uint8_t param_id,
    const uint8_t *ct_part,
    size_t ct_part_len) {
    ohqc_oml_sponge_ctx_t ctx;
    ohqc_oml_sponge_init(&ctx, OHQC_OML_SHAKE256_RATE, 0x1FU);
    ohqc_oml_sponge_absorb(&ctx, tag15, 15U);
    ohqc_oml_sponge_absorb(&ctx, &param_id, 1U);
    ohqc_oml_sponge_absorb(&ctx, ct_part, ct_part_len);
    ohqc_oml_sponge_finalize(&ctx);
    ohqc_oml_sponge_squeeze(&ctx, out, 32U);
    ohqc_oml_sponge_zeroize(&ctx);
}

static OHQC_OML_NOINLINE void oml_cloak_and_combine_encaps(
    uint8_t *ct2_cloaked_out,
    uint8_t ss_out[32],
    uint8_t param_id,
    const uint8_t pk_digest[32],
    const uint8_t *ct1, size_t ct1_len,
    const uint8_t *ct2_plain, size_t ct2_len,
    const uint8_t ss1[32],
    const uint8_t ss2[32]) {
    static const uint8_t tag_ct1[15] = {
        'O', 'H', 'Q', 'C', '-', 'O', 'M', 'L', '-', 'v', '1', '-', 'C', 'T', '1'
    };
    static const uint8_t tag_ct2[15] = {
        'O', 'H', 'Q', 'C', '-', 'O', 'M', 'L', '-', 'v', '1', '-', 'C', 'T', '2'
    };

    uint8_t mask2[OHQC_OML5_MLKEM_CT_SIZE];
    uint8_t comb_seed[64];
    uint8_t ctx_buf[97];

    /* ctx_buf[0..96] = paramID (1) || pkDigest (32) || h1 (32) || h2 (32) */
    ctx_buf[0] = param_id;
    memcpy(ctx_buf + 1U, pk_digest, 32U);
    oml_hash_ct_digest(ctx_buf + 33U, tag_ct1, param_id, ct1, ct1_len);

    (void)ohqc_origami_derive(
        mask2, ct2_len, "OHQC-OML-v1-CLOAK", ss1, 32U, ctx_buf, 65U);
    ohqc_oml_xor_bytes_dispatch(ct2_cloaked_out, ct2_plain, mask2, ct2_len);

    oml_hash_ct_digest(ctx_buf + 65U, tag_ct2, param_id, ct2_cloaked_out, ct2_len);

    memcpy(comb_seed, ss1, 32U);
    memcpy(comb_seed + 32U, ss2, 32U);
    (void)ohqc_origami_derive(
        ss_out, 32U, "OHQC-OML-v1-COMB", comb_seed, 64U, ctx_buf, 97U);

    ohqc_oml_secure_wipe(mask2, ct2_len);
    ohqc_oml_secure_wipe(comb_seed, sizeof(comb_seed));
    ohqc_oml_secure_wipe(ctx_buf, sizeof(ctx_buf));
    ohqc_oml_wipe_leaf_stack();
}

static OHQC_OML_NOINLINE void oml_uncloak_and_combine_decaps(
    uint8_t ss_out[32],
    uint8_t param_id,
    const uint8_t pk_digest[32],
    const uint8_t *ct1, size_t ct1_len,
    const uint8_t *ct2_cloaked, size_t ct2_len,
    const uint8_t ss1[32],
    const int16_t (*s_hat)[256],
    const int16_t (*t_hat)[256],
    const int16_t (*a_hat_t)[256],
    const uint8_t ek_hash[32],
    const uint8_t z_mlkem[32],
    size_t mlkem_k) {
    static const uint8_t tag_ct1[15] = {
        'O', 'H', 'Q', 'C', '-', 'O', 'M', 'L', '-', 'v', '1', '-', 'C', 'T', '1'
    };
    static const uint8_t tag_ct2[15] = {
        'O', 'H', 'Q', 'C', '-', 'O', 'M', 'L', '-', 'v', '1', '-', 'C', 'T', '2'
    };

    uint8_t mask2[OHQC_OML5_MLKEM_CT_SIZE];
    uint8_t ct2_hat[OHQC_OML5_MLKEM_CT_SIZE];
    uint8_t ss2[32];
    uint8_t comb_seed[64];
    uint8_t ctx_buf[97];

    ctx_buf[0] = param_id;
    memcpy(ctx_buf + 1U, pk_digest, 32U);
    oml_hash_ct_digest(ctx_buf + 33U, tag_ct1, param_id, ct1, ct1_len);
    oml_hash_ct_digest(ctx_buf + 65U, tag_ct2, param_id, ct2_cloaked, ct2_len);

    (void)ohqc_origami_derive(
        mask2, ct2_len, "OHQC-OML-v1-CLOAK", ss1, 32U, ctx_buf, 65U);
    ohqc_oml_xor_bytes_dispatch(ct2_hat, ct2_cloaked, mask2, ct2_len);

    mlkem_decaps_preexpanded(
        ss2, ct2_hat, s_hat, t_hat, a_hat_t, ek_hash, z_mlkem, mlkem_k);

    memcpy(comb_seed, ss1, 32U);
    memcpy(comb_seed + 32U, ss2, 32U);
    (void)ohqc_origami_derive(
        ss_out, 32U, "OHQC-OML-v1-COMB", comb_seed, 64U, ctx_buf, 97U);

    ohqc_oml_secure_wipe(mask2, ct2_len);
    ohqc_oml_secure_wipe(ct2_hat, ct2_len);
    ohqc_oml_secure_wipe(ss2, sizeof(ss2));
    ohqc_oml_secure_wipe(comb_seed, sizeof(comb_seed));
    ohqc_oml_secure_wipe(ctx_buf, sizeof(ctx_buf));
    ohqc_oml_wipe_leaf_stack();
}

/* =========================================================================
 * 8. Public OHQC-OML-1, OHQC-OML-3, and OHQC-OML-5 Entry Points
 *    Stack scrubbing (ohqc_oml_wipe_stack) and register clobbering execute
 *    strictly once at outer public entrypoints.
 * ========================================================================= */

static inline void *oml_opaque_mut(void *p) {
    return p;
}

static inline const void *oml_opaque_const(const void *p) {
    return p;
}

/* NOLINTBEGIN(bugprone-macro-parentheses) */
#define OHQC_OML_DEFINE_LEVEL_API(LVL, PK_T, SK_T, BASE_PK_T, BASE_SK_T) \
    static OHQC_OML_NOINLINE int oml##LVL##_pk_parse_core( \
        PK_T *out_pk, \
        const uint8_t pk_bytes[OHQC_OML##LVL##_PUBLIC_KEY_SIZE]) { \
        int rc1, rc2; \
        BASE_PK_T *base_pk = oml_opaque_mut(&out_pk->pk1); \
        rc1 = ohqc##LVL##_pk_parse(base_pk, pk_bytes); \
        rc2 = mlkem_parse_ek( \
            out_pk->t_hat, \
            &out_pk->a_hat_t[0][0], \
            out_pk->ek_hash, \
            pk_bytes + OHQC_OML##LVL##_OHQC_PK_SIZE, \
            OHQC_OML##LVL##_MLKEM_K); \
        if (rc1 != 0 || rc2 != 0) { \
            ohqc_oml_secure_wipe(out_pk, sizeof(*out_pk)); \
            return -1; \
        } \
        memcpy(out_pk->pk_bytes, pk_bytes, OHQC_OML##LVL##_PUBLIC_KEY_SIZE); \
        oml_hash_pk_digest( \
            out_pk->pk_digest, \
            (uint8_t)OHQC_OML##LVL##_PARAM_ID, \
            out_pk->pk_bytes, \
            OHQC_OML##LVL##_PUBLIC_KEY_SIZE); \
        return 0; \
    } \
    static OHQC_OML_NOINLINE int oml##LVL##_sk_expand_core( \
        SK_T *out_sk, \
        const uint8_t dk_seed[OHQC_OML##LVL##_SECRET_KEY_SEED_SIZE]) { \
        uint8_t seed_copy[OHQC_OML_SECRET_KEY_SEED_SIZE]; \
        BASE_SK_T *base_sk = oml_opaque_mut(&out_sk->sk1); \
        memcpy(seed_copy, dk_seed, sizeof(seed_copy)); \
        if (ohqc##LVL##_sk_expand(base_sk, seed_copy) != 0) { \
            ohqc_oml_secure_wipe(seed_copy, sizeof(seed_copy)); \
            ohqc_oml_secure_wipe(out_sk, sizeof(*out_sk)); \
            return -1; \
        } \
        memcpy(out_sk->pk.pk1.h, out_sk->sk1.h, sizeof(out_sk->pk.pk1.h)); \
        memcpy(out_sk->pk.pk1.s, out_sk->sk1.s, sizeof(out_sk->pk.pk1.s)); \
        memcpy(out_sk->pk.pk1.pk_bytes, out_sk->sk1.pk_bytes, OHQC_OML##LVL##_OHQC_PK_SIZE); \
        memcpy(out_sk->pk.pk1.pk_digest, out_sk->sk1.pk_digest, OHQC_PK_DIGEST_SIZE); \
        memcpy(out_sk->pk.pk_bytes, out_sk->sk1.pk_bytes, OHQC_OML##LVL##_OHQC_PK_SIZE); \
        mlkem_keygen_core( \
            out_sk->pk.pk_bytes + OHQC_OML##LVL##_OHQC_PK_SIZE, \
            out_sk->s_hat, \
            out_sk->pk.t_hat, \
            &out_sk->pk.a_hat_t[0][0], \
            out_sk->pk.ek_hash, \
            seed_copy + 32U, \
            OHQC_OML##LVL##_MLKEM_K); \
        oml_copy_bytes_ct(out_sk->z, seed_copy + 64U, 32U); \
        oml_hash_pk_digest( \
            out_sk->pk.pk_digest, \
            (uint8_t)OHQC_OML##LVL##_PARAM_ID, \
            out_sk->pk.pk_bytes, \
            OHQC_OML##LVL##_PUBLIC_KEY_SIZE); \
        ohqc_oml_secure_wipe(seed_copy, sizeof(seed_copy)); \
        return 0; \
    } \
    static OHQC_OML_NOINLINE int oml##LVL##_keygen_derand_core( \
        uint8_t pk[OHQC_OML##LVL##_PUBLIC_KEY_SIZE], \
        uint8_t dk_seed[OHQC_OML##LVL##_SECRET_KEY_SEED_SIZE], \
        const uint8_t seed[OHQC_OML##LVL##_SECRET_KEY_SEED_SIZE]) { \
        uint8_t seed_copy[OHQC_OML_SECRET_KEY_SEED_SIZE]; \
        uint8_t dk1_tmp[32]; \
        memcpy(seed_copy, seed, sizeof(seed_copy)); \
        if (ohqc##LVL##_keygen_derand(pk, dk1_tmp, seed_copy) != 0) { \
            ohqc_oml_secure_wipe(seed_copy, sizeof(seed_copy)); \
            ohqc_oml_secure_wipe(dk1_tmp, sizeof(dk1_tmp)); \
            return -1; \
        } \
        mlkem_keygen_core( \
            pk + OHQC_OML##LVL##_OHQC_PK_SIZE, \
            NULL, NULL, NULL, NULL, \
            seed_copy + 32U, \
            OHQC_OML##LVL##_MLKEM_K); \
        oml_copy_bytes_ct(dk_seed, seed_copy, sizeof(seed_copy)); \
        ohqc_oml_secure_wipe(seed_copy, sizeof(seed_copy)); \
        ohqc_oml_secure_wipe(dk1_tmp, sizeof(dk1_tmp)); \
        return 0; \
    } \
    static OHQC_OML_NOINLINE int oml##LVL##_encaps_pk_derand_core( \
        uint8_t ct[OHQC_OML##LVL##_CIPHERTEXT_SIZE], \
        uint8_t ss[OHQC_OML##LVL##_SHARED_SECRET_SIZE], \
        const PK_T *pk, \
        const uint8_t coins[OHQC_OML##LVL##_COINS_SIZE]) { \
        uint8_t coins_copy[OHQC_OML##LVL##_COINS_SIZE]; \
        uint8_t ss1[32]; \
        uint8_t ss2[32]; \
        uint8_t ct2_plain[OHQC_OML##LVL##_MLKEM_CT_SIZE]; \
        const BASE_PK_T *base_pk = oml_opaque_const(&pk->pk1); \
        memcpy(coins_copy, coins, sizeof(coins_copy)); \
        if (ohqc##LVL##_encaps_pk_derand(ct, ss1, base_pk, coins_copy) != 0) { \
            ohqc_oml_secure_wipe(coins_copy, sizeof(coins_copy)); \
            ohqc_oml_secure_wipe(ss1, sizeof(ss1)); \
            return -1; \
        } \
        mlkem_encaps_preparsed( \
            ct2_plain, ss2, \
            (const int16_t (*)[256])pk->t_hat, \
            (const int16_t (*)[256])(&pk->a_hat_t[0][0]), \
            pk->ek_hash, \
            coins_copy + OHQC_OML##LVL##_OHQC_COINS_SIZE, \
            OHQC_OML##LVL##_MLKEM_K); \
        oml_cloak_and_combine_encaps( \
            ct + OHQC_OML##LVL##_OHQC_CT_SIZE, \
            ss, \
            (uint8_t)OHQC_OML##LVL##_PARAM_ID, \
            pk->pk_digest, \
            ct, OHQC_OML##LVL##_OHQC_CT_SIZE, \
            ct2_plain, OHQC_OML##LVL##_MLKEM_CT_SIZE, \
            ss1, ss2); \
        ohqc_oml_secure_wipe(coins_copy, sizeof(coins_copy)); \
        ohqc_oml_secure_wipe(ss1, sizeof(ss1)); \
        ohqc_oml_secure_wipe(ss2, sizeof(ss2)); \
        ohqc_oml_secure_wipe(ct2_plain, sizeof(ct2_plain)); \
        return 0; \
    } \
    static OHQC_OML_NOINLINE int oml##LVL##_decaps_core( \
        uint8_t ss[OHQC_OML##LVL##_SHARED_SECRET_SIZE], \
        const uint8_t ct[OHQC_OML##LVL##_CIPHERTEXT_SIZE], \
        const SK_T *sk) { \
        uint8_t ss1[32]; \
        const BASE_SK_T *base_sk = oml_opaque_const(&sk->sk1); \
        if (ohqc##LVL##_decaps(ss1, ct, base_sk) != 0) { \
            ohqc_oml_secure_wipe(ss1, sizeof(ss1)); \
            return -1; \
        } \
        oml_uncloak_and_combine_decaps( \
            ss, \
            (uint8_t)OHQC_OML##LVL##_PARAM_ID, \
            sk->pk.pk_digest, \
            ct, OHQC_OML##LVL##_OHQC_CT_SIZE, \
            ct + OHQC_OML##LVL##_OHQC_CT_SIZE, OHQC_OML##LVL##_MLKEM_CT_SIZE, \
            ss1, \
            (const int16_t (*)[256])sk->s_hat, \
            (const int16_t (*)[256])sk->pk.t_hat, \
            (const int16_t (*)[256])(&sk->pk.a_hat_t[0][0]), \
            sk->pk.ek_hash, \
            sk->z, \
            OHQC_OML##LVL##_MLKEM_K); \
        ohqc_oml_secure_wipe(ss1, sizeof(ss1)); \
        return 0; \
    } \
    int ohqc_oml##LVL##_pk_parse( \
        PK_T *out_pk, \
        const uint8_t pk_bytes[OHQC_OML##LVL##_PUBLIC_KEY_SIZE]) { \
        int rc; \
        if (out_pk == NULL || pk_bytes == NULL) { \
            return -1; \
        } \
        rc = oml##LVL##_pk_parse_core(out_pk, pk_bytes); \
        ohqc_oml_clobber_scratch_regs(); \
        return rc; \
    } \
    int ohqc_oml##LVL##_sk_expand( \
        SK_T *out_sk, \
        const uint8_t dk_seed[OHQC_OML##LVL##_SECRET_KEY_SEED_SIZE]) { \
        int rc; \
        if (out_sk == NULL || dk_seed == NULL) { \
            return -1; \
        } \
        rc = oml##LVL##_sk_expand_core(out_sk, dk_seed); \
        ohqc_oml_wipe_stack(); \
        ohqc_oml_clobber_scratch_regs(); \
        return rc; \
    } \
    void ohqc_oml##LVL##_sk_zeroize(SK_T *sk) { \
        ohqc_oml_zeroize(sk, sizeof(*sk)); \
    } \
    int ohqc_oml##LVL##_keygen_derand( \
        uint8_t pk[OHQC_OML##LVL##_PUBLIC_KEY_SIZE], \
        uint8_t dk_seed[OHQC_OML##LVL##_SECRET_KEY_SEED_SIZE], \
        const uint8_t seed[OHQC_OML##LVL##_SECRET_KEY_SEED_SIZE]) { \
        int rc; \
        if (pk == NULL || dk_seed == NULL || seed == NULL) { \
            return -1; \
        } \
        rc = oml##LVL##_keygen_derand_core(pk, dk_seed, seed); \
        ohqc_oml_wipe_stack(); \
        ohqc_oml_clobber_scratch_regs(); \
        return rc; \
    } \
    int ohqc_oml##LVL##_keygen( \
        uint8_t pk[OHQC_OML##LVL##_PUBLIC_KEY_SIZE], \
        uint8_t dk_seed[OHQC_OML##LVL##_SECRET_KEY_SEED_SIZE]) { \
        uint8_t seed[OHQC_OML_SECRET_KEY_SEED_SIZE]; \
        int rc; \
        if (pk == NULL || dk_seed == NULL) { \
            return -1; \
        } \
        if (ohqc_oml_randombytes(seed, sizeof(seed)) != 0) { \
            ohqc_oml_secure_wipe(seed, sizeof(seed)); \
            return -1; \
        } \
        rc = oml##LVL##_keygen_derand_core(pk, dk_seed, seed); \
        ohqc_oml_secure_wipe(seed, sizeof(seed)); \
        ohqc_oml_wipe_stack(); \
        ohqc_oml_clobber_scratch_regs(); \
        return rc; \
    } \
    int ohqc_oml##LVL##_encaps_pk_derand( \
        uint8_t ct[OHQC_OML##LVL##_CIPHERTEXT_SIZE], \
        uint8_t ss[OHQC_OML##LVL##_SHARED_SECRET_SIZE], \
        const PK_T *pk, \
        const uint8_t coins[OHQC_OML##LVL##_COINS_SIZE]) { \
        int rc; \
        if (ct == NULL || ss == NULL || pk == NULL || coins == NULL) { \
            return -1; \
        } \
        rc = oml##LVL##_encaps_pk_derand_core(ct, ss, pk, coins); \
        ohqc_oml_wipe_stack(); \
        ohqc_oml_clobber_scratch_regs(); \
        return rc; \
    } \
    int ohqc_oml##LVL##_encaps_pk( \
        uint8_t ct[OHQC_OML##LVL##_CIPHERTEXT_SIZE], \
        uint8_t ss[OHQC_OML##LVL##_SHARED_SECRET_SIZE], \
        const PK_T *pk) { \
        uint8_t coins[OHQC_OML##LVL##_COINS_SIZE]; \
        int rc; \
        if (ct == NULL || ss == NULL || pk == NULL) { \
            return -1; \
        } \
        if (ohqc_oml_randombytes(coins, sizeof(coins)) != 0) { \
            ohqc_oml_secure_wipe(coins, sizeof(coins)); \
            return -1; \
        } \
        rc = oml##LVL##_encaps_pk_derand_core(ct, ss, pk, coins); \
        ohqc_oml_secure_wipe(coins, sizeof(coins)); \
        ohqc_oml_wipe_stack(); \
        ohqc_oml_clobber_scratch_regs(); \
        return rc; \
    } \
    int ohqc_oml##LVL##_encaps_derand( \
        uint8_t ct[OHQC_OML##LVL##_CIPHERTEXT_SIZE], \
        uint8_t ss[OHQC_OML##LVL##_SHARED_SECRET_SIZE], \
        const uint8_t pk[OHQC_OML##LVL##_PUBLIC_KEY_SIZE], \
        const uint8_t coins[OHQC_OML##LVL##_COINS_SIZE]) { \
        PK_T parsed; \
        int rc; \
        if (ct == NULL || ss == NULL || pk == NULL || coins == NULL) { \
            return -1; \
        } \
        if (oml##LVL##_pk_parse_core(&parsed, pk) != 0) { \
            ohqc_oml_secure_wipe(&parsed, sizeof(parsed)); \
            ohqc_oml_clobber_scratch_regs(); \
            return -1; \
        } \
        rc = oml##LVL##_encaps_pk_derand_core(ct, ss, &parsed, coins); \
        ohqc_oml_secure_wipe(&parsed, sizeof(parsed)); \
        ohqc_oml_wipe_stack(); \
        ohqc_oml_clobber_scratch_regs(); \
        return rc; \
    } \
    int ohqc_oml##LVL##_encaps( \
        uint8_t ct[OHQC_OML##LVL##_CIPHERTEXT_SIZE], \
        uint8_t ss[OHQC_OML##LVL##_SHARED_SECRET_SIZE], \
        const uint8_t pk[OHQC_OML##LVL##_PUBLIC_KEY_SIZE]) { \
        PK_T parsed; \
        uint8_t coins[OHQC_OML##LVL##_COINS_SIZE]; \
        int rc; \
        if (ct == NULL || ss == NULL || pk == NULL) { \
            return -1; \
        } \
        if (oml##LVL##_pk_parse_core(&parsed, pk) != 0) { \
            ohqc_oml_secure_wipe(&parsed, sizeof(parsed)); \
            ohqc_oml_clobber_scratch_regs(); \
            return -1; \
        } \
        if (ohqc_oml_randombytes(coins, sizeof(coins)) != 0) { \
            ohqc_oml_secure_wipe(coins, sizeof(coins)); \
            ohqc_oml_secure_wipe(&parsed, sizeof(parsed)); \
            ohqc_oml_clobber_scratch_regs(); \
            return -1; \
        } \
        rc = oml##LVL##_encaps_pk_derand_core(ct, ss, &parsed, coins); \
        ohqc_oml_secure_wipe(coins, sizeof(coins)); \
        ohqc_oml_secure_wipe(&parsed, sizeof(parsed)); \
        ohqc_oml_wipe_stack(); \
        ohqc_oml_clobber_scratch_regs(); \
        return rc; \
    } \
    int ohqc_oml##LVL##_decaps( \
        uint8_t ss[OHQC_OML##LVL##_SHARED_SECRET_SIZE], \
        const uint8_t ct[OHQC_OML##LVL##_CIPHERTEXT_SIZE], \
        const SK_T *sk) { \
        int rc; \
        if (ss == NULL || ct == NULL || sk == NULL) { \
            return -1; \
        } \
        rc = oml##LVL##_decaps_core(ss, ct, sk); \
        ohqc_oml_wipe_stack(); \
        ohqc_oml_clobber_scratch_regs(); \
        return rc; \
    } \
    int ohqc_oml##LVL##_decaps_seed( \
        uint8_t ss[OHQC_OML##LVL##_SHARED_SECRET_SIZE], \
        const uint8_t ct[OHQC_OML##LVL##_CIPHERTEXT_SIZE], \
        const uint8_t dk_seed[OHQC_OML##LVL##_SECRET_KEY_SEED_SIZE]) { \
        SK_T sk; \
        int rc; \
        if (ss == NULL || ct == NULL || dk_seed == NULL) { \
            return -1; \
        } \
        if (oml##LVL##_sk_expand_core(&sk, dk_seed) != 0) { \
            ohqc_oml_secure_wipe(&sk, sizeof(sk)); \
            ohqc_oml_wipe_stack(); \
            ohqc_oml_clobber_scratch_regs(); \
            return -1; \
        } \
        rc = oml##LVL##_decaps_core(ss, ct, &sk); \
        ohqc_oml_secure_wipe(&sk, sizeof(sk)); \
        ohqc_oml_wipe_stack(); \
        ohqc_oml_clobber_scratch_regs(); \
        return rc; \
    }

OHQC_OML_DEFINE_LEVEL_API(1, ohqc_oml1_pk_t, ohqc_oml1_sk_t, ohqc1_pk_t, ohqc1_sk_t)
OHQC_OML_DEFINE_LEVEL_API(3, ohqc_oml3_pk_t, ohqc_oml3_sk_t, ohqc3_pk_t, ohqc3_sk_t)
OHQC_OML_DEFINE_LEVEL_API(5, ohqc_oml5_pk_t, ohqc_oml5_sk_t, ohqc5_pk_t, ohqc5_sk_t)
/* NOLINTEND(bugprone-macro-parentheses) */
