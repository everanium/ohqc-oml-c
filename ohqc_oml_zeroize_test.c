/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 *
 * Zeroization, stack-frame, full SIMD (XMM/YMM/ZMM/NEON) + scratch GPR
 * register-hygiene, non-vacuous selftest KAT #0, and direct per-kernel ASM
 * epilogue verification suite for ohqc-oml-c.
 */

#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "ohqc_oml.h"
#include "ohqc_oml_internal.h"

#define OHQC_OML_RESIDUE_PAD_WORDS 256U
#define OHQC_OML_RESIDUE_WINDOW    (32UL * 1024UL)
#define OHQC_OML_STACK_WORDS       (OHQC_OML_RESIDUE_WINDOW / 8UL)
#define OHQC_OML_SIMD_WORDS        288U
#define OHQC_OML_TOTAL_WORDS       (OHQC_OML_STACK_WORDS + OHQC_OML_SIMD_WORDS)
#define OHQC_OML_RESIDUE_SENTINEL  0x5A5A5A5A5A5A5A5AULL
#define OHQC_OML_MAX_TARGETS       2048U

#if defined(__SANITIZE_ADDRESS__) || __has_feature(address_sanitizer) || __has_feature(memory_sanitizer)
#define OHQC_OML_SANITIZER_NO_STACK_PROBE 1
#else
#define OHQC_OML_SANITIZER_NO_STACK_PROBE 0
#endif

static int g_zeroize_failures = 0;
static volatile uint64_t g_oml_sink = 0ULL;

typedef void (*oml_probe_cb_t)(const void *ctx);

#if defined(__clang__)
#define OHQC_OML_NOSAN __attribute__((no_sanitize("address", "memory", "undefined")))
#elif defined(__GNUC__)
#define OHQC_OML_NOSAN __attribute__((no_sanitize_address, no_sanitize_undefined))
#else
#define OHQC_OML_NOSAN
#endif

/* =========================================================================
 * Full SIMD (XMM / YMM0..15 / ZMM0..31 / NEON) + Scratch GPR Capture
 * ========================================================================= */

#if (defined(__GNUC__) || defined(__clang__)) && \
    (defined(__x86_64__) || defined(_M_X64) || defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64))
#define OHQC_OML_HAS_REG_TEST_HELPERS 1

typedef struct {
    oml_probe_cb_t fn;                  /* offset 0 */
    const void *ctx;                    /* offset 8 */
    uint64_t saved_rsp;                 /* offset 16 */
    uint32_t simd_mode;                 /* offset 24: 0=XMM, 1=YMM0..15, 2=ZMM0..31 */
    uint32_t pad32;                     /* offset 28 */
    uint64_t pad64[4];                  /* offset 32..63 */
    uint64_t regs[OHQC_OML_SIMD_WORDS]; /* offset 64: [0..31]=GPRs, [32..287]=SIMD (offset 320) */
} oml_reg_probe_t;

typedef char check_probe_fn_off[(offsetof(oml_reg_probe_t, fn) == 0U) ? 1 : -1];
typedef char check_probe_ctx_off[(offsetof(oml_reg_probe_t, ctx) == 8U) ? 1 : -1];
typedef char check_probe_rsp_off[(offsetof(oml_reg_probe_t, saved_rsp) == 16U) ? 1 : -1];
typedef char check_probe_mode_off[(offsetof(oml_reg_probe_t, simd_mode) == 24U) ? 1 : -1];
typedef char check_probe_regs_off[(offsetof(oml_reg_probe_t, regs) == 64U) ? 1 : -1];

static OHQC_OML_ALIGN64 oml_reg_probe_t g_reg_probe;

static uint32_t oml_active_simd_dump_mode(void) {
#if defined(__x86_64__) || defined(_M_X64)
    ohqc_oml_tier_t tier = ohqc_oml_tier_code();
    if (tier == OHQC_OML_TIER_AVX512 && ohqc_oml_tier_supported(OHQC_OML_TIER_AVX512)) {
        return 2U;
    }
    if (tier == OHQC_OML_TIER_AVX2 && ohqc_oml_tier_supported(OHQC_OML_TIER_AVX2)) {
        return 1U;
    }
#endif
    return 0U;
}

#if defined(__x86_64__) || defined(_M_X64)
#if !defined(_WIN32) && !defined(__CYGWIN__)
#define OHQC_OML_X86_DUMP_BODY \
    "movq %%rax,  64(%%rbx)\n\t" \
    "movq %%rcx,  72(%%rbx)\n\t" \
    "movq %%rdx,  80(%%rbx)\n\t" \
    "movq %%rsi,  88(%%rbx)\n\t" \
    "movq %%rdi,  96(%%rbx)\n\t" \
    "movq %%r8,  104(%%rbx)\n\t" \
    "movq %%r9,  112(%%rbx)\n\t" \
    "movq %%r10, 120(%%rbx)\n\t" \
    "movq %%r11, 128(%%rbx)\n\t" \
    "cmpl $2, 24(%%rbx)\n\t" \
    "je 2f\n\t" \
    "cmpl $1, 24(%%rbx)\n\t" \
    "je 1f\n\t" \
    "movdqu %%xmm0,  320(%%rbx)\n\t" \
    "movdqu %%xmm1,  336(%%rbx)\n\t" \
    "movdqu %%xmm2,  352(%%rbx)\n\t" \
    "movdqu %%xmm3,  368(%%rbx)\n\t" \
    "movdqu %%xmm4,  384(%%rbx)\n\t" \
    "movdqu %%xmm5,  400(%%rbx)\n\t" \
    "movdqu %%xmm6,  416(%%rbx)\n\t" \
    "movdqu %%xmm7,  432(%%rbx)\n\t" \
    "movdqu %%xmm8,  448(%%rbx)\n\t" \
    "movdqu %%xmm9,  464(%%rbx)\n\t" \
    "movdqu %%xmm10, 480(%%rbx)\n\t" \
    "movdqu %%xmm11, 496(%%rbx)\n\t" \
    "movdqu %%xmm12, 512(%%rbx)\n\t" \
    "movdqu %%xmm13, 528(%%rbx)\n\t" \
    "movdqu %%xmm14, 544(%%rbx)\n\t" \
    "movdqu %%xmm15, 560(%%rbx)\n\t" \
    "jmp 3f\n\t" \
    "1:\n\t" \
    "vmovdqu %%ymm0,  320(%%rbx)\n\t" \
    "vmovdqu %%ymm1,  352(%%rbx)\n\t" \
    "vmovdqu %%ymm2,  384(%%rbx)\n\t" \
    "vmovdqu %%ymm3,  416(%%rbx)\n\t" \
    "vmovdqu %%ymm4,  448(%%rbx)\n\t" \
    "vmovdqu %%ymm5,  480(%%rbx)\n\t" \
    "vmovdqu %%ymm6,  512(%%rbx)\n\t" \
    "vmovdqu %%ymm7,  544(%%rbx)\n\t" \
    "vmovdqu %%ymm8,  576(%%rbx)\n\t" \
    "vmovdqu %%ymm9,  608(%%rbx)\n\t" \
    "vmovdqu %%ymm10, 640(%%rbx)\n\t" \
    "vmovdqu %%ymm11, 672(%%rbx)\n\t" \
    "vmovdqu %%ymm12, 704(%%rbx)\n\t" \
    "vmovdqu %%ymm13, 736(%%rbx)\n\t" \
    "vmovdqu %%ymm14, 768(%%rbx)\n\t" \
    "vmovdqu %%ymm15, 800(%%rbx)\n\t" \
    "vzeroupper\n\t" \
    "jmp 3f\n\t" \
    "2:\n\t" \
    "vmovdqu64 %%zmm0,   320(%%rbx)\n\t" \
    "vmovdqu64 %%zmm1,   384(%%rbx)\n\t" \
    "vmovdqu64 %%zmm2,   448(%%rbx)\n\t" \
    "vmovdqu64 %%zmm3,   512(%%rbx)\n\t" \
    "vmovdqu64 %%zmm4,   576(%%rbx)\n\t" \
    "vmovdqu64 %%zmm5,   640(%%rbx)\n\t" \
    "vmovdqu64 %%zmm6,   704(%%rbx)\n\t" \
    "vmovdqu64 %%zmm7,   768(%%rbx)\n\t" \
    "vmovdqu64 %%zmm8,   832(%%rbx)\n\t" \
    "vmovdqu64 %%zmm9,   896(%%rbx)\n\t" \
    "vmovdqu64 %%zmm10,  960(%%rbx)\n\t" \
    "vmovdqu64 %%zmm11, 1024(%%rbx)\n\t" \
    "vmovdqu64 %%zmm12, 1088(%%rbx)\n\t" \
    "vmovdqu64 %%zmm13, 1152(%%rbx)\n\t" \
    "vmovdqu64 %%zmm14, 1216(%%rbx)\n\t" \
    "vmovdqu64 %%zmm15, 1280(%%rbx)\n\t" \
    "vmovdqu64 %%zmm16, 1344(%%rbx)\n\t" \
    "vmovdqu64 %%zmm17, 1408(%%rbx)\n\t" \
    "vmovdqu64 %%zmm18, 1472(%%rbx)\n\t" \
    "vmovdqu64 %%zmm19, 1536(%%rbx)\n\t" \
    "vmovdqu64 %%zmm20, 1600(%%rbx)\n\t" \
    "vmovdqu64 %%zmm21, 1664(%%rbx)\n\t" \
    "vmovdqu64 %%zmm22, 1728(%%rbx)\n\t" \
    "vmovdqu64 %%zmm23, 1792(%%rbx)\n\t" \
    "vmovdqu64 %%zmm24, 1856(%%rbx)\n\t" \
    "vmovdqu64 %%zmm25, 1920(%%rbx)\n\t" \
    "vmovdqu64 %%zmm26, 1984(%%rbx)\n\t" \
    "vmovdqu64 %%zmm27, 2048(%%rbx)\n\t" \
    "vmovdqu64 %%zmm28, 2112(%%rbx)\n\t" \
    "vmovdqu64 %%zmm29, 2176(%%rbx)\n\t" \
    "vmovdqu64 %%zmm30, 2240(%%rbx)\n\t" \
    "vmovdqu64 %%zmm31, 2304(%%rbx)\n\t" \
    "vzeroupper\n\t" \
    "3:"
