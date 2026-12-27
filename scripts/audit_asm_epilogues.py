#!/usr/bin/env python3
# Copyright (c) 2026 Andrey Kuvshinov
# Dual-licensed under Apache-2.0 OR MIT.
"""
Static and disassembly auditor for GNU GAS (ohqc_oml_amd64.S, ohqc_oml_arm64.S),
Microsoft MASM/ARMASM64 (msvc/ohqc_oml_amd64.asm, msvc/ohqc_oml_arm64.asm),
and compiled ELF/COFF object files (.o / .obj).

Verifies:
1. Complete function inventory across all 31 x86-64 and 11 ARM64 assembly kernels.
2. Epilogue register zeroization (100% of touched vector, opmask, and volatile GPRs wiped before RET).
3. Zero legacy-SSE instructions inside VEX/EVEX functions (no AVX-SSE transition penalties).
4. Zero 0x62 EVEX instruction bytes in any non-AVX-512 kernel (avx2, sse41, gpr_amd64).
5. Windows x64 (_WIN64) ABI compliance (XMM6..XMM15, RSI, RDI save/restore + stack slot wipe,
   16-byte RSP alignment, R12..R15/RBX/RBP untouched, vzeroupper right before ret).
6. ARM64 AAPCS64 ABI compliance (verified callee-saved d8..d15 / x19..x28 save+scrub+restore frames
   where used, x18/x29/x30 untouched, zero FMOV ping-pong).
7. Disassembly (objdump -d), CET/BTI ELF notes, and llvm-ml MASM x64 COFF assembly verification.
"""

from __future__ import annotations

import os
from pathlib import Path
import platform
import re
import shutil
import subprocess
import sys
import tempfile

C_DIR = Path(__file__).resolve().parent.parent

EXPECTED_X86_KERNELS = [
    "ohqc_oml_ntt_avx512",
    "ohqc_oml_ntt_avx2",
    "ohqc_oml_ntt_sse41",
    "ohqc_oml_invntt_avx512",
    "ohqc_oml_invntt_avx2",
    "ohqc_oml_invntt_sse41",
    "ohqc_oml_polyvec_basemul_acc_avx512",
    "ohqc_oml_polyvec_basemul_acc_avx2",
    "ohqc_oml_polyvec_basemul_acc_sse41",
    "ohqc_oml_poly_normalize_avx512",
    "ohqc_oml_poly_normalize_avx2",
    "ohqc_oml_poly_normalize_sse41",
    "ohqc_oml_cbd2_avx512",
    "ohqc_oml_cbd2_avx2",
    "ohqc_oml_cbd2_sse41",
    "ohqc_oml_encode12_avx512",
    "ohqc_oml_encode12_avx2",
    "ohqc_oml_encode12_sse41",
    "ohqc_oml_decode12_check_avx512",
    "ohqc_oml_decode12_check_avx2",
    "ohqc_oml_decode12_check_sse41",
    "ohqc_oml_keccak_f1600_x4_avx512",
    "ohqc_oml_keccak_f1600_x4_avx2",
    "ohqc_oml_prf_cbd2_x4_avx512",
    "ohqc_oml_keccak_f1600_x2_sse41",
    "ohqc_oml_keccak_f1600_avx512",
    "ohqc_oml_keccak_f1600_avx2",
    "ohqc_oml_keccak_f1600_gpr_amd64",
    "ohqc_oml_xor_bytes_avx512",
    "ohqc_oml_xor_bytes_avx2",
    "ohqc_oml_xor_bytes_sse41",
]

X86_AVX512_EVEX_KERNELS = {
    "ohqc_oml_ntt_avx512",
    "ohqc_oml_invntt_avx512",
    "ohqc_oml_polyvec_basemul_acc_avx512",
    "ohqc_oml_poly_normalize_avx512",
    "ohqc_oml_cbd2_avx512",
    "ohqc_oml_encode12_avx512",
    "ohqc_oml_decode12_check_avx512",
    "ohqc_oml_keccak_f1600_x4_avx512",
    "ohqc_oml_prf_cbd2_x4_avx512",
    "ohqc_oml_keccak_f1600_avx512",
    "ohqc_oml_xor_bytes_avx512",
}

X86_RETVAL_KERNELS = {
    "ohqc_oml_decode12_check_avx512",
    "ohqc_oml_decode12_check_avx2",
    "ohqc_oml_decode12_check_sse41",
}

EXPECTED_ARM64_KERNELS = [
    "ohqc_oml_ntt_arm64",
    "ohqc_oml_invntt_arm64",
    "ohqc_oml_polyvec_basemul_acc_arm64",
    "ohqc_oml_poly_normalize_arm64",
    "ohqc_oml_cbd2_arm64",
    "ohqc_oml_encode12_arm64",
    "ohqc_oml_decode12_check_arm64",
    "ohqc_oml_keccak_f1600_x2_arm64",
    "ohqc_oml_keccak_f1600_arm64",
    "ohqc_oml_prf_cbd2_x2_arm64",
    "ohqc_oml_xor_bytes_arm64",
]

ARM64_D8_D15_FRAME_KERNELS = {
    "ohqc_oml_keccak_f1600_x2_arm64",
    "ohqc_oml_prf_cbd2_x2_arm64",
}

ARM64_X19_X28_FRAME_KERNELS = {
    "ohqc_oml_keccak_f1600_arm64",
}

