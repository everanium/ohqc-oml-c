## OHQC-OML: Interlocked Quasi-Cyclic Code + Origami-Cloaked Module-LWE Post-Quantum KEM (OHQC-OML-1, OHQC-OML-3, OHQC-OML-5) C + Assembly Reference Library

C99 + Assembly reference implementation of the **OHQC-OML** hybrid post-quantum key encapsulation mechanism across NIST Security Categories 1, 3, and 5 (**OHQC-OML-1**, **OHQC-OML-3**, **OHQC-OML-5**), interlocking an **OHQC** Hamming Quasi-Cyclic syndrome-decoding backbone over GF(2)[X]/(X^n - 1) with an **Origami-512**-cloaked **NIST FIPS 203 ML-KEM** Module-LWE rung over Z_3329[X]/(X^256 + 1):
1. **Orthogonal Dual-Assumption IND-CCA2 Survival (QCSD AND Module-LWE)**: Combines a code-based OHQC-{1,3,5} primary strand with a lattice-based ML-KEM-{768,1024} secondary strand through a full-transcript dual-stream `OrigamiDerive` (SHAKE256 ^ Origami-512) split-PRF combiner, retaining IND-CCA2 confidentiality whenever at least one hard problem remains intractable.
2. **Epistemic Ciphertext Cloaking of the Lattice Strand (`OHQC-OML-v1-CLOAK`)**: Masks the serialized ML-KEM ciphertext `ct_2` under a pseudorandom pad derived via `OrigamiDerive` from the OHQC shared secret `ss_1`, `pkDigest`, and H(`ct_1`). Without breaking the OHQC quasi-cyclic syndrome-decoding ciphertext `ct_1`, an external observer sees a uniform random bitstring in place of the (u, v) Module-LWE ciphertext components.
3. **Strict Dual Public-Key Canonicality & Constant-Time Zero-Allocation Execution**: Enforces both OHQC unused trailing-bit rejection (`0xE0`, `0xF8`, `0xE0`) and the mandatory FIPS 203 Section 7.2 constant-time < 3329 encapsulation-key modulus check across all 256 * k 12-bit polynomial coefficients, paired with unconditional Fujisaki-Okamoto re-encryption in both strands, zero dynamic heap allocations, zero hardware integer division instructions, and canary-verified stack/SIMD/GPR scrubbing across all execution tiers.

