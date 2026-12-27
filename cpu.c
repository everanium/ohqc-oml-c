/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#include "ohqc_oml_internal.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#if defined(_WIN32)
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>
#endif

/* ohqc_oml_g_active_tier holds active ohqc_oml_tier_t (0 until init completes). */
#if defined(_MSC_VER)
volatile long ohqc_oml_g_active_tier = 0L;
#elif defined(__GNUC__) || defined(__clang__)
int ohqc_oml_g_active_tier = 0;
#else
volatile int ohqc_oml_g_active_tier = 0;
#endif
static int g_oml_active_tier_init_done = 0;
static int g_oml_hw_tier = -2;

static int atomic_load_int(const int *p) {
#if defined(__GNUC__) || defined(__clang__)
    return __atomic_load_n(p, __ATOMIC_ACQUIRE);
#elif defined(_WIN32)
    return (int)InterlockedCompareExchange((volatile LONG *)(uintptr_t)p, 0L, 0L);
#else
    return *(const volatile int *)p;
#endif
}

static void atomic_store_int(int *p, int v) {
#if defined(__GNUC__) || defined(__clang__)
    __atomic_store_n(p, v, __ATOMIC_RELEASE);
#elif defined(_WIN32)
    (void)InterlockedExchange((volatile LONG *)p, (LONG)v);
#else
    *(volatile int *)p = v;
#endif
}

static void atomic_store_active_tier(int v) {
#if defined(_MSC_VER)
    (void)InterlockedExchange((volatile LONG *)&ohqc_oml_g_active_tier, (LONG)v);
#elif defined(__GNUC__) || defined(__clang__)
    __atomic_store_n(&ohqc_oml_g_active_tier, v, __ATOMIC_RELEASE);
#elif defined(_WIN32)
    (void)InterlockedExchange((volatile LONG *)&ohqc_oml_g_active_tier, (LONG)v);
#else
    ohqc_oml_g_active_tier = v;
#endif
}

static ohqc_tier_t oml_tier_to_base_tier(ohqc_oml_tier_t id) {
    switch (id) {
        case OHQC_OML_TIER_PCLMUL:
            return OHQC_TIER_PCLMUL;
        case OHQC_OML_TIER_AVX2:
            return OHQC_TIER_AVX2;
        case OHQC_OML_TIER_AVX512:
            return OHQC_TIER_AVX512;
        case OHQC_OML_TIER_ARM64:
            return OHQC_TIER_ARM64;
        case OHQC_OML_TIER_PUREC:
        case OHQC_OML_TIER_AUTO:
        default:
            return OHQC_TIER_PUREC;
    }
}

static bool parse_tier_name(const char *name, ohqc_oml_tier_t *out) {
    char buf[32];
    size_t pos = 0U, len = 0U;
    if (name == NULL) {
        return false;
    }
    while (name[pos] == ' ' || name[pos] == '\t' || name[pos] == '\r' || name[pos] == '\n') {
        pos++;
    }
    while (name[pos] != '\0' && name[pos] != ' ' && name[pos] != '\t' &&
           name[pos] != '\r' && name[pos] != '\n') {
        char c = name[pos++];
        if (len + 1U >= sizeof(buf)) {
            return false;
        }
        if (c >= 'A' && c <= 'Z') {
            c = (char)(c - 'A' + 'a');
        }
        buf[len++] = c;
    }
    while (name[pos] == ' ' || name[pos] == '\t' || name[pos] == '\r' || name[pos] == '\n') {
        pos++;
    }
    if (len == 0U || name[pos] != '\0') {
        return false;
    }
    buf[len] = '\0';

    if (strcmp(buf, "auto") == 0) {
        *out = OHQC_OML_TIER_AUTO;
        return true;
    }
    if (strcmp(buf, "purec") == 0 || strcmp(buf, "purego") == 0 ||
        strcmp(buf, "scalar") == 0 || strcmp(buf, "gpr") == 0) {
        *out = OHQC_OML_TIER_PUREC;
        return true;
    }
    if (strcmp(buf, "pclmul") == 0 || strcmp(buf, "sse41") == 0) {
        *out = OHQC_OML_TIER_PCLMUL;
        return true;
    }
    if (strcmp(buf, "avx2") == 0 || strcmp(buf, "vex") == 0 ||
        strcmp(buf, "vpclmulavx2") == 0) {
        *out = OHQC_OML_TIER_AVX2;
        return true;
    }
    if (strcmp(buf, "avx512") == 0) {
        *out = OHQC_OML_TIER_AVX512;
        return true;
    }
    if (strcmp(buf, "arm64") == 0 || strcmp(buf, "neon") == 0 ||
        strcmp(buf, "pmull") == 0 || strcmp(buf, "sve") == 0 ||
        strcmp(buf, "sve2") == 0) {
        *out = OHQC_OML_TIER_ARM64;
        return true;
    }
    return false;
}