ARM64_RETVAL_KERNELS = {
    "ohqc_oml_decode12_check_arm64",
}

LEGACY_SSE_MNEMONICS = {
    "movdqa", "movdqu", "movd", "movq_xmm", "pxor", "pand", "pandn", "por",
    "pshufb", "pshufd", "pshuflw", "pclmulqdq", "paddb", "paddw", "paddd", "paddq",
    "psubb", "psubw", "psubd", "psubq", "psubusw", "pmullw", "pmulhw", "pmulld", "pmuludq",
    "pcmpeqb", "pcmpeqw", "pcmpeqd", "pcmpeqq", "pcmpgtb", "pcmpgtw", "pcmpgtd",
    "psllw", "pslld", "psllq", "pslldq", "psrlw", "psrld", "psrlq", "psrldq", "psraw",
    "pmovsxbw", "pmovsxwd", "pmovzxbw", "pmovzxwd", "pabsw", "pabsd",
    "pminud", "pmaxud", "psadbw", "pextrq", "pinsrq", "punpcklbw", "punpckhbw", "punpcklwd", "punpckhwd",
    "punpckldq", "punpckhdq", "punpcklqdq", "punpckhqdq", "ptest",
}

EVEX_MNEMONICS = {
    "vpxord", "vpxorq", "vpandd", "vpandq", "vpord", "vporq",
    "vpternlogd", "vpternlogq", "kmovw", "kmovq", "vextracti32x4",
}

X86_GPR_MAP = {
    "rax": "rax", "eax": "rax", "ax": "rax", "al": "rax", "ah": "rax",
    "rcx": "rcx", "ecx": "rcx", "cx": "rcx", "cl": "rcx", "ch": "rcx",
    "rdx": "rdx", "edx": "rdx", "dx": "rdx", "dl": "rdx", "dh": "rdx",
    "rsi": "rsi", "esi": "rsi", "si": "rsi", "sil": "rsi",
    "rdi": "rdi", "edi": "rdi", "di": "rdi", "dil": "rdi",
    "r8": "r8", "r8d": "r8", "r8w": "r8", "r8b": "r8",
    "r9": "r9", "r9d": "r9", "r9w": "r9", "r9b": "r9",
    "r10": "r10", "r10d": "r10", "r10w": "r10", "r10b": "r10",
    "r11": "r11", "r11d": "r11", "r11w": "r11", "r11b": "r11",
}
X86_GPR_RE = "|".join(sorted(X86_GPR_MAP.keys(), key=len, reverse=True))


def strip_c_comments(text: str) -> str:
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    out = []
    for line in text.splitlines():
        if "//" in line:
            line = line.split("//", 1)[0]
        out.append(line)
    return "\n".join(out)


def eval_abi_lines(body: str, win64: bool) -> list[str]:
    out = []
    state = "BOTH"
    for raw in body.splitlines():
        s = raw.strip()
        if not s:
            continue
        if s in ("#if !defined(_WIN64)", "#ifndef _WIN64"):
            state = "SYSV"
            continue
        if s in ("#if defined(_WIN64)", "#ifdef _WIN64"):
            state = "WIN64"
            continue
        if s == "#else":
            state = "WIN64" if state == "SYSV" else "SYSV"
            continue
        if s.startswith("#endif"):
            state = "BOTH"
            continue
        if state == "BOTH" or (win64 and state == "WIN64") or (not win64 and state == "SYSV"):
            out.append(s)
    return out


def split_body_and_epilogue(lines: list[str], epi_line_re: re.Pattern[str]) -> tuple[str, str]:
    idx = len(lines)
    while idx > 0:
        ln = lines[idx - 1].strip()
        if ln in ("ret", "retq", "vzeroupper") or ln.endswith(":") or epi_line_re.match(ln):
            idx -= 1
        else:
            break
    return "\n".join(lines[:idx]), "\n".join(lines[idx:])


def check_no_legacy_sse_in_vex(fn: str, lines: list[str]) -> None:
    uses_vex = any(
        re.match(r"^v[a-z0-9]+\b", ln.split()[0]) or "%ymm" in ln or "%zmm" in ln or "%k" in ln
        for ln in lines
        if ln and not ln.endswith(":")
    )
    if not uses_vex:
        return
    for ln in lines:
        if not ln or ln.endswith(":"):
            continue
        mnem = ln.split()[0]
        if mnem == "movq" and "%xmm" in ln:
            mnem = "movq_xmm"
        assert mnem not in LEGACY_SSE_MNEMONICS, (
            f"ohqc_oml_amd64.S:{fn} mixes legacy SSE '{ln}' inside VEX/EVEX function"
        )


def check_no_evex_in_non_avx512_disasm(label: str, raw_disasm: str) -> None:
    expected_set = set(EXPECTED_X86_KERNELS)
    cur_parent_fn = ""
    for blk in re.split(r"(?=^[0-9a-f]+ <\w+>:\n)", raw_disasm, flags=re.M):
        m_hdr = re.match(r"^[0-9a-f]+ <(\w+)>:\n(.*)", blk, flags=re.S)
        if not m_hdr:
            continue
        fn, body = m_hdr.group(1), m_hdr.group(2)
        if fn in expected_set:
            cur_parent_fn = fn
        owner_fn = cur_parent_fn or fn
        if owner_fn in X86_AVX512_EVEX_KERNELS:
            continue
        for ln in body.splitlines():
            m_insn = re.match(r"^\s*[0-9a-f]+:\s+((?:[0-9a-f]{2}\s)+)\s*(.*)$", ln)
            if not m_insn:
                continue
            first_byte = m_insn.group(1).strip().split()[0].lower()
            assert first_byte != "62", (
                f"{label}:{owner_fn} ({fn}) emitted forbidden 0x62 EVEX instruction: {ln.strip()}"
            )