#else
/* Windows x64 ABI: XMM6..XMM15 low 128b and RSI/RDI are callee-saved; upper YMM/ZMM lanes and ZMM16..31 are volatile. */
#define OHQC_OML_X86_DUMP_BODY \
    "movq %%rax,  64(%%rbx)\n\t" \
    "movq %%rcx,  72(%%rbx)\n\t" \
    "movq %%rdx,  80(%%rbx)\n\t" \
    "movq %%r8,   88(%%rbx)\n\t" \
    "movq %%r9,   96(%%rbx)\n\t" \
    "movq %%r10, 104(%%rbx)\n\t" \
    "movq %%r11, 112(%%rbx)\n\t" \
    "cmpl $2, 24(%%rbx)\n\t" \
    "je 2f\n\t" \
    "cmpl $1, 24(%%rbx)\n\t" \
    "je 1f\n\t" \
    "movdqu %%xmm0, 320(%%rbx)\n\t" \
    "movdqu %%xmm1, 336(%%rbx)\n\t" \
    "movdqu %%xmm2, 352(%%rbx)\n\t" \
    "movdqu %%xmm3, 368(%%rbx)\n\t" \
    "movdqu %%xmm4, 384(%%rbx)\n\t" \
    "movdqu %%xmm5, 400(%%rbx)\n\t" \
    "jmp 3f\n\t" \
    "1:\n\t" \
    "vmovdqu %%ymm0, 320(%%rbx)\n\t" \
    "vmovdqu %%ymm1, 352(%%rbx)\n\t" \
    "vmovdqu %%ymm2, 384(%%rbx)\n\t" \
    "vmovdqu %%ymm3, 416(%%rbx)\n\t" \
    "vmovdqu %%ymm4, 448(%%rbx)\n\t" \
    "vmovdqu %%ymm5, 480(%%rbx)\n\t" \
    "vextracti128 $1, %%ymm6,  512(%%rbx)\n\t" \
    "vextracti128 $1, %%ymm7,  528(%%rbx)\n\t" \
    "vextracti128 $1, %%ymm8,  544(%%rbx)\n\t" \
    "vextracti128 $1, %%ymm9,  560(%%rbx)\n\t" \
    "vextracti128 $1, %%ymm10, 576(%%rbx)\n\t" \
    "vextracti128 $1, %%ymm11, 592(%%rbx)\n\t" \
    "vextracti128 $1, %%ymm12, 608(%%rbx)\n\t" \
    "vextracti128 $1, %%ymm13, 624(%%rbx)\n\t" \
    "vextracti128 $1, %%ymm14, 640(%%rbx)\n\t" \
    "vextracti128 $1, %%ymm15, 656(%%rbx)\n\t" \
    "vzeroupper\n\t" \
    "jmp 3f\n\t" \
    "2:\n\t" \
    "vmovdqu64 %%zmm0,   320(%%rbx)\n\t" \
    "vmovdqu64 %%zmm1,   384(%%rbx)\n\t" \
    "vmovdqu64 %%zmm2,   448(%%rbx)\n\t" \
    "vmovdqu64 %%zmm3,   512(%%rbx)\n\t" \
    "vmovdqu64 %%zmm4,   576(%%rbx)\n\t" \
    "vmovdqu64 %%zmm5,   640(%%rbx)\n\t" \
    "vextracti32x4 $1, %%zmm6,   704(%%rbx)\n\t" \
    "vextracti64x4 $1, %%zmm6,   720(%%rbx)\n\t" \
    "vextracti32x4 $1, %%zmm7,   752(%%rbx)\n\t" \
    "vextracti64x4 $1, %%zmm7,   768(%%rbx)\n\t" \
    "vextracti32x4 $1, %%zmm8,   800(%%rbx)\n\t" \
    "vextracti64x4 $1, %%zmm8,   816(%%rbx)\n\t" \
    "vextracti32x4 $1, %%zmm9,   848(%%rbx)\n\t" \
    "vextracti64x4 $1, %%zmm9,   864(%%rbx)\n\t" \
    "vextracti32x4 $1, %%zmm10,  896(%%rbx)\n\t" \
    "vextracti64x4 $1, %%zmm10,  912(%%rbx)\n\t" \
    "vextracti32x4 $1, %%zmm11,  944(%%rbx)\n\t" \
    "vextracti64x4 $1, %%zmm11,  960(%%rbx)\n\t" \
    "vextracti32x4 $1, %%zmm12,  992(%%rbx)\n\t" \
    "vextracti64x4 $1, %%zmm12, 1008(%%rbx)\n\t" \
    "vextracti32x4 $1, %%zmm13, 1040(%%rbx)\n\t" \
    "vextracti64x4 $1, %%zmm13, 1056(%%rbx)\n\t" \
    "vextracti32x4 $1, %%zmm14, 1088(%%rbx)\n\t" \
    "vextracti64x4 $1, %%zmm14, 1104(%%rbx)\n\t" \
    "vextracti32x4 $1, %%zmm15, 1136(%%rbx)\n\t" \
    "vextracti64x4 $1, %%zmm15, 1152(%%rbx)\n\t" \
    "vmovdqu64 %%zmm16, 1344(%%rbx)\n\t" \
    "vmovdqu64 %%zmm17, 1408(%%rbx)\n\t" \
    "vmovdqu64 %%zmm18, 1472(%%rbx)\n\t" \
    "vmovdqu64 %%zmm19, 1536(%%rbx)\n\t" \
    "vmovdqu64 %%zmm20, 1600(%%rbx)\n\t" \
    "vmovdqu64 %%zmm21, 1664(%%rbx)\n\t" \
    "vmovdqu64 %%zmm22, 1728(%%rbx)\n\t" \
    "vmovdqu64 %%zmm23, 1792(%%rbx)\n\t" \
    "vmovdqu64 %%zmm24, 1856(%%rbx)\n\t" \
    "vmovdqu64 %%zmm25, 1920(%%rbx)\n\t" \
    "vmovdqu64 %%zmm26, 1984(%%rbx)\n\t" \
    "vmovdqu64 %%zmm27, 2048(%%rbx)\n\t" \
    "vmovdqu64 %%zmm28, 2112(%%rbx)\n\t" \
    "vmovdqu64 %%zmm29, 2176(%%rbx)\n\t" \
    "vmovdqu64 %%zmm30, 2240(%%rbx)\n\t" \
    "vmovdqu64 %%zmm31, 2304(%%rbx)\n\t" \
    "vzeroupper\n\t" \
    "3:"
#endif
#elif defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)
#if !defined(__APPLE__) && !defined(_WIN32) && !defined(__ANDROID__) && !defined(__Fuchsia__)
#define OHQC_OML_ARM64_DUMP_X18 "str x18,      [x19, #272]\n\t"
#else
#define OHQC_OML_ARM64_DUMP_X18 ""
#endif
#define OHQC_OML_ARM64_DUMP_BODY \
    "stp x0,  x1,  [x19, #64]\n\t" \
    "stp x2,  x3,  [x19, #80]\n\t" \
    "stp x4,  x5,  [x19, #96]\n\t" \
    "stp x6,  x7,  [x19, #112]\n\t" \
    "stp x8,  x9,  [x19, #128]\n\t" \
    "stp x10, x11, [x19, #144]\n\t" \
    "stp x12, x13, [x19, #160]\n\t" \
    "stp x14, x15, [x19, #176]\n\t" \
    "stp x16, x17, [x19, #192]\n\t" \
    OHQC_OML_ARM64_DUMP_X18 \
    "mov x0, v8.d[1]\n\t" \
    "mov x1, v9.d[1]\n\t" \
    "stp x0, x1,   [x19, #208]\n\t" \
    "mov x0, v10.d[1]\n\t" \
    "mov x1, v11.d[1]\n\t" \
    "stp x0, x1,   [x19, #224]\n\t" \
    "mov x0, v12.d[1]\n\t" \
    "mov x1, v13.d[1]\n\t" \
    "stp x0, x1,   [x19, #240]\n\t" \
    "mov x0, v14.d[1]\n\t" \
    "mov x1, v15.d[1]\n\t" \
    "stp x0, x1,   [x19, #256]\n\t" \
    "stp q0,  q1,  [x19, #320]\n\t" \
    "stp q2,  q3,  [x19, #352]\n\t" \
    "stp q4,  q5,  [x19, #384]\n\t" \
    "stp q6,  q7,  [x19, #416]\n\t" \
    "stp q16, q17, [x19, #448]\n\t" \
    "stp q18, q19, [x19, #480]\n\t" \
    "stp q20, q21, [x19, #512]\n\t" \
    "stp q22, q23, [x19, #544]\n\t" \
    "stp q24, q25, [x19, #576]\n\t" \
    "stp q26, q27, [x19, #608]\n\t" \
    "stp q28, q29, [x19, #640]\n\t" \
    "stp q30, q31, [x19, #672]"
#endif

static OHQC_OML_NOINLINE OHQC_OML_NOSAN void oml_call_and_dump_regs(
    oml_probe_cb_t fn, const void *ctx, uint64_t regs[OHQC_OML_SIMD_WORDS]) {
    memset(&g_reg_probe, 0, sizeof(g_reg_probe));
    g_reg_probe.fn = fn;
    g_reg_probe.ctx = ctx;
    g_reg_probe.saved_rsp = 0ULL;
    g_reg_probe.simd_mode = oml_active_simd_dump_mode();
    g_reg_probe.pad32 = 0U;
    g_reg_probe.pad64[0] = 0ULL;

    ohqc_oml_clobber_scratch_regs();

#if OHQC_OML_SANITIZER_NO_STACK_PROBE
    fn(ctx);
#if defined(__x86_64__) || defined(_M_X64)
    __asm__ __volatile__(
        "movq %0, %%rbx\n\t"
        OHQC_OML_X86_DUMP_BODY
        :
        : "r"(&g_reg_probe)
        : "rbx", "cc", "memory");
#elif defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)
    __asm__ __volatile__(
        "mov x19, %0\n\t"
        OHQC_OML_ARM64_DUMP_BODY
        :
        : "r"(&g_reg_probe)
        : "x19", "x0", "x1", "cc", "memory");
#endif
#else
#if defined(__x86_64__) || defined(_M_X64)
#if !defined(_WIN32) && !defined(__CYGWIN__)
    __asm__ __volatile__(
        "movq %0, %%rbx\n\t"
        "movq %%rsp, 16(%%rbx)\n\t"
        "andq $-16, %%rsp\n\t"
        "movq 8(%%rbx), %%rdi\n\t"
        "call *0(%%rbx)\n\t"
        "movq 16(%%rbx), %%rsp\n\t"
        OHQC_OML_X86_DUMP_BODY
        :
        : "r"(&g_reg_probe)
        : "rbx", "rax", "rcx", "rdx", "rsi", "rdi", "r8", "r9", "r10", "r11",
          "xmm0", "xmm1", "xmm2", "xmm3", "xmm4", "xmm5", "xmm6", "xmm7",
          "xmm8", "xmm9", "xmm10", "xmm11", "xmm12", "xmm13", "xmm14", "xmm15",
          "cc", "memory");
#else
    __asm__ __volatile__(
        "movq %0, %%rbx\n\t"
        "movq %%rsp, 16(%%rbx)\n\t"
        "andq $-16, %%rsp\n\t"
        "subq $32, %%rsp\n\t"
        "movq 8(%%rbx), %%rcx\n\t"
        "call *0(%%rbx)\n\t"
        "movq 16(%%rbx), %%rsp\n\t"
        OHQC_OML_X86_DUMP_BODY
        :
        : "r"(&g_reg_probe)
        : "rbx", "rax", "rcx", "rdx", "r8", "r9", "r10", "r11",
          "xmm0", "xmm1", "xmm2", "xmm3", "xmm4", "xmm5",
          "cc", "memory");
#endif
#elif defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)
    __asm__ __volatile__(
        "mov x19, %0\n\t"
        "ldr x0, [x19, #8]\n\t"
        "ldr x1, [x19, #0]\n\t"
        "blr x1\n\t"
        OHQC_OML_ARM64_DUMP_BODY
        :
        : "r"(&g_reg_probe)
        : "x19", "x30", "x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7",
          "x8", "x9", "x10", "x11", "x12", "x13", "x14", "x15", "x16", "x17",
#if !defined(__APPLE__) && !defined(_WIN32) && !defined(__ANDROID__) && !defined(__Fuchsia__)
          "x18",
#endif
          "v0", "v1", "v2", "v3", "v4", "v5", "v6", "v7",
          "v16", "v17", "v18", "v19", "v20", "v21", "v22", "v23",
          "v24", "v25", "v26", "v27", "v28", "v29", "v30", "v31",
          "cc", "memory");
#endif
#endif

    {
        size_t i;
        volatile uint8_t *vp = (volatile uint8_t *)&g_reg_probe;
        for (i = 0U; i < OHQC_OML_SIMD_WORDS; i++) {
            regs[i] = g_reg_probe.regs[i];
        }
        OHQC_OML_MSAN_UNPOISON(regs, OHQC_OML_SIMD_WORDS * sizeof(uint64_t));
        for (i = 0U; i < sizeof(g_reg_probe); i++) {
            vp[i] = 0U;
        }
    }
    ohqc_oml_compiler_barrier();
}

static OHQC_OML_NOINLINE OHQC_OML_NOSAN void oml_dirty_simd_reg_for_test(uint64_t masked) {
    uint64_t unmasked = masked ^ 0x5555555555555555ULL;
#if defined(__x86_64__) || defined(_M_X64)
    __asm__ __volatile__("movq %0, %%xmm3\n\txorq %0, %0" : "+r"(unmasked) : : "cc", "memory");
#elif defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)
    __asm__ __volatile__("fmov d3, %0\n\tmov %0, xzr" : "+r"(unmasked) : : "memory");
#endif
}

#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
static OHQC_OML_NOINLINE OHQC_OML_NOSAN void oml_dirty_gpr_reg_for_test(uint64_t masked) {
    uint64_t unmasked = masked ^ 0x5555555555555555ULL;
#if defined(__x86_64__) || defined(_M_X64)
    __asm__ __volatile__("movq %0, %%r10\n\txorq %0, %0" : "+r"(unmasked) : : "r10", "cc", "memory");
#elif defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)
    __asm__ __volatile__("mov x9, %0\n\tmov %0, xzr" : "+r"(unmasked) : : "x9", "memory");
#endif
}
#endif

