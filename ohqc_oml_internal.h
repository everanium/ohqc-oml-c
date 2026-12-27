/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#ifndef OHQC_OML_INTERNAL_H
#define OHQC_OML_INTERNAL_H

#include "ohqc_oml.h"
#include <string.h>

#if !defined(OHQC_API)
#if defined(_WIN32) || defined(__CYGWIN__)
#define OHQC_API
#elif (defined(__GNUC__) && __GNUC__ >= 4) || defined(__clang__)
#define OHQC_API __attribute__((visibility("hidden")))
#else
#define OHQC_API
#endif
#endif

#if defined(__has_include)
#if __has_include("ohqc.h")
#include "ohqc.h"
#elif __has_include("../ohqc-c/ohqc.h")
#include "../ohqc-c/ohqc.h"
#else
#include "ohqc.h"
#endif
#else
#include "ohqc.h"
#endif

#ifndef __has_attribute
#define __has_attribute(x) 0
#endif

#ifndef __has_feature
#define __has_feature(x) 0
#endif

#if __has_feature(memory_sanitizer)
#include <sanitizer/msan_interface.h>
#define OHQC_OML_MSAN_UNPOISON(p, n) __msan_unpoison((p), (n))
#else
#define OHQC_OML_MSAN_UNPOISON(p, n) ((void)(p), (void)(n))
#endif

#if defined(_MSC_VER)
#include <intrin.h>
#ifndef InterlockedCompareExchange
#define InterlockedCompareExchange _InterlockedCompareExchange
#endif
#define OHQC_OML_ALIGN64 __declspec(align(64))
#define OHQC_OML_NOINLINE __declspec(noinline)
#define OHQC_OML_ALWAYS_INLINE __forceinline
#define OHQC_OML_NO_STACK_PROTECTOR __declspec(safebuffers)
#define OHQC_OML_INTERNAL
#elif defined(__clang__)
#define OHQC_OML_ALIGN64 __attribute__((aligned(64)))
#define OHQC_OML_ALWAYS_INLINE inline __attribute__((always_inline))
#if __has_attribute(noipa)
#define OHQC_OML_NOINLINE __attribute__((noinline, noipa))
#else
#define OHQC_OML_NOINLINE __attribute__((noinline))
#endif
#if __has_attribute(no_stack_protector)
#define OHQC_OML_NO_STACK_PROTECTOR __attribute__((no_stack_protector))
#else
#define OHQC_OML_NO_STACK_PROTECTOR
#endif
#if defined(__ELF__)
#define OHQC_OML_INTERNAL __attribute__((visibility("hidden")))
#else
#define OHQC_OML_INTERNAL
#endif
#elif defined(__GNUC__)
#define OHQC_OML_ALIGN64 __attribute__((aligned(64)))
#define OHQC_OML_ALWAYS_INLINE inline __attribute__((always_inline))
#if __has_attribute(noipa) || (__GNUC__ >= 8)
#define OHQC_OML_NOINLINE __attribute__((noinline, noipa))
#else
#define OHQC_OML_NOINLINE __attribute__((noinline, noclone))
#endif
#if __has_attribute(no_stack_protector)
#define OHQC_OML_NO_STACK_PROTECTOR __attribute__((no_stack_protector))
#elif __GNUC__ >= 11
#define OHQC_OML_NO_STACK_PROTECTOR __attribute__((no_stack_protector))
#else
#define OHQC_OML_NO_STACK_PROTECTOR
#endif
#if defined(__ELF__)
#define OHQC_OML_INTERNAL __attribute__((visibility("hidden")))
#else
#define OHQC_OML_INTERNAL
#endif
#else
#define OHQC_OML_ALIGN64
#define OHQC_OML_NOINLINE
#define OHQC_OML_ALWAYS_INLINE inline
#define OHQC_OML_NO_STACK_PROTECTOR
#define OHQC_OML_INTERNAL
#endif

