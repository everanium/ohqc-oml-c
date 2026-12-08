## OHQC-OML Auxiliary Scripts

This directory contains standalone verification and code-generation tooling for `ohqc-oml-c`. Benchmarks are executed directly via the test binary (`./ohqc_oml_test --bench [--tier=purec|pclmul|avx2|avx512|arm64]` or `make bench`).

## Tools

### 1. `verify_cross_kat.py`

Cross-language tier-by-tier and full Cartesian product (`Go[tier_A] x C[tier_B]`) KAT parity harness comparing Go (`ohqc-oml`) and C (`ohqc-oml-c`) across `ML-KEM-768`, `ML-KEM-1024`, `OHQC-OML-1`, `OHQC-OML-3`, and `OHQC-OML-5` deterministic key generation, encapsulation, decapsulation, implicit-rejection ciphertext tampering, and runtime tier introspection across all execution tiers (`purego` <-> `purec`, `pclmul`, `avx2`, `avx512` on `x86-64`, `purec` and `arm64` under `qemu-aarch64-static -cpu max` or native `aarch64`, and Big-Endian `s390x` under `qemu-s390x-static`), asserting 100% bit-for-bit equality. Supports `--full` for extended multi-vector suites across all parameter sets. Resolves the Go repositories via `OHQC_OML_GO_DIR` and `OHQC_GO_DIR` or adjacent relative paths (`../ohqc-oml` and `../ohqc`).

```bash
python3 scripts/verify_cross_kat.py
OHQC_OML_GO_DIR=/path/to/ohqc-oml OHQC_GO_DIR=/path/to/ohqc python3 scripts/verify_cross_kat.py --full
```

### 2. `gen_msvc_asm.py`

Self-contained generator for Microsoft MASM (`ml64.exe`, `msvc/ohqc_oml_amd64.asm`) and ARMASM64 (`armasm64.exe`, `msvc/ohqc_oml_arm64.asm`) assembly files directly from the C repository's GNU GAS (`ohqc_oml_amd64.S` and `ohqc_oml_arm64.S`) sources. Supports `--check` to verify zero drift between `.S` and `msvc/*.asm`.

```bash
python3 scripts/gen_msvc_asm.py
python3 scripts/gen_msvc_asm.py --check
```

### 3. `audit_asm_epilogues.py`

Static and disassembly (`objdump -d`) auditor for GNU GAS (`ohqc_oml_amd64.S`, `ohqc_oml_arm64.S`), Microsoft MASM / ARMASM64 (`msvc/ohqc_oml_amd64.asm`, `msvc/ohqc_oml_arm64.asm`), and compiled object files (`.o` / `.obj`). Verifies:
- Zero-byte stack frames on SysV x86-64 and non-Keccak AAPCS64 ARM64 functions
- 100% epilogue vector (`xmm`/`ymm`/`zmm`/`v0..v31`), opmask (`k1..k7`), and volatile GPR zeroization before `ret`
- Zero legacy-SSE instructions inside VEX/EVEX functions
- Windows x64 (`_WIN64`) non-volatile register (`XMM6..XMM15`, `RSI`, `RDI`) save/restore and stack-slot wiping
- `vzeroupper` placement immediately before `ret` in wide-vector (`YMM`/`ZMM`) functions
- ARM64 AAPCS64 (`d8..d15`, `x19..x28`) callee-saved register preservation, stack save-slot scrubbing, anti-ping-pong GPR purity, and `bti c` / `endbr64` landing pads

```bash
python3 scripts/audit_asm_epilogues.py
```