Built on **[everanium/ohqc-c](https://github.com/everanium/ohqc-c)**. Companion Go + Assembly reference library: **[everanium/ohqc-oml](https://github.com/everanium/ohqc-oml)**.

[![C Standard: C99 / C11](https://img.shields.io/badge/C-C99_%2F_C11-blue.svg)](ohqc_oml.h)
[![static-analysis: passing](https://img.shields.io/badge/static--analysis-passing-green)](Makefile)
[![Coverage](https://img.shields.io/badge/coverage-98%25-brightgreen)](https://github.com/everanium/ohqc-oml-c)
[![License: Apache-2.0 / MIT](https://img.shields.io/badge/License-Apache_2.0_OR_MIT-blue.svg)](#license)

---

## Overview

`libohqc_oml` implements three IND-CCA2 hybrid post-quantum KEM parameter sets (OHQC-OML-1, OHQC-OML-3, OHQC-OML-5) with zero external runtime dependencies beyond the sibling `ohqc-c` source tree and zero dynamic heap allocations:

- **Primary Quasi-Cyclic Code-Based Backbone (OHQC-1, OHQC-3, OHQC-5)**: Prime-degree binary polynomial rings GF(2)[X]/(X^n - 1) (n in {17,669, 35,851, 57,637}, ord_n(2) = n - 1) paired with concatenated systematic Reed–Solomon and duplicated first-order Reed–Muller error correction (RS + Dup_m-RM(1,7)), `OrigamiAONT` all-or-nothing message pre-conditioning, constant-time division-free fixed-weight sampling, and dual blinded Fujisaki–Okamoto ciphertext accumulators.
- **Secondary NIST FIPS 203 Module-Lattice Rung (ML-KEM-768, ML-KEM-1024)**: Exact FIPS 203 arithmetic over Z_3329[X]/(X^256 + 1) (ML-KEM-768 with rank k = 3 for OHQC-OML-1; ML-KEM-1024 with rank k = 4 for OHQC-OML-3 and OHQC-OML-5), featuring 100% constant-time `ByteDecode_12` modulus validation (< 3329), division-free matrix coordinate stepping and `Compress_d` (`divd = ((uint32_t)x << d) + 1664U; quot = (uint32_t)(((uint64_t)divd * 5039ULL) >> 24U); rem = divd - quot * 3329U; quot += (3328U - rem) >> 31U` with zero hardware division instructions), and implicit rejection J(z || c).
- **Interlocked Encapsulation & Origami-512 Epistemic Ciphertext Cloaking**:
  - **Composite Key Digest**: `pk_digest = SHAKE256("OHQC-OML-v1-PK" || byte(paramID) || pk_1 || pk_2)[0..31]` binds every sub-derivation to the exact parameter set (paramID in {1, 3, 5}) and canonical (`pk_1`, `pk_2`) byte representation.
  - **Independent Dual-Rung Coins**: Composite randomness `coins = coins_1 || coins_2` supplies `coins_1` (32 / 40 / 48 B) to `OHQC.EncapsDerand(pk_1, coins_1) -> (ct_1, ss_1)` and passes `coins_2` (32 B) directly as m to `ML-KEM.Encaps_internal(pk_2, coins_2) -> (ct_2, ss_2)`.
  - **Primary Ciphertext Digest & Epistemic Ciphertext Cloaking**: With `h_1 = SHAKE256("OHQC-OML-v1-CT1" || byte(paramID) || ct_1)[0..31]`, encapsulation masks `ct_2` on the wire as `ct_2_cloaked = ct_2 ^ OrigamiDerive("OHQC-OML-v1-CLOAK", ss_1, byte(paramID) || pk_digest || h_1)[0..|ct_2|-1]`. An adversary unable to invert the primary quasi-cyclic syndrome-decoding ciphertext `ct_1` observes only an indistinguishable masked byte string `ct_2_cloaked` in place of structured Module-LWE samples.
- **Transcript-Bound Origami-512 Combiner**: With `h_2 = SHAKE256("OHQC-OML-v1-CT2" || byte(paramID) || ct_2_cloaked)[0..31]`, the final 256-bit shared secret is derived over the complete transcript as:
  - `ss = OrigamiDerive("OHQC-OML-v1-COMB", ss_1 || ss_2, byte(paramID) || pk_digest || h_1 || h_2)[0..31]`
  - Preserves IND-CCA2 security whenever at least one component KEM (OHQC over QCSD or ML-KEM over Module-LWE) and the transcript-bound Origami-512 / SHAKE256 derivation remain unbroken.
- **Lockstep Multi-Tier Hardware Dispatch & Hidden Base Symbol Isolation**: Runtime CPU + OS vector-state detection across AVX-512, AVX2, SSE4.1 + PCLMULQDQ, ARM64 NEON + PMULL, and portable constant-time 32/64-bit Little/Big-Endian C99 (`purec`). Base `ohqc-c` translation units are compiled directly into `libohqc_oml` with `-DOHQC_API=` hidden visibility so `libohqc_oml.so` exports strictly `ohqc_oml*` symbols with zero namespace collisions.

---

## Public API (`ohqc_oml.h`)

See **[API.md](API.md)** for the complete function-by-function C99 specification, pre-expanded key structures, standalone FIPS 203 ML-KEM functions, constants, and PQClean / SUPERCOP wrapper interfaces.

| Category | Exported Symbols (`ohqc_oml.h`) | Sizes | Summary |
| :--- | :--- | :---: | :--- |
| **[Constants & Sizes](API.md#1-types-structures-and-constants)** | `OHQC_OML_VERSION*`, `OHQC_OML_API`, `OHQC_OML{1,3,5}_PUBLIC_KEY_SIZE`, `OHQC_OML{1,3,5}_CIPHERTEXT_SIZE`, `OHQC_OML{1,3,5}_SECRET_KEY_SEED_SIZE`, `OHQC_OML{1,3,5}_SHARED_SECRET_SIZE`, `OHQC_OML{1,3,5}_COINS_SIZE` | 32–15,989 B | Version macros, visibility attributes, component dimensions, and composite wire sizes |
| **[Dispatch, CSPRNG & Zeroize](API.md#2-runtime-dispatch-self-test-csprng-and-memory-zeroization)** | `ohqc_oml_tier_t`, `ohqc_oml_version`, `ohqc_oml_tier{,_code,_supported}`, `ohqc_oml_available_tiers`, `ohqc_oml_set_tier{,_code}`, `ohqc_oml_use_hardware_acceleration`, `ohqc_oml_selftest`, `ohqc_oml_zeroize`, `ohqc_oml_randombytes` | — | Lockstep runtime ISA tier selection/override, CAST self-test, OS CSPRNG, and DSE-resistant zeroization |
| **[Seed-Based One-Shot KEM](API.md#31-seed-based-one-shot-kem-api)** | `ohqc_oml{1,3,5}_keygen{,_derand}`, `ohqc_oml{1,3,5}_encaps{,_derand}`, `ohqc_oml{1,3,5}_decaps_seed` | 96 B SK seed | Compact 96-byte secret seed KEM matching PQClean / SUPERCOP wire interfaces |
| **[Pre-Expanded High-Throughput KEM](API.md#32-pre-expanded-high-throughput-kem-api)** | `ohqc_oml{1,3,5}_pk_t`, `ohqc_oml{1,3,5}_sk_t`, `ohqc_oml{1,3,5}_pk_parse`, `ohqc_oml{1,3,5}_sk_expand`, `ohqc_oml{1,3,5}_encaps_pk{,_derand}`, `ohqc_oml{1,3,5}_decaps`, `ohqc_oml{1,3,5}_sk_zeroize` | Cached RAM structs | Amortizes OHQC h expansion, pre-transposed ML-KEM `a_hat_t` matrix generation, `(x, y, s_hat)` key schedules, and `pk_digest` hashing across repeated calls |
| **[Standalone FIPS 203 ML-KEM](API.md#4-standalone-nist-fips-203-deterministic-ml-kem-apis-ml-kem-768-ml-kem-1024)** | `ohqc_oml_mlkem{768,1024}_{keygen_derand,encaps_derand,decaps_seed}` | 32–1,568 B | Deterministic NIST FIPS 203 ML-KEM-768 and ML-KEM-1024 reference/SIMD entry points |
| **[PQClean & SUPERCOP Wrappers](API.md#5-pqclean-and-supercop-c99-wrappers-pqclean-supercop)** | `pqclean/crypto_kem/ohqc-oml-{1,3,5}/clean/`, `supercop/crypto_kem/ohqcoml{1,3,5}/ref/` | 96–15,989 B | Drop-in PQClean (`clean`) and SUPERCOP (eBACS `ref`) C99 `crypto_kem` packages |

---

## Cryptographic Constructions & Parameters

### 1. Parameter Suites (OHQC-OML-1, OHQC-OML-3, OHQC-OML-5)

| Parameter / Wire Object | OHQC-OML-1 (NIST Cat 1) | OHQC-OML-3 (NIST Cat 3) | OHQC-OML-5 (NIST Cat 5) |
| :--- | :---: | :---: | :---: |
| ParamSet ID (`uint8_t`) | 1 (`0x01`) | 3 (`0x03`) | 5 (`0x05`) |
| Primary Code Backbone (`pk_1`, `ct_1`) | OHQC-1 (n = 17,669) | OHQC-3 (n = 35,851) | OHQC-5 (n = 57,637) |
| Cloaked Lattice Rung (`pk_2`, `ct_2`) | ML-KEM-768 (k = 3, d_u = 10, d_v = 4) | ML-KEM-1024 (k = 4, d_u = 11, d_v = 5) | ML-KEM-1024 (k = 4, d_u = 11, d_v = 5) |
| `pk_1` / `pk_2` Component Sizes | 2,241 B / 1,184 B | 4,514 B / 1,568 B | 7,237 B / 1,568 B |
| **Composite Public Key Size** (`pk_1 \|\| pk_2`) | **3,425 B** | **6,082 B** | **8,805 B** |
| `ct_1` / `ct_2_cloaked` Component Sizes | 4,433 B / 1,088 B | 8,978 B / 1,568 B | 14,421 B / 1,568 B |
| **Composite Ciphertext Size** (`ct_1 \|\| ct_2_cloaked`) | **5,521 B** | **10,546 B** | **15,989 B** |
| **Secret Key Seed Size** (`dk_1 [32] \|\| d [32] \|\| z [32]`) | **96 B** | **96 B** | **96 B** |
| **Encapsulation Coins Size** (`coins_1 \|\| coins_2`) | **64 B** (32 + 32) | **72 B** (40 + 32) | **80 B** (48 + 32) |
| **Shared Secret Size** (`ss`) | **32 B** | **32 B** | **32 B** |
| Isolated Strand Decryption Failure Rates (OHQC / ML-KEM) | 2^-127.9 / 2^-164.8 | 2^-196.4 / 2^-174.8 | 2^-257.0 / 2^-174.8 |

---

### 2. Interlocking Protocol & Failure Isolation

1. **Independent Key Generation & Dual Canonicality Validation**:
   - `ohqc_oml{1,3,5}_keygen_derand` splits the 96-byte seed into `(seed_1 [32], d [32], z [32])`, generates `(pk_1, dk_1)` via OHQC and `pk_2` via final FIPS 203 `ML-KEM.KeyGen_internal(d, z)`, and outputs `pk = pk_1 || pk_2`.
   - `ohqc_oml{1,3,5}_pk_parse` and `ohqc_oml{1,3,5}_encaps*` validate both `pk_1` (rejecting non-zero unused high bits in the final byte of s) and `pk_2` (scanning all 256 * k 12-bit coefficients in constant time with zero early exit and rejecting any coefficient >= 3329).
2. **Causal Backbone Cloaking & Transcript-Bound Split-PRF Combiner**:
   - Encapsulation computes `(ct_1, ss_1)` under OHQC and `(ct_2, ss_2)` under ML-KEM, derives `mask_2 = OrigamiDerive("OHQC-OML-v1-CLOAK", ss_1, paramID || pk_digest || h_1)`, cloaks `ct_2_cloaked = ct_2 ^ mask_2`, hashes `h_2 = SHAKE256("OHQC-OML-v1-CT2" || paramID || ct_2_cloaked)`, and derives `ss = OrigamiDerive("OHQC-OML-v1-COMB", ss_1 || ss_2, paramID || pk_digest || h_1 || h_2)`.
   - Decapsulation executes 100% branchlessly on ciphertext content: `OHQC.Decaps` recovers `ss_1` (or its constant-time implicit-rejection pseudorandom key on `ct_1` tamper), uncloaks `ct_2_hat = ct_2_cloaked ^ mask_2`, executes `ML-KEM.Decaps_internal` (with unconditional FO re-encryption and `J(z || ct_2_hat)` implicit rejection), and combines `(ss_1, ss_2)` with the full `(paramID, pk_digest, h_1, h_2)` transcript.
   - Modifying any bit of `ct_1` alters both `ss_1` and `h_1`, simultaneously scrambling `mask_2` (cascading into ML-KEM implicit rejection on `ct_2_hat`) and shifting the `OHQC-OML-v1-COMB` transcript context. Modifying any bit of `ct_2_cloaked` alters `h_2` and triggers ML-KEM implicit rejection without perturbing OHQC decoding.

---

## Hardware Acceleration & ABI Support

`libohqc_oml` detects CPU instruction extensions and OS vector state at startup (CPUID + XGETBV on x86-64, `getauxval(AT_HWCAP)` / `IsProcessorFeaturePresent` / Apple Silicon crypto baseline on arm64) and dispatches both ML-KEM and OHQC kernels in lockstep:

| Tier | Enum (`ohqc_oml_tier_t`) | Hardware Requirement | Accelerated ML-KEM & Interlock Kernels (+ Embedded OHQC Kernels) |
| :--- | :---: | :--- | :--- |
| **`avx512`** | `OHQC_OML_TIER_AVX512` (4) | x86-64 POPCNT + AVX-512F/BW/DQ/VL + VPCLMULQDQ + GFNI + OS ZMM | AVX-512 16-lane int16 NTT / InvNTT, `PolyVecBaseMulAcc` (k in {3, 4}), constant-time `PolyNormalize`, `Encode12` / `Decode12Check`, CBD_2, 4-way ZMM Keccak-f[1600] (`SampleNTTx4`), fused register-resident `PRF_CBD2x4`, VPTERNLOGQ single-lane Keccak-f[1600], ZMM `CloakXOR`, plus AVX-512 9-VPCLMULQDQ hierarchical Karatsuba / GFNI OHQC kernels |
| **`avx2`** | `OHQC_OML_TIER_AVX2` (3) | x86-64 SSE4.1 + PCLMULQDQ + AVX + AVX2 + BMI1 + OS YMM | AVX2 16-lane int16 NTT / InvNTT, `PolyVecBaseMulAcc`, `PolyNormalize`, `Encode12` / `Decode12Check`, CBD_2, 4-way YMM Keccak-f[1600] (`SampleNTTx4`, `PRF_CBD2x4`) + BMI1 ANDNQ single-lane Keccak-f[1600], YMM `CloakXOR`, plus AVX2 OHQC kernels |
| **`pclmul`** | `OHQC_OML_TIER_PCLMUL` (2) | x86-64 SSE4.1 + PCLMULQDQ | SSE4.1 8-lane int16 NTT / InvNTT, `PolyVecBaseMulAcc`, `PolyNormalize`, `Encode12` / `Decode12Check`, CBD_2, 2-way XMM Keccak-f[1600], XMM `CloakXOR`, 64-bit GPR Keccak-f[1600], plus SSE4.1 + PCLMULQDQ OHQC kernels |
| **`arm64`** | `OHQC_OML_TIER_ARM64` (5) | ARM64 NEON + PMULL (FEAT_PMULL) | ARM64 NEON 8-lane int16 NTT / InvNTT, 32-bit `SMLAL`/`SMLAL2` deferred-Montgomery `PolyVecBaseMulAcc`, `PolyNormalize`, `Encode12` / `Decode12Check`, CBD_2, register-resident 2-way NEON Keccak-f[1600] (`v0..v24`), fused register-resident `PRF_CBD2x2`, 25-lane GPR EOR+BIC+ROR Keccak-f[1600], 64-byte NEON `CloakXOR`, plus NEON + PMULL OHQC kernels |
| **`purec`** | `OHQC_OML_TIER_PUREC` (1) | All 32-bit & 64-bit Little/Big-Endian CPUs (x86_64, aarch64, riscv64, s390x BE, ppc64le, arm, i386, mips64 BE, mips BE, loongarch64) | Constant-time signed Montgomery/Barrett C99 ML-KEM kernels (standard FIPS 203 natural-order normal-domain `[256]int16` boundary invariant), division-free codecs, and portable OHQC kernels |

- **Cross-OS & Cross-Assembler Support**: GNU GAS / Clang Integrated Assembler (`ohqc_oml_amd64.S`, `ohqc_oml_arm64.S`) for Linux ELF, macOS Mach-O, BSD, and Windows MinGW-w64 COFF, plus pre-generated Microsoft Visual Studio MASM (`msvc/ohqc_oml_amd64.asm`) and ARMASM64 (`msvc/ohqc_oml_arm64.asm`) sources selected automatically by `CMakeLists.txt`.
- **Zeroization & ELF Hardening**: Every assembly kernel executes with Intel CET `endbr64` (IBT|SHSTK) or ARM FEAT_BTI `bti c` landing pads, non-executable `.note.GNU-stack`, hidden internal symbol visibility (`libohqc_oml.so` exports strictly `ohqc_oml*` API symbols), and complete vector/GPR epilogue scrubbing before `ret`. Composite C routines scrub all secret buffers via DSE-resistant `ohqc_oml_secure_wipe`, scrub full-depth `NOINLINE` leaf and outer stack frames (`ohqc_oml_wipe_leaf_stack`, `ohqc_oml_wipe_stack`), and clobber volatile SIMD/GPR registers (`ohqc_oml_zeroize_test`).

---

## Benchmarks

### 1. Intel Core i7-11700K (3.60 GHz, x86_64 Linux)

Single-core latency in microseconds (µs/op, cycle counts at nominal 3.60 GHz via `python3 scripts/run_bench.py`, GCC 15.2 `-O3`, 0 heap allocations):

| Operation | `purec` (µs) | `pclmul` (µs) | `avx2` (µs) | `avx512` (µs / cycles) | Speedup (`avx512` vs `purec`) |
| :--- | ---: | ---: | ---: | ---: | :---: |
| **OHQC-OML-1 KeyGen** | 430.5 | 130.5 | 66.5 | **42.5** (152,892 cyc) | 10.1x |
| **OHQC-OML-1 EncapsPK (`ohqc_oml1_pk_t`)** | 838.2 | 271.4 | 168.7 | **121.9** (438,683 cyc) | 6.9x |
| **OHQC-OML-1 Encaps (raw pk bytes)** | 950.2 | 334.9 | 209.2 | **149.3** (537,354 cyc) | 6.4x |
| **OHQC-OML-1 Decaps (`ohqc_oml1_sk_t`)** | 1,413.9 | 476.0 | 317.2 | **241.3** (868,597 cyc) | 5.9x |
| **OHQC-OML-1 DecapsSeed** | 1,920.9 | 633.5 | 403.8 | **296.7** (1,067,953 cyc) | 6.5x |
| **OHQC-OML-3 KeyGen** | 1,033.1 | 242.6 | 126.1 | **79.5** (286,363 cyc) | 13.0x |
| **OHQC-OML-3 EncapsPK (`ohqc_oml3_pk_t`)** | 2,041.2 | 506.2 | 343.3 | **236.7** (852,254 cyc) | 8.6x |
| **OHQC-OML-3 Encaps (raw pk bytes)** | 2,240.7 | 632.2 | 401.0 | **281.6** (1,013,707 cyc) | 8.0x |
| **OHQC-OML-3 Decaps (`ohqc_oml3_sk_t`)** | 3,345.0 | 917.6 | 615.2 | **473.1** (1,703,160 cyc) | 7.1x |
| **OHQC-OML-3 DecapsSeed** | 4,431.8 | 1,196.7 | 777.5 | **574.3** (2,067,372 cyc) | 7.7x |
| **OHQC-OML-5 KeyGen** | 2,043.9 | 398.5 | 218.0 | **137.3** (494,117 cyc) | 14.9x |
| **OHQC-OML-5 EncapsPK (`ohqc_oml5_pk_t`)** | 4,126.0 | 839.5 | 564.1 | **400.5** (1,441,873 cyc) | 10.3x |
| **OHQC-OML-5 Encaps (raw pk bytes)** | 4,367.6 | 1,010.0 | 662.9 | **463.0** (1,666,645 cyc) | 9.4x |
| **OHQC-OML-5 Decaps (`ohqc_oml5_sk_t`)** | 6,725.4 | 1,509.1 | 1,042.9 | **792.2** (2,851,878 cyc) | 8.5x |
| **OHQC-OML-5 DecapsSeed** | 8,857.7 | 1,965.8 | 1,314.3 | **978.7** (3,523,351 cyc) | 9.1x |
| `MLKEM_NTT` (ns/op) | 2,570.3 ns | 138.4 ns | 72.0 ns | **55.1 ns** (198 cyc) | 46.6x |
| `MLKEM_InvNTT` (ns/op) | 1,791.0 ns | 172.7 ns | 76.6 ns | **62.9 ns** (226 cyc) | 28.5x |
| `MLKEM_BaseMulAcc` (k = 4, ns/op) | 2,176.8 ns | 251.2 ns | 123.1 ns | **82.3 ns** (296 cyc) | 26.4x |
| `CloakXOR` (1568 B, ns/op) | 47.0 ns | 54.1 ns | 30.1 ns | **15.8 ns** (57 cyc) | 3.0x |

### 2. AWS Graviton4 Neoverse-V2 (c8g.4xlarge, aarch64 Linux)

Single-core latency in microseconds (µs/op, cycle counts at 3.00 GHz via `./ohqc_oml_test --bench`):

| Operation | `purec` (µs) | `arm64` NEON + PMULL (µs / cycles) | Speedup (`arm64` vs `purec`) |
| :--- | ---: | ---: | :---: |
| **OHQC-OML-1 KeyGen** | 391.9 | **116.8** (350,453 cyc) | 3.4x |
| **OHQC-OML-1 EncapsPK (`ohqc_oml1_pk_t`)** | 764.2 | **239.6** (718,873 cyc) | 3.2x |
| **OHQC-OML-1 Encaps (raw pk bytes)** | 878.2 | **305.5** (916,525 cyc) | 2.9x |
| **OHQC-OML-1 Decaps (`ohqc_oml1_sk_t`)** | 1,310.2 | **446.7** (1,339,988 cyc) | 2.9x |
| **OHQC-OML-1 DecapsSeed** | 1,739.1 | **591.9** (1,775,802 cyc) | 2.9x |
| **OHQC-OML-3 KeyGen** | 912.5 | **233.9** (701,703 cyc) | 3.9x |
| **OHQC-OML-3 EncapsPK (`ohqc_oml3_pk_t`)** | 1,816.7 | **479.2** (1,437,470 cyc) | 3.8x |
| **OHQC-OML-3 Encaps (raw pk bytes)** | 2,014.7 | **607.3** (1,821,954 cyc) | 3.3x |
| **OHQC-OML-3 Decaps (`ohqc_oml3_sk_t`)** | 3,012.1 | **895.0** (2,685,073 cyc) | 3.4x |
| **OHQC-OML-3 DecapsSeed** | 3,983.6 | **1,173.1** (3,519,271 cyc) | 3.4x |
| **OHQC-OML-5 KeyGen** | 1,772.2 | **412.5** (1,237,393 cyc) | 4.3x |
| **OHQC-OML-5 EncapsPK (`ohqc_oml5_pk_t`)** | 3,551.9 | **888.0** (2,664,107 cyc) | 4.0x |
| **OHQC-OML-5 Encaps (raw pk bytes)** | 3,841.0 | **1,003.6** (3,010,859 cyc) | 3.8x |
| **OHQC-OML-5 Decaps (`ohqc_oml5_sk_t`)** | 5,886.1 | **1,568.1** (4,704,249 cyc) | 3.8x |
| **OHQC-OML-5 DecapsSeed** | 7,739.7 | **2,057.5** (6,172,601 cyc) | 3.8x |
| `MLKEM_NTT` (ns/op) | 1,718.7 ns | **150.3 ns** (451 cyc) | 11.4x |
| `MLKEM_InvNTT` (ns/op) | 1,057.7 ns | **182.6 ns** (548 cyc) | 5.8x |
| `MLKEM_BaseMulAcc` (k = 4, ns/op) | 1,843.0 ns | **275.4 ns** (826 cyc) | 6.7x |
| `CloakXOR` (1568 B, ns/op) | 94.6 ns | **30.9 ns** (93 cyc) | 3.1x |

Adding the interlocked ML-KEM rung, Origami-512 ciphertext cloaking, and transcript-bound Origami-512 combiner (`OrigamiDerive`) adds ~5–10 µs (KeyGen) and ~16–59 µs (Decaps) on `avx512` over standalone `libohqc` for full dual-assumption code-based + module-lattice IND-CCA2 security.

---

## Security Scope & Physical Side-Channel Note

- **Dual-Assumption Composition & Epistemic Cloaking**: OHQC-OML combines quasi-cyclic binary syndrome decoding (QCSD over prime-degree GF(2)[X]/(X^n - 1)) and Module-LWE / Module-SIS (ML-KEM over Z_3329[X]/(X^256 + 1)) under a transcript-bound Origami-512 combiner (`ss = OrigamiDerive("OHQC-OML-v1-COMB", ss_1 || ss_2, byte(paramID) || pk_digest || h_1 || h_2)[0..31]` with SHAKE256 component digests `pk_digest`, `h_1`, and `h_2`). Epistemic cloaking of `ct_2` (`ct_2_cloaked = ct_2 ^ OrigamiDerive("OHQC-OML-v1-CLOAK", ss_1, byte(paramID) || pk_digest || h_1)[0..|ct_2|-1]`) removes public Module-LWE ciphertext samples from passive wire transcripts unless the primary OHQC shared secret `ss_1` is compromised; note that `pk_2` remains part of the composite public key so active encapsulating peers can form `ct_2` non-interactively.
- **Physical Power / EM Side Channels**: Constant-time software execution across both OHQC and ML-KEM, branchless modulus and canonicality validation, division-free `Compress_d`, and stack/register epilogue scrubbing defend against remote and co-resident software timing/cache observers, but do not by themselves defeat physical differential or correlation power/electromagnetic (DPA/CPA/EMA) attacks on unmasked Fujisaki–Okamoto re-encryption pipelines. Deployments exposed to physical power or EM measurement require dedicated hardware countermeasures or higher-order masking across decoding, NTT/InvNTT, AONT evaluation, and deterministic re-encryption.

---

## Cryptanalytic & Algebraic Verification Suite (`analysis/`)

[everanium/ohqc-oml/analysis/README.md](https://github.com/everanium/ohqc-oml/blob/main/analysis/README.md) provides reproducible verification tools validating the security, failure-rate, and algebraic properties of OHQC-OML:
- **Dual-Strand QROM IND-CCA2 Survival Bounds**: Evaluates hybrid split-PRF combiner bounds across OHQC-OML-1, OHQC-OML-3, and OHQC-OML-5.
- **Decryption Failure Rate (DFR) Isolation**: Verifies independent strand failure bounds (OHQC: 2^-127.9 / 2^-196.4 / 2^-257.0; ML-KEM: 2^-164.8 / 2^-174.8) and confirms zero error-amplification coupling across strands.
- **Origami-512 Cloaking Indistinguishability & Wire Efficiency**: Audits `ct_2_cloaked` bit/byte uniformity, avalanche diffusion, and composite bandwidth overhead across categories.
- **Canonical KAT Reproduction**: Cross-verifies all 10 standalone ML-KEM-{768,1024} and 15 OHQC-OML-{1,3,5} canonical test vectors.

---

## Reproduce

`libohqc_oml` compiles the sibling **[everanium/ohqc-c](https://github.com/everanium/ohqc-c)** source tree directly into `libohqc_oml.a` and `libohqc_oml.so` with `-DOHQC_API=` (hidden symbol visibility), producing a self-contained library whose public header (`ohqc_oml.h`) and exported symbol table (`ohqc_oml*`) require no external headers or companion link flags at application link time.

### 1. Clone Companion `ohqc-c` Repository & Build (`make`)

```bash
# Clone ohqc-c and ohqc-oml-c into sibling directories (auto-detected as ../ohqc-c):
git clone https://github.com/everanium/ohqc-c.git
git clone https://github.com/everanium/ohqc-oml-c.git
cd ohqc-oml-c

# Build libohqc_oml.a, libohqc_oml.so, ohqc_oml_test, ohqc_oml_zeroize_test and run KATs + PQClean + SUPERCOP + concurrency + zeroization + ELF security gates:
make test

# Or pass OHQC_C_DIR explicitly if ohqc-c is located elsewhere:
make OHQC_C_DIR=/path/to/ohqc-c test

# Run multi-tier benchmarks across all supported dispatch tiers on the current host:
python3 scripts/run_bench.py

# Run benchmarks (ns/op, cycles/op, ops/s) on the active hardware tier:
make bench

# Benchmark or test a specific execution tier ("purec", "pclmul", "avx2", "avx512", "arm64"):
./ohqc_oml_test --bench --tier=purec
OHQC_OML_FORCE_TIER=purec ./ohqc_oml_test && OHQC_OML_FORCE_TIER=purec ./ohqc_oml_zeroize_test

# Run cross-language Go <-> C tier-by-tier and Cartesian-product KAT parity verification:
make cross-kat

# Run static analysis suite (gcc -fanalyzer, clang-tidy, cppcheck, flawfinder):
make lint

# Run dynamic sanitizers (GCC/Clang ASan+UBSan, Clang MSan, Clang TSan, Valgrind Helgrind/DRD/Memcheck):
make test-sanitizers

# Run cross-architecture emulation across all 9 QEMU targets (aarch64, riscv64, s390x BE, ppc64le, arm, i386, mips64 BE, mips BE, loongarch64):
make test-qemu

# Cross-compile and verify Windows x64 MinGW-w64 binaries (-lbcrypt):
make test-mingw
```

### 2. Build & Test with CMake

```bash
# Auto-detects ../ohqc-c, or pass -DOHQC_C_DIR=/path/to/ohqc-c explicitly:
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
ctest --test-dir build --output-on-failure
```

---

## Usage Example

Compile and link an application directly against `ohqc_oml.h` and the self-contained `libohqc_oml.a` (or `-L. -lohqc_oml`; on Windows MinGW/MSVC link `-lbcrypt` / `bcrypt.lib`):

```bash
make libohqc_oml.a
cc -std=c99 -O3 -I. example.c libohqc_oml.a -o example
./example
```

```c
#include "ohqc_oml.h"
#include <stdio.h>
#include <string.h>

int main(void) {
    uint8_t pk_bytes[OHQC_OML1_PUBLIC_KEY_SIZE];
    uint8_t dk_seed[OHQC_OML1_SECRET_KEY_SEED_SIZE];
    uint8_t ct[OHQC_OML1_CIPHERTEXT_SIZE];
    uint8_t ss_sender[OHQC_OML1_SHARED_SECRET_SIZE];
    uint8_t ss_receiver[OHQC_OML1_SHARED_SECRET_SIZE];
    ohqc_oml1_pk_t pk;
    ohqc_oml1_sk_t sk;
    int ok = 0;

    if (ohqc_oml_selftest() != 0) {
        return 1;
    }

    /* 1. Generate compact 96-byte composite secret seed + public key */
    if (ohqc_oml1_keygen(pk_bytes, dk_seed) != 0) {
        return 1;
    }

    /* 2. Parse canonical public key & pre-expand secret key for fast repeated operations */
    if (ohqc_oml1_pk_parse(&pk, pk_bytes) != 0 || ohqc_oml1_sk_expand(&sk, dk_seed) != 0) {
        ohqc_oml_zeroize(dk_seed, sizeof(dk_seed));
        return 1;
    }

    /* 3. Encapsulate and decapsulate 256-bit dual-assumption shared secret */
    if (ohqc_oml1_encaps_pk(ct, ss_sender, &pk) == 0 &&
        ohqc_oml1_decaps(ss_receiver, ct, &sk) == 0 &&
        memcmp(ss_sender, ss_receiver, sizeof(ss_sender)) == 0) {
        ok = 1;
    }

    printf("OHQC-OML v%s [%s]: shared secret match = %d\n",
           ohqc_oml_version(), ohqc_oml_tier(), ok);

    /* 4. Zeroize all secret material before exit */
    ohqc_oml1_sk_zeroize(&sk);
    ohqc_oml_zeroize(dk_seed, sizeof(dk_seed));
    ohqc_oml_zeroize(ss_sender, sizeof(ss_sender));
    ohqc_oml_zeroize(ss_receiver, sizeof(ss_receiver));
    return ok ? 0 : 1;
}
```

---

## References

1. **Module-Lattice-Based Key-Encapsulation Mechanism Standard (ML-KEM)**
   National Institute of Standards and Technology (NIST).
   *Federal Information Processing Standards Publication 203 (FIPS 203)*, August 2024, [doi:10.6028/NIST.FIPS.203](https://doi.org/10.6028/NIST.FIPS.203).

2. **Hamming Quasi-Cyclic (HQC): A Code-Based Key Encapsulation Mechanism**
   Carlos Aguilar Melchor, Nicolas Aragon, Slim Bettaieb, Loic Bidoux, Olivier Blazy, Jean-Christophe Deneuville, Philippe Gaborit, Edoardo Persichetti, Gilles Zemor, Jurjen Bos.
   *IEEE Transactions on Information Theory*, vol. 64, no. 5, 2018, and NIST Post-Quantum Cryptography Standardization Selection (2025).

3. **KEM Combiners**
   Federico Giacon, Felix Heuer, Bertram Poettering.
   *Public-Key Cryptography (PKC 2018)*, Part I, LNCS vol. 10769, pp. 190–218, [IACR ePrint 2018/024](https://eprint.iacr.org/2018/024); and Nina Bindel, Jacqueline Brendel, Marc Fischlin, Brian Goncalves, Douglas Stebila, *Hybrid Key Encapsulation Mechanisms and Authenticated Key Exchange*, *PQCrypto 2019*, [IACR ePrint 2018/903](https://eprint.iacr.org/2018/903).

4. **A Modular Analysis of the Fujisaki-Okamoto Transformation**
   Dennis Hofheinz, Kathrin Hovelmanns, Eike Kiltz.
   *Theory of Cryptography Conference (TCC 2017)*, Part I, LNCS vol. 10677, pp. 341–371, [IACR ePrint 2017/604](https://eprint.iacr.org/2017/604).

5. **SHA-3 Standard: Permutation-Based Hash and Extendable-Output Functions**
   National Institute of Standards and Technology (NIST).
   *Federal Information Processing Standards Publication 202 (FIPS 202)*, August 2015, [doi:10.6028/NIST.FIPS.202](https://doi.org/10.6028/NIST.FIPS.202).

---

## Release Verification

Release tags, commits, and `SHA256SUMS` manifests (`SHA256SUMS.sig`) are signed with the project Ed25519 signing key:

- **Public key:** `ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFNXVn74pDakH4cj6+Qk5uDVFASGfPL4XdDihoeOlp/F andrew@encloud.blue`
- **Fingerprint:** `SHA256:Fo2/bsjgnGr4KtJZgr83Q4NE/ZGeY7dTOx7vzukqvAo`

```sh
printf 'andrew@encloud.blue ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFNXVn74pDakH4cj6+Qk5uDVFASGfPL4XdDihoeOlp/F\n' > /tmp/ohqc-oml-c-allowed-signers
git -c gpg.ssh.allowedSignersFile=/tmp/ohqc-oml-c-allowed-signers verify-tag <tag>
ssh-keygen -Y verify -f /tmp/ohqc-oml-c-allowed-signers -I andrew@encloud.blue -n file -s SHA256SUMS.sig < SHA256SUMS
sha256sum --check SHA256SUMS
```

---

## License

Dual-licensed under either:
- [Apache License, Version 2.0](LICENSE-APACHE)
- [MIT License](LICENSE-MIT)

Copyright (c) 2026 Andrey Kuvshinov.