#if defined(__x86_64__) || defined(_M_X64)
static OHQC_OML_NOINLINE OHQC_OML_NOSAN void oml_dirty_ymm_upper_for_test(uint64_t masked) {
    uint64_t unmasked = masked ^ 0x5555555555555555ULL;
    __asm__ __volatile__(
        "vmovq %0, %%xmm0\n\t"
        "xorq %0, %0\n\t"
        "vpxor %%ymm11, %%ymm11, %%ymm11\n\t"
        "vinserti128 $1, %%xmm0, %%ymm11, %%ymm11\n\t"
        "vpxor %%ymm0, %%ymm0, %%ymm0"
        : "+r"(unmasked)
        :
        : "xmm0", "cc", "memory");
}

static OHQC_OML_NOINLINE OHQC_OML_NOSAN void oml_dirty_zmm_upper_for_test(uint64_t masked) {
    uint64_t unmasked = masked ^ 0x5555555555555555ULL;
    __asm__ __volatile__(
        "vpbroadcastq %0, %%zmm27\n\t"
        "xorq %0, %0"
        : "+r"(unmasked)
        :
        : "cc", "memory");
}
#elif defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)
static OHQC_OML_NOINLINE OHQC_OML_NOSAN void oml_dirty_neon_v11_hi_for_test(uint64_t masked) {
    uint64_t unmasked = masked ^ 0x5555555555555555ULL;
    __asm__ __volatile__(
        "ins v11.d[1], %0\n\t"
        "mov %0, xzr"
        : "+r"(unmasked)
        :
        : "memory");
}
#endif

#else
#define OHQC_OML_HAS_REG_TEST_HELPERS 0
static OHQC_OML_NOINLINE OHQC_OML_NOSAN void oml_call_and_dump_regs(
    oml_probe_cb_t fn, const void *ctx, uint64_t regs[OHQC_OML_SIMD_WORDS]) {
    memset(regs, 0, OHQC_OML_SIMD_WORDS * sizeof(uint64_t));
    ohqc_oml_clobber_scratch_regs();
    fn(ctx);
}
#endif

/* =========================================================================
 * 32 KiB Stack Sentinel Window & Register Residue Harness
 * ========================================================================= */

#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
static OHQC_OML_NOINLINE uintptr_t seed_or_read_stack_window(
    int read_mode, uint64_t out[OHQC_OML_STACK_WORDS]) {
    volatile uint64_t window[OHQC_OML_STACK_WORDS];
    volatile uintptr_t addr = (uintptr_t)&window[0];
    size_t i;
    if (read_mode == 0) {
        for (i = 0U; i < OHQC_OML_STACK_WORDS; i++) {
            window[i] = OHQC_OML_RESIDUE_SENTINEL;
        }
    } else {
#if (defined(__GNUC__) || defined(__clang__)) && defined(__x86_64__)
        {
            /* Mark stack window defined under Valgrind Memcheck before reading. */
            volatile unsigned long vg_args[6];
            unsigned long vg_res = 0UL;
            vg_args[0] = 0x4d430002UL; /* VG_USERREQ__MAKE_MEM_DEFINED */
            vg_args[1] = (unsigned long)addr;
            vg_args[2] = (unsigned long)sizeof(window);
            vg_args[3] = 0UL;
            vg_args[4] = 0UL;
            vg_args[5] = 0UL;
            __asm__ __volatile__(
                "rolq $3,  %%rdi ; rolq $13, %%rdi\n\t"
                "rolq $61, %%rdi ; rolq $51, %%rdi\n\t"
                "xchgq %%rbx, %%rbx"
                : "=d"(vg_res)
                : "a"(&vg_args[0]), "0"(0UL)
                : "cc", "memory");
            (void)vg_res;
        }
#elif (defined(__GNUC__) || defined(__clang__)) && defined(__aarch64__)
        {
            /* Mark stack window defined under Valgrind Memcheck before reading. */
            volatile uint64_t vg_args[6];
            uint64_t vg_res = 0ULL;
            vg_args[0] = 0x4d430002ULL; /* VG_USERREQ__MAKE_MEM_DEFINED */
            vg_args[1] = (uint64_t)addr;
            vg_args[2] = (uint64_t)sizeof(window);
            vg_args[3] = 0ULL;
            vg_args[4] = 0ULL;
            vg_args[5] = 0ULL;
            __asm__ __volatile__(
                "mov x3, %1\n\t"
                "mov x4, %2\n\t"
                "ror x12, x12, #3  ; ror x12, x12, #13\n\t"
                "ror x12, x12, #51 ; ror x12, x12, #61\n\t"
                "orr x10, x10, x10\n\t"
                "mov %0, x3"
                : "=r"(vg_res)
                : "r"((uint64_t)0ULL), "r"(&vg_args[0])
                : "cc", "memory", "x3", "x4");
            (void)vg_res;
        }
#endif
        for (i = 0U; i < OHQC_OML_STACK_WORDS; i++) {
            out[i] = window[i];
        }
    }
    ohqc_oml_compiler_barrier();
    return addr;
}
#endif

static OHQC_OML_NOINLINE OHQC_OML_NOSAN uint64_t oml_residue_deep(
    oml_probe_cb_t fn, const void *ctx, size_t idx,
    uint64_t regs[OHQC_OML_SIMD_WORDS]) {
    volatile uint64_t pad[OHQC_OML_RESIDUE_PAD_WORDS];
    volatile size_t vidx = idx;
    pad[vidx % OHQC_OML_RESIDUE_PAD_WORDS] = 1ULL;
    pad[(vidx + 7U) % OHQC_OML_RESIDUE_PAD_WORDS] = 2ULL;
    pad[(vidx + 63U) % OHQC_OML_RESIDUE_PAD_WORDS] = 3ULL;
    pad[(vidx + 255U) % OHQC_OML_RESIDUE_PAD_WORDS] = 4ULL;
    oml_call_and_dump_regs(fn, ctx, regs);
    return pad[(vidx + 7U) % OHQC_OML_RESIDUE_PAD_WORDS] ^
           pad[(vidx + 255U) % OHQC_OML_RESIDUE_PAD_WORDS];
}