def audit_c_amd64_S_and_masm() -> int:
    s_name = "ohqc_oml_amd64.S"
    masm_name = "ohqc_oml_amd64.asm"
    s_text = strip_c_comments((C_DIR / s_name).read_text(encoding="utf-8"))
    masm_text = (C_DIR / "msvc" / masm_name).read_text(encoding="utf-8")

    s_blocks = re.findall(r"OHQC_OML_FUNC_START\((\w+)\)(.*?)OHQC_OML_FUNC_END\(\1\)", s_text, flags=re.S)
    masm_blocks = re.findall(r"(\w+)\s+PROC\b(.*?)\1\s+ENDP", masm_text, flags=re.S)
    assert [b[0] for b in s_blocks] == [b[0] for b in masm_blocks], (
        f"Function list mismatch between {s_name} and {masm_name}"
    )

    att_epi_re = re.compile(
        r"^(?:(?:pxor|vpxor|vpxord|vpxorq)\s+%[xyz]mm(\d+),\s*%[xyz]mm\1(?:,\s*%[xyz]mm\1)?|"
        r"kxorw\s+%k(\d+),\s*%k\2,\s*%k\2|"
        r"xorq\s+%(rax|rcx|rdx|rsi|rdi|r8|r9|r10|r11),\s*%\3|"
        r"v?movdqu\s+\d*\(%rsp\),\s*%xmm\d+|"
        r"movq\s+\d*\(%rsp\),\s*%(?:rsi|rdi)|"
        r"movq\s+\$0,\s*\d*\(%rsp\)|"
        r"addq\s+\$\d+,\s*%rsp)$"
    )
    masm_epi_re = re.compile(
        r"^(?:(?:pxor|vpxor|vpxord|vpxorq)\s+[xyz]mm(\d+),\s*[xyz]mm\1(?:,\s*[xyz]mm\1)?|"
        r"kxorw\s+k(\d+),\s*k\2,\s*k\2|"
        r"xor\s+(rax|rcx|rdx|rsi|rdi|r8|r9|r10|r11),\s*\3|"
        r"v?movdqu\s+xmm\d+,\s*XMMWORD PTR \[rsp(?:\s*\+\s*\d+)?\]|"
        r"mov\s+(?:rsi|rdi),\s*QWORD PTR \[rsp(?:\s*\+\s*\d+)?\]|"
        r"mov\s+QWORD PTR \[rsp(?:\s*\+\s*\d+)?\],\s*0|"
        r"add\s+rsp,\s*\d+)$"
    )

    total_s = 0
    total_masm = 0
    found_x86 = set()
    for (fn, s_body), (_, m_body) in zip(s_blocks, masm_blocks):
        total_s += 1
        total_masm += 1
        found_x86.add(fn)

        for forbidden in ("rbx", "rbp", "r12", "r13", "r14", "r15"):
            assert not re.search(rf"\b{forbidden}\b", s_body), f"{s_name}:{fn} touches callee-saved %{forbidden}"
            assert not re.search(rf"\b{forbidden}\b", m_body), f"{masm_name}:{fn} touches callee-saved {forbidden}"

        if fn not in X86_AVX512_EVEX_KERNELS:
            evex_re = "|".join(sorted(EVEX_MNEMONICS, key=len, reverse=True))
            assert not re.search(rf"\b(?:{evex_re}|vpternlog)\b|%zmm|%k[0-7]", s_body), (
                f"{s_name}:{fn} uses EVEX-only mnemonic or register in non-AVX-512 kernel"
            )

        touched_xmm_win = sorted(set(int(x) for x in re.findall(r"\b[xyz]mm(\d+)\b", m_body) if 6 <= int(x) <= 15))
        touched_gpr_win = [g for g in ("rsi", "rdi") if re.search(rf"\b{g}\b", m_body)]
        if touched_xmm_win or touched_gpr_win:
            m_sub = re.search(r"sub rsp, (\d+)", m_body)
            m_add = re.search(r"add rsp, (\d+)", m_body)
            assert m_sub and m_add and m_sub.group(1) == m_add.group(1), f"{masm_name}:{fn} mismatched rsp sub/add"
            frame_sz = int(m_sub.group(1))
            assert frame_sz % 16 == 8, f"{masm_name}:{fn} Win64 frame size {frame_sz} does not align RSP to 16 bytes"
            for x in touched_xmm_win:
                m_save = re.search(rf"v?movdqu XMMWORD PTR \[rsp(?:\s*\+\s*(\d+))?\], xmm{x}\b", m_body)
                assert m_save, f"{masm_name}:{fn} missing Win64 save for xmm{x}"
                off = int(m_save.group(1) or 0)
                if off == 0:
                    assert re.search(rf"v?movdqu xmm{x}, XMMWORD PTR \[rsp(?:\s*\+\s*0)?\]", m_body), (
                        f"{masm_name}:{fn} missing restore for xmm{x}"
                    )
                    assert re.search(r"mov QWORD PTR \[rsp(?:\s*\+\s*0)?\], 0", m_body), (
                        f"{masm_name}:{fn} missing low QWORD stack wipe for xmm{x}"
                    )
                else:
                    assert re.search(rf"v?movdqu xmm{x}, XMMWORD PTR \[rsp \+ {off}\]", m_body), (
                        f"{masm_name}:{fn} missing restore for xmm{x}"
                    )
                    assert f"mov QWORD PTR [rsp + {off}], 0" in m_body, (
                        f"{masm_name}:{fn} missing low QWORD stack wipe for xmm{x}"
                    )
                assert f"mov QWORD PTR [rsp + {off + 8}], 0" in m_body, (
                    f"{masm_name}:{fn} missing high QWORD stack wipe for xmm{x}"
                )
            for g in touched_gpr_win:
                m_save = re.search(rf"mov QWORD PTR \[rsp(?:\s*\+\s*(\d+))?\], {g}\b", m_body)
                assert m_save, f"{masm_name}:{fn} missing Win64 save for {g}"
                off = int(m_save.group(1) or 0)
                if off == 0:
                    assert re.search(rf"mov {g}, QWORD PTR \[rsp(?:\s*\+\s*0)?\]", m_body), (
                        f"{masm_name}:{fn} missing Win64 restore for {g}"
                    )
                    assert re.search(r"mov QWORD PTR \[rsp(?:\s*\+\s*0)?\], 0", m_body), (
                        f"{masm_name}:{fn} missing Win64 stack wipe for {g}"
                    )
                else:
                    assert f"mov {g}, QWORD PTR [rsp + {off}]" in m_body, f"{masm_name}:{fn} missing Win64 restore for {g}"
                    assert f"mov QWORD PTR [rsp + {off}], 0" in m_body, f"{masm_name}:{fn} missing Win64 stack wipe for {g}"

        for abi_label, is_win64 in (("SysV", False), ("_WIN64", True)):
            abi_lines = eval_abi_lines(s_body, is_win64)
            check_no_legacy_sse_in_vex(fn, abi_lines)
            core_txt, epi_txt = split_body_and_epilogue(abi_lines, att_epi_re)

            all_vec = set(int(x) for x in re.findall(r"%[xyz]mm(\d+)\b", core_txt))
            zeroed_vec = set(
                int(m.group(1))
                for m in re.finditer(r"\b(?:pxor|vpxor|vpxord|vpxorq)\s+%[xyz]mm(\d+),\s*%[xyz]mm\1(?:,\s*%[xyz]mm\1)?\b", epi_txt)
            )
            unzero_v = sorted(all_vec - zeroed_vec)
            extra_v = sorted(zeroed_vec - all_vec)
            assert not unzero_v and not extra_v, (
                f"{s_name}:{fn} [{abi_label}] vector parity mismatch: unzero_v={unzero_v}, extra_v={extra_v}"
            )

            if "vzeroupper" in epi_txt:
                vzu_pos = epi_txt.index("vzeroupper")
                after_vzu = epi_txt[vzu_pos:]
                assert not re.search(r"\b(?:pxor|vpxor|vpxord|vpxorq|kxorw)\b", after_vzu), (
                    f"{s_name}:{fn} [{abi_label}] vector/opmask zeroing appears after vzeroupper"
                )

            all_k = set(int(k) for k in re.findall(r"%k([1-7])\b", core_txt))
            zeroed_k = set(
                int(m.group(1))
                for m in re.finditer(r"\bkxorw\s+%k([1-7]),\s*%k\1,\s*%k\1\b", epi_txt)
            )
            assert all_k == zeroed_k, (
                f"{s_name}:{fn} [{abi_label}] opmask parity mismatch: unzero_k={sorted(all_k - zeroed_k)}, extra_k={sorted(zeroed_k - all_k)}"
            )

            all_gpr = set(X86_GPR_MAP[r] for r in re.findall(rf"%({X86_GPR_RE})\b", core_txt))
            if is_win64:
                all_gpr -= {"rsi", "rdi"}
            if fn in X86_RETVAL_KERNELS:
                all_gpr -= {"rax"}
            zeroed_gpr = set(
                m.group(1)
                for m in re.finditer(r"\bxorq\s+%(rax|rcx|rdx|rsi|rdi|r8|r9|r10|r11),\s*%\1\b", epi_txt)
            )
            unzero_g = sorted(all_gpr - zeroed_gpr)
            extra_g = sorted(zeroed_gpr - all_gpr)
            assert not unzero_g and not extra_g, (
                f"{s_name}:{fn} [{abi_label}] GPR parity mismatch: unzero_g={unzero_g}, extra_g={extra_g}"
            )

        m_lines = [l.strip() for l in m_body.splitlines() if l.strip()]
        m_core_txt, m_epi_txt = split_body_and_epilogue(m_lines[1:], masm_epi_re)
        m_all_vec = set(int(x) for x in re.findall(r"\b[xyz]mm(\d+)\b", m_core_txt))
        m_zeroed_vec = set(
            int(m.group(1))
            for m in re.finditer(r"\b(?:pxor|vpxor|vpxord|vpxorq)\s+[xyz]mm(\d+),\s*[xyz]mm\1(?:,\s*[xyz]mm\1)?\b", m_epi_txt)
        )
        assert m_all_vec == m_zeroed_vec, (
            f"{masm_name}:{fn} vector parity mismatch: unzero_v={sorted(m_all_vec - m_zeroed_vec)}, extra_v={sorted(m_zeroed_vec - m_all_vec)}"
        )

        m_all_k = set(int(k) for k in re.findall(r"(?:\b|\{)k([1-7])\b", m_core_txt))
        m_zeroed_k = set(
            int(m.group(1))
            for m in re.finditer(r"\bkxorw\s+k([1-7]),\s*k\1,\s*k\1\b", m_epi_txt)
        )
        assert m_all_k == m_zeroed_k, (
            f"{masm_name}:{fn} opmask parity mismatch: unzero_k={sorted(m_all_k - m_zeroed_k)}, extra_k={sorted(m_zeroed_k - m_all_k)}"
        )

        m_all_gpr = set(X86_GPR_MAP[r] for r in re.findall(rf"\b({X86_GPR_RE})\b", m_core_txt)) - {"rsi", "rdi"}
        if fn in X86_RETVAL_KERNELS:
            m_all_gpr -= {"rax"}
        m_zeroed_gpr = set(
            m.group(1)
            for m in re.finditer(r"\bxor\s+(rax|rcx|rdx|rsi|rdi|r8|r9|r10|r11),\s*\1\b", m_epi_txt)
        )
        assert m_all_gpr == m_zeroed_gpr, (
            f"{masm_name}:{fn} GPR parity mismatch: unzero_g={sorted(m_all_gpr - m_zeroed_gpr)}, extra_g={sorted(m_zeroed_gpr - m_all_gpr)}"
        )

        uses_wide_vec = bool(re.search(r"\b[yz]mm\d+\b|\bxmm(?:1[6-9]|2\d|3[01])\b", m_body))
        assert m_lines[0] == "db 0F3h, 00Fh, 01Eh, 0FAh ; endbr64", (
            f"{masm_name}:{fn} does not start with endbr64 (got {m_lines[0]})"
        )
        assert m_lines[-1] == "ret", f"{masm_name}:{fn} does not end with ret"
        if uses_wide_vec:
            assert m_lines[-2] == "vzeroupper", (
                f"{masm_name}:{fn} does not have vzeroupper immediately before ret (got {m_lines[-2]})"
            )

    assert found_x86 == set(EXPECTED_X86_KERNELS), (
        f"x86-64 kernel inventory mismatch: missing={set(EXPECTED_X86_KERNELS) - found_x86}, extra={found_x86 - set(EXPECTED_X86_KERNELS)}"
    )
    print(
        f"OK [C amd64 .S & msvc/{masm_name}]: Audited {total_s} .S functions (SysV + _WIN64) and {total_masm} MASM PROC functions. "
        f"100% ABI, VEX/SSE purity & epilogue clean (unzero_v=0, extra_v=0, unzero_k=0, unzero_g=0, extra_g=0)."
    )
    return total_s