static const char *tier_code_to_name(ohqc_oml_tier_t id) {
    switch (id) {
        case OHQC_OML_TIER_AVX512:
            return "avx512";
        case OHQC_OML_TIER_AVX2:
            return "avx2";
        case OHQC_OML_TIER_PCLMUL:
            return "pclmul";
        case OHQC_OML_TIER_ARM64:
            return "arm64";
        case OHQC_OML_TIER_PUREC:
        case OHQC_OML_TIER_AUTO:
        default:
            return "purec";
    }
}

static const char *get_env_tier_str(const char **out_key) {
    static const char *const keys[4] = {
        "OHQC_OML_FORCE_TIER",
        "OHQC_OML_TIER",
        "OHQC_FORCE_TIER",
        "OHQC_TIER"
    };
    size_t i;
    for (i = 0U; i < 4U; i++) {
        const char *env = getenv(keys[i]);
        if (env != NULL && env[0] != '\0') {
            if (out_key != NULL) {
                *out_key = keys[i];
            }
            return env;
        }
    }
    if (out_key != NULL) {
        *out_key = NULL;
    }
    return NULL;
}

static bool tier_jointly_supported(ohqc_oml_tier_t tier) {
    if (tier == OHQC_OML_TIER_PUREC) {
        return true;
    }
    return ohqc_oml_check_tier_supported(tier) &&
           ohqc_tier_supported(oml_tier_to_base_tier(tier));
}

static ohqc_oml_tier_t get_hw_tier(void) {
    int hw = atomic_load_int(&g_oml_hw_tier);
    if (hw < 0) {
        static const ohqc_oml_tier_t probe_order[4] = {
            OHQC_OML_TIER_AVX512,
            OHQC_OML_TIER_AVX2,
            OHQC_OML_TIER_PCLMUL,
            OHQC_OML_TIER_ARM64
        };
        size_t i;
        ohqc_oml_tier_t best = OHQC_OML_TIER_PUREC;
        (void)ohqc_oml_detect_hardware_tier();
        for (i = 0U; i < 4U; i++) {
            if (tier_jointly_supported(probe_order[i])) {
                best = probe_order[i];
                break;
            }
        }
        hw = (int)best;
        atomic_store_int(&g_oml_hw_tier, hw);
    }
    return (ohqc_oml_tier_t)hw;
}

static ohqc_oml_tier_t init_active_tier(void) {
    ohqc_oml_tier_t hw = get_hw_tier();
    ohqc_oml_tier_t selected = hw;
    const char *env_key = NULL;
    const char *env = get_env_tier_str(&env_key);
    if (env != NULL) {
        ohqc_oml_tier_t req = OHQC_OML_TIER_AUTO;
        if (!parse_tier_name(env, &req)) {
            (void)fprintf(stderr,
                          "ohqc_oml: invalid %s=\"%s\": unknown tier (keeping %s)\n",
                          (env_key != NULL) ? env_key : "OHQC_OML_FORCE_TIER",
                          env, tier_code_to_name(hw));
        } else if (req != OHQC_OML_TIER_AUTO) {
            if (tier_jointly_supported(req)) {
                selected = req;
            } else {
                (void)fprintf(stderr,
                              "ohqc_oml: invalid %s=\"%s\": unsupported on host CPU (keeping %s)\n",
                              (env_key != NULL) ? env_key : "OHQC_OML_FORCE_TIER",
                              env, tier_code_to_name(hw));
            }
        }
    }
    (void)ohqc_set_tier_code(oml_tier_to_base_tier(selected));
    atomic_store_active_tier((int)selected);
    atomic_store_int(&g_oml_active_tier_init_done, 1);
    return selected;
}

