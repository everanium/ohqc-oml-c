/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#include "ohqc_oml_internal.h"

#if (defined(__x86_64__) || defined(_M_X64)) && !defined(OHQC_OML_FORCE_PORTABLE) && !defined(OHQC_OML_PUREC_ONLY)

/* =========================================================================
 * External Assembly Kernels (ohqc_oml_amd64.S / msvc/ohqc_oml_amd64.asm)
 * ========================================================================= */

extern void ohqc_oml_ntt_avx512(int16_t p[256]) OHQC_OML_INTERNAL;
extern void ohqc_oml_ntt_avx2(int16_t p[256]) OHQC_OML_INTERNAL;
extern void ohqc_oml_ntt_sse41(int16_t p[256]) OHQC_OML_INTERNAL;

extern void ohqc_oml_invntt_avx512(int16_t p[256]) OHQC_OML_INTERNAL;
extern void ohqc_oml_invntt_avx2(int16_t p[256]) OHQC_OML_INTERNAL;
extern void ohqc_oml_invntt_sse41(int16_t p[256]) OHQC_OML_INTERNAL;

extern void ohqc_oml_polyvec_basemul_acc_avx512(
    int16_t r[256], const int16_t *a, const int16_t *b, size_t k) OHQC_OML_INTERNAL;
extern void ohqc_oml_polyvec_basemul_acc_avx2(
    int16_t r[256], const int16_t *a, const int16_t *b, size_t k) OHQC_OML_INTERNAL;
extern void ohqc_oml_polyvec_basemul_acc_sse41(
    int16_t r[256], const int16_t *a, const int16_t *b, size_t k) OHQC_OML_INTERNAL;

extern void ohqc_oml_poly_normalize_avx512(int16_t p[256]) OHQC_OML_INTERNAL;
extern void ohqc_oml_poly_normalize_avx2(int16_t p[256]) OHQC_OML_INTERNAL;
extern void ohqc_oml_poly_normalize_sse41(int16_t p[256]) OHQC_OML_INTERNAL;

extern void ohqc_oml_cbd2_avx512(int16_t r[256], const uint8_t buf[128]) OHQC_OML_INTERNAL;
extern void ohqc_oml_cbd2_avx2(int16_t r[256], const uint8_t buf[128]) OHQC_OML_INTERNAL;
extern void ohqc_oml_cbd2_sse41(int16_t r[256], const uint8_t buf[128]) OHQC_OML_INTERNAL;

extern void ohqc_oml_encode12_avx512(uint8_t out[384], const int16_t p[256]) OHQC_OML_INTERNAL;
extern void ohqc_oml_encode12_avx2(uint8_t out[384], const int16_t p[256]) OHQC_OML_INTERNAL;
extern void ohqc_oml_encode12_sse41(uint8_t out[384], const int16_t p[256]) OHQC_OML_INTERNAL;

extern uint32_t ohqc_oml_decode12_check_avx512(int16_t out[256], const uint8_t in[384]) OHQC_OML_INTERNAL;
extern uint32_t ohqc_oml_decode12_check_avx2(int16_t out[256], const uint8_t in[384]) OHQC_OML_INTERNAL;
extern uint32_t ohqc_oml_decode12_check_sse41(int16_t out[256], const uint8_t in[384]) OHQC_OML_INTERNAL;

extern void ohqc_oml_keccak_f1600_x4_avx512(uint64_t state4[100]) OHQC_OML_INTERNAL;
extern void ohqc_oml_keccak_f1600_x4_avx2(uint64_t state4[100]) OHQC_OML_INTERNAL;
extern void ohqc_oml_prf_cbd2_x4_avx512(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]) OHQC_OML_INTERNAL;
extern void ohqc_oml_keccak_f1600_x2_sse41(uint64_t state2[50]) OHQC_OML_INTERNAL;