/* Prevents interprocedural argument promotion of const pointer parameters. */
#if defined(__GNUC__) || defined(__clang__)
#define OHQC_OML_OPAQUE_PTR(p) __asm__ __volatile__("" : : "r"(p) : "memory")
#else
#define OHQC_OML_OPAQUE_PTR(p) ((void)(p))
#endif

/* Compiler memory barrier to prevent dead-store elimination and reordering. */
static inline void ohqc_oml_compiler_barrier(void) {
#if defined(__GNUC__) || defined(__clang__)
    __asm__ __volatile__("" : : : "memory");
#elif defined(_MSC_VER)
    _ReadWriteBarrier();
#endif
}

/* Fast DSE-resistant buffer zeroization. */
static inline void ohqc_oml_secure_wipe(void *ptr, size_t len) {
    if (ptr == NULL || len == 0U) {
        return;
    }
#if defined(__GNUC__) || defined(__clang__)
    memset(ptr, 0, len);
    __asm__ __volatile__("" : : "r"(ptr) : "memory");
#else
    {
        volatile uint8_t *p = (volatile uint8_t *)ptr;
        size_t i;
        for (i = 0U; i < len; i++) {
            p[i] = 0U;
        }
    }
#if defined(_MSC_VER)
    _ReadWriteBarrier();
#endif
#endif
}

/* =========================================================================
 * Endianness & Constant-Time Helpers
 * ========================================================================= */

#ifndef OHQC_OML_IS_LITTLE_ENDIAN
#if defined(__BYTE_ORDER__) && defined(__ORDER_BIG_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_BIG_ENDIAN__)
#define OHQC_OML_IS_LITTLE_ENDIAN 0
#elif defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
#define OHQC_OML_IS_LITTLE_ENDIAN 1
#elif defined(__s390__) || defined(__s390x__) || defined(__MIPSEB__) || defined(__ARMEB__)
#define OHQC_OML_IS_LITTLE_ENDIAN 0
#elif defined(__x86_64__) || defined(_M_X64) || defined(__i386__) || defined(_M_IX86) || \
      defined(__aarch64__) || defined(_M_ARM64) || defined(__ARMEL__) || defined(__MIPSEL__) || defined(__riscv)
#define OHQC_OML_IS_LITTLE_ENDIAN 1
#else
#define OHQC_OML_IS_LITTLE_ENDIAN 0
#endif
#endif

static inline uint32_t ohqc_oml_load_le32(const uint8_t *p) {
#if OHQC_OML_IS_LITTLE_ENDIAN
    uint32_t v;
#if defined(__GNUC__) || defined(__clang__)
    __builtin_memcpy(&v, p, sizeof(v));
#else
    memcpy(&v, p, sizeof(v));
#endif
    return v;
#else
    return ((uint32_t)p[0]) |
           ((uint32_t)p[1] << 8U) |
           ((uint32_t)p[2] << 16U) |
           ((uint32_t)p[3] << 24U);
#endif
}

static inline void ohqc_oml_store_le32(uint8_t *p, uint32_t v) {
#if OHQC_OML_IS_LITTLE_ENDIAN
#if defined(__GNUC__) || defined(__clang__)
    __builtin_memcpy(p, &v, sizeof(v));
#else
    memcpy(p, &v, sizeof(v));
#endif
#else
    p[0] = (uint8_t)(v);
    p[1] = (uint8_t)(v >> 8U);
    p[2] = (uint8_t)(v >> 16U);
    p[3] = (uint8_t)(v >> 24U);
#endif
}

static inline uint64_t ohqc_oml_load_le64(const uint8_t *p) {
#if OHQC_OML_IS_LITTLE_ENDIAN
    uint64_t v;
#if defined(__GNUC__) || defined(__clang__)
    __builtin_memcpy(&v, p, sizeof(v));
#else
    memcpy(&v, p, sizeof(v));
#endif
    return v;
#else
    return ((uint64_t)p[0]) |
           ((uint64_t)p[1] << 8U) |
           ((uint64_t)p[2] << 16U) |
           ((uint64_t)p[3] << 24U) |
           ((uint64_t)p[4] << 32U) |
           ((uint64_t)p[5] << 40U) |
           ((uint64_t)p[6] << 48U) |
           ((uint64_t)p[7] << 56U);
#endif
}