def audit_c_arm64_S_and_armasm() -> int:
    s_text = strip_c_comments((C_DIR / "ohqc_oml_arm64.S").read_text(encoding="utf-8"))
    m_text = (C_DIR / "msvc" / "ohqc_oml_arm64.asm").read_text(encoding="utf-8")

    s_blocks = re.findall(r"OHQC_OML_FUNC_START\((\w+)\)(.*?)OHQC_OML_FUNC_END\(\1\)", s_text, flags=re.S)
    m_blocks = re.findall(r"(\w+)\s+PROC\b(.*?)ENDP", m_text, flags=re.S)
    assert [b[0] for b in s_blocks] == [b[0] for b in m_blocks], (
        "Function list mismatch between ohqc_oml_arm64.S and msvc/ohqc_oml_arm64.asm"
    )

    arm_epi_re = re.compile(
        r"^(?:eor\s+v(\d+)\.16b,\s*v\1\.16b,\s*v\1\.16b|"
        r"mov\s+x(\d+),\s*xzr|"
        r"ldp\s+[dx]\d+,\s*[dx]\d+,\s*\[sp,\s*#\d+\]|"
        r"stp\s+xzr,\s*xzr,\s*\[sp,\s*#\d+\]|"
        r"add\s+sp,\s*sp,\s*#\d+)$"
    )

    total = 0
    found_arm64 = set()
    for (fn, s_body), (_, m_body) in zip(s_blocks, m_blocks):
        total += 1
        found_arm64.add(fn)
        for r in (18, 29, 30):
            assert not re.search(rf"\b[xw]{r}\b", s_body), f"ohqc_oml_arm64.S:{fn} touches reserved x{r}/w{r}"
            assert not re.search(rf"\b[xw]{r}\b", m_body), f"msvc/ohqc_oml_arm64.asm:{fn} touches reserved x{r}/w{r}"

        assert not re.search(r"\bfmov\b", s_body), f"ohqc_oml_arm64.S:{fn} uses forbidden GPR<->NEON fmov ping-pong"

        if fn in ARM64_D8_D15_FRAME_KERNELS:
            for r in range(19, 29):
                assert not re.search(rf"\b[xw]{r}\b", s_body), f"ohqc_oml_arm64.S:{fn} touches x{r}/w{r}"
                assert not re.search(rf"\b[xw]{r}\b", m_body), f"msvc/ohqc_oml_arm64.asm:{fn} touches x{r}/w{r}"
            for src_label, body_txt in (("ohqc_oml_arm64.S", s_body), ("msvc/ohqc_oml_arm64.asm", m_body)):
                assert "sub sp, sp, #64" in body_txt and "add sp, sp, #64" in body_txt, (
                    f"{src_label}:{fn} missing 64B d8..d15 frame allocation/deallocation"
                )
                for idx_pair, (va, vb) in enumerate(((8, 9), (10, 11), (12, 13), (14, 15))):
                    off = 16 * idx_pair
                    assert f"stp d{va}, d{vb}, [sp, #{off}]" in body_txt, (
                        f"{src_label}:{fn} missing prologue save stp d{va}, d{vb}, [sp, #{off}]"
                    )
                    pos_eor_a = body_txt.rfind(f"eor v{va}.16b, v{va}.16b, v{va}.16b")
                    pos_eor_b = body_txt.rfind(f"eor v{vb}.16b, v{vb}.16b, v{vb}.16b")
                    pos_ldp = body_txt.rfind(f"ldp d{va}, d{vb}, [sp, #{off}]")
                    pos_scrub = body_txt.rfind(f"stp xzr, xzr, [sp, #{off}]")
                    pos_add_sp = body_txt.rfind("add sp, sp, #64")
                    assert 0 <= pos_eor_a < pos_ldp < pos_scrub < pos_add_sp and 0 <= pos_eor_b < pos_ldp, (
                        f"{src_label}:{fn} invalid d{va}..d{vb} zero->restore->scrub ordering at offset {off}"
                    )
        elif fn in ARM64_X19_X28_FRAME_KERNELS:
            assert not re.search(r"\b[vdqshb]\d+\b", s_body), (
                f"ohqc_oml_arm64.S:{fn} must stay 100% in base A64 GPRs"
            )
            for src_label, body_txt in (("ohqc_oml_arm64.S", s_body), ("msvc/ohqc_oml_arm64.asm", m_body)):
                assert "sub sp, sp, #128" in body_txt and "add sp, sp, #128" in body_txt, (
                    f"{src_label}:{fn} missing 128B x19..x28 frame allocation/deallocation"
                )
                pos_add_sp = body_txt.rfind("add sp, sp, #128")
                for idx_pair, (ga, gb) in enumerate(((19, 20), (21, 22), (23, 24), (25, 26), (27, 28))):
                    off = 16 * idx_pair
                    assert f"stp x{ga}, x{gb}, [sp, #{off}]" in body_txt, (
                        f"{src_label}:{fn} missing prologue save stp x{ga}, x{gb}, [sp, #{off}]"
                    )
                    pos_ldp = body_txt.rfind(f"ldp x{ga}, x{gb}, [sp, #{off}]")
                    pos_scrub = body_txt.rfind(f"stp xzr, xzr, [sp, #{off}]")
                    assert 0 <= pos_ldp < pos_scrub < pos_add_sp, (
                        f"{src_label}:{fn} invalid x{ga}..x{gb} restore->scrub ordering at offset {off}"
                    )
                for off in (80, 96, 112):
                    pos_scrub = body_txt.rfind(f"stp xzr, xzr, [sp, #{off}]")
                    assert 0 <= pos_scrub < pos_add_sp, (
                        f"{src_label}:{fn} missing stack slot scrub at [sp, #{off}]"
                    )
        else:
            for r in range(19, 29):
                assert not re.search(rf"\b[xw]{r}\b", s_body), f"ohqc_oml_arm64.S:{fn} touches x{r}/w{r}"
                assert not re.search(rf"\b[xw]{r}\b", m_body), f"msvc/ohqc_oml_arm64.asm:{fn} touches x{r}/w{r}"
            touched_v_callee = sorted(set(int(v) for v in re.findall(r"\b[vdqshb](\d+)\b", s_body) if 8 <= int(v) <= 15))
            assert not touched_v_callee, f"ohqc_oml_arm64.S:{fn} touches callee-saved v8..v15: {touched_v_callee}"
            assert not re.search(r"\b(?:sub|add)\s+sp,\s*sp\b", s_body), f"ohqc_oml_arm64.S:{fn} allocates stack frame"

        for src_label, body_txt in (("ohqc_oml_arm64.S", s_body), ("msvc/ohqc_oml_arm64.asm", m_body)):
            lines = [l.strip() for l in body_txt.splitlines() if l.strip() and not l.strip().startswith("hint")]
            core_txt, epi_txt = split_body_and_epilogue(lines, arm_epi_re)
            all_v = set(int(v) for v in re.findall(r"\b[vdqshb](\d+)\b", core_txt))
            zeroed_v = set(
                int(m.group(1))
                for m in re.finditer(r"\beor\s+v(\d+)\.16b,\s*v\1\.16b,\s*v\1\.16b\b", epi_txt)
            )
            assert all_v == zeroed_v, (
                f"{src_label}:{fn} V-reg parity mismatch: unzero_v={sorted(all_v - zeroed_v)}, extra_v={sorted(zeroed_v - all_v)}"
            )

            all_x = set(int(r) for r in re.findall(r"\b[xw](\d+)\b", core_txt))
            if fn in ARM64_X19_X28_FRAME_KERNELS:
                all_x -= set(range(19, 29))
            if fn in ARM64_RETVAL_KERNELS:
                all_x -= {0}
            zeroed_x = set(
                int(m.group(1))
                for m in re.finditer(r"\bmov\s+x(\d+),\s*xzr\b", epi_txt)
            )
            assert all_x == zeroed_x, (
                f"{src_label}:{fn} X-reg parity mismatch: unzero_g={sorted(all_x - zeroed_x)}, extra_g={sorted(zeroed_x - all_x)}"
            )

    assert found_arm64 == set(EXPECTED_ARM64_KERNELS), (
        f"ARM64 kernel inventory mismatch: missing={set(EXPECTED_ARM64_KERNELS) - found_arm64}, extra={found_arm64 - set(EXPECTED_ARM64_KERNELS)}"
    )
    print(
        f"OK [C arm64 .S & msvc/ohqc_oml_arm64.asm]: Audited {total} functions. "
        f"100% AAPCS64 ABI, callee-save scrub, anti-ping-pong & epilogue clean (unzero_v=0, extra_v=0, unzero_g=0, extra_g=0)."
    )
    return total