const char *ohqc_oml_version(void) {
    return OHQC_OML_VERSION;
}

ohqc_oml_tier_t ohqc_oml_tier_code(void) {
    if (atomic_load_int(&g_oml_active_tier_init_done) == 0) {
        return init_active_tier();
    }
#if defined(_MSC_VER)
    return (ohqc_oml_tier_t)InterlockedCompareExchange((volatile long *)&ohqc_oml_g_active_tier, 0, 0);
#elif defined(__GNUC__) || defined(__clang__)
    return (ohqc_oml_tier_t)__atomic_load_n(&ohqc_oml_g_active_tier, __ATOMIC_ACQUIRE);
#else
    return (ohqc_oml_tier_t)ohqc_oml_g_active_tier;
#endif
}

#if defined(__GNUC__) || defined(__clang__)
__attribute__((constructor))
static void ohqc_oml_cpu_early_init(void) {
    (void)ohqc_oml_tier_code();
}
#elif defined(_MSC_VER)
static void __cdecl ohqc_oml_cpu_early_init(void) {
    (void)ohqc_oml_tier_code();
}
#pragma section(".CRT$XCU", read)
__declspec(allocate(".CRT$XCU")) static void (__cdecl *p_ohqc_oml_cpu_early_init)(void) = ohqc_oml_cpu_early_init;
#endif

const char *ohqc_oml_tier(void) {
    return tier_code_to_name(ohqc_oml_tier_code());
}

bool ohqc_oml_tier_supported(ohqc_oml_tier_t tier) {
    if (tier == OHQC_OML_TIER_AUTO || tier == OHQC_OML_TIER_PUREC) {
        return true;
    }
    return tier_jointly_supported(tier);
}

size_t ohqc_oml_available_tiers(const char **out, size_t max_out) {
    static const struct {
        ohqc_oml_tier_t id;
        const char *name;
    } candidates[] = {
        {OHQC_OML_TIER_PUREC, "purec"},
        {OHQC_OML_TIER_PCLMUL, "pclmul"},
        {OHQC_OML_TIER_AVX2, "avx2"},
        {OHQC_OML_TIER_AVX512, "avx512"},
        {OHQC_OML_TIER_ARM64, "arm64"},
    };
    size_t count = 0U;
    size_t i;
    for (i = 0U; i < sizeof(candidates) / sizeof(candidates[0]); i++) {
        if (ohqc_oml_tier_supported(candidates[i].id)) {
            if (out != NULL && count < max_out) {
                out[count] = candidates[i].name;
            }
            count++;
        }
    }
    return count;
}

int ohqc_oml_set_tier_code(ohqc_oml_tier_t id) {
    (void)get_hw_tier();
    if (id == OHQC_OML_TIER_AUTO) {
        (void)init_active_tier();
        return 0;
    }
    if ((int)id < (int)OHQC_OML_TIER_PUREC || (int)id > (int)OHQC_OML_TIER_ARM64) {
        return -1;
    }
    if (!ohqc_oml_tier_supported(id)) {
        return -1;
    }
    if (ohqc_set_tier_code(oml_tier_to_base_tier(id)) != 0) {
        return -1;
    }
    atomic_store_active_tier((int)id);
    atomic_store_int(&g_oml_active_tier_init_done, 1);
    return 0;
}

int ohqc_oml_set_tier(const char *name) {
    ohqc_oml_tier_t tier = OHQC_OML_TIER_AUTO;
    if (!parse_tier_name(name, &tier)) {
        return -1;
    }
    return ohqc_oml_set_tier_code(tier);
}

bool ohqc_oml_use_hardware_acceleration(void) {
    return (get_hw_tier() != OHQC_OML_TIER_PUREC) &&
           (ohqc_oml_tier_code() != OHQC_OML_TIER_PUREC);
}