static inline void ohqc_oml_store_le64(uint8_t *p, uint64_t v) {
#if OHQC_OML_IS_LITTLE_ENDIAN
#if defined(__GNUC__) || defined(__clang__)
    __builtin_memcpy(p, &v, sizeof(v));
#else
    memcpy(p, &v, sizeof(v));
#endif
#else
    p[0] = (uint8_t)(v);
    p[1] = (uint8_t)(v >> 8U);
    p[2] = (uint8_t)(v >> 16U);
    p[3] = (uint8_t)(v >> 24U);
    p[4] = (uint8_t)(v >> 32U);
    p[5] = (uint8_t)(v >> 40U);
    p[6] = (uint8_t)(v >> 48U);
    p[7] = (uint8_t)(v >> 56U);
#endif
}

static inline uint64_t ohqc_oml_rotl64(uint64_t x, unsigned int r) {
    r &= 63U;
    if (r == 0U) {
        return x;
    }
    return (x << r) | (x >> (64U - r));
}

static inline uint64_t ohqc_oml_rotr64(uint64_t x, unsigned int r) {
    r &= 63U;
    if (r == 0U) {
        return x;
    }
    return (x >> r) | (x << (64U - r));
}

/* Constant-time byte array equality check (returns 1U if equal, 0U otherwise). */
static inline uint32_t ohqc_oml_ct_eq(const uint8_t *a, const uint8_t *b, size_t len) {
    uint64_t diff = 0ULL;
    size_t i = 0U;
    for (; i + 8U <= len; i += 8U) {
        diff |= ohqc_oml_load_le64(&a[i]) ^ ohqc_oml_load_le64(&b[i]);
    }
    for (; i < len; i++) {
        diff |= (uint64_t)(a[i] ^ b[i]);
    }
    return (uint32_t)(1ULL & (~(diff | (0ULL - diff)) >> 63U));
}

/* Constant-time byte array equality mask (returns 0xFFU if equal, 0x00U otherwise). */
static inline uint8_t ohqc_oml_ct_eq_mask(const uint8_t *a, const uint8_t *b, size_t len) {
    return (uint8_t)(0U - ohqc_oml_ct_eq(a, b, len));
}

/* =========================================================================
 * Scratch Register Scrubbing Helper
 * ========================================================================= */