static OHQC_OML_NOINLINE size_t capture_oml_frame_and_reg_residue(
    oml_probe_cb_t fn, const void *ctx, uint64_t dst[OHQC_OML_TOTAL_WORDS]) {
    static uint64_t simd[OHQC_OML_SIMD_WORDS];
#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
    uintptr_t a0, a1;
    size_t i, written = 0U;
#endif

    memset(simd, 0, sizeof(simd));
#if (defined(__GNUC__) || defined(__clang__)) && (defined(__x86_64__) || defined(_M_X64))
    __asm__ __volatile__(
        "xorl %%ebx, %%ebx\n\t"
        "xorl %%esi, %%esi\n\t"
        "xorl %%edi, %%edi\n\t"
        "xorl %%r12d, %%r12d\n\t"
        "xorl %%r13d, %%r13d\n\t"
        "xorl %%r14d, %%r14d\n\t"
        "xorl %%r15d, %%r15d"
        :
        :
        : "rbx", "rsi", "rdi", "r12", "r13", "r14", "r15", "cc");
#elif (defined(__GNUC__) || defined(__clang__)) && (defined(__aarch64__) || defined(__arm64__))
    __asm__ __volatile__(
        "mov x19, xzr\n\t"
        "mov x20, xzr\n\t"
        "mov x21, xzr\n\t"
        "mov x22, xzr\n\t"
        "mov x23, xzr\n\t"
        "mov x24, xzr\n\t"
        "mov x25, xzr\n\t"
        "mov x26, xzr\n\t"
        "mov x27, xzr\n\t"
        "mov x28, xzr"
        :
        :
        : "x19", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28");
#endif
#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
    a0 = seed_or_read_stack_window(0, dst);
#endif
    ohqc_oml_clobber_scratch_regs();
    g_oml_sink = oml_residue_deep(fn, ctx, 0U, simd);
#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
    a1 = seed_or_read_stack_window(1, dst);

    if (a0 != a1) {
        (void)fprintf(stderr, "FAIL: stack window address mismatch (0x%llx != 0x%llx)\n",
                      (unsigned long long)a0, (unsigned long long)a1);
        g_zeroize_failures++;
    }

    memcpy(&dst[OHQC_OML_STACK_WORDS], simd, sizeof(simd));
    ohqc_oml_secure_wipe(simd, sizeof(simd));

    for (i = 0U; i < OHQC_OML_STACK_WORDS; i++) {
        if (dst[i] != OHQC_OML_RESIDUE_SENTINEL) {
            written++;
        }
    }
    return written;
#else
    memset(dst, 0, OHQC_OML_STACK_WORDS * sizeof(uint64_t));
    memcpy(&dst[OHQC_OML_STACK_WORDS], simd, sizeof(simd));
    ohqc_oml_secure_wipe(simd, sizeof(simd));
    return 1U;
#endif
}

/* =========================================================================
 * Target Word Extraction & Window Scanners
 * ========================================================================= */

typedef struct {
    uint64_t words[OHQC_OML_MAX_TARGETS];
    size_t count;
} target_list_t;

static void targets_init(target_list_t *t) {
    t->count = 0U;
}

static bool oml_is_high_entropy_word(uint64_t w) {
    size_t b, nz_bytes = 0U, bits = 0U;
    uint64_t v = w;
    if (w == 0ULL || w == ~0ULL || w == OHQC_OML_RESIDUE_SENTINEL) {
        return false;
    }
    for (b = 0U; b < 8U; b++) {
        uint8_t byte_val = (uint8_t)((w >> (8U * b)) & 0xFFU);
        if (byte_val != 0x00U && byte_val != 0xFFU) {
            nz_bytes++;
        }
    }
    while (v != 0ULL) {
        v &= (v - 1ULL);
        bits++;
    }
    return (nz_bytes >= 4U) && (bits >= 8U) && (bits <= 56U);
}

static void targets_add_word(target_list_t *t, uint64_t w) {
    size_t i;
    if (!oml_is_high_entropy_word(w)) {
        return;
    }
    for (i = 0U; i < t->count; i++) {
        if (t->words[i] == w) {
            return;
        }
    }
    if (t->count < OHQC_OML_MAX_TARGETS) {
        t->words[t->count++] = w;
    }
}

static void targets_add_bytes(target_list_t *t, const uint8_t *buf, size_t len) {
    size_t i;
    for (i = 0U; i + 8U <= len; i += 8U) {
        uint64_t w_le = ohqc_oml_load_le64(&buf[i]);
        uint64_t w_native = 0ULL;
        memcpy(&w_native, &buf[i], 8U);
        targets_add_word(t, w_le);
        targets_add_word(t, w_native);
    }
}

static bool scan_for_oml_words(
    const uint64_t window[OHQC_OML_TOTAL_WORDS], const target_list_t *targets,
    uint64_t *leaked_word, size_t *leaked_off) {
    size_t i, j;
    for (i = 0U; i < OHQC_OML_TOTAL_WORDS; i++) {
        uint64_t w = window[i];
        if (w == 0ULL || (i < OHQC_OML_STACK_WORDS && w == OHQC_OML_RESIDUE_SENTINEL)) {
            continue;
        }
        for (j = 0U; j < targets->count; j++) {
            uint64_t t = targets->words[j];
            if (t != 0ULL && w == t) {
                *leaked_word = t;
                *leaked_off = i * 8U;
                return true;
            }
        }
    }
    return false;
}

#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
static bool scan_for_oml_words_in_stack(
    const uint64_t window[OHQC_OML_TOTAL_WORDS], const target_list_t *targets,
    uint64_t *leaked_word, size_t *leaked_off) {
    size_t i, j;
    for (i = 0U; i < OHQC_OML_STACK_WORDS; i++) {
        uint64_t w = window[i];
        if (w == 0ULL || w == OHQC_OML_RESIDUE_SENTINEL) {
            continue;
        }
        for (j = 0U; j < targets->count; j++) {
            uint64_t t = targets->words[j];
            if (t != 0ULL && w == t) {
                *leaked_word = t;
                *leaked_off = i * 8U;
                return true;
            }
        }
    }
    return false;
}
#endif

#if OHQC_OML_HAS_REG_TEST_HELPERS
static bool scan_for_oml_words_in_regs(
    const uint64_t window[OHQC_OML_TOTAL_WORDS], const target_list_t *targets,
    uint64_t *leaked_word, size_t *leaked_off) {
    size_t i, j;
    for (i = OHQC_OML_STACK_WORDS; i < OHQC_OML_TOTAL_WORDS; i++) {
        uint64_t w = window[i];
        if (w == 0ULL) {
            continue;
        }
        for (j = 0U; j < targets->count; j++) {
            uint64_t t = targets->words[j];
            if (t != 0ULL && w == t) {
                *leaked_word = t;
                *leaked_off = i * 8U;
                return true;
            }
        }
    }
    return false;
}
#endif

static void assert_no_leak(
    const char *tier_name, const char *op_name, size_t written,
    const uint64_t res[OHQC_OML_TOTAL_WORDS], const target_list_t *targets) {
    uint64_t word = 0ULL;
    size_t off = 0U;
#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
    if (written == 0U) {
        (void)fprintf(stderr, "FAIL [%s] %s: probe missed stack window\n", tier_name, op_name);
        g_zeroize_failures++;
        return;
    }
#else
    (void)written;
#endif
    if (scan_for_oml_words(res, targets, &word, &off)) {
        const char *where = (off < OHQC_OML_RESIDUE_WINDOW) ? "stack" : "SIMD/GPR register";
        (void)fprintf(stderr, "FAIL [%s] %s leaked word 0x%016llx in %s at offset %u\n",
                      tier_name, op_name, (unsigned long long)word, where, (unsigned)off);
        g_zeroize_failures++;
    }
}

/* =========================================================================
 * 1. Direct ohqc_oml_zeroize() & ohqc_oml*_sk_zeroize() Verification
 * ========================================================================= */

static void test_zeroize_primitive(void) {
    static ohqc_oml1_sk_t sk1;
    static ohqc_oml3_sk_t sk3;
    static ohqc_oml5_sk_t sk5;
    uint8_t buf[1056];
    static const size_t sizes[] = {0U, 1U, 7U, 15U, 16U, 31U, 32U, 63U, 64U, 128U, 256U, 512U, 1024U};
    size_t s_idx, i;

    ohqc_oml_zeroize(NULL, 0U);
    ohqc_oml_zeroize(NULL, 64U);
    ohqc_oml1_sk_zeroize(NULL);
    ohqc_oml3_sk_zeroize(NULL);
    ohqc_oml5_sk_zeroize(NULL);

    memset(&sk1, 0xA5, sizeof(sk1));
    ohqc_oml1_sk_zeroize(&sk1);
    for (i = 0U; i < sizeof(sk1); i++) {
        if (((const uint8_t *)&sk1)[i] != 0U) {
            (void)fprintf(stderr, "FAIL: ohqc_oml1_sk_zeroize left non-zero byte at %zu\n", i);
            g_zeroize_failures++;
            break;
        }
    }

    memset(&sk3, 0x5A, sizeof(sk3));
    ohqc_oml3_sk_zeroize(&sk3);
    for (i = 0U; i < sizeof(sk3); i++) {
        if (((const uint8_t *)&sk3)[i] != 0U) {
            (void)fprintf(stderr, "FAIL: ohqc_oml3_sk_zeroize left non-zero byte at %zu\n", i);
            g_zeroize_failures++;
            break;
        }
    }

    memset(&sk5, 0x3C, sizeof(sk5));
    ohqc_oml5_sk_zeroize(&sk5);
    for (i = 0U; i < sizeof(sk5); i++) {
        if (((const uint8_t *)&sk5)[i] != 0U) {
            (void)fprintf(stderr, "FAIL: ohqc_oml5_sk_zeroize left non-zero byte at %zu\n", i);
            g_zeroize_failures++;
            break;
        }
    }

    for (s_idx = 0U; s_idx < sizeof(sizes) / sizeof(sizes[0]); s_idx++) {
        size_t n = sizes[s_idx];
        size_t off;
        for (off = 0U; off < 16U; off++) {
            memset(buf, 0xCCU, sizeof(buf));
            ohqc_oml_zeroize(buf + off, n);
            for (i = 0U; i < off; i++) {
                if (buf[i] != 0xCCU) {
                    (void)fprintf(stderr, "FAIL: ohqc_oml_zeroize clobbered prefix\n");
                    g_zeroize_failures++;
                    return;
                }
            }
            for (i = 0U; i < n; i++) {
                if (buf[off + i] != 0x00U) {
                    (void)fprintf(stderr, "FAIL: ohqc_oml_zeroize left non-zero byte\n");
                    g_zeroize_failures++;
                    return;
                }
            }
            for (i = off + n; i < sizeof(buf); i++) {
                if (buf[i] != 0xCCU) {
                    (void)fprintf(stderr, "FAIL: ohqc_oml_zeroize clobbered suffix\n");
                    g_zeroize_failures++;
                    return;
                }
            }
        }
    }
    printf("ohqc_oml_zeroize & ohqc_oml*_sk_zeroize ... OK\n");
}

/* =========================================================================
 * 2. Mandatory Negative Controls (Stack, XMM/NEON, Upper YMM/ZMM, Scratch GPR)
 * ========================================================================= */

#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
typedef struct {
    uint64_t secret;
    size_t idx;
} neg_stack_ctx_t;

static OHQC_OML_NOINLINE void leaky_oml_frame(uint64_t secret, size_t idx) {
    volatile uint64_t frame[64];
    size_t j;
    for (j = 0U; j < 64U; j++) {
        frame[j] = secret;
    }
    g_oml_sink = frame[(idx + 1U) % 64U];
}

static void cb_neg_stack(const void *p) {
    const neg_stack_ctx_t *c = (const neg_stack_ctx_t *)p;
    leaky_oml_frame(c->secret, c->idx);
}
#endif

#if OHQC_OML_HAS_REG_TEST_HELPERS
static OHQC_OML_NOSAN void cb_neg_regs(const void *p) {
    const uint64_t *masked = (const uint64_t *)p;
    oml_dirty_simd_reg_for_test(*masked);
}

#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
static OHQC_OML_NOSAN void cb_neg_gpr(const void *p) {
    const uint64_t *masked = (const uint64_t *)p;
    oml_dirty_gpr_reg_for_test(*masked);
}
#endif

#if defined(__x86_64__) || defined(_M_X64)
static OHQC_OML_NOSAN void cb_neg_ymm_upper(const void *p) {
    const uint64_t *masked = (const uint64_t *)p;
    oml_dirty_ymm_upper_for_test(*masked);
}

static OHQC_OML_NOSAN void cb_neg_zmm_upper(const void *p) {
    const uint64_t *masked = (const uint64_t *)p;
    oml_dirty_zmm_upper_for_test(*masked);
}
#elif defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)
static OHQC_OML_NOSAN void cb_neg_neon_hi(const void *p) {
    const uint64_t *masked = (const uint64_t *)p;
    oml_dirty_neon_v11_hi_for_test(*masked);
}
#endif
#endif

static void test_negative_controls(uint64_t res[OHQC_OML_TOTAL_WORDS]) {
    static target_list_t targets;
    targets_init(&targets);
    res[0] = 0ULL;

#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
    {
        const uint64_t stack_canary = 0xCAFEBABE13579BDFULL;
        neg_stack_ctx_t sctx;
        uint64_t leaked = 0ULL;
        size_t off = 0U;
        size_t written;

        sctx.secret = stack_canary;
        sctx.idx = 3U;
        written = capture_oml_frame_and_reg_residue(cb_neg_stack, &sctx, res);
        targets_init(&targets);
        targets_add_word(&targets, stack_canary);
        if (written == 0U || !scan_for_oml_words_in_stack(res, &targets, &leaked, &off)) {
            (void)fprintf(stderr, "FAIL: NegativeControl_Stack did not detect intentional stack canary\n");
            g_zeroize_failures++;
        } else {
            printf("NegativeControl_Stack ... OK (caught 0x%016llx at stack offset %u)\n",
                   (unsigned long long)leaked, (unsigned)off);
        }
    }
#else
    printf("NegativeControl_Stack ... SKIPPED (sanitizer fake-stack/shadow active)\n");
#endif

#if OHQC_OML_HAS_REG_TEST_HELPERS
    {
        const uint64_t mask = 0x5555555555555555ULL;
        const uint64_t reg_secret = 0xFEEDFACECAFEBEEFULL;
        uint64_t masked = reg_secret ^ mask;
        uint64_t leaked = 0ULL;
        size_t off = 0U;
        size_t written;

        written = capture_oml_frame_and_reg_residue(cb_neg_regs, &masked, res);
        targets_init(&targets);
        targets_add_word(&targets, reg_secret);
        if (written == 0U || !scan_for_oml_words_in_regs(res, &targets, &leaked, &off)) {
            (void)fprintf(stderr, "FAIL: NegativeControl_SIMD did not detect intentional SIMD canary\n");
            g_zeroize_failures++;
        } else {
            printf("NegativeControl_SIMD ... OK (caught 0x%016llx at reg dump offset %u)\n",
                   (unsigned long long)leaked, (unsigned)(off - OHQC_OML_RESIDUE_WINDOW));
        }
    }

#if !OHQC_OML_SANITIZER_NO_STACK_PROBE
    {
        const uint64_t mask = 0x5555555555555555ULL;
        const uint64_t gpr_secret = 0xD15EA5E5C0FFEE11ULL;
        uint64_t masked = gpr_secret ^ mask;
        uint64_t leaked = 0ULL;
        size_t off = 0U;
        size_t written;

        written = capture_oml_frame_and_reg_residue(cb_neg_gpr, &masked, res);
        targets_init(&targets);
        targets_add_word(&targets, gpr_secret);
        if (written == 0U || !scan_for_oml_words_in_regs(res, &targets, &leaked, &off)) {
            (void)fprintf(stderr, "FAIL: NegativeControl_GPR did not detect intentional scratch GPR canary\n");
            g_zeroize_failures++;
        } else {
            printf("NegativeControl_GPR ... OK (caught 0x%016llx at reg dump offset %u)\n",
                   (unsigned long long)leaked, (unsigned)(off - OHQC_OML_RESIDUE_WINDOW));
        }
    }
#endif

#if defined(__x86_64__) || defined(_M_X64)
    if (ohqc_oml_tier_supported(OHQC_OML_TIER_AVX2) && ohqc_oml_set_tier("avx2") == 0) {
        const uint64_t mask = 0x5555555555555555ULL;
        const uint64_t ymm_secret = 0xA11CE5EED5AFEC0DULL;
        uint64_t masked = ymm_secret ^ mask;
        uint64_t leaked = 0ULL;
        size_t off = 0U;
        size_t written = capture_oml_frame_and_reg_residue(cb_neg_ymm_upper, &masked, res);
        targets_init(&targets);
        targets_add_word(&targets, ymm_secret);
        if (written == 0U || !scan_for_oml_words_in_regs(res, &targets, &leaked, &off)) {
            (void)fprintf(stderr, "FAIL: NegativeControl_YMMUpper did not detect upper YMM11 canary\n");
            g_zeroize_failures++;
        } else {
            printf("NegativeControl_YMMUpper ... OK (caught 0x%016llx at reg dump offset %u)\n",
                   (unsigned long long)leaked, (unsigned)(off - OHQC_OML_RESIDUE_WINDOW));
        }
    }
    if (ohqc_oml_tier_supported(OHQC_OML_TIER_AVX512) && ohqc_oml_set_tier("avx512") == 0) {
        const uint64_t mask = 0x5555555555555555ULL;
        const uint64_t zmm_secret = 0x512BEEF512CAFE77ULL;
        uint64_t masked = zmm_secret ^ mask;
        uint64_t leaked = 0ULL;
        size_t off = 0U;
        size_t written = capture_oml_frame_and_reg_residue(cb_neg_zmm_upper, &masked, res);
        targets_init(&targets);
        targets_add_word(&targets, zmm_secret);
        if (written == 0U || !scan_for_oml_words_in_regs(res, &targets, &leaked, &off)) {
            (void)fprintf(stderr, "FAIL: NegativeControl_ZMM27 did not detect ZMM27 canary\n");
            g_zeroize_failures++;
        } else {
            printf("NegativeControl_ZMM27 ... OK (caught 0x%016llx at reg dump offset %u)\n",
                   (unsigned long long)leaked, (unsigned)(off - OHQC_OML_RESIDUE_WINDOW));
        }
    }
    (void)ohqc_oml_set_tier_code(OHQC_OML_TIER_AUTO);
#elif defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)
    {
        const uint64_t mask = 0x5555555555555555ULL;
        const uint64_t v11_secret = 0xA11CE5EED5AFEC0DULL;
        uint64_t masked = v11_secret ^ mask;
        uint64_t leaked = 0ULL;
        size_t off = 0U;
        size_t written = capture_oml_frame_and_reg_residue(cb_neg_neon_hi, &masked, res);
        targets_init(&targets);
        targets_add_word(&targets, v11_secret);
        if (written == 0U || !scan_for_oml_words_in_regs(res, &targets, &leaked, &off)) {
            (void)fprintf(stderr, "FAIL: NegativeControl_NEON_V11Hi did not detect v11.d[1] canary\n");
            g_zeroize_failures++;
        } else {
            printf("NegativeControl_NEON_V11Hi ... OK (caught 0x%016llx at reg dump offset %u)\n",
                   (unsigned long long)leaked, (unsigned)(off - OHQC_OML_RESIDUE_WINDOW));
        }
    }
#endif
#endif
}

/* =========================================================================
 * 3. Public API & Non-Vacuous Selftest Secret-Residue Scans Across All Tiers
 * ========================================================================= */

typedef struct {
    uint8_t dk_seed[OHQC_OML_SECRET_KEY_SEED_SIZE];
    uint8_t coins[OHQC_OML5_COINS_SIZE];
    uint8_t mlkem_seed[OHQC_OML_MLKEM_SEED_SIZE];
    uint8_t mlkem_msg[OHQC_OML_MLKEM_MSG_SIZE];
} public_api_ctx_t;

static uint8_t g_pk1[OHQC_OML1_PUBLIC_KEY_SIZE];
static uint8_t g_ct1[OHQC_OML1_CIPHERTEXT_SIZE];
static uint8_t g_dk1[OHQC_OML_SECRET_KEY_SEED_SIZE];
static uint8_t g_ss1[32];
static uint8_t g_ss2[32];
static uint8_t g_ml_ek[OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE];
static uint8_t g_ml_ct[OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE];
static ohqc_oml1_pk_t g_epk1;
static ohqc_oml1_sk_t g_esk1;

static void cb_public_mlkem_ops(const void *p) {
    const public_api_ctx_t *ctx = (const public_api_ctx_t *)p;

    (void)ohqc_oml_mlkem768_keygen_derand(g_ml_ek, ctx->mlkem_seed);
    (void)ohqc_oml_mlkem768_encaps_derand(g_ml_ct, g_ss1, g_ml_ek, ctx->mlkem_msg);
    (void)ohqc_oml_mlkem768_decaps_seed(g_ss2, g_ml_ct, ctx->mlkem_seed);

    (void)ohqc_oml_mlkem1024_keygen_derand(g_ml_ek, ctx->mlkem_seed);
    (void)ohqc_oml_mlkem1024_encaps_derand(g_ml_ct, g_ss1, g_ml_ek, ctx->mlkem_msg);
    (void)ohqc_oml_mlkem1024_decaps_seed(g_ss2, g_ml_ct, ctx->mlkem_seed);
}

static void cb_public_oml_ops(const void *p) {
    const public_api_ctx_t *ctx = (const public_api_ctx_t *)p;

    (void)ohqc_oml1_keygen_derand(g_pk1, g_dk1, ctx->dk_seed);
    (void)ohqc_oml1_pk_parse(&g_epk1, g_pk1);
    (void)ohqc_oml1_sk_expand(&g_esk1, g_dk1);
    (void)ohqc_oml1_encaps_pk_derand(g_ct1, g_ss1, &g_epk1, ctx->coins);
    (void)ohqc_oml1_decaps(g_ss2, g_ct1, &g_esk1);
}

static void cb_selftest_op(const void *p) {
    (void)p;
    (void)ohqc_oml_selftest();
}

static void build_selftest_kat0_targets(target_list_t *st_targets) {
    /* Exact hardcoded KAT #0 secrets used inside cpu.c:selftest_oml_primitives(). */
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
        0x71U, 0x0eU, 0x5cU, 0x56U, 0x72U, 0x4dU, 0x05U, 0x0aU,
        0x44U, 0xc6U, 0x89U, 0x8aU, 0xa1U, 0x1cU, 0x05U, 0x00U,
        0x81U, 0x70U, 0x97U, 0x56U, 0x54U, 0x3aU, 0x5bU, 0x42U,
        0xc5U, 0x28U, 0xd6U, 0xfcU, 0x0fU, 0x55U, 0xd0U, 0x3bU
    };
    static const uint8_t oml1_rej_ct1_exp[32] = {
        0x57U, 0x91U, 0xabU, 0xe5U, 0xdcU, 0xb8U, 0xf0U, 0x92U,
        0xd2U, 0x72U, 0x46U, 0xb6U, 0x3fU, 0x77U, 0xc4U, 0x8fU,
        0xb0U, 0x79U, 0x8bU, 0x62U, 0x4bU, 0x7eU, 0x4fU, 0x85U,
        0x64U, 0x4aU, 0x4bU, 0x6fU, 0x6eU, 0x67U, 0x7bU, 0x4bU
    };
    static const uint8_t oml1_rej_ct2_exp[32] = {
        0x91U, 0xc4U, 0xfbU, 0x5dU, 0x1cU, 0x9bU, 0x96U, 0xa7U,
        0x73U, 0x22U, 0xfaU, 0x78U, 0x31U, 0x4aU, 0x39U, 0xbfU,
        0xc2U, 0x2bU, 0x1bU, 0x56U, 0xbcU, 0x64U, 0x66U, 0xceU,
        0x0aU, 0xfcU, 0xd4U, 0xa0U, 0xb8U, 0x28U, 0xdfU, 0x85U
    };

    targets_init(st_targets);
    targets_add_bytes(st_targets, ml768_seed, sizeof(ml768_seed));
    targets_add_bytes(st_targets, ml768_m, sizeof(ml768_m));
    targets_add_bytes(st_targets, ml768_ss_exp, sizeof(ml768_ss_exp));
    targets_add_bytes(st_targets, ml768_rej_exp, sizeof(ml768_rej_exp));
    targets_add_bytes(st_targets, ml1024_seed, sizeof(ml1024_seed));
    targets_add_bytes(st_targets, ml1024_m, sizeof(ml1024_m));
    targets_add_bytes(st_targets, ml1024_ss_exp, sizeof(ml1024_ss_exp));
    targets_add_bytes(st_targets, ml1024_rej_exp, sizeof(ml1024_rej_exp));
    targets_add_bytes(st_targets, oml1_seed, sizeof(oml1_seed));
    targets_add_bytes(st_targets, oml1_coins, 16U);       /* secret OHQC m_1 */
    targets_add_bytes(st_targets, oml1_coins + 32U, 32U); /* secret ML-KEM coins_2 */
    targets_add_bytes(st_targets, oml1_ss_exp, sizeof(oml1_ss_exp));
    targets_add_bytes(st_targets, oml1_rej_ct1_exp, sizeof(oml1_rej_ct1_exp));
    targets_add_bytes(st_targets, oml1_rej_ct2_exp, sizeof(oml1_rej_ct2_exp));

    /* Also harvest expanded s_hat and OHQC secret words for KAT #0 oml1_seed. */
    (void)ohqc_oml1_sk_expand(&g_esk1, oml1_seed);
    targets_add_bytes(st_targets, (const uint8_t *)g_esk1.s_hat, sizeof(g_esk1.s_hat));
    targets_add_bytes(st_targets, g_esk1.z, sizeof(g_esk1.z));
    targets_add_bytes(st_targets, (const uint8_t *)g_esk1.sk1.x, sizeof(g_esk1.sk1.x));
    targets_add_bytes(st_targets, (const uint8_t *)g_esk1.sk1.y, sizeof(g_esk1.sk1.y));
    targets_add_bytes(st_targets, g_esk1.sk1.z, sizeof(g_esk1.sk1.z));
    targets_add_bytes(st_targets, g_esk1.sk1.blind_seed, sizeof(g_esk1.sk1.blind_seed));
    ohqc_oml1_sk_zeroize(&g_esk1);
}

