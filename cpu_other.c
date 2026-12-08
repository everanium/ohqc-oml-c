/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#include "ohqc_oml_internal.h"

#if (!defined(__x86_64__) && !defined(_M_X64) && !defined(__aarch64__) && !defined(_M_ARM64)) || \
    defined(OHQC_OML_FORCE_PORTABLE) || defined(OHQC_OML_PUREC_ONLY)

ohqc_oml_tier_t ohqc_oml_detect_hardware_tier(void) {
    return OHQC_OML_TIER_PUREC;
}

bool ohqc_oml_check_tier_supported(ohqc_oml_tier_t tier) {
    return tier == OHQC_OML_TIER_PUREC;
}

bool ohqc_oml_cpu_has_pclmul(void) {
    return false;
}

bool ohqc_oml_cpu_has_avx2(void) {
    return false;
}

bool ohqc_oml_cpu_has_avx512(void) {
    return false;
}

bool ohqc_oml_cpu_has_arm64_pmull(void) {
    return false;
}

#else
typedef int ohqc_oml_cpu_other_unused_t;
#endif