static inline void ohqc_oml_clobber_scratch_regs(void) {
#if (defined(__GNUC__) || defined(__clang__)) && (defined(__x86_64__) || defined(_M_X64))
#if !defined(OHQC_OML_FORCE_PORTABLE) && !defined(OHQC_OML_PUREC_ONLY)
    if (ohqc_oml_tier_supported(OHQC_OML_TIER_AVX512)) {
        __asm__ __volatile__(
            "vpxor %%xmm0, %%xmm0, %%xmm0\n\t"
            "vpxor %%xmm1, %%xmm1, %%xmm1\n\t"
            "vpxor %%xmm2, %%xmm2, %%xmm2\n\t"
            "vpxor %%xmm3, %%xmm3, %%xmm3\n\t"
            "vpxor %%xmm4, %%xmm4, %%xmm4\n\t"
            "vpxor %%xmm5, %%xmm5, %%xmm5\n\t"
#if !defined(_WIN32) && !defined(__CYGWIN__)
            "vpxor %%xmm6, %%xmm6, %%xmm6\n\t"
            "vpxor %%xmm7, %%xmm7, %%xmm7\n\t"
            "vpxor %%xmm8, %%xmm8, %%xmm8\n\t"
            "vpxor %%xmm9, %%xmm9, %%xmm9\n\t"
            "vpxor %%xmm10, %%xmm10, %%xmm10\n\t"
            "vpxor %%xmm11, %%xmm11, %%xmm11\n\t"
            "vpxor %%xmm12, %%xmm12, %%xmm12\n\t"
            "vpxor %%xmm13, %%xmm13, %%xmm13\n\t"
            "vpxor %%xmm14, %%xmm14, %%xmm14\n\t"
            "vpxor %%xmm15, %%xmm15, %%xmm15\n\t"
#endif
            "vpxord %%zmm16, %%zmm16, %%zmm16\n\t"
            "vpxord %%zmm17, %%zmm17, %%zmm17\n\t"
            "vpxord %%zmm18, %%zmm18, %%zmm18\n\t"
            "vpxord %%zmm19, %%zmm19, %%zmm19\n\t"
            "vpxord %%zmm20, %%zmm20, %%zmm20\n\t"
            "vpxord %%zmm21, %%zmm21, %%zmm21\n\t"
            "vpxord %%zmm22, %%zmm22, %%zmm22\n\t"
            "vpxord %%zmm23, %%zmm23, %%zmm23\n\t"
            "vpxord %%zmm24, %%zmm24, %%zmm24\n\t"
            "vpxord %%zmm25, %%zmm25, %%zmm25\n\t"
            "vpxord %%zmm26, %%zmm26, %%zmm26\n\t"
            "vpxord %%zmm27, %%zmm27, %%zmm27\n\t"
            "vpxord %%zmm28, %%zmm28, %%zmm28\n\t"
            "vpxord %%zmm29, %%zmm29, %%zmm29\n\t"
            "vpxord %%zmm30, %%zmm30, %%zmm30\n\t"
            "vpxord %%zmm31, %%zmm31, %%zmm31\n\t"
            "kxorw %%k1, %%k1, %%k1\n\t"
            "kxorw %%k2, %%k2, %%k2\n\t"
            "kxorw %%k3, %%k3, %%k3\n\t"
            "kxorw %%k4, %%k4, %%k4\n\t"
            "kxorw %%k5, %%k5, %%k5\n\t"
            "kxorw %%k6, %%k6, %%k6\n\t"
            "kxorw %%k7, %%k7, %%k7\n\t"
            "vzeroupper\n\t"
#if !defined(_WIN32) && !defined(__CYGWIN__)
            "xorl %%esi, %%esi\n\t"
            "xorl %%edi, %%edi\n\t"
#endif
            "xorl %%eax, %%eax\n\t"
            "xorl %%ecx, %%ecx\n\t"
            "xorl %%edx, %%edx\n\t"
            "xorl %%r8d, %%r8d\n\t"
            "xorl %%r9d, %%r9d\n\t"
            "xorl %%r10d, %%r10d\n\t"
            "xorl %%r11d, %%r11d"
            :
            :
            : "rax", "rcx", "rdx", "r8", "r9", "r10", "r11",
              "xmm0", "xmm1", "xmm2", "xmm3", "xmm4", "xmm5",
#if !defined(_WIN32) && !defined(__CYGWIN__)
              "rsi", "rdi",
              "xmm6", "xmm7", "xmm8", "xmm9", "xmm10",
              "xmm11", "xmm12", "xmm13", "xmm14", "xmm15",
#endif
              "cc", "memory");
        return;
    }
    if (ohqc_oml_tier_supported(OHQC_OML_TIER_AVX2)) {
        __asm__ __volatile__(
            "vpxor %%xmm0, %%xmm0, %%xmm0\n\t"
            "vpxor %%xmm1, %%xmm1, %%xmm1\n\t"
            "vpxor %%xmm2, %%xmm2, %%xmm2\n\t"
            "vpxor %%xmm3, %%xmm3, %%xmm3\n\t"
            "vpxor %%xmm4, %%xmm4, %%xmm4\n\t"
            "vpxor %%xmm5, %%xmm5, %%xmm5\n\t"
#if !defined(_WIN32) && !defined(__CYGWIN__)
            "vpxor %%xmm6, %%xmm6, %%xmm6\n\t"
            "vpxor %%xmm7, %%xmm7, %%xmm7\n\t"
            "vpxor %%xmm8, %%xmm8, %%xmm8\n\t"
            "vpxor %%xmm9, %%xmm9, %%xmm9\n\t"
            "vpxor %%xmm10, %%xmm10, %%xmm10\n\t"
            "vpxor %%xmm11, %%xmm11, %%xmm11\n\t"
            "vpxor %%xmm12, %%xmm12, %%xmm12\n\t"
            "vpxor %%xmm13, %%xmm13, %%xmm13\n\t"
            "vpxor %%xmm14, %%xmm14, %%xmm14\n\t"
            "vpxor %%xmm15, %%xmm15, %%xmm15\n\t"
#endif
            "vzeroupper\n\t"
#if !defined(_WIN32) && !defined(__CYGWIN__)
            "xorl %%esi, %%esi\n\t"
            "xorl %%edi, %%edi\n\t"
#endif
            "xorl %%eax, %%eax\n\t"
            "xorl %%ecx, %%ecx\n\t"
            "xorl %%edx, %%edx\n\t"
            "xorl %%r8d, %%r8d\n\t"
            "xorl %%r9d, %%r9d\n\t"
            "xorl %%r10d, %%r10d\n\t"
            "xorl %%r11d, %%r11d"
            :
            :
            : "rax", "rcx", "rdx", "r8", "r9", "r10", "r11",
              "xmm0", "xmm1", "xmm2", "xmm3", "xmm4", "xmm5",
#if !defined(_WIN32) && !defined(__CYGWIN__)
              "rsi", "rdi",
              "xmm6", "xmm7", "xmm8", "xmm9", "xmm10",
              "xmm11", "xmm12", "xmm13", "xmm14", "xmm15",
#endif
              "cc", "memory");
        return;
    }
#endif
    __asm__ __volatile__(
        "pxor %%xmm0, %%xmm0\n\t"
        "pxor %%xmm1, %%xmm1\n\t"
        "pxor %%xmm2, %%xmm2\n\t"
        "pxor %%xmm3, %%xmm3\n\t"
        "pxor %%xmm4, %%xmm4\n\t"
        "pxor %%xmm5, %%xmm5\n\t"
#if !defined(_WIN32) && !defined(__CYGWIN__)
        "pxor %%xmm6, %%xmm6\n\t"
        "pxor %%xmm7, %%xmm7\n\t"
        "pxor %%xmm8, %%xmm8\n\t"
        "pxor %%xmm9, %%xmm9\n\t"
        "pxor %%xmm10, %%xmm10\n\t"
        "pxor %%xmm11, %%xmm11\n\t"
        "pxor %%xmm12, %%xmm12\n\t"
        "pxor %%xmm13, %%xmm13\n\t"
        "pxor %%xmm14, %%xmm14\n\t"
        "pxor %%xmm15, %%xmm15\n\t"
#endif
#if !defined(_WIN32) && !defined(__CYGWIN__)
        "xorl %%esi, %%esi\n\t"
        "xorl %%edi, %%edi\n\t"
#endif
        "xorl %%eax, %%eax\n\t"
        "xorl %%ecx, %%ecx\n\t"
        "xorl %%edx, %%edx\n\t"
        "xorl %%r8d, %%r8d\n\t"
        "xorl %%r9d, %%r9d\n\t"
        "xorl %%r10d, %%r10d\n\t"
        "xorl %%r11d, %%r11d"
        :
        :
        : "rax", "rcx", "rdx", "r8", "r9", "r10", "r11",
          "xmm0", "xmm1", "xmm2", "xmm3", "xmm4", "xmm5",
#if !defined(_WIN32) && !defined(__CYGWIN__)
          "rsi", "rdi",
          "xmm6", "xmm7", "xmm8", "xmm9", "xmm10",
          "xmm11", "xmm12", "xmm13", "xmm14", "xmm15",
#endif
          "cc", "memory");
#elif (defined(__GNUC__) || defined(__clang__)) && (defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64))
    __asm__ __volatile__(
        "eor v0.16b, v0.16b, v0.16b\n\t"
        "eor v1.16b, v1.16b, v1.16b\n\t"
        "eor v2.16b, v2.16b, v2.16b\n\t"
        "eor v3.16b, v3.16b, v3.16b\n\t"
        "eor v4.16b, v4.16b, v4.16b\n\t"
        "eor v5.16b, v5.16b, v5.16b\n\t"
        "eor v6.16b, v6.16b, v6.16b\n\t"
        "eor v7.16b, v7.16b, v7.16b\n\t"
        "ins v8.d[1], xzr\n\t"
        "ins v9.d[1], xzr\n\t"
        "ins v10.d[1], xzr\n\t"
        "ins v11.d[1], xzr\n\t"
        "ins v12.d[1], xzr\n\t"
        "ins v13.d[1], xzr\n\t"
        "ins v14.d[1], xzr\n\t"
        "ins v15.d[1], xzr\n\t"
        "eor v16.16b, v16.16b, v16.16b\n\t"
        "eor v17.16b, v17.16b, v17.16b\n\t"
        "eor v18.16b, v18.16b, v18.16b\n\t"
        "eor v19.16b, v19.16b, v19.16b\n\t"
        "eor v20.16b, v20.16b, v20.16b\n\t"
        "eor v21.16b, v21.16b, v21.16b\n\t"
        "eor v22.16b, v22.16b, v22.16b\n\t"
        "eor v23.16b, v23.16b, v23.16b\n\t"
        "eor v24.16b, v24.16b, v24.16b\n\t"
        "eor v25.16b, v25.16b, v25.16b\n\t"
        "eor v26.16b, v26.16b, v26.16b\n\t"
        "eor v27.16b, v27.16b, v27.16b\n\t"
        "eor v28.16b, v28.16b, v28.16b\n\t"
        "eor v29.16b, v29.16b, v29.16b\n\t"
        "eor v30.16b, v30.16b, v30.16b\n\t"
        "eor v31.16b, v31.16b, v31.16b\n\t"
        "mov x0, xzr\n\t"
        "mov x1, xzr\n\t"
        "mov x2, xzr\n\t"
        "mov x3, xzr\n\t"
        "mov x4, xzr\n\t"
        "mov x5, xzr\n\t"
        "mov x6, xzr\n\t"
        "mov x7, xzr\n\t"
        "mov x8, xzr\n\t"
        "mov x9, xzr\n\t"
        "mov x10, xzr\n\t"
        "mov x11, xzr\n\t"
        "mov x12, xzr\n\t"
        "mov x13, xzr\n\t"
        "mov x14, xzr\n\t"
        "mov x15, xzr\n\t"
        "mov x16, xzr\n\t"
        "mov x17, xzr"
#if !defined(__APPLE__) && !defined(_WIN32) && !defined(__ANDROID__) && !defined(__Fuchsia__)
        "\n\tmov x18, xzr"
#endif
        :
        :
        : "x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7", "x8",
          "x9", "x10", "x11", "x12", "x13", "x14", "x15", "x16", "x17",
#if !defined(__APPLE__) && !defined(_WIN32) && !defined(__ANDROID__) && !defined(__Fuchsia__)
          "x18",
#endif
          "v0", "v1", "v2", "v3", "v4", "v5", "v6", "v7",
          "v16", "v17", "v18", "v19", "v20", "v21", "v22", "v23",
          "v24", "v25", "v26", "v27", "v28", "v29", "v30", "v31",
          "memory");
#else
    ohqc_oml_compiler_barrier();
#endif
}