static void test_public_api_across_tiers(uint64_t res[OHQC_OML_TOTAL_WORDS]) {
    const char *tiers[8];
    size_t n_tiers = ohqc_oml_available_tiers(tiers, 8U);
    static public_api_ctx_t ctx;
    static target_list_t targets;
    static target_list_t selftest_targets;
    size_t i, t;

    for (i = 0U; i < sizeof(ctx.dk_seed); i++) {
        ctx.dk_seed[i] = (uint8_t)(((i * 29U + 17U) & 0x7FU) | 0x80U);
    }
    for (i = 0U; i < sizeof(ctx.coins); i++) {
        ctx.coins[i] = (uint8_t)(((i * 61U + 13U) & 0x7FU) | 0x80U);
    }
    for (i = 0U; i < sizeof(ctx.mlkem_seed); i++) {
        ctx.mlkem_seed[i] = (uint8_t)(((i * 43U + 23U) & 0x7FU) | 0x80U);
    }
    for (i = 0U; i < sizeof(ctx.mlkem_msg); i++) {
        ctx.mlkem_msg[i] = (uint8_t)(((i * 53U + 31U) & 0x7FU) | 0x80U);
    }

    targets_init(&targets);
    targets_add_bytes(&targets, ctx.dk_seed, sizeof(ctx.dk_seed));
    targets_add_bytes(&targets, ctx.coins, 16U);              /* secret OHQC m */
    targets_add_bytes(&targets, ctx.coins + 32U, 32U);        /* secret ML-KEM m */
    targets_add_bytes(&targets, ctx.mlkem_seed, sizeof(ctx.mlkem_seed));
    targets_add_bytes(&targets, ctx.mlkem_msg, sizeof(ctx.mlkem_msg));

    /* Pre-harvest derived shared secrets (ss) and expanded secret key (sk.s_hat, z, sk1). */
    (void)ohqc_oml_mlkem768_keygen_derand(g_ml_ek, ctx.mlkem_seed);
    (void)ohqc_oml_mlkem768_encaps_derand(g_ml_ct, g_ss1, g_ml_ek, ctx.mlkem_msg);
    targets_add_bytes(&targets, g_ss1, sizeof(g_ss1));
    (void)ohqc_oml_mlkem1024_keygen_derand(g_ml_ek, ctx.mlkem_seed);
    (void)ohqc_oml_mlkem1024_encaps_derand(g_ml_ct, g_ss1, g_ml_ek, ctx.mlkem_msg);
    targets_add_bytes(&targets, g_ss1, sizeof(g_ss1));

    (void)ohqc_oml1_keygen_derand(g_pk1, g_dk1, ctx.dk_seed);
    (void)ohqc_oml1_pk_parse(&g_epk1, g_pk1);
    (void)ohqc_oml1_sk_expand(&g_esk1, g_dk1);
    (void)ohqc_oml1_encaps_pk_derand(g_ct1, g_ss1, &g_epk1, ctx.coins);
    targets_add_bytes(&targets, g_ss1, sizeof(g_ss1));
    targets_add_bytes(&targets, (const uint8_t *)g_esk1.s_hat, sizeof(g_esk1.s_hat));
    targets_add_bytes(&targets, g_esk1.z, sizeof(g_esk1.z));
    targets_add_bytes(&targets, (const uint8_t *)g_esk1.sk1.x, sizeof(g_esk1.sk1.x));
    targets_add_bytes(&targets, (const uint8_t *)g_esk1.sk1.y, sizeof(g_esk1.sk1.y));
    targets_add_bytes(&targets, g_esk1.sk1.z, sizeof(g_esk1.sk1.z));
    targets_add_bytes(&targets, g_esk1.sk1.blind_seed, sizeof(g_esk1.sk1.blind_seed));

    ohqc_oml1_sk_zeroize(&g_esk1);
    ohqc_oml_zeroize(&g_epk1, sizeof(g_epk1));
    ohqc_oml_zeroize(g_dk1, sizeof(g_dk1));
    ohqc_oml_zeroize(g_ss1, sizeof(g_ss1));
    ohqc_oml_zeroize(g_ss2, sizeof(g_ss2));

    build_selftest_kat0_targets(&selftest_targets);

    for (t = 0U; t < n_tiers; t++) {
        size_t written;
        if (ohqc_oml_set_tier(tiers[t]) != 0) {
            continue;
        }

        written = capture_oml_frame_and_reg_residue(cb_public_mlkem_ops, &ctx, res);
        ohqc_oml_zeroize(g_ss1, sizeof(g_ss1));
        ohqc_oml_zeroize(g_ss2, sizeof(g_ss2));
        assert_no_leak(tiers[t], "public_mlkem_ops", written, res, &targets);

        written = capture_oml_frame_and_reg_residue(cb_public_oml_ops, &ctx, res);
        ohqc_oml1_sk_zeroize(&g_esk1);
        ohqc_oml_zeroize(&g_epk1, sizeof(g_epk1));
        ohqc_oml_zeroize(g_dk1, sizeof(g_dk1));
        ohqc_oml_zeroize(g_ss1, sizeof(g_ss1));
        ohqc_oml_zeroize(g_ss2, sizeof(g_ss2));
        assert_no_leak(tiers[t], "public_oml_ops", written, res, &targets);

        written = capture_oml_frame_and_reg_residue(cb_selftest_op, NULL, res);
        assert_no_leak(tiers[t], "ohqc_oml_selftest", written, res, &selftest_targets);

        printf("tier %-8s public API & selftest zeroization ... OK\n", tiers[t]);
    }
}

