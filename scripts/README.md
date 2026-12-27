## OHQC-OML Auxiliary Scripts

Standalone verification, benchmarking, and assembly code-generation scripts for `ohqc-oml-c`.

## Tools

### 1. `verify_cross_kat.py`

Cross-language tier-by-tier and full Cartesian product (Go tier A x C tier B) KAT parity harness comparing Go (`ohqc-oml`, backed by `ohqc`) and C (`ohqc-oml-c`, backed by `ohqc-c`) across ML-KEM-768, ML-KEM-1024, OHQC-OML-1, OHQC-OML-3, and OHQC-OML-5 deterministic key generation (including 320-bit division-free Floyd fixed-weight sampling), encapsulation, Soft-Margin GMD-RS + ML-KEM decapsulation, implicit-rejection ciphertext tampering, and runtime tier introspection across all execution tiers (`purego` <-> `purec`, `pclmul`, `avx2`, `avx512` on x86-64, `purec` and `arm64` under `qemu-aarch64-static -cpu max` or native aarch64, and Big-Endian s390x under `qemu-s390x-static`), asserting 100% bit-for-bit equality. Supports `--full` for extended multi-vector suites across all parameter sets. Resolves the Go repositories via `OHQC_OML_GO_DIR` and `OHQC_GO_DIR` or adjacent relative paths (`../ohqc-oml` and `../ohqc`).

```bash
python3 scripts/verify_cross_kat.py
OHQC_OML_GO_DIR=/path/to/ohqc-oml OHQC_GO_DIR=/path/to/ohqc python3 scripts/verify_cross_kat.py --full
```

### 2. `run_bench.py`

Automated multi-tier benchmark runner executing `./ohqc_oml_test --bench` across all supported hardware dispatch tiers on the current host (`purec`, `pclmul`, `avx2`, `avx512` on x86-64; `purec`, `arm64` on aarch64) and printing a consolidated Markdown table with latency (ns/op) and cycle counts (cycles/op). Honors `OHQC_DISABLE_AVX2_SUBFEAT=1` for benchmarking baseline AVX2 without VEX `VPCLMULQDQ` / GFNI sub-features.

```bash
python3 scripts/run_bench.py
OHQC_DISABLE_AVX2_SUBFEAT=1 ./ohqc_oml_test --bench --tier=avx2
```

### 3. `gen_msvc_asm.py`

Self-contained generator for Microsoft MASM (`ml64.exe` / `llvm-ml`, `msvc/ohqc_oml_amd64.asm`) and ARMASM64 (`armasm64.exe`, `msvc/ohqc_oml_arm64.asm`) assembly files directly from GNU GAS (`ohqc_oml_amd64.S` and `ohqc_oml_arm64.S`) sources. Supports `--check` to verify zero drift between `.S` and `msvc/*.asm`.

```bash
python3 scripts/gen_msvc_asm.py
python3 scripts/gen_msvc_asm.py --check
```

### 4. `audit_asm_epilogues.py`

Static and disassembly (`objdump -d`) auditor for GNU GAS (`ohqc_oml_amd64.S`, `ohqc_oml_arm64.S`), Microsoft MASM / ARMASM64 (`msvc/ohqc_oml_amd64.asm`, `msvc/ohqc_oml_arm64.asm`), and compiled object files (`.o` / `.obj`). Verifies:
- Zero-byte stack frames on SysV x86-64 and non-Keccak AAPCS64 ARM64 functions
- 100% epilogue vector (`xmm`/`ymm`/`zmm`/`v0..v31`), opmask (`k1..k7`), and volatile GPR zeroization strictly before `vzeroupper` and `ret`
- Zero `0x62` EVEX prefixes in non-`avx512` (`avx2`, `sse41`, `gpr_amd64`) object symbols across SysV, `_WIN64`, and MASM COFF
- Zero legacy-SSE instructions inside VEX/EVEX functions
- Windows x64 (`_WIN64`) non-volatile register (`XMM6..XMM15`, `RSI`, `RDI`) save/restore and stack-slot wiping
- ARM64 AAPCS64 (`d8..d15`, `x19..x28`) callee-saved register preservation, stack save-slot scrubbing, anti-ping-pong GPR purity, and `bti c` / `endbr64` landing pads

```bash
python3 scripts/audit_asm_epilogues.py
```