/* =========================================================================
 * Internal Constants (constants.c)
 * ========================================================================= */

extern OHQC_OML_ALIGN64 const int16_t ohqc_oml_mlkem_zetas[128] OHQC_OML_INTERNAL;
extern OHQC_OML_ALIGN64 const int16_t ohqc_oml_mlkem_gammas[128] OHQC_OML_INTERNAL;
extern OHQC_OML_ALIGN64 const uint64_t ohqc_oml_keccak_rc[24] OHQC_OML_INTERNAL;

/* =========================================================================
 * CPU Detection (cpu.c, cpu_amd64.c, cpu_arm64.c, cpu_other.c)
 * ========================================================================= */

OHQC_OML_INTERNAL ohqc_oml_tier_t ohqc_oml_detect_hardware_tier(void);
OHQC_OML_INTERNAL bool ohqc_oml_check_tier_supported(ohqc_oml_tier_t tier);
OHQC_OML_INTERNAL bool ohqc_oml_cpu_has_pclmul(void);
OHQC_OML_INTERNAL bool ohqc_oml_cpu_has_avx2(void);
OHQC_OML_INTERNAL bool ohqc_oml_cpu_has_avx512(void);
OHQC_OML_INTERNAL bool ohqc_oml_cpu_has_arm64_pmull(void);