/* =========================================================================
 * 4. Direct Per-Kernel ASM Epilogue Residue Probes (Unmasked by Outer C Wipes)
 * ========================================================================= */

#if ((defined(__x86_64__) || defined(_M_X64) || defined(__aarch64__) || defined(_M_ARM64)) && \
     !defined(OHQC_OML_FORCE_PORTABLE) && !defined(OHQC_OML_PUREC_ONLY))
#define OHQC_OML_HAS_DIRECT_ASM_PROBES 1

#if defined(__x86_64__) || defined(_M_X64)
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
extern void ohqc_oml_keccak_f1600_x2_sse41(uint64_t state2[50]) OHQC_OML_INTERNAL;
extern void ohqc_oml_keccak_f1600_avx512(uint64_t state[25]) OHQC_OML_INTERNAL;
extern void ohqc_oml_keccak_f1600_avx2(uint64_t state[25]) OHQC_OML_INTERNAL;
extern void ohqc_oml_keccak_f1600_gpr_amd64(uint64_t state[25]) OHQC_OML_INTERNAL;
extern void ohqc_oml_prf_cbd2_x4_avx512(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]) OHQC_OML_INTERNAL;
extern void ohqc_oml_xor_bytes_avx512(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) OHQC_OML_INTERNAL;
extern void ohqc_oml_xor_bytes_avx2(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) OHQC_OML_INTERNAL;
extern void ohqc_oml_xor_bytes_sse41(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) OHQC_OML_INTERNAL;
#elif defined(__aarch64__) || defined(_M_ARM64)
extern void ohqc_oml_ntt_arm64(int16_t p[256], const void *consts) OHQC_OML_INTERNAL;
extern void ohqc_oml_invntt_arm64(int16_t p[256], const void *consts) OHQC_OML_INTERNAL;
extern void ohqc_oml_polyvec_basemul_acc_arm64(
    int16_t r[256], const int16_t *a, const int16_t *b, size_t k, const void *consts) OHQC_OML_INTERNAL;
extern void ohqc_oml_poly_normalize_arm64(int16_t p[256], const void *consts) OHQC_OML_INTERNAL;
extern void ohqc_oml_cbd2_arm64(
    int16_t r[256], const uint8_t buf[128], const void *consts) OHQC_OML_INTERNAL;
extern void ohqc_oml_encode12_arm64(
    uint8_t out[384], const int16_t p[256], const void *consts) OHQC_OML_INTERNAL;
extern uint32_t ohqc_oml_decode12_check_arm64(
    int16_t out[256], const uint8_t in[384], const void *consts) OHQC_OML_INTERNAL;
extern void ohqc_oml_keccak_f1600_x2_arm64(
    uint64_t state2[50], const uint64_t rc[24]) OHQC_OML_INTERNAL;
extern void ohqc_oml_keccak_f1600_arm64(
    uint64_t state[25], const uint64_t rc[24]) OHQC_OML_INTERNAL;
extern void ohqc_oml_prf_cbd2_x2_arm64(
    int16_t *out, const uint8_t sigma[32], const uint8_t nonces[2], const void *consts) OHQC_OML_INTERNAL;
extern void ohqc_oml_xor_bytes_arm64(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) OHQC_OML_INTERNAL;
extern const void *ohqc_oml_arm64_consts_ptr(void) OHQC_OML_INTERNAL;
static const void *g_arm64_consts = NULL;
#endif

static OHQC_OML_ALIGN64 int16_t g_kern_poly[256];
static OHQC_OML_ALIGN64 int16_t g_kern_vec_a[4][256];
static OHQC_OML_ALIGN64 int16_t g_kern_vec_b[4][256];
static OHQC_OML_ALIGN64 int16_t g_kern_vec_out[4][256];
static OHQC_OML_ALIGN64 uint8_t g_kern_cbd_in[128];
static OHQC_OML_ALIGN64 uint8_t g_kern_enc12[384];
static OHQC_OML_ALIGN64 uint64_t g_kern_kstate[100];
static OHQC_OML_ALIGN64 uint8_t g_kern_sigma[32];
static OHQC_OML_ALIGN64 uint8_t g_kern_nonces[4];
static OHQC_OML_ALIGN64 uint8_t g_kern_xor_a[1599];
static OHQC_OML_ALIGN64 uint8_t g_kern_xor_b[1599];
static OHQC_OML_ALIGN64 uint8_t g_kern_xor_dst[1599];

#if defined(__x86_64__) || defined(_M_X64)
static void cb_kern_ntt_sse41(const void *p) { (void)p; ohqc_oml_ntt_sse41(g_kern_poly); }
static void cb_kern_ntt_avx2(const void *p) { (void)p; ohqc_oml_ntt_avx2(g_kern_poly); }
static void cb_kern_ntt_avx512(const void *p) { (void)p; ohqc_oml_ntt_avx512(g_kern_poly); }

static void cb_kern_invntt_sse41(const void *p) { (void)p; ohqc_oml_invntt_sse41(g_kern_poly); }
static void cb_kern_invntt_avx2(const void *p) { (void)p; ohqc_oml_invntt_avx2(g_kern_poly); }
static void cb_kern_invntt_avx512(const void *p) { (void)p; ohqc_oml_invntt_avx512(g_kern_poly); }

static void cb_kern_basemul_sse41(const void *p) {
    (void)p;
    ohqc_oml_polyvec_basemul_acc_sse41(g_kern_poly, &g_kern_vec_a[0][0], &g_kern_vec_b[0][0], 4U);
}
static void cb_kern_basemul_avx2(const void *p) {
    (void)p;
    ohqc_oml_polyvec_basemul_acc_avx2(g_kern_poly, &g_kern_vec_a[0][0], &g_kern_vec_b[0][0], 4U);
}
static void cb_kern_basemul_avx512(const void *p) {
    (void)p;
    ohqc_oml_polyvec_basemul_acc_avx512(g_kern_poly, &g_kern_vec_a[0][0], &g_kern_vec_b[0][0], 4U);
}

static void cb_kern_norm_sse41(const void *p) { (void)p; ohqc_oml_poly_normalize_sse41(g_kern_poly); }
static void cb_kern_norm_avx2(const void *p) { (void)p; ohqc_oml_poly_normalize_avx2(g_kern_poly); }
static void cb_kern_norm_avx512(const void *p) { (void)p; ohqc_oml_poly_normalize_avx512(g_kern_poly); }

static void cb_kern_cbd2_sse41(const void *p) { (void)p; ohqc_oml_cbd2_sse41(g_kern_poly, g_kern_cbd_in); }
static void cb_kern_cbd2_avx2(const void *p) { (void)p; ohqc_oml_cbd2_avx2(g_kern_poly, g_kern_cbd_in); }
static void cb_kern_cbd2_avx512(const void *p) { (void)p; ohqc_oml_cbd2_avx512(g_kern_poly, g_kern_cbd_in); }

static void cb_kern_enc12_sse41(const void *p) { (void)p; ohqc_oml_encode12_sse41(g_kern_enc12, g_kern_poly); }
static void cb_kern_enc12_avx2(const void *p) { (void)p; ohqc_oml_encode12_avx2(g_kern_enc12, g_kern_poly); }
static void cb_kern_enc12_avx512(const void *p) { (void)p; ohqc_oml_encode12_avx512(g_kern_enc12, g_kern_poly); }

static void cb_kern_dec12_sse41(const void *p) { (void)p; (void)ohqc_oml_decode12_check_sse41(g_kern_poly, g_kern_enc12); }
static void cb_kern_dec12_avx2(const void *p) { (void)p; (void)ohqc_oml_decode12_check_avx2(g_kern_poly, g_kern_enc12); }
static void cb_kern_dec12_avx512(const void *p) { (void)p; (void)ohqc_oml_decode12_check_avx512(g_kern_poly, g_kern_enc12); }

static void cb_kern_k1_gpr(const void *p) { (void)p; ohqc_oml_keccak_f1600_gpr_amd64(g_kern_kstate); }
static void cb_kern_k1_avx2(const void *p) { (void)p; ohqc_oml_keccak_f1600_avx2(g_kern_kstate); }
static void cb_kern_k1_avx512(const void *p) { (void)p; ohqc_oml_keccak_f1600_avx512(g_kern_kstate); }

static void cb_kern_k2_sse41(const void *p) { (void)p; ohqc_oml_keccak_f1600_x2_sse41(g_kern_kstate); }
static void cb_kern_k4_avx2(const void *p) { (void)p; ohqc_oml_keccak_f1600_x4_avx2(g_kern_kstate); }
static void cb_kern_k4_avx512(const void *p) { (void)p; ohqc_oml_keccak_f1600_x4_avx512(g_kern_kstate); }

static void cb_kern_prf_cbd2_x4_avx512(const void *p) {
    (void)p;
    ohqc_oml_prf_cbd2_x4_avx512(g_kern_vec_out, g_kern_sigma, g_kern_nonces);
}

static void cb_kern_xor_sse41(const void *p) {
    (void)p;
    ohqc_oml_xor_bytes_sse41(g_kern_xor_dst, g_kern_xor_a, g_kern_xor_b, sizeof(g_kern_xor_dst));
}
static void cb_kern_xor_avx2(const void *p) {
    (void)p;
    ohqc_oml_xor_bytes_avx2(g_kern_xor_dst, g_kern_xor_a, g_kern_xor_b, sizeof(g_kern_xor_dst));
}
static void cb_kern_xor_avx512(const void *p) {
    (void)p;
    ohqc_oml_xor_bytes_avx512(g_kern_xor_dst, g_kern_xor_a, g_kern_xor_b, sizeof(g_kern_xor_dst));
}
#elif defined(__aarch64__) || defined(_M_ARM64)
static void cb_kern_ntt_arm64(const void *p) { (void)p; ohqc_oml_ntt_arm64(g_kern_poly, g_arm64_consts); }
static void cb_kern_invntt_arm64(const void *p) { (void)p; ohqc_oml_invntt_arm64(g_kern_poly, g_arm64_consts); }
static void cb_kern_basemul_arm64(const void *p) {
    (void)p;
    ohqc_oml_polyvec_basemul_acc_arm64(g_kern_poly, &g_kern_vec_a[0][0], &g_kern_vec_b[0][0], 4U, g_arm64_consts);
}
static void cb_kern_norm_arm64(const void *p) { (void)p; ohqc_oml_poly_normalize_arm64(g_kern_poly, g_arm64_consts); }
static void cb_kern_cbd2_arm64(const void *p) { (void)p; ohqc_oml_cbd2_arm64(g_kern_poly, g_kern_cbd_in, g_arm64_consts); }
static void cb_kern_enc12_arm64(const void *p) { (void)p; ohqc_oml_encode12_arm64(g_kern_enc12, g_kern_poly, g_arm64_consts); }
static void cb_kern_dec12_arm64(const void *p) { (void)p; (void)ohqc_oml_decode12_check_arm64(g_kern_poly, g_kern_enc12, g_arm64_consts); }
static void cb_kern_k1_arm64(const void *p) { (void)p; ohqc_oml_keccak_f1600_arm64(g_kern_kstate, ohqc_oml_keccak_rc); }
static void cb_kern_k2_arm64(const void *p) { (void)p; ohqc_oml_keccak_f1600_x2_arm64(g_kern_kstate, ohqc_oml_keccak_rc); }
static void cb_kern_prf_cbd2_x2_arm64(const void *p) {
    (void)p;
    ohqc_oml_prf_cbd2_x2_arm64(&g_kern_vec_out[0][0], g_kern_sigma, &g_kern_nonces[0], g_arm64_consts);
}
static void cb_kern_xor_arm64(const void *p) {
    (void)p;
    ohqc_oml_xor_bytes_arm64(g_kern_xor_dst, g_kern_xor_a, g_kern_xor_b, sizeof(g_kern_xor_dst));
}
#endif

static void cb_kern_prf_cbd2_dispatch(const void *p) {
    (void)p;
    ohqc_oml_prf_cbd2_x4_dispatch(g_kern_vec_out, g_kern_sigma, g_kern_nonces);
}