void ohqc_oml_zeroize(void *ptr, size_t len) {
    if (ptr == NULL || len == 0U) {
        return;
    }
#if defined(_WIN32)
    SecureZeroMemory(ptr, len);
#endif
    ohqc_oml_secure_wipe(ptr, len);
    ohqc_oml_clobber_scratch_regs();
}

static OHQC_OML_NOINLINE OHQC_OML_NO_STACK_PROTECTOR void ohqc_oml_wipe_selftest_stack_noinline(void) {
    uint64_t frame[5120];
#if defined(__GNUC__) || defined(__clang__)
    const void *fp = __builtin_frame_address(0);
    memset(frame, 0, sizeof(frame));
    __asm__ __volatile__("" : : "r"(frame), "r"(fp) : "memory");
#else
    ohqc_oml_secure_wipe(frame, sizeof(frame));
#endif
}

static OHQC_OML_ALWAYS_INLINE void ohqc_oml_wipe_selftest_stack(void) {
    ohqc_oml_clobber_scratch_regs();
    ohqc_oml_wipe_selftest_stack_noinline();
    ohqc_oml_compiler_barrier();
}

static OHQC_OML_NOINLINE uint32_t selftest_oml_primitives(void) {
    /* ML-KEM-768 Vector #0 */
    static const uint8_t ml768_seed[64] = {
        0x17U, 0xebU, 0x74U, 0x06U, 0xb9U, 0x1fU, 0xe4U, 0x04U,
        0xfeU, 0xacU, 0x52U, 0x7fU, 0xb0U, 0xf7U, 0x77U, 0x14U,
        0x83U, 0x71U, 0xc1U, 0x10U, 0xaaU, 0x99U, 0x29U, 0xc8U,
        0xe2U, 0x0bU, 0x88U, 0x58U, 0x8cU, 0x38U, 0xa3U, 0x72U,
        0x53U, 0xabU, 0xcaU, 0xd3U, 0x50U, 0x96U, 0xb8U, 0x3aU,
        0x1eU, 0x3dU, 0xbdU, 0xd9U, 0x15U, 0x4bU, 0x5dU, 0x7eU,
        0x02U, 0x1aU, 0x50U, 0x73U, 0xa8U, 0xc5U, 0x8fU, 0xbdU,
        0x3eU, 0xeaU, 0xf5U, 0xdcU, 0x08U, 0xf7U, 0x2dU, 0x38U
    };
    static const uint8_t ml768_m[32] = {
        0x45U, 0xedU, 0xa3U, 0x60U, 0x19U, 0x3dU, 0xf0U, 0x5bU,
        0x04U, 0x6dU, 0x8eU, 0x2dU, 0x95U, 0xe7U, 0x3dU, 0xa1U,
        0x1eU, 0xeeU, 0xc8U, 0x0cU, 0xa6U, 0xf3U, 0x30U, 0x91U,
        0x15U, 0xacU, 0xa0U, 0x5fU, 0x6cU, 0x1fU, 0x5aU, 0x42U
    };
    static const uint8_t ml768_ss_exp[32] = {
        0x2aU, 0xb5U, 0xc8U, 0x32U, 0x21U, 0xe5U, 0xc3U, 0x4aU,
        0xf9U, 0xf6U, 0x31U, 0x1eU, 0xeeU, 0xe7U, 0x7dU, 0xabU,
        0x3aU, 0x5cU, 0x00U, 0x8eU, 0xf4U, 0xe8U, 0x19U, 0x92U,
        0x1dU, 0xb4U, 0x20U, 0x7cU, 0xc5U, 0x84U, 0xb8U, 0x8eU
    };
    static const uint8_t ml768_rej_exp[32] = {
        0x50U, 0xfaU, 0x3bU, 0xd6U, 0x97U, 0xb6U, 0x13U, 0x7bU,
        0x27U, 0xb9U, 0x2fU, 0xe4U, 0x6dU, 0x33U, 0x08U, 0x5dU,
        0x90U, 0xc7U, 0x3eU, 0x75U, 0x68U, 0x53U, 0x57U, 0x4eU,
        0x81U, 0x9dU, 0x79U, 0x2eU, 0xe9U, 0x6fU, 0x1fU, 0x04U
    };

    /* ML-KEM-1024 Vector #0 */
    static const uint8_t ml1024_seed[64] = {
        0x72U, 0xe4U, 0x72U, 0x75U, 0x24U, 0x69U, 0x20U, 0x04U,
        0x24U, 0x8cU, 0xdeU, 0x8cU, 0x11U, 0xc3U, 0x43U, 0xadU,
        0x90U, 0x51U, 0xe0U, 0xdcU, 0xdaU, 0x6dU, 0xadU, 0x16U,
        0x0cU, 0xf7U, 0x22U, 0x6dU, 0xb1U, 0xd0U, 0xceU, 0xd6U,
        0x5aU, 0x0fU, 0xbaU, 0xedU, 0x00U, 0x81U, 0x9dU, 0xffU,
        0x58U, 0xf4U, 0xb7U, 0x27U, 0xc5U, 0x3dU, 0x1cU, 0x46U,
        0xc8U, 0x3aU, 0x9bU, 0xdbU, 0x68U, 0x44U, 0x61U, 0x83U,
        0xb9U, 0xf5U, 0x0eU, 0xccU, 0x75U, 0x9fU, 0x59U, 0x37U
    };
    static const uint8_t ml1024_m[32] = {
        0x01U, 0x2aU, 0x2aU, 0x52U, 0xe7U, 0x76U, 0x99U, 0x37U,
        0x85U, 0x80U, 0xafU, 0xefU, 0xdbU, 0xc2U, 0xc2U, 0x96U,
        0x50U, 0xfeU, 0x6bU, 0x45U, 0x71U, 0xf1U, 0xa6U, 0x66U,
        0x09U, 0x7fU, 0xf3U, 0xc6U, 0x81U, 0xb6U, 0x2dU, 0xccU
    };
    static const uint8_t ml1024_ss_exp[32] = {
        0x2eU, 0x29U, 0x87U, 0xe2U, 0xe3U, 0x65U, 0x56U, 0xd3U,
        0x64U, 0xf2U, 0x9fU, 0x10U, 0x74U, 0x68U, 0x0eU, 0x73U,
        0x65U, 0x39U, 0x02U, 0xe3U, 0xdcU, 0xe5U, 0x6fU, 0xbbU,
        0x94U, 0x90U, 0xe1U, 0xebU, 0xd6U, 0xccU, 0xfbU, 0xfdU
    };
    static const uint8_t ml1024_rej_exp[32] = {
        0xf3U, 0xeeU, 0xa0U, 0x90U, 0xa4U, 0xc1U, 0x60U, 0x6dU,
        0x17U, 0x82U, 0x27U, 0xc0U, 0x28U, 0xc9U, 0x7dU, 0x75U,
        0x01U, 0x90U, 0x43U, 0x7bU, 0x0cU, 0x93U, 0x74U, 0xafU,
        0x0cU, 0xd7U, 0x9cU, 0xf2U, 0xe5U, 0xafU, 0xb3U, 0x4bU
    };

    /* OHQC-OML-1 Vector #0 */
    static const uint8_t oml1_seed[96] = {
        0x6aU, 0x3fU, 0xe5U, 0xf4U, 0x54U, 0x1dU, 0xd3U, 0x21U,
        0x93U, 0x69U, 0x66U, 0xe1U, 0x9eU, 0x15U, 0x6aU, 0xf4U,
        0xdaU, 0xcdU, 0xddU, 0x16U, 0x3dU, 0x2fU, 0x52U, 0xdbU,
        0x6bU, 0xdeU, 0x91U, 0x85U, 0x91U, 0xa9U, 0xbdU, 0x1eU,
        0xd8U, 0xb6U, 0xdcU, 0xadU, 0x03U, 0x4dU, 0x48U, 0x09U,
        0xffU, 0xf5U, 0x7bU, 0xd7U, 0x3fU, 0x31U, 0x6fU, 0x77U,
        0x4eU, 0xb9U, 0x17U, 0x53U, 0x23U, 0x6eU, 0x65U, 0xbdU,
        0x78U, 0x22U, 0xc0U, 0xe8U, 0x33U, 0x6eU, 0xc1U, 0xbdU,
        0x60U, 0x99U, 0x85U, 0x2dU, 0x36U, 0x04U, 0x9cU, 0x48U,
        0xcbU, 0x5fU, 0x57U, 0x77U, 0xdeU, 0xd5U, 0x70U, 0xffU,
        0xdfU, 0xc1U, 0xa1U, 0x73U, 0x9dU, 0xa6U, 0xeaU, 0x0bU,
        0xb8U, 0xadU, 0x30U, 0xa3U, 0x85U, 0x4aU, 0x7aU, 0x6eU
    };
    static const uint8_t oml1_coins[64] = {
        0x75U, 0x78U, 0xd2U, 0x2fU, 0x44U, 0x5aU, 0x7cU, 0x20U,
        0x35U, 0x18U, 0xebU, 0x26U, 0x2aU, 0xcdU, 0x0fU, 0x7eU,
        0xe9U, 0xb1U, 0x5dU, 0x6fU, 0x51U, 0xafU, 0x33U, 0x84U,
        0xcdU, 0xeeU, 0xafU, 0xe9U, 0xc8U, 0x63U, 0x1aU, 0xbfU,
        0x82U, 0x19U, 0x26U, 0xebU, 0x9dU, 0xdcU, 0x53U, 0xdbU,
        0x59U, 0xf3U, 0xf6U, 0xabU, 0xe4U, 0xd4U, 0xaeU, 0xd6U,
        0x85U, 0xf4U, 0xc3U, 0x39U, 0xfaU, 0x5bU, 0x82U, 0x2fU,
        0xb4U, 0xf9U, 0x1cU, 0x75U, 0xe0U, 0x37U, 0x5cU, 0x97U
    };
    static const uint8_t oml1_ss_exp[32] = {
        0x91U, 0x5cU, 0xf8U, 0x23U, 0x38U, 0xfcU, 0x62U, 0xceU,
        0xd9U, 0x50U, 0x0bU, 0xd6U, 0xc8U, 0x90U, 0xc4U, 0xf2U,
        0x07U, 0xa2U, 0x01U, 0x31U, 0xe5U, 0x79U, 0xceU, 0xfcU,
        0xe3U, 0xdbU, 0x6aU, 0xb3U, 0xa5U, 0xfaU, 0x8aU, 0xafU
    };
    static const uint8_t oml1_rej_ct1_exp[32] = {
        0x7dU, 0xbcU, 0x4aU, 0x58U, 0xdfU, 0xdaU, 0x7eU, 0x77U,
        0x55U, 0x75U, 0xf2U, 0x94U, 0x65U, 0x27U, 0x6eU, 0x2cU,
        0x53U, 0xd7U, 0x1bU, 0x7eU, 0x32U, 0xd7U, 0x30U, 0x28U,
        0xdeU, 0x79U, 0xd3U, 0xe5U, 0x5bU, 0x2aU, 0x9aU, 0x5fU
    };
    static const uint8_t oml1_rej_ct2_exp[32] = {
        0x84U, 0xb0U, 0x30U, 0xf4U, 0x20U, 0x12U, 0x81U, 0x47U,
        0x8dU, 0x92U, 0xb0U, 0xa3U, 0xe6U, 0x67U, 0xc2U, 0xb1U,
        0xc8U, 0x90U, 0x40U, 0xb6U, 0xf4U, 0x06U, 0x80U, 0x36U,
        0xb3U, 0x86U, 0x19U, 0x01U, 0x49U, 0xefU, 0x04U, 0x76U
    };

    uint8_t pk_buf[OHQC_OML1_PUBLIC_KEY_SIZE];
    uint8_t ct_buf[OHQC_OML1_CIPHERTEXT_SIZE];
    uint8_t dk_buf[OHQC_OML1_SECRET_KEY_SEED_SIZE];
    uint8_t ss_enc[32];
    uint8_t ss_dec[32];
    uint32_t fail = 0U;

    /* 1. Standalone ML-KEM-768 KAT #0 */
    if (ohqc_oml_mlkem768_keygen_derand(pk_buf, ml768_seed) != 0) {
        fail |= 1U;
    }
    if (ohqc_oml_mlkem768_encaps_derand(ct_buf, ss_enc, pk_buf, ml768_m) != 0) {
        fail |= 1U;
    }
    fail |= (1U - ohqc_oml_ct_eq(ss_enc, ml768_ss_exp, 32U));
    if (ohqc_oml_mlkem768_decaps_seed(ss_dec, ct_buf, ml768_seed) != 0) {
        fail |= 1U;
    }
    fail |= (1U - ohqc_oml_ct_eq(ss_dec, ml768_ss_exp, 32U));
    ct_buf[0] ^= 0x01U;
    if (ohqc_oml_mlkem768_decaps_seed(ss_dec, ct_buf, ml768_seed) != 0) {
        fail |= 1U;
    }
    fail |= (1U - ohqc_oml_ct_eq(ss_dec, ml768_rej_exp, 32U));

    /* 2. Standalone ML-KEM-1024 KAT #0 */
    if (ohqc_oml_mlkem1024_keygen_derand(pk_buf, ml1024_seed) != 0) {
        fail |= 1U;
    }
    if (ohqc_oml_mlkem1024_encaps_derand(ct_buf, ss_enc, pk_buf, ml1024_m) != 0) {
        fail |= 1U;
    }
    fail |= (1U - ohqc_oml_ct_eq(ss_enc, ml1024_ss_exp, 32U));
    if (ohqc_oml_mlkem1024_decaps_seed(ss_dec, ct_buf, ml1024_seed) != 0) {
        fail |= 1U;
    }
    fail |= (1U - ohqc_oml_ct_eq(ss_dec, ml1024_ss_exp, 32U));
    ct_buf[0] ^= 0x01U;
    if (ohqc_oml_mlkem1024_decaps_seed(ss_dec, ct_buf, ml1024_seed) != 0) {
        fail |= 1U;
    }
    fail |= (1U - ohqc_oml_ct_eq(ss_dec, ml1024_rej_exp, 32U));

    /* 3. OHQC-OML-1 KAT #0 + dual tamper implicit rejection */
    if (ohqc_oml1_keygen_derand(pk_buf, dk_buf, oml1_seed) != 0) {
        fail |= 1U;
    }
    if (ohqc_oml1_encaps_derand(ct_buf, ss_enc, pk_buf, oml1_coins) != 0) {
        fail |= 1U;
    }
    fail |= (1U - ohqc_oml_ct_eq(ss_enc, oml1_ss_exp, 32U));
    if (ohqc_oml1_decaps_seed(ss_dec, ct_buf, dk_buf) != 0) {
        fail |= 1U;
    }
    fail |= (1U - ohqc_oml_ct_eq(ss_dec, oml1_ss_exp, 32U));

    ct_buf[0] ^= 0x01U;
    if (ohqc_oml1_decaps_seed(ss_dec, ct_buf, dk_buf) != 0) {
        fail |= 1U;
    }
    fail |= (1U - ohqc_oml_ct_eq(ss_dec, oml1_rej_ct1_exp, 32U));
    ct_buf[0] ^= 0x01U;

    ct_buf[OHQC_OML1_OHQC_CT_SIZE] ^= 0x01U;
    if (ohqc_oml1_decaps_seed(ss_dec, ct_buf, dk_buf) != 0) {
        fail |= 1U;
    }
    fail |= (1U - ohqc_oml_ct_eq(ss_dec, oml1_rej_ct2_exp, 32U));

    ohqc_oml_secure_wipe(pk_buf, sizeof(pk_buf));
    ohqc_oml_secure_wipe(ct_buf, sizeof(ct_buf));
    ohqc_oml_secure_wipe(dk_buf, sizeof(dk_buf));
    ohqc_oml_secure_wipe(ss_enc, sizeof(ss_enc));
    ohqc_oml_secure_wipe(ss_dec, sizeof(ss_dec));

    return fail;
}

int ohqc_oml_selftest(void) {
    uint32_t fail = (ohqc_selftest() == 0) ? 0U : 1U;
    fail |= selftest_oml_primitives();
    ohqc_oml_wipe_selftest_stack();
    ohqc_oml_clobber_scratch_regs();
    return (fail == 0U) ? 0 : -1;
}