#if defined(_MSC_VER)
extern volatile long ohqc_oml_g_active_tier;
#elif defined(__GNUC__) || defined(__clang__)
extern int ohqc_oml_g_active_tier OHQC_OML_INTERNAL;
#else
extern volatile int ohqc_oml_g_active_tier;
#endif

static inline ohqc_oml_tier_t ohqc_oml_active_tier(void) {
#if defined(_MSC_VER)
    long v = InterlockedCompareExchange((volatile long *)&ohqc_oml_g_active_tier, 0, 0);
    return (v == 0) ? ohqc_oml_tier_code() : (ohqc_oml_tier_t)v;
#elif defined(__GNUC__) || defined(__clang__)
    int v = __atomic_load_n(&ohqc_oml_g_active_tier, __ATOMIC_ACQUIRE);
    return (v == 0) ? ohqc_oml_tier_code() : (ohqc_oml_tier_t)v;
#else
    return ohqc_oml_tier_code();
#endif
}

/* =========================================================================
 * FIPS 202 Sponge Primitives (ohqc_oml_purec.c)
 * ========================================================================= */

#define OHQC_OML_SHAKE128_RATE 168U
#define OHQC_OML_SHAKE256_RATE 136U
#define OHQC_OML_SHA3_256_RATE 136U
#define OHQC_OML_SHA3_512_RATE 72U