static void test_direct_asm_kernels(uint64_t res[OHQC_OML_TOTAL_WORDS]) {
    static target_list_t ktargets;
    static int16_t ref_poly_in[256];
    static int16_t ref_poly_out[256];
    static int16_t ref_unnorm_in[256];
    static int16_t ref_unnorm_out[256];
    static int16_t ref_vec_out[4][256];
    static uint8_t ref_enc12[384];
    static uint64_t ref_kstate_in[100];
    static uint64_t ref_kstate_out[100];
    static uint8_t ref_prf_raw[4][128];
    size_t i, lane;

#if defined(__aarch64__) || defined(_M_ARM64)
    g_arm64_consts = ohqc_oml_arm64_consts_ptr();
#endif

    /* Deterministic high-entropy non-zero secret fixtures across all kernel shapes. */
    for (i = 0U; i < 256U; i++) {
        ref_poly_in[i] = (int16_t)(1U + ((i * 173U + 91U) % 3328U));
        ref_unnorm_in[i] = (int16_t)(ref_poly_in[i] - 3329);
        for (lane = 0U; lane < 4U; lane++) {
            g_kern_vec_a[lane][i] = (int16_t)(1U + (((i + 37U * lane) * 197U + 53U) % 3328U));
            g_kern_vec_b[lane][i] = (int16_t)(1U + (((i + 71U * lane) * 211U + 29U) % 3328U));
        }
    }
    for (i = 0U; i < sizeof(g_kern_cbd_in); i++) {
        g_kern_cbd_in[i] = (uint8_t)(((i * 67U + 41U) & 0x7FU) | 0x80U);
    }
    for (i = 0U; i < 100U; i++) {
        ref_kstate_in[i] = 0x9E3779B97F4A7C15ULL ^ ((uint64_t)(i + 1U) * 0xBF58476D1CE4E5B9ULL);
    }
    for (i = 0U; i < sizeof(g_kern_sigma); i++) {
        g_kern_sigma[i] = (uint8_t)(((i * 83U + 19U) & 0x7FU) | 0x80U);
    }
    g_kern_nonces[0] = 0x11U;
    g_kern_nonces[1] = 0x22U;
    g_kern_nonces[2] = 0x33U;
    g_kern_nonces[3] = 0x44U;
    for (i = 0U; i < sizeof(g_kern_xor_a); i++) {
        g_kern_xor_a[i] = (uint8_t)(((i * 37U + 11U) & 0x7FU) | 0x80U);
        g_kern_xor_b[i] = (uint8_t)(((i * 59U + 7U) & 0x7FU) | 0x01U);
    }

    /* Pre-harvest raw SHAKE256 PRF squeeze blocks (internal register-only secret in fused prf_cbd2!). */
    for (lane = 0U; lane < 4U; lane++) {
        uint8_t in33[33];
        memcpy(in33, g_kern_sigma, 32U);
        in33[32] = g_kern_nonces[lane];
        ohqc_oml_shake256(ref_prf_raw[lane], 128U, in33, 33U);
        ohqc_oml_secure_wipe(in33, sizeof(in33));
    }

#if defined(__x86_64__) || defined(_M_X64)
    {
        static const struct {
            const char *tier_name;
            ohqc_oml_tier_t tier_id;
            oml_probe_cb_t fn_ntt;
            oml_probe_cb_t fn_invntt;
            oml_probe_cb_t fn_basemul;
            oml_probe_cb_t fn_norm;
            oml_probe_cb_t fn_cbd2;
            oml_probe_cb_t fn_enc12;
            oml_probe_cb_t fn_dec12;
            oml_probe_cb_t fn_k1;
            oml_probe_cb_t fn_km;
            size_t km_lanes;
            oml_probe_cb_t fn_prf_asm;
            oml_probe_cb_t fn_xor;
        } suites[3] = {
            {
                "pclmul", OHQC_OML_TIER_PCLMUL,
                cb_kern_ntt_sse41, cb_kern_invntt_sse41, cb_kern_basemul_sse41,
                cb_kern_norm_sse41, cb_kern_cbd2_sse41, cb_kern_enc12_sse41,
                cb_kern_dec12_sse41, cb_kern_k1_gpr, cb_kern_k2_sse41, 2U,
                NULL, cb_kern_xor_sse41
            },
            {
                "avx2", OHQC_OML_TIER_AVX2,
                cb_kern_ntt_avx2, cb_kern_invntt_avx2, cb_kern_basemul_avx2,
                cb_kern_norm_avx2, cb_kern_cbd2_avx2, cb_kern_enc12_avx2,
                cb_kern_dec12_avx2, cb_kern_k1_avx2, cb_kern_k4_avx2, 4U,
                NULL, cb_kern_xor_avx2
            },
            {
                "avx512", OHQC_OML_TIER_AVX512,
                cb_kern_ntt_avx512, cb_kern_invntt_avx512, cb_kern_basemul_avx512,
                cb_kern_norm_avx512, cb_kern_cbd2_avx512, cb_kern_enc12_avx512,
                cb_kern_dec12_avx512, cb_kern_k1_avx512, cb_kern_k4_avx512, 4U,
                cb_kern_prf_cbd2_x4_avx512, cb_kern_xor_avx512
            }
        };
        size_t s;
        for (s = 0U; s < 3U; s++) {
            size_t written;
            if (!ohqc_oml_tier_supported(suites[s].tier_id) ||
                ohqc_oml_set_tier_code(suites[s].tier_id) != 0) {
                continue;
            }

            /* 1. ntt_* */
            memcpy(ref_poly_out, ref_poly_in, sizeof(ref_poly_in));
            ohqc_oml_ntt_purec(ref_poly_out);
            targets_init(&ktargets);
            targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_in, sizeof(ref_poly_in));
            targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_out, sizeof(ref_poly_out));
            memcpy(g_kern_poly, ref_poly_in, sizeof(ref_poly_in));
            written = capture_oml_frame_and_reg_residue(suites[s].fn_ntt, NULL, res);
            assert_no_leak(suites[s].tier_name, "direct_asm_ntt", written, res, &ktargets);

            /* 2. invntt_* */
            memcpy(ref_poly_out, ref_poly_in, sizeof(ref_poly_in));
            ohqc_oml_invntt_purec(ref_poly_out);
            targets_init(&ktargets);
            targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_in, sizeof(ref_poly_in));
            targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_out, sizeof(ref_poly_out));
            memcpy(g_kern_poly, ref_poly_in, sizeof(ref_poly_in));
            written = capture_oml_frame_and_reg_residue(suites[s].fn_invntt, NULL, res);
            assert_no_leak(suites[s].tier_name, "direct_asm_invntt", written, res, &ktargets);

            /* 3. polyvec_basemul_acc_* */
            ohqc_oml_polyvec_basemul_acc_purec(
                ref_poly_out,
                (const int16_t (*)[256])g_kern_vec_a,
                (const int16_t (*)[256])g_kern_vec_b,
                4U);
            targets_init(&ktargets);
            targets_add_bytes(&ktargets, (const uint8_t *)g_kern_vec_a, sizeof(g_kern_vec_a));
            targets_add_bytes(&ktargets, (const uint8_t *)g_kern_vec_b, sizeof(g_kern_vec_b));
            targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_out, sizeof(ref_poly_out));
            memset(g_kern_poly, 0, sizeof(g_kern_poly));
            written = capture_oml_frame_and_reg_residue(suites[s].fn_basemul, NULL, res);
            assert_no_leak(suites[s].tier_name, "direct_asm_polyvec_basemul_acc", written, res, &ktargets);

            /* 4. poly_normalize_* */
            memcpy(ref_unnorm_out, ref_unnorm_in, sizeof(ref_unnorm_in));
            ohqc_oml_poly_normalize_purec(ref_unnorm_out);
            targets_init(&ktargets);
            targets_add_bytes(&ktargets, (const uint8_t *)ref_unnorm_in, sizeof(ref_unnorm_in));
            targets_add_bytes(&ktargets, (const uint8_t *)ref_unnorm_out, sizeof(ref_unnorm_out));
            memcpy(g_kern_poly, ref_unnorm_in, sizeof(ref_unnorm_in));
            written = capture_oml_frame_and_reg_residue(suites[s].fn_norm, NULL, res);
            assert_no_leak(suites[s].tier_name, "direct_asm_poly_normalize", written, res, &ktargets);

            /* 5. cbd2_* */
            ohqc_oml_cbd2_purec(ref_poly_out, g_kern_cbd_in);
            targets_init(&ktargets);
            targets_add_bytes(&ktargets, g_kern_cbd_in, sizeof(g_kern_cbd_in));
            targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_out, sizeof(ref_poly_out));
            memset(g_kern_poly, 0, sizeof(g_kern_poly));
            written = capture_oml_frame_and_reg_residue(suites[s].fn_cbd2, NULL, res);
            assert_no_leak(suites[s].tier_name, "direct_asm_cbd2", written, res, &ktargets);

            /* 6. encode12_* */
            ohqc_oml_encode12_purec(ref_enc12, ref_poly_in);
            targets_init(&ktargets);
            targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_in, sizeof(ref_poly_in));
            targets_add_bytes(&ktargets, ref_enc12, sizeof(ref_enc12));
            memcpy(g_kern_poly, ref_poly_in, sizeof(ref_poly_in));
            memset(g_kern_enc12, 0, sizeof(g_kern_enc12));
            written = capture_oml_frame_and_reg_residue(suites[s].fn_enc12, NULL, res);
            assert_no_leak(suites[s].tier_name, "direct_asm_encode12", written, res, &ktargets);

            /* 7. decode12_check_* */
            memcpy(g_kern_enc12, ref_enc12, sizeof(ref_enc12));
            memset(g_kern_poly, 0, sizeof(g_kern_poly));
            written = capture_oml_frame_and_reg_residue(suites[s].fn_dec12, NULL, res);
            assert_no_leak(suites[s].tier_name, "direct_asm_decode12_check", written, res, &ktargets);

            /* 8. keccak_f1600_* (single-lane) */
            memcpy(ref_kstate_out, ref_kstate_in, 25U * sizeof(uint64_t));
            ohqc_oml_keccak_f1600_purec(ref_kstate_out);
            targets_init(&ktargets);
            targets_add_bytes(&ktargets, (const uint8_t *)ref_kstate_in, 25U * sizeof(uint64_t));
            targets_add_bytes(&ktargets, (const uint8_t *)ref_kstate_out, 25U * sizeof(uint64_t));
            memcpy(g_kern_kstate, ref_kstate_in, 25U * sizeof(uint64_t));
            written = capture_oml_frame_and_reg_residue(suites[s].fn_k1, NULL, res);
            assert_no_leak(suites[s].tier_name, "direct_asm_keccak_f1600_x1", written, res, &ktargets);

            /* 9. keccak_f1600_x2 / keccak_f1600_x4 */
            {
                size_t n_words = 25U * suites[s].km_lanes;
                for (lane = 0U; lane < suites[s].km_lanes; lane++) {
                    uint64_t tmp_st[25];
                    size_t w;
                    for (w = 0U; w < 25U; w++) {
                        tmp_st[w] = ref_kstate_in[w * suites[s].km_lanes + lane];
                    }
                    ohqc_oml_keccak_f1600_purec(tmp_st);
                    for (w = 0U; w < 25U; w++) {
                        ref_kstate_out[w * suites[s].km_lanes + lane] = tmp_st[w];
                    }
                    ohqc_oml_secure_wipe(tmp_st, sizeof(tmp_st));
                }
                targets_init(&ktargets);
                targets_add_bytes(&ktargets, (const uint8_t *)ref_kstate_in, n_words * sizeof(uint64_t));
                targets_add_bytes(&ktargets, (const uint8_t *)ref_kstate_out, n_words * sizeof(uint64_t));
                memcpy(g_kern_kstate, ref_kstate_in, n_words * sizeof(uint64_t));
                written = capture_oml_frame_and_reg_residue(suites[s].fn_km, NULL, res);
                assert_no_leak(suites[s].tier_name, "direct_asm_keccak_f1600_multi", written, res, &ktargets);
            }

            /* 10. prf_cbd2_x4_* (raw ASM where present + dispatch) */
            ohqc_oml_prf_cbd2_x4_purec(ref_vec_out, g_kern_sigma, g_kern_nonces);
            targets_init(&ktargets);
            targets_add_bytes(&ktargets, g_kern_sigma, sizeof(g_kern_sigma));
            targets_add_bytes(&ktargets, &ref_prf_raw[0][0], sizeof(ref_prf_raw));
            targets_add_bytes(&ktargets, (const uint8_t *)ref_vec_out, sizeof(ref_vec_out));
            if (suites[s].fn_prf_asm != NULL) {
                memset(g_kern_vec_out, 0, sizeof(g_kern_vec_out));
                written = capture_oml_frame_and_reg_residue(suites[s].fn_prf_asm, NULL, res);
                assert_no_leak(suites[s].tier_name, "direct_asm_prf_cbd2_x4_avx512", written, res, &ktargets);
            }
            memset(g_kern_vec_out, 0, sizeof(g_kern_vec_out));
            written = capture_oml_frame_and_reg_residue(cb_kern_prf_cbd2_dispatch, NULL, res);
            assert_no_leak(suites[s].tier_name, "prf_cbd2_x4_dispatch", written, res, &ktargets);

            /* 11. xor_bytes_* */
            ohqc_oml_xor_bytes_purec(g_kern_xor_dst, g_kern_xor_a, g_kern_xor_b, sizeof(g_kern_xor_dst));
            targets_init(&ktargets);
            targets_add_bytes(&ktargets, g_kern_xor_a, sizeof(g_kern_xor_a));
            targets_add_bytes(&ktargets, g_kern_xor_b, sizeof(g_kern_xor_b));
            targets_add_bytes(&ktargets, g_kern_xor_dst, sizeof(g_kern_xor_dst));
            memset(g_kern_xor_dst, 0, sizeof(g_kern_xor_dst));
            written = capture_oml_frame_and_reg_residue(suites[s].fn_xor, NULL, res);
            assert_no_leak(suites[s].tier_name, "direct_asm_xor_bytes", written, res, &ktargets);

            printf("tier %-8s direct ASM per-kernel epilogue probes ... OK\n", suites[s].tier_name);
        }
    }
