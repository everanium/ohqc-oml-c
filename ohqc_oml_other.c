/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#include "ohqc_oml_internal.h"

#if (!defined(__x86_64__) && !defined(_M_X64) && !defined(__aarch64__) && !defined(_M_ARM64)) || \
    defined(OHQC_OML_FORCE_PORTABLE) || defined(OHQC_OML_PUREC_ONLY)

void ohqc_oml_ntt_dispatch(int16_t p[256]) {
    ohqc_oml_ntt_purec(p);
}

void ohqc_oml_invntt_dispatch(int16_t p[256]) {
    ohqc_oml_invntt_purec(p);
}

void ohqc_oml_polyvec_basemul_acc_dispatch(
    int16_t r[256], const int16_t a[][256], const int16_t b[][256], size_t k) {
    ohqc_oml_polyvec_basemul_acc_purec(r, a, b, k);
}

void ohqc_oml_poly_normalize_dispatch(int16_t p[256]) {
    ohqc_oml_poly_normalize_purec(p);
}

void ohqc_oml_cbd2_dispatch(int16_t r[256], const uint8_t buf[128]) {
    ohqc_oml_cbd2_purec(r, buf);
}

void ohqc_oml_encode12_dispatch(uint8_t out[384], const int16_t p[256]) {
    ohqc_oml_encode12_purec(out, p);
}

uint32_t ohqc_oml_decode12_check_dispatch(int16_t out[256], const uint8_t in[384]) {
    return ohqc_oml_decode12_check_purec(out, in);
}

void ohqc_oml_sample_ntt_x4_dispatch(
    int16_t out[4][256], const uint8_t rho[32], const uint8_t coords[4][2]) {
    ohqc_oml_sample_ntt_x4_purec(out, rho, coords);
}

void ohqc_oml_prf_cbd2_x4_dispatch(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]) {
    ohqc_oml_prf_cbd2_x4_purec(out, sigma, nonces);
}

void ohqc_oml_keccak_f1600_dispatch(uint64_t state[25]) {
    ohqc_oml_keccak_f1600_purec(state);
}

void ohqc_oml_xor_bytes_dispatch(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) {
    ohqc_oml_xor_bytes_purec(dst, a, b, len);
}

#else
typedef int ohqc_oml_other_unused_t;
#endif