typedef struct {
    uint64_t state[25];
    uint8_t buf[OHQC_OML_SHAKE128_RATE];
    size_t rate;
    size_t pos;
    uint8_t dom_pad;
    int finalized;
} ohqc_oml_sponge_ctx_t;

OHQC_OML_INTERNAL void ohqc_oml_sponge_init(ohqc_oml_sponge_ctx_t *ctx, size_t rate, uint8_t dom_pad);
OHQC_OML_INTERNAL void ohqc_oml_sponge_absorb(ohqc_oml_sponge_ctx_t *ctx, const uint8_t *in, size_t in_len);
OHQC_OML_INTERNAL void ohqc_oml_sponge_finalize(ohqc_oml_sponge_ctx_t *ctx);
OHQC_OML_INTERNAL void ohqc_oml_sponge_squeeze(ohqc_oml_sponge_ctx_t *ctx, uint8_t *out, size_t out_len);
OHQC_OML_INTERNAL void ohqc_oml_sponge_zeroize(ohqc_oml_sponge_ctx_t *ctx);

OHQC_OML_INTERNAL void ohqc_oml_sha3_256(uint8_t out[32], const uint8_t *in, size_t in_len);
OHQC_OML_INTERNAL void ohqc_oml_sha3_512(uint8_t out[64], const uint8_t *in, size_t in_len);
OHQC_OML_INTERNAL void ohqc_oml_shake128(uint8_t *out, size_t out_len, const uint8_t *in, size_t in_len);
OHQC_OML_INTERNAL void ohqc_oml_shake256(uint8_t *out, size_t out_len, const uint8_t *in, size_t in_len);