#elif defined(__aarch64__) || defined(_M_ARM64)
    if (ohqc_oml_tier_supported(OHQC_OML_TIER_ARM64) &&
        ohqc_oml_set_tier_code(OHQC_OML_TIER_ARM64) == 0) {
        size_t written, w;

        /* 1. ntt_arm64 */
        memcpy(ref_poly_out, ref_poly_in, sizeof(ref_poly_in));
        ohqc_oml_ntt_purec(ref_poly_out);
        targets_init(&ktargets);
        targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_in, sizeof(ref_poly_in));
        targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_out, sizeof(ref_poly_out));
        memcpy(g_kern_poly, ref_poly_in, sizeof(ref_poly_in));
        written = capture_oml_frame_and_reg_residue(cb_kern_ntt_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_ntt_arm64", written, res, &ktargets);

        /* 2. invntt_arm64 */
        memcpy(ref_poly_out, ref_poly_in, sizeof(ref_poly_in));
        ohqc_oml_invntt_purec(ref_poly_out);
        targets_init(&ktargets);
        targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_in, sizeof(ref_poly_in));
        targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_out, sizeof(ref_poly_out));
        memcpy(g_kern_poly, ref_poly_in, sizeof(ref_poly_in));
        written = capture_oml_frame_and_reg_residue(cb_kern_invntt_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_invntt_arm64", written, res, &ktargets);

        /* 3. polyvec_basemul_acc_arm64 */
        ohqc_oml_polyvec_basemul_acc_purec(
            ref_poly_out,
            (const int16_t (*)[256])g_kern_vec_a,
            (const int16_t (*)[256])g_kern_vec_b,
            4U);
        targets_init(&ktargets);
        targets_add_bytes(&ktargets, (const uint8_t *)g_kern_vec_a, sizeof(g_kern_vec_a));
        targets_add_bytes(&ktargets, (const uint8_t *)g_kern_vec_b, sizeof(g_kern_vec_b));
        targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_out, sizeof(ref_poly_out));
        memset(g_kern_poly, 0, sizeof(g_kern_poly));
        written = capture_oml_frame_and_reg_residue(cb_kern_basemul_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_polyvec_basemul_acc_arm64", written, res, &ktargets);

        /* 4. poly_normalize_arm64 */
        memcpy(ref_unnorm_out, ref_unnorm_in, sizeof(ref_unnorm_in));
        ohqc_oml_poly_normalize_purec(ref_unnorm_out);
        targets_init(&ktargets);
        targets_add_bytes(&ktargets, (const uint8_t *)ref_unnorm_in, sizeof(ref_unnorm_in));
        targets_add_bytes(&ktargets, (const uint8_t *)ref_unnorm_out, sizeof(ref_unnorm_out));
        memcpy(g_kern_poly, ref_unnorm_in, sizeof(ref_unnorm_in));
        written = capture_oml_frame_and_reg_residue(cb_kern_norm_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_poly_normalize_arm64", written, res, &ktargets);

        /* 5. cbd2_arm64 */
        ohqc_oml_cbd2_purec(ref_poly_out, g_kern_cbd_in);
        targets_init(&ktargets);
        targets_add_bytes(&ktargets, g_kern_cbd_in, sizeof(g_kern_cbd_in));
        targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_out, sizeof(ref_poly_out));
        memset(g_kern_poly, 0, sizeof(g_kern_poly));
        written = capture_oml_frame_and_reg_residue(cb_kern_cbd2_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_cbd2_arm64", written, res, &ktargets);

        /* 6. encode12_arm64 */
        ohqc_oml_encode12_purec(ref_enc12, ref_poly_in);
        targets_init(&ktargets);
        targets_add_bytes(&ktargets, (const uint8_t *)ref_poly_in, sizeof(ref_poly_in));
        targets_add_bytes(&ktargets, ref_enc12, sizeof(ref_enc12));
        memcpy(g_kern_poly, ref_poly_in, sizeof(ref_poly_in));
        memset(g_kern_enc12, 0, sizeof(g_kern_enc12));
        written = capture_oml_frame_and_reg_residue(cb_kern_enc12_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_encode12_arm64", written, res, &ktargets);

        /* 7. decode12_check_arm64 */
        memcpy(g_kern_enc12, ref_enc12, sizeof(ref_enc12));
        memset(g_kern_poly, 0, sizeof(g_kern_poly));
        written = capture_oml_frame_and_reg_residue(cb_kern_dec12_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_decode12_check_arm64", written, res, &ktargets);

        /* 8. keccak_f1600_arm64 (100% GPR-resident + 128B stack frame scrub) */
        memcpy(ref_kstate_out, ref_kstate_in, 25U * sizeof(uint64_t));
        ohqc_oml_keccak_f1600_purec(ref_kstate_out);
        targets_init(&ktargets);
        targets_add_bytes(&ktargets, (const uint8_t *)ref_kstate_in, 25U * sizeof(uint64_t));
        targets_add_bytes(&ktargets, (const uint8_t *)ref_kstate_out, 25U * sizeof(uint64_t));
        memcpy(g_kern_kstate, ref_kstate_in, 25U * sizeof(uint64_t));
        written = capture_oml_frame_and_reg_residue(cb_kern_k1_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_keccak_f1600_arm64", written, res, &ktargets);

        /* 9. keccak_f1600_x2_arm64 (v0..v24 resident + 64B d8..d15 frame scrub) */
        for (lane = 0U; lane < 2U; lane++) {
            uint64_t tmp_st[25];
            for (w = 0U; w < 25U; w++) {
                tmp_st[w] = ref_kstate_in[w * 2U + lane];
            }
            ohqc_oml_keccak_f1600_purec(tmp_st);
            for (w = 0U; w < 25U; w++) {
                ref_kstate_out[w * 2U + lane] = tmp_st[w];
            }
            ohqc_oml_secure_wipe(tmp_st, sizeof(tmp_st));
        }
        targets_init(&ktargets);
        targets_add_bytes(&ktargets, (const uint8_t *)ref_kstate_in, 50U * sizeof(uint64_t));
        targets_add_bytes(&ktargets, (const uint8_t *)ref_kstate_out, 50U * sizeof(uint64_t));
        memcpy(g_kern_kstate, ref_kstate_in, 50U * sizeof(uint64_t));
        written = capture_oml_frame_and_reg_residue(cb_kern_k2_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_keccak_f1600_x2_arm64", written, res, &ktargets);

        /* 10. prf_cbd2_x2_arm64 (fused register-resident sponge+CBD2 + 64B d8..d15 scrub) */
        ohqc_oml_prf_cbd2_x4_purec(ref_vec_out, g_kern_sigma, g_kern_nonces);
        targets_init(&ktargets);
        targets_add_bytes(&ktargets, g_kern_sigma, sizeof(g_kern_sigma));
        targets_add_bytes(&ktargets, &ref_prf_raw[0][0], sizeof(ref_prf_raw));
        targets_add_bytes(&ktargets, (const uint8_t *)ref_vec_out, sizeof(ref_vec_out));
        memset(g_kern_vec_out, 0, sizeof(g_kern_vec_out));
        written = capture_oml_frame_and_reg_residue(cb_kern_prf_cbd2_x2_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_prf_cbd2_x2_arm64", written, res, &ktargets);
        memset(g_kern_vec_out, 0, sizeof(g_kern_vec_out));
        written = capture_oml_frame_and_reg_residue(cb_kern_prf_cbd2_dispatch, NULL, res);
        assert_no_leak("arm64", "prf_cbd2_x4_dispatch", written, res, &ktargets);

        /* 11. xor_bytes_arm64 */
        ohqc_oml_xor_bytes_purec(g_kern_xor_dst, g_kern_xor_a, g_kern_xor_b, sizeof(g_kern_xor_dst));
        targets_init(&ktargets);
        targets_add_bytes(&ktargets, g_kern_xor_a, sizeof(g_kern_xor_a));
        targets_add_bytes(&ktargets, g_kern_xor_b, sizeof(g_kern_xor_b));
        targets_add_bytes(&ktargets, g_kern_xor_dst, sizeof(g_kern_xor_dst));
        memset(g_kern_xor_dst, 0, sizeof(g_kern_xor_dst));
        written = capture_oml_frame_and_reg_residue(cb_kern_xor_arm64, NULL, res);
        assert_no_leak("arm64", "direct_asm_xor_bytes_arm64", written, res, &ktargets);

        printf("tier %-8s direct ASM per-kernel epilogue probes ... OK\n", "arm64");
    }
#endif

    ohqc_oml_secure_wipe(g_kern_poly, sizeof(g_kern_poly));
    ohqc_oml_secure_wipe(g_kern_vec_a, sizeof(g_kern_vec_a));
    ohqc_oml_secure_wipe(g_kern_vec_b, sizeof(g_kern_vec_b));
    ohqc_oml_secure_wipe(g_kern_vec_out, sizeof(g_kern_vec_out));
    ohqc_oml_secure_wipe(g_kern_cbd_in, sizeof(g_kern_cbd_in));
    ohqc_oml_secure_wipe(g_kern_enc12, sizeof(g_kern_enc12));
    ohqc_oml_secure_wipe(g_kern_kstate, sizeof(g_kern_kstate));
    ohqc_oml_secure_wipe(g_kern_sigma, sizeof(g_kern_sigma));
    ohqc_oml_secure_wipe(g_kern_xor_a, sizeof(g_kern_xor_a));
    ohqc_oml_secure_wipe(g_kern_xor_b, sizeof(g_kern_xor_b));
    ohqc_oml_secure_wipe(g_kern_xor_dst, sizeof(g_kern_xor_dst));
    ohqc_oml_secure_wipe(ref_prf_raw, sizeof(ref_prf_raw));
}
#else
#define OHQC_OML_HAS_DIRECT_ASM_PROBES 0
#endif

int main(void) {
    static uint64_t residue_buf[OHQC_OML_TOTAL_WORDS];

    (void)setvbuf(stdout, NULL, _IONBF, 0);

    test_zeroize_primitive();
    test_negative_controls(residue_buf);
    test_public_api_across_tiers(residue_buf);
#if OHQC_OML_HAS_DIRECT_ASM_PROBES
    test_direct_asm_kernels(residue_buf);
#endif

    (void)ohqc_oml_set_tier_code(OHQC_OML_TIER_AUTO);
    if (g_zeroize_failures != 0) {
        (void)fprintf(stderr, "FAILED: %d zeroization check(s) failed.\n", g_zeroize_failures);
        return 1;
    }
    printf("ALL ZEROIZATION TESTS PASSED.\n");
    return 0;
}