extern void ohqc_oml_keccak_f1600_avx512(uint64_t state[25]) OHQC_OML_INTERNAL;
extern void ohqc_oml_keccak_f1600_avx2(uint64_t state[25]) OHQC_OML_INTERNAL;
extern void ohqc_oml_keccak_f1600_gpr_amd64(uint64_t state[25]) OHQC_OML_INTERNAL;

extern void ohqc_oml_xor_bytes_avx512(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) OHQC_OML_INTERNAL;
extern void ohqc_oml_xor_bytes_avx2(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) OHQC_OML_INTERNAL;
extern void ohqc_oml_xor_bytes_sse41(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) OHQC_OML_INTERNAL;

/* =========================================================================
 * Architecture Dispatch Implementations
 * ========================================================================= */

void ohqc_oml_ntt_dispatch(int16_t p[256]) {
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    if (tier == OHQC_OML_TIER_AVX512) {
        ohqc_oml_ntt_avx512(p);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    if (tier == OHQC_OML_TIER_AVX2) {
        ohqc_oml_ntt_avx2(p);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    if (tier == OHQC_OML_TIER_PCLMUL) {
        ohqc_oml_ntt_sse41(p);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    ohqc_oml_ntt_purec(p);
}

void ohqc_oml_invntt_dispatch(int16_t p[256]) {
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    if (tier == OHQC_OML_TIER_AVX512) {
        ohqc_oml_invntt_avx512(p);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    if (tier == OHQC_OML_TIER_AVX2) {
        ohqc_oml_invntt_avx2(p);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    if (tier == OHQC_OML_TIER_PCLMUL) {
        ohqc_oml_invntt_sse41(p);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    ohqc_oml_invntt_purec(p);
}

void ohqc_oml_polyvec_basemul_acc_dispatch(
    int16_t r[256], const int16_t a[][256], const int16_t b[][256], size_t k) {
    if (k > 8U) {
        ohqc_oml_polyvec_basemul_acc_purec(r, a, b, k);
        return;
    }
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    if (tier == OHQC_OML_TIER_AVX512) {
        ohqc_oml_polyvec_basemul_acc_avx512(r, &a[0][0], &b[0][0], k);
        OHQC_OML_MSAN_UNPOISON(r, 512U);
        return;
    }
    if (tier == OHQC_OML_TIER_AVX2) {
        ohqc_oml_polyvec_basemul_acc_avx2(r, &a[0][0], &b[0][0], k);
        OHQC_OML_MSAN_UNPOISON(r, 512U);
        return;
    }
    if (tier == OHQC_OML_TIER_PCLMUL) {
        ohqc_oml_polyvec_basemul_acc_sse41(r, &a[0][0], &b[0][0], k);
        OHQC_OML_MSAN_UNPOISON(r, 512U);
        return;
    }
    ohqc_oml_polyvec_basemul_acc_purec(r, a, b, k);
}

void ohqc_oml_poly_normalize_dispatch(int16_t p[256]) {
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    if (tier == OHQC_OML_TIER_AVX512) {
        ohqc_oml_poly_normalize_avx512(p);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    if (tier == OHQC_OML_TIER_AVX2) {
        ohqc_oml_poly_normalize_avx2(p);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    if (tier == OHQC_OML_TIER_PCLMUL) {
        ohqc_oml_poly_normalize_sse41(p);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    ohqc_oml_poly_normalize_purec(p);
}

void ohqc_oml_cbd2_dispatch(int16_t r[256], const uint8_t buf[128]) {
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    if (tier == OHQC_OML_TIER_AVX512) {
        ohqc_oml_cbd2_avx512(r, buf);
        OHQC_OML_MSAN_UNPOISON(r, 512U);
        return;
    }
    if (tier == OHQC_OML_TIER_AVX2) {
        ohqc_oml_cbd2_avx2(r, buf);
        OHQC_OML_MSAN_UNPOISON(r, 512U);
        return;
    }
    if (tier == OHQC_OML_TIER_PCLMUL) {
        ohqc_oml_cbd2_sse41(r, buf);
        OHQC_OML_MSAN_UNPOISON(r, 512U);
        return;
    }
    ohqc_oml_cbd2_purec(r, buf);
}

void ohqc_oml_encode12_dispatch(uint8_t out[384], const int16_t p[256]) {
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    if (tier == OHQC_OML_TIER_AVX512) {
        ohqc_oml_encode12_avx512(out, p);
        OHQC_OML_MSAN_UNPOISON(out, 384U);
        return;
    }
    if (tier == OHQC_OML_TIER_AVX2) {
        ohqc_oml_encode12_avx2(out, p);
        OHQC_OML_MSAN_UNPOISON(out, 384U);
        return;
    }
    if (tier == OHQC_OML_TIER_PCLMUL) {
        ohqc_oml_encode12_sse41(out, p);
        OHQC_OML_MSAN_UNPOISON(out, 384U);
        return;
    }
    ohqc_oml_encode12_purec(out, p);
}

uint32_t ohqc_oml_decode12_check_dispatch(int16_t out[256], const uint8_t in[384]) {
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    uint32_t ok;
    if (tier == OHQC_OML_TIER_AVX512) {
        ok = ohqc_oml_decode12_check_avx512(out, in);
        OHQC_OML_MSAN_UNPOISON(out, 512U);
        return ok;
    }
    if (tier == OHQC_OML_TIER_AVX2) {
        ok = ohqc_oml_decode12_check_avx2(out, in);
        OHQC_OML_MSAN_UNPOISON(out, 512U);
        return ok;
    }
    if (tier == OHQC_OML_TIER_PCLMUL) {
        ok = ohqc_oml_decode12_check_sse41(out, in);
        OHQC_OML_MSAN_UNPOISON(out, 512U);
        return ok;
    }
    return ohqc_oml_decode12_check_purec(out, in);
}

static size_t parse_shake128_block(
    int16_t dst[256], size_t count, const uint8_t blk[168]) {
    size_t pos = 0U;
    while (pos + 3U <= 168U && count < 256U) {
        uint32_t b0 = (uint32_t)blk[pos];
        uint32_t b1 = (uint32_t)blk[pos + 1U];
        uint32_t b2 = (uint32_t)blk[pos + 2U];
        uint16_t d1 = (uint16_t)(b0 | ((b1 & 0x0FU) << 8U));
        uint16_t d2 = (uint16_t)((b1 >> 4U) | (b2 << 4U));
        pos += 3U;
        if (d1 < 3329U) {
            dst[count++] = (int16_t)d1;
        }
        if (count < 256U && d2 < 3329U) {
            dst[count++] = (int16_t)d2;
        }
    }
    return count;
}

void ohqc_oml_sample_ntt_x4_dispatch(
    int16_t out[4][256], const uint8_t rho[32], const uint8_t coords[4][2]) {
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    int all_same = (coords[1][0] == coords[0][0] && coords[1][1] == coords[0][1] &&
                    coords[2][0] == coords[0][0] && coords[2][1] == coords[0][1] &&
                    coords[3][0] == coords[0][0] && coords[3][1] == coords[0][1]);

    if (all_same && (tier == OHQC_OML_TIER_AVX512 || tier == OHQC_OML_TIER_AVX2 || tier == OHQC_OML_TIER_PCLMUL)) {
        OHQC_OML_ALIGN64 uint64_t state[25];
        uint8_t blk[168];
        size_t c0 = 0U, w;

        memset(state, 0, sizeof(state));
        state[0] = ohqc_oml_load_le64(&rho[0]);
        state[1] = ohqc_oml_load_le64(&rho[8]);
        state[2] = ohqc_oml_load_le64(&rho[16]);
        state[3] = ohqc_oml_load_le64(&rho[24]);
        state[4] = (uint64_t)coords[0][0] | ((uint64_t)coords[0][1] << 8U) | (0x1FULL << 16U);
        state[20] = 0x8000000000000000ULL;

        while (c0 < 256U) {
            if (tier == OHQC_OML_TIER_AVX512) {
                ohqc_oml_keccak_f1600_avx512(state);
            } else if (tier == OHQC_OML_TIER_AVX2) {
                ohqc_oml_keccak_f1600_avx2(state);
            } else {
                ohqc_oml_keccak_f1600_gpr_amd64(state);
            }
            OHQC_OML_MSAN_UNPOISON(state, sizeof(state));
            for (w = 0U; w < 21U; w++) {
                ohqc_oml_store_le64(&blk[8U * w], state[w]);
            }
            c0 = parse_shake128_block(out[0], c0, blk);
        }
        memcpy(out[1], out[0], 512U);
        memcpy(out[2], out[0], 512U);
        memcpy(out[3], out[0], 512U);
        ohqc_oml_secure_wipe(blk, sizeof(blk));
        ohqc_oml_secure_wipe(state, sizeof(state));
        return;
    }

    if (tier == OHQC_OML_TIER_AVX512 || tier == OHQC_OML_TIER_AVX2) {
        OHQC_OML_ALIGN64 uint64_t state4[100];
        uint8_t blk[168];
        size_t counts[4] = {0U, 0U, 0U, 0U};
        uint64_t r0 = ohqc_oml_load_le64(&rho[0]);
        uint64_t r1 = ohqc_oml_load_le64(&rho[8]);
        uint64_t r2 = ohqc_oml_load_le64(&rho[16]);
        uint64_t r3 = ohqc_oml_load_le64(&rho[24]);
        size_t lane, w;

        memset(&state4[20], 0, 80U * sizeof(uint64_t));
        for (lane = 0U; lane < 4U; lane++) {
            state4[lane] = r0;
            state4[4U + lane] = r1;
            state4[8U + lane] = r2;
            state4[12U + lane] = r3;
            state4[16U + lane] =
                (uint64_t)coords[lane][0] |
                ((uint64_t)coords[lane][1] << 8U) |
                (0x1FULL << 16U);
            state4[80U + lane] = 0x8000000000000000ULL;
        }

        while (counts[0] < 256U || counts[1] < 256U || counts[2] < 256U || counts[3] < 256U) {
            if (tier == OHQC_OML_TIER_AVX512) {
                ohqc_oml_keccak_f1600_x4_avx512(state4);
            } else {
                ohqc_oml_keccak_f1600_x4_avx2(state4);
            }
            OHQC_OML_MSAN_UNPOISON(state4, sizeof(state4));
            for (lane = 0U; lane < 4U; lane++) {
                if (counts[lane] < 256U) {
                    for (w = 0U; w < 21U; w++) {
                        ohqc_oml_store_le64(&blk[8U * w], state4[w * 4U + lane]);
                    }
                    counts[lane] = parse_shake128_block(out[lane], counts[lane], blk);
                }
            }
        }
        ohqc_oml_secure_wipe(blk, sizeof(blk));
        ohqc_oml_secure_wipe(state4, sizeof(state4));
        return;
    }

    if (tier == OHQC_OML_TIER_PCLMUL) {
        OHQC_OML_ALIGN64 uint64_t state2[50];
        uint8_t blk[168];
        uint64_t r0 = ohqc_oml_load_le64(&rho[0]);
        uint64_t r1 = ohqc_oml_load_le64(&rho[8]);
        uint64_t r2 = ohqc_oml_load_le64(&rho[16]);
        uint64_t r3 = ohqc_oml_load_le64(&rho[24]);
        size_t pair, lane, w;

        for (pair = 0U; pair < 2U; pair++) {
            size_t c0 = 0U, c1 = 0U;
            size_t base = 2U * pair;
            if (pair == 1U &&
                coords[2][0] == coords[0][0] && coords[2][1] == coords[0][1] &&
                coords[3][0] == coords[1][0] && coords[3][1] == coords[1][1]) {
                memcpy(out[2], out[0], 512U);
                memcpy(out[3], out[1], 512U);
                break;
            }
            memset(&state2[10], 0, 40U * sizeof(uint64_t));
            for (lane = 0U; lane < 2U; lane++) {
                state2[lane] = r0;
                state2[2U + lane] = r1;
                state2[4U + lane] = r2;
                state2[6U + lane] = r3;
                state2[8U + lane] =
                    (uint64_t)coords[base + lane][0] |
                    ((uint64_t)coords[base + lane][1] << 8U) |
                    (0x1FULL << 16U);
                state2[40U + lane] = 0x8000000000000000ULL;
            }
            while (c0 < 256U || c1 < 256U) {
                ohqc_oml_keccak_f1600_x2_sse41(state2);
                OHQC_OML_MSAN_UNPOISON(state2, sizeof(state2));
                if (c0 < 256U) {
                    for (w = 0U; w < 21U; w++) {
                        ohqc_oml_store_le64(&blk[8U * w], state2[w * 2U + 0U]);
                    }
                    c0 = parse_shake128_block(out[base + 0U], c0, blk);
                }
                if (c1 < 256U) {
                    for (w = 0U; w < 21U; w++) {
                        ohqc_oml_store_le64(&blk[8U * w], state2[w * 2U + 1U]);
                    }
                    c1 = parse_shake128_block(out[base + 1U], c1, blk);
                }
            }
        }
        ohqc_oml_secure_wipe(blk, sizeof(blk));
        ohqc_oml_secure_wipe(state2, sizeof(state2));
        return;
    }

    ohqc_oml_sample_ntt_x4_purec(out, rho, coords);
}

static OHQC_OML_NOINLINE void prf_cbd2_x4_avx2_impl(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]) {
    OHQC_OML_ALIGN64 uint64_t state4[100];
    OHQC_OML_ALIGN64 uint8_t lane_buf[128];
    size_t lane, w;

    memset(&state4[20], 0, 80U * sizeof(uint64_t));
    for (lane = 0U; lane < 4U; lane++) {
        state4[lane] = ohqc_oml_load_le64(&sigma[0]);
        state4[4U + lane] = ohqc_oml_load_le64(&sigma[8]);
        state4[8U + lane] = ohqc_oml_load_le64(&sigma[16]);
        state4[12U + lane] = ohqc_oml_load_le64(&sigma[24]);
        state4[16U + lane] = (uint64_t)nonces[lane] | (0x1FULL << 8U);
        state4[64U + lane] = 0x8000000000000000ULL;
    }

    ohqc_oml_keccak_f1600_x4_avx2(state4);
    OHQC_OML_MSAN_UNPOISON(state4, sizeof(state4));
    for (lane = 0U; lane < 4U; lane++) {
        for (w = 0U; w < 16U; w++) {
            ohqc_oml_store_le64(&lane_buf[8U * w], state4[w * 4U + lane]);
        }
        ohqc_oml_cbd2_avx2(out[lane], lane_buf);
        OHQC_OML_MSAN_UNPOISON(out[lane], 512U);
    }
    ohqc_oml_secure_wipe(lane_buf, sizeof(lane_buf));
    ohqc_oml_secure_wipe(state4, sizeof(state4));
}

static OHQC_OML_NOINLINE void prf_cbd2_x4_pclmul_impl(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]) {
    OHQC_OML_ALIGN64 uint64_t state2[50];
    OHQC_OML_ALIGN64 uint8_t lane_buf[128];
    size_t pair, lane, w;

    for (pair = 0U; pair < 2U; pair++) {
        size_t base = 2U * pair;
        memset(&state2[10], 0, 40U * sizeof(uint64_t));
        for (lane = 0U; lane < 2U; lane++) {
            state2[lane] = ohqc_oml_load_le64(&sigma[0]);
            state2[2U + lane] = ohqc_oml_load_le64(&sigma[8]);
            state2[4U + lane] = ohqc_oml_load_le64(&sigma[16]);
            state2[6U + lane] = ohqc_oml_load_le64(&sigma[24]);
            state2[8U + lane] = (uint64_t)nonces[base + lane] | (0x1FULL << 8U);
            state2[32U + lane] = 0x8000000000000000ULL;
        }
        ohqc_oml_keccak_f1600_x2_sse41(state2);
        OHQC_OML_MSAN_UNPOISON(state2, sizeof(state2));
        for (lane = 0U; lane < 2U; lane++) {
            for (w = 0U; w < 16U; w++) {
                ohqc_oml_store_le64(&lane_buf[8U * w], state2[w * 2U + lane]);
            }
            ohqc_oml_cbd2_sse41(out[base + lane], lane_buf);
            OHQC_OML_MSAN_UNPOISON(out[base + lane], 512U);
        }
    }
    ohqc_oml_secure_wipe(lane_buf, sizeof(lane_buf));
    ohqc_oml_secure_wipe(state2, sizeof(state2));
}

void ohqc_oml_prf_cbd2_x4_dispatch(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]) {
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    if (tier == OHQC_OML_TIER_AVX512) {
        ohqc_oml_prf_cbd2_x4_avx512(out, sigma, nonces);
        OHQC_OML_MSAN_UNPOISON(out, 2048U);
        return;
    }

    if (tier == OHQC_OML_TIER_AVX2) {
        prf_cbd2_x4_avx2_impl(out, sigma, nonces);
        ohqc_oml_wipe_spill_stack();
        ohqc_oml_clobber_scratch_regs();
        return;
    }

    if (tier == OHQC_OML_TIER_PCLMUL) {
        prf_cbd2_x4_pclmul_impl(out, sigma, nonces);
        ohqc_oml_wipe_spill_stack();
        ohqc_oml_clobber_scratch_regs();
        return;
    }

    ohqc_oml_prf_cbd2_x4_purec(out, sigma, nonces);
}

void ohqc_oml_keccak_f1600_dispatch(uint64_t state[25]) {
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    if (tier == OHQC_OML_TIER_AVX512) {
        ohqc_oml_keccak_f1600_avx512(state);
        OHQC_OML_MSAN_UNPOISON(state, 200U);
        return;
    }
    if (tier == OHQC_OML_TIER_AVX2) {
        ohqc_oml_keccak_f1600_avx2(state);
        OHQC_OML_MSAN_UNPOISON(state, 200U);
        return;
    }
    if (tier == OHQC_OML_TIER_PCLMUL) {
        ohqc_oml_keccak_f1600_gpr_amd64(state);
        OHQC_OML_MSAN_UNPOISON(state, 200U);
        return;
    }
    ohqc_oml_keccak_f1600_purec(state);
}

void ohqc_oml_xor_bytes_dispatch(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) {
    ohqc_oml_tier_t tier = ohqc_oml_active_tier();
    if (len == 0U) {
        return;
    }
    if (tier == OHQC_OML_TIER_AVX512) {
        ohqc_oml_xor_bytes_avx512(dst, a, b, len);
        OHQC_OML_MSAN_UNPOISON(dst, len);
        return;
    }
    if (tier == OHQC_OML_TIER_AVX2) {
        ohqc_oml_xor_bytes_avx2(dst, a, b, len);
        OHQC_OML_MSAN_UNPOISON(dst, len);
        return;
    }
    if (tier == OHQC_OML_TIER_PCLMUL) {
        ohqc_oml_xor_bytes_sse41(dst, a, b, len);
        OHQC_OML_MSAN_UNPOISON(dst, len);
        return;
    }
    ohqc_oml_xor_bytes_purec(dst, a, b, len);
}

#else
typedef int ohqc_oml_amd64_unused_t;
#endif
