/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#ifndef OHQC_OML_ASM_ABI_H
#define OHQC_OML_ASM_ABI_H

#if defined(__APPLE__)
#define OHQC_OML_SYM(name) _##name
#else
#define OHQC_OML_SYM(name) name
#endif

#if defined(__APPLE__) && (defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64))
#define OHQC_OML_ASM_SEP %%
#else
#define OHQC_OML_ASM_SEP ;
#endif

#if defined(__x86_64__) || defined(_M_X64)
#define OHQC_OML_CET_BTI_LANDING .byte 0xf3, 0x0f, 0x1e, 0xfa OHQC_OML_ASM_SEP
#elif defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)
#define OHQC_OML_CET_BTI_LANDING hint #34 OHQC_OML_ASM_SEP
#else
#define OHQC_OML_CET_BTI_LANDING
#endif

#if defined(__ELF__)
#define OHQC_OML_FUNC_START(name) \
    .globl OHQC_OML_SYM(name) OHQC_OML_ASM_SEP \
    .hidden OHQC_OML_SYM(name) OHQC_OML_ASM_SEP \
    .type OHQC_OML_SYM(name), %function OHQC_OML_ASM_SEP \
    .p2align 4 OHQC_OML_ASM_SEP \
OHQC_OML_SYM(name): OHQC_OML_ASM_SEP \
    OHQC_OML_CET_BTI_LANDING

#define OHQC_OML_FUNC_END(name) \
    .size OHQC_OML_SYM(name), .-OHQC_OML_SYM(name)
#elif defined(__APPLE__)
#define OHQC_OML_FUNC_START(name) \
    .globl OHQC_OML_SYM(name) OHQC_OML_ASM_SEP \
    .private_extern OHQC_OML_SYM(name) OHQC_OML_ASM_SEP \
    .p2align 4 OHQC_OML_ASM_SEP \
OHQC_OML_SYM(name): OHQC_OML_ASM_SEP \
    OHQC_OML_CET_BTI_LANDING

#define OHQC_OML_FUNC_END(name)
#else
#define OHQC_OML_FUNC_START(name) \
    .globl OHQC_OML_SYM(name) OHQC_OML_ASM_SEP \
    .p2align 4 OHQC_OML_ASM_SEP \
OHQC_OML_SYM(name): OHQC_OML_ASM_SEP \
    OHQC_OML_CET_BTI_LANDING

#define OHQC_OML_FUNC_END(name)
#endif

#if defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)
#if defined(__APPLE__)
#define OHQC_OML_ARM64_ADR(reg, sym) \
    adrp reg, OHQC_OML_SYM(sym)@PAGE OHQC_OML_ASM_SEP \
    add reg, reg, OHQC_OML_SYM(sym)@PAGEOFF
#else
#define OHQC_OML_ARM64_ADR(reg, sym) \
    adrp reg, OHQC_OML_SYM(sym) OHQC_OML_ASM_SEP \
    add reg, reg, :lo12:OHQC_OML_SYM(sym)
#endif
#endif

/* Compatibility aliases for base OHQC assembly macros */
#ifndef OHQC_SYM
#define OHQC_SYM(name) OHQC_OML_SYM(name)
#endif
#ifndef OHQC_ASM_SEP
#define OHQC_ASM_SEP OHQC_OML_ASM_SEP
#endif
#ifndef OHQC_CET_BTI_LANDING
#define OHQC_CET_BTI_LANDING OHQC_OML_CET_BTI_LANDING
#endif
#ifndef OHQC_FUNC_START
#define OHQC_FUNC_START(name) OHQC_OML_FUNC_START(name)
#endif
#ifndef OHQC_FUNC_END
#define OHQC_FUNC_END(name) OHQC_OML_FUNC_END(name)
#endif
#if (defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64)) && !defined(OHQC_ARM64_ADR)
#define OHQC_ARM64_ADR(reg, sym) OHQC_OML_ARM64_ADR(reg, sym)
#endif

#endif /* OHQC_OML_ASM_ABI_H */