/* =========================================================================
 * Portable Reference Implementations (ohqc_oml_purec.c)
 * Every int16_t[256] array across dispatch boundaries is in standard
 * FIPS 203 natural coefficient order 0..255 and normal domain (no R factor).
 *
 * Coefficient bounds contract across all tiers (purec, pclmul, avx2, avx512, arm64):
 * - ohqc_oml_ntt / invntt / polyvec_basemul_acc / encode12 (*_purec and *_dispatch):
 *   Precondition: input coefficients lie in [0, 3328] (hardware SIMD kernels
 *   remain overflow-free for |p[i]| <= 4096).
 *   Postcondition: output coefficients of ntt, invntt, polyvec_basemul_acc,
 *   cbd2, decode12_check, sample_ntt_x4, and prf_cbd2_x4 are canonical in [0, 3328].
 * - ohqc_oml_poly_normalize (*_purec and *_dispatch):
 *   Precondition: input coefficients lie in [-3328, 6657] (covering single
 *   additions or subtractions of canonical [0, 3328] polynomials).
 *   Postcondition: output coefficients are canonical in [0, 3328].
 * ========================================================================= */

OHQC_OML_INTERNAL void ohqc_oml_wipe_spill_stack_noinline(void);
static OHQC_OML_ALWAYS_INLINE void ohqc_oml_wipe_spill_stack(void) {
    ohqc_oml_clobber_scratch_regs();
    ohqc_oml_wipe_spill_stack_noinline();
    ohqc_oml_compiler_barrier();
}
OHQC_OML_INTERNAL void ohqc_oml_ntt_purec(int16_t p[256]);
OHQC_OML_INTERNAL void ohqc_oml_invntt_purec(int16_t p[256]);
OHQC_OML_INTERNAL void ohqc_oml_polyvec_basemul_acc_purec(
    int16_t r[256], const int16_t a[][256], const int16_t b[][256], size_t k);
OHQC_OML_INTERNAL void ohqc_oml_poly_normalize_purec(int16_t p[256]);
OHQC_OML_INTERNAL void ohqc_oml_cbd2_purec(int16_t r[256], const uint8_t buf[128]);
OHQC_OML_INTERNAL void ohqc_oml_encode12_purec(uint8_t out[384], const int16_t p[256]);
OHQC_OML_INTERNAL uint32_t ohqc_oml_decode12_check_purec(int16_t out[256], const uint8_t in[384]);
OHQC_OML_INTERNAL void ohqc_oml_sample_ntt_x4_purec(
    int16_t out[4][256], const uint8_t rho[32], const uint8_t coords[4][2]);
OHQC_OML_INTERNAL void ohqc_oml_prf_cbd2_x4_purec(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]);
OHQC_OML_INTERNAL void ohqc_oml_keccak_f1600_purec(uint64_t state[25]);
OHQC_OML_INTERNAL void ohqc_oml_xor_bytes_purec(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len);

/* =========================================================================
 * Architecture Dispatch Entrypoints (ohqc_oml_amd64.c, ohqc_oml_arm64.c, ohqc_oml_other.c)
 * ========================================================================= */

OHQC_OML_INTERNAL void ohqc_oml_ntt_dispatch(int16_t p[256]);
OHQC_OML_INTERNAL void ohqc_oml_invntt_dispatch(int16_t p[256]);
OHQC_OML_INTERNAL void ohqc_oml_polyvec_basemul_acc_dispatch(
    int16_t r[256], const int16_t a[][256], const int16_t b[][256], size_t k);
OHQC_OML_INTERNAL void ohqc_oml_poly_normalize_dispatch(int16_t p[256]);
OHQC_OML_INTERNAL void ohqc_oml_cbd2_dispatch(int16_t r[256], const uint8_t buf[128]);
OHQC_OML_INTERNAL void ohqc_oml_encode12_dispatch(uint8_t out[384], const int16_t p[256]);
OHQC_OML_INTERNAL uint32_t ohqc_oml_decode12_check_dispatch(int16_t out[256], const uint8_t in[384]);
OHQC_OML_INTERNAL void ohqc_oml_sample_ntt_x4_dispatch(
    int16_t out[4][256], const uint8_t rho[32], const uint8_t coords[4][2]);
OHQC_OML_INTERNAL void ohqc_oml_prf_cbd2_x4_dispatch(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]);
OHQC_OML_INTERNAL void ohqc_oml_keccak_f1600_dispatch(uint64_t state[25]);
OHQC_OML_INTERNAL void ohqc_oml_xor_bytes_dispatch(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len);

#endif /* OHQC_OML_INTERNAL_H */