def _find_host_cc() -> str | None:
    env_cc = os.environ.get("CC", "").strip()
    if env_cc:
        tok = env_cc.split()[0]
        found = shutil.which(tok)
        if found:
            return found
    for cand in (
        "gcc", "cc", "clang",
        "gcc-14", "gcc-13", "gcc-12", "gcc-11", "gcc-10", "gcc-9", "gcc-8",
        "clang-18", "clang-16", "clang-14", "clang-12", "clang-10", "clang-8",
    ):
        found = shutil.which(cand)
        if found:
            return found
    return None


def audit_objdump() -> None:
    if not sys.platform.startswith("linux") or not shutil.which("objdump") or not shutil.which("readelf"):
        print("SKIP [objdump -d]: Non-Linux host or missing ELF objdump/readelf.")
        return
    x86_srcs = ["ohqc_oml_amd64.S"]
    x86_sysv_count = 0
    x86_win64_count = 0
    arm_fn_count = 0
    msvc_coff_ok = False
    mach = platform.machine().lower()
    host_cc = _find_host_cc()
    x86_cc = host_cc if mach in ("x86_64", "amd64") else shutil.which("x86_64-linux-gnu-gcc")
    x86_objdump = "objdump" if mach in ("x86_64", "amd64") else shutil.which("x86_64-linux-gnu-objdump")
    arm_cc = host_cc if mach in ("aarch64", "arm64") else shutil.which("aarch64-linux-gnu-gcc")
    arm_objdump = "objdump" if mach in ("aarch64", "arm64") else shutil.which("aarch64-linux-gnu-objdump")
    llvm_ml = shutil.which("llvm-ml")

    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = Path(tmpdir)
        if x86_cc and x86_objdump:
            for src in x86_srcs:
                obj_sysv = tmp / f"{src}.sysv.o"
                obj_win64 = tmp / f"{src}.win64.o"
                subprocess.run([x86_cc, "-I", str(C_DIR), "-c", str(C_DIR / src), "-o", str(obj_sysv)], check=True)
                subprocess.run([x86_cc, "-I", str(C_DIR), "-D_WIN64", "-c", str(C_DIR / src), "-o", str(obj_win64)], check=True)

                raw_sysv = subprocess.check_output([x86_objdump, "-d", str(obj_sysv)], text=True)
                check_no_evex_in_non_avx512_disasm(f"{src} (SysV)", raw_sysv)
                raw_win64 = subprocess.check_output([x86_objdump, "-d", str(obj_win64)], text=True)
                check_no_evex_in_non_avx512_disasm(f"{src} (_WIN64)", raw_win64)

                out_sysv = subprocess.check_output([x86_objdump, "-d", "--no-show-raw-insn", str(obj_sysv)], text=True)
                for blk in re.split(r"(?=^[0-9a-f]+ <\w+>:\n)", out_sysv, flags=re.M):
                    m_hdr = re.match(r"^[0-9a-f]+ <(\w+)>:\n(.*)", blk, flags=re.S)
                    if not m_hdr:
                        continue
                    fn, body = m_hdr.group(1), m_hdr.group(2)
                    x86_sysv_count += 1
                    rsp_refs = re.findall(r"[^\s,]*\(%rsp\)", body)
                    assert not rsp_refs, f"{src}:{fn} has unexpected stack references in SysV object: {rsp_refs}"
                    assert not re.search(r"\b(?:sub|add)\b[^\n]*%rsp", body), (
                        f"{src}:{fn} adjusts %rsp in SysV object"
                    )
                    insns = [
                        l.strip()
                        for l in body.strip().splitlines()
                        if l.strip() and not l.strip().endswith(":") and not re.search(r"\b(nop|nopl|nopw|cs nopw)\b|xchg\s+%ax,%ax", l)
                    ]
                    assert insns[0].endswith("endbr64"), f"{src}:{fn} does not start with endbr64: {insns[0]}"
                    assert insns[-1].endswith("ret") or insns[-1].endswith("retq"), f"{src}:{fn} does not end with ret: {insns[-1]}"

                notes_sysv = subprocess.check_output(["readelf", "-n", str(obj_sysv)], text=True)
                assert "IBT" in notes_sysv and "SHSTK" in notes_sysv, f"{src} missing CET IBT/SHSTK note: {notes_sysv}"

                out_win64 = subprocess.check_output([x86_objdump, "-d", "--no-show-raw-insn", str(obj_win64)], text=True)
                for blk in re.split(r"(?=^[0-9a-f]+ <\w+>:\n)", out_win64, flags=re.M):
                    m_hdr = re.match(r"^[0-9a-f]+ <(\w+)>:\n(.*)", blk, flags=re.S)
                    if not m_hdr:
                        continue
                    fn, body = m_hdr.group(1), m_hdr.group(2)
                    x86_win64_count += 1
                    insns = [
                        l.strip()
                        for l in body.strip().splitlines()
                        if l.strip() and not l.strip().endswith(":") and not re.search(r"\b(nop|nopl|nopw|cs nopw)\b|xchg\s+%ax,%ax", l)
                    ]
                    assert insns[0].endswith("endbr64"), f"{src} (_WIN64):{fn} does not start with endbr64: {insns[0]}"
                    assert insns[-1].endswith("ret") or insns[-1].endswith("retq"), (
                        f"{src} (_WIN64):{fn} does not end with ret: {insns[-1]}"
                    )

        if llvm_ml:
            msvc_obj = tmp / "ohqc_oml_amd64.obj"
            subprocess.run(
                [llvm_ml, "-m64", "/c", "/Fo", str(msvc_obj), str(C_DIR / "msvc" / "ohqc_oml_amd64.asm")],
                check=True,
                stdout=subprocess.DEVNULL,
            )
            raw_coff = subprocess.check_output(["objdump", "-d", str(msvc_obj)], text=True)
            check_no_evex_in_non_avx512_disasm("msvc/ohqc_oml_amd64.obj", raw_coff)
            relocs = subprocess.check_output(["objdump", "-r", str(msvc_obj)], text=True)
            assert "IMAGE_REL_AMD64_ADDR32" not in relocs, (
                f"ohqc_oml_amd64.obj contains non-RIP-relative ADDR32 relocation:\n{relocs}"
            )
            msvc_coff_ok = msvc_obj.exists() and msvc_obj.stat().st_size > 0

        if arm_cc and arm_objdump:
            obj_arm = tmp / "ohqc_oml_arm64.o"
            subprocess.run(
                [arm_cc, "-I", str(C_DIR), "-march=armv8-a+crypto", "-c", str(C_DIR / "ohqc_oml_arm64.S"), "-o", str(obj_arm)],
                check=True,
            )
            notes_arm = subprocess.check_output(["readelf", "-n", str(obj_arm)], text=True)
            assert "BTI" in notes_arm and "PAC" in notes_arm, f"ohqc_oml_arm64.o missing BTI/PAC note: {notes_arm}"
            out_arm = subprocess.check_output([arm_objdump, "-d", "--no-show-raw-insn", str(obj_arm)], text=True)
            for blk in re.split(r"(?=^[0-9a-f]+ <\w+>:\n)", out_arm, flags=re.M):
                m_hdr = re.match(r"^[0-9a-f]+ <(\w+)>:\n(.*)", blk, flags=re.S)
                if not m_hdr:
                    continue
                fn, body = m_hdr.group(1), m_hdr.group(2)
                arm_fn_count += 1
                sp_refs = [l.strip() for l in body.splitlines() if "sp" in l]
                if fn in ARM64_D8_D15_FRAME_KERNELS:
                    scrubs = [l for l in sp_refs if "stp\txzr, xzr," in l]
                    assert len(scrubs) == 4, f"ohqc_oml_arm64.o:{fn} expected 4 stp xzr scrubs, got {len(scrubs)}"
                elif fn in ARM64_X19_X28_FRAME_KERNELS:
                    scrubs = [l for l in sp_refs if "stp\txzr, xzr," in l]
                    assert len(scrubs) == 8, f"ohqc_oml_arm64.o:{fn} expected 8 stp xzr scrubs, got {len(scrubs)}"
                else:
                    assert not sp_refs, f"ohqc_oml_arm64.o:{fn} unexpected sp instruction: {sp_refs}"
                insns = [l.strip() for l in body.strip().splitlines() if l.strip() and not l.strip().endswith(":") and not re.search(r"\bnop\b", l)]
                assert "bti\tc" in insns[0] or "hint\t#0x22" in insns[0], (
                    f"ohqc_oml_arm64.o:{fn} does not start with bti c: {insns[0]}"
                )
                assert insns[-1].endswith("ret"), f"ohqc_oml_arm64.o:{fn} does not end with ret: {insns[-1]}"

    coff_msg = ", plus llvm-ml Win64 COFF assembly OK" if msvc_coff_ok else ""
    print(
        f"OK [objdump -d]: Verified {x86_sysv_count} SysV x86_64, {x86_win64_count} _WIN64 x86_64, "
        f"and {arm_fn_count} aarch64 compiled object functions{coff_msg}. Zero 0x62 EVEX in non-AVX512, zero secret stack spills."
    )


def main() -> int:
    audit_c_amd64_S_and_masm()
    audit_c_arm64_S_and_armasm()
    audit_objdump()
    return 0


if __name__ == "__main__":
    sys.exit(main())
