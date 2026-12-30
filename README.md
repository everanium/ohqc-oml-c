## OHQC-OML: Interlocked Quasi-Cyclic Code + Origami-Cloaked Module-LWE Post-Quantum KEM (OHQC-OML-1, OHQC-OML-3, OHQC-OML-5) C + Assembly Reference Library

C99 + Assembly reference implementation of the **OHQC-OML** hybrid post-quantum key encapsulation mechanism across NIST Security Categories 1, 3, and 5 (**OHQC-OML-1**, **OHQC-OML-3**, **OHQC-OML-5**), interlocking an asymmetrically and symmetrically hardened **OHQC** Hamming Quasi-Cyclic syndrome-decoding backbone over GF(2)[X]/(X^n - 1) with an **Origami-512**-cloaked **NIST FIPS 203 ML-KEM** Module-LWE rung over Z_3329[X]/(X^256 + 1) at zero wire-size overhead:
1. **Orthogonal Dual-Assumption IND-CCA2 Survival (Hardened QCSD AND Module-LWE)**: Combines an asymmetrically and symmetrically hardened code-based OHQC-{1,3,5} primary strand (elevated Hamming weights 73 / 76, 76; 109 / 116, 116; 141 / 152, 152, constant-time coset-equivariant Soft-Margin GMD-RS concatenated decoding, and 320-bit division-free Floyd fixed-weight sampling) with a lattice-based ML-KEM-{768,1024} secondary strand through a full-transcript dual-stream `OrigamiDerive` (SHAKE256 ⊕ Origami-512) split-PRF combiner, retaining IND-CCA2 confidentiality whenever at least one hard problem remains intractable.
2. **Epistemic Ciphertext Cloaking of the Lattice Strand (`"OHQC-OML-v1-CLOAK"`)**: Masks the serialized ML-KEM ciphertext `ct_2` at zero extra wire bytes under a pseudorandom pad derived via `OrigamiDerive` from the OHQC shared secret `ss_1`, `pk_digest`, and H(`ct_1`). Without breaking the OHQC quasi-cyclic syndrome-decoding ciphertext `ct_1`, an external observer sees a uniform random bitstring in place of the (u, v) Module-LWE ciphertext components.
3. **Strict Dual Public-Key Canonicality & Constant-Time Zero-Allocation Execution**: Enforces both OHQC unused trailing-bit rejection (`0xE0`, `0xF8`, `0xE0`) and the mandatory FIPS 203 Section 7.2 constant-time < 3329 encapsulation-key modulus check across all 256 * k 12-bit polynomial coefficients, paired with unconditional Fujisaki-Okamoto re-encryption in both strands, zero dynamic heap allocations, zero hardware integer division instructions, zero secret-indexed lookup tables, and canary-verified stack/SIMD/GPR scrubbing across all execution tiers.

Paper (Preprint): **[OHQC, OHQC-OML, and Origami-512 (Zenodo DOI: 10.5281/zenodo.25777781)](https://doi.org/10.5281/zenodo.25777781)**. Built on **[everanium/ohqc-c](https://github.com/everanium/ohqc-c)**. Companion Go + Assembly reference library: **[everanium/ohqc-oml](https://github.com/everanium/ohqc-oml)**.

[![C Standard: C99 / C11](https://img.shields.io/badge/C-C99_%2F_C11-blue.svg)](ohqc_oml.h)
[![static-analysis: passing](https://img.shields.io/badge/static--analysis-passing-green)](Makefile)
[![Coverage](https://img.shields.io/badge/coverage-98%25-brightgreen)](https://github.com/everanium/ohqc-oml-c)
[![License: Apache-2.0 / MIT](https://img.shields.io/badge/License-Apache_2.0_OR_MIT-blue.svg)](#license)
[![DOI](https://img.shields.io/badge/DOI-10.5281%2Fzenodo.25777781-blue.svg)](https://doi.org/10.5281/zenodo.25777781)

---

## Overview

`libohqc_oml` implements three IND-CCA2 hybrid post-quantum KEM parameter sets (OHQC-OML-1, OHQC-OML-3, OHQC-OML-5) with zero external runtime dependencies beyond the sibling `ohqc-c` source tree, zero dynamic heap allocations, and full asymmetric code-based hardening alongside symmetric Origami-512 / `OrigamiAONT` hardening at zero wire-byte increase (0 extra bytes — public keys 3,425 / 6,082 / 8,805 B, ciphertexts 5,521 / 10,546 / 15,989 B, secret seeds 96 B, and shared secrets 32 B):

- **Primary Hardened Quasi-Cyclic Code-Based Backbone (OHQC-1, OHQC-3, OHQC-5)**:
  - **Elevated Hamming Weights**: Prime-degree binary polynomial rings GF(2)[X]/(X^n - 1) (n in {17,669, 35,851, 57,637}, ord_n(2) = n - 1) with elevated weights (73 / 76, 76; 109 / 116, 116; 141 / 152, 152), raising standalone code-strand classical Key-Recovery ISD to 146.7 / 218.1 / 281.7 bits (MAGE-Stern; 147.8 / 218.9 / 282.4 bits 2L-BJMM), standalone KEM-minimum classical hardness to 144.3 / 214.7 / 277.7 bits (+9.3 / +12.4 / +13.8 bits = 623x / 5,263x / 14,048x over FIPS 207 HQC; 146.5 / 216.2 / 279.4 bits KEM-BJMM), and KT17 quantum walk security to 81.6 / 118.1 / 150.7 quantum gate bits (+5.4 / +7.5 / +8.6 bits).
  - **Constant-Time Coset-Equivariant Soft-Margin GMD-RS Concatenated Decoder**: Multiplicity-preserving top-2 Walsh-Hadamard margin extraction paired with zero-secret-lookup packed Batcher erasure ranking, 16 / 17 / 30 constant-time modified-syndrome Berlekamp-Massey errors-and-erasures trials across the full even erasure schedule, and exact binary concatenated Hamming-distance candidate selection (SIMD vector popcount on hardware tiers and explicit 12-operation constant-time SWAR popcount on `purec`, avoiding compiler lookup-table helpers), achieving certified Model 2 DFR upper bounds <= 2^-138.52 (OHQC-1), <= 2^-204.57 (OHQC-3), and <= 2^-263.31 (OHQC-5).
  - **320-Bit Division-Free Constant-Time Floyd Sampler & Symmetric Hardening**: 40 bytes per coordinate (floor(U * bound / 2^320) via 10-limb 32-bit multiply-carry with zero `__uint128_t` and zero hardware integer divisions across 32-bit and 64-bit ISAs), bounding single-vector statistical distance to <= 2^-299.61 (< 2^-296; joint 3-vector TV <= 2^-298.02), paired with hybrid Step 3 word scatter (9/10-stage 512/1024-slot coalesced monotone Nassimi-Sahni butterfly routing on `purec`, including `pqclean/` and `supercop/`, and `arm64` NEON; 100% register-resident ZMM/YMM/XMM word accumulators on x86-64 SIMD tiers), `OrigamiAONT` all-or-nothing message pre-conditioning, and dual blinded Fujisaki-Okamoto ciphertext accumulators.
- **Secondary NIST FIPS 203 Module-Lattice Rung (ML-KEM-768, ML-KEM-1024)**: Exact FIPS 203 arithmetic over Z_3329[X]/(X^256 + 1) (ML-KEM-768 with rank k = 3 for OHQC-OML-1; ML-KEM-1024 with rank k = 4 for OHQC-OML-3 and OHQC-OML-5), featuring 100% constant-time `ByteDecode_12` modulus validation (< 3329), division-free matrix coordinate stepping and `Compress_d` (24-bit multiply-shift by 5039 with branchless remainder correction and zero hardware division instructions), and implicit rejection J(`z` || `c`).
- **Interlocked Encapsulation, Epistemic Cloaking, & Transcript-Bound Origami-512 Combiner**:
  ```text
  pk_digest    = SHAKE256("OHQC-OML-v1-PK" || byte(paramID) || pk_1 || pk_2)[0..31]
  h_1          = SHAKE256("OHQC-OML-v1-CT1" || byte(paramID) || ct_1)[0..31]
  mask_2       = OrigamiDerive("OHQC-OML-v1-CLOAK", ss_1, byte(paramID) || pk_digest || h_1)[0..|ct_2|-1]
  ct_2_cloaked = ct_2 ⊕ mask_2
  h_2          = SHAKE256("OHQC-OML-v1-CT2" || byte(paramID) || ct_2_cloaked)[0..31]
  ss           = OrigamiDerive("OHQC-OML-v1-COMB", ss_1 || ss_2, byte(paramID) || pk_digest || h_1 || h_2)[0..31]
  ```
  Composite randomness `coins` = `coins_1` || `coins_2` supplies `coins_1` (32 / 40 / 48 B) to OHQC deterministic encapsulation and passes `coins_2` (32 B) directly to `ML-KEM.Encaps_internal`. An adversary unable to invert `ct_1` observes only an indistinguishable masked byte string `ct_2_cloaked` in place of structured Module-LWE samples, and IND-CCA2 confidentiality holds whenever either component KEM and the transcript-bound SHAKE256 / Origami-512 derivation remain unbroken.
- **Lockstep Multi-Tier Hardware Dispatch & Hidden Base Symbol Isolation**: Runtime CPU + OS vector-state detection across AVX-512, AVX2, SSE4.1 + PCLMULQDQ, ARM64 NEON + PMULL, and portable constant-time 32/64-bit Little/Big-Endian C99 (`purec`). Base `ohqc-c` translation units are compiled directly into `libohqc_oml` with `-DOHQC_API=` hidden visibility so `libohqc_oml.so` exports strictly `ohqc_oml*` symbols with zero namespace collisions.

---

## Public API (`ohqc_oml.h`)

See **[API.md](API.md)** for the complete function-by-function C99 specification, pre-expanded key structures, standalone FIPS 203 ML-KEM functions, constants, and PQClean / SUPERCOP wrapper interfaces.

| Category | Exported Symbols (`ohqc_oml.h`) | Sizes | Summary |
| :--- | :--- | :---: | :--- |
| **[Constants & Sizes](API.md#1-types-structures-and-constants)** | `OHQC_OML_VERSION*`, `OHQC_OML_API`, `OHQC_OML{1,3,5}_PUBLIC_KEY_SIZE`, `OHQC_OML{1,3,5}_CIPHERTEXT_SIZE`, `OHQC_OML{1,3,5}_SECRET_KEY_SEED_SIZE`, `OHQC_OML{1,3,5}_SHARED_SECRET_SIZE`, `OHQC_OML{1,3,5}_COINS_SIZE` | 32–15,989 B | Version macros, visibility attributes, component dimensions, and composite wire sizes |
| **[Dispatch, CSPRNG & Zeroize](API.md#2-runtime-dispatch-self-test-csprng-and-memory-zeroization)** | `ohqc_oml_tier_t`, `ohqc_oml_version`, `ohqc_oml_tier{,_code,_supported}`, `ohqc_oml_available_tiers`, `ohqc_oml_set_tier{,_code}`, `ohqc_oml_use_hardware_acceleration`, `ohqc_oml_selftest`, `ohqc_oml_zeroize`, `ohqc_oml_randombytes` | — | Lockstep runtime ISA tier selection/override, CAST self-test, OS CSPRNG, and DSE-resistant zeroization |
| **[Seed-Based One-Shot KEM](API.md#31-seed-based-one-shot-kem-api)** | `ohqc_oml{1,3,5}_keygen{,_derand}`, `ohqc_oml{1,3,5}_encaps{,_derand}`, `ohqc_oml{1,3,5}_decaps_seed` | 96 B SK seed | Compact 96-byte secret seed KEM matching PQClean / SUPERCOP wire interfaces |
| **[Pre-Expanded High-Throughput KEM](API.md#32-pre-expanded-high-throughput-kem-api)** | `ohqc_oml{1,3,5}_pk_t`, `ohqc_oml{1,3,5}_sk_t`, `ohqc_oml{1,3,5}_pk_parse`, `ohqc_oml{1,3,5}_sk_expand`, `ohqc_oml{1,3,5}_encaps_pk{,_derand}`, `ohqc_oml{1,3,5}_decaps`, `ohqc_oml{1,3,5}_sk_zeroize` | Cached RAM structs | Amortizes OHQC h expansion, pre-transposed ML-KEM `a_hat_t` matrix generation, (`x`, `y`, `s_hat`) key schedules, and `pk_digest` hashing across repeated calls |
| **[Standalone FIPS 203 ML-KEM](API.md#4-standalone-nist-fips-203-deterministic-ml-kem-apis-ml-kem-768-ml-kem-1024)** | `ohqc_oml_mlkem{768,1024}_keygen_derand`, `ohqc_oml_mlkem{768,1024}_encaps_derand`, `ohqc_oml_mlkem{768,1024}_decaps_seed` | 32–1,568 B | Deterministic NIST FIPS 203 ML-KEM-768 and ML-KEM-1024 reference/SIMD entry points |
| **[PQClean & SUPERCOP Wrappers](API.md#5-pqclean-and-supercop-c99-wrappers-pqclean-supercop)** | `pqclean/crypto_kem/ohqc-oml-{1,3,5}/clean/`, `supercop/crypto_kem/ohqcoml{1,3,5}/ref/` | 96–15,989 B | Drop-in PQClean (`clean`) and SUPERCOP (eBACS `ref`) C99 `crypto_kem` packages |

---

## Cryptographic Constructions & Parameters

### 1. Parameter Suites (OHQC-OML-1, OHQC-OML-3, OHQC-OML-5)

| Parameter / Wire Object | OHQC-OML-1 (NIST Cat 1) | OHQC-OML-3 (NIST Cat 3) | OHQC-OML-5 (NIST Cat 5) |
| :--- | :---: | :---: | :---: |
| ParamSet ID (`uint8_t`) | 1 (`0x01`) | 3 (`0x03`) | 5 (`0x05`) |
| Primary Code Backbone (`pk_1`, `ct_1`) | OHQC-1 (n = 17,669; weights 73 / 76, 76) | OHQC-3 (n = 35,851; weights 109 / 116, 116) | OHQC-5 (n = 57,637; weights 141 / 152, 152) |
| Cloaked Lattice Rung (`pk_2`, `ct_2`) | ML-KEM-768 (k = 3, d_u = 10, d_v = 4) | ML-KEM-1024 (k = 4, d_u = 11, d_v = 5) | ML-KEM-1024 (k = 4, d_u = 11, d_v = 5) |
| `pk_1` / `pk_2` Component Sizes | 2,241 B / 1,184 B | 4,514 B / 1,568 B | 7,237 B / 1,568 B |
| **Composite Public Key Size** (`pk_1` \|\| `pk_2`) | **3,425 B** (0 B overhead) | **6,082 B** (0 B overhead) | **8,805 B** (0 B overhead) |
| `ct_1` / `ct_2_cloaked` Component Sizes | 4,433 B / 1,088 B | 8,978 B / 1,568 B | 14,421 B / 1,568 B |
| **Composite Ciphertext Size** (`ct_1` \|\| `ct_2_cloaked`) | **5,521 B** (0 B overhead) | **10,546 B** (0 B overhead) | **15,989 B** (0 B overhead) |
| **Secret Key Seed Size** (`dk_1` [32] \|\| `d` [32] \|\| `z` [32]) | **96 B** | **96 B** | **96 B** |
| **Encapsulation Coins Size** (`coins_1` \|\| `coins_2`) | **64 B** (32 + 32) | **72 B** (40 + 32) | **80 B** (48 + 32) |
| **Shared Secret Size** (`ss`) | **32 B** | **32 B** | **32 B** |
| Code-Strand Survival (KEM-MAGE / 2L-BJMM KR / KT17 Q) | 144.3 / 147.8 / 81.6 bits | 214.7 / 218.9 / 118.1 bits | 277.7 / 282.4 / 150.7 bits |
| Lattice-Strand Survival (FIPS 203 Core-SVP CL / Q) | 184 / 167 bits | 256 / 232 bits | 256 / 232 bits |
| OHQC Floyd Fixed-Weight Sampler (0-DIV) | 320-bit (40 B/coord, TV <= 2^-299.61) | 320-bit (40 B/coord, TV <= 2^-299.61) | 320-bit (40 B/coord, TV <= 2^-299.61) |
| Isolated Strand Certified DFR (OHQC GMD-RS / ML-KEM) | <= 2^-138.52 / 2^-164.81 | <= 2^-204.57 / 2^-174.76 | <= 2^-263.31 / 2^-174.76 |

---

### 2. Interlocking Protocol & Failure Isolation

1. **Independent Key Generation & Dual Canonicality Validation**:
   - `ohqc_oml{1,3,5}_keygen_derand` splits the 96-byte seed into 32-byte components (`seed_1`, `d`, `z`), generates (`pk_1`, `dk_1`) via OHQC and `pk_2` via final FIPS 203 `ML-KEM.KeyGen_internal`, and outputs `pk` = `pk_1` || `pk_2`.
   - `ohqc_oml{1,3,5}_pk_parse` and `ohqc_oml{1,3,5}_encaps*` validate both `pk_1` (rejecting non-zero unused high bits in the final byte of s) and `pk_2` (scanning all 256 * k 12-bit coefficients in constant time with zero early exit and rejecting any coefficient >= 3329).
2. **Causal Backbone Cloaking & Transcript-Bound Split-PRF Combiner**:
   - Encapsulation computes (`ct_1`, `ss_1`) under OHQC and (`ct_2`, `ss_2`) under ML-KEM, derives `mask_2` via `OrigamiDerive` under `"OHQC-OML-v1-CLOAK"` over (`ss_1`, `paramID` || `pk_digest` || `h_1`), cloaks `ct_2_cloaked` = `ct_2` ⊕ `mask_2`, hashes `h_2` via SHAKE256 under `"OHQC-OML-v1-CT2"`, and derives `ss` via `OrigamiDerive` under `"OHQC-OML-v1-COMB"` over (`ss_1` || `ss_2`, `paramID` || `pk_digest` || `h_1` || `h_2`).
   - Decapsulation executes 100% branchlessly on ciphertext content: `OHQC.Decaps` recovers `ss_1` via constant-time Soft-Margin GMD-RS decoding and Fujisaki-Okamoto re-encryption (or its constant-time implicit-rejection pseudorandom key on `ct_1` tamper), uncloaks `ct_2_hat` = `ct_2_cloaked` ⊕ `mask_2`, executes `ML-KEM.Decaps_internal` (with unconditional FO re-encryption and J(`z` || `ct_2_hat`) implicit rejection), and combines (`ss_1`, `ss_2`) with the full (`paramID`, `pk_digest`, `h_1`, `h_2`) transcript.
   - Modifying any bit of `ct_1` alters both `ss_1` and `h_1`, simultaneously scrambling `mask_2` (cascading into ML-KEM implicit rejection on `ct_2_hat`) and shifting the `"OHQC-OML-v1-COMB"` transcript context. Modifying any bit of `ct_2_cloaked` alters `h_2` and triggers ML-KEM implicit rejection without perturbing OHQC decoding.

---

## Hardware Acceleration & ABI Support

`libohqc_oml` detects CPU instruction extensions and OS vector state at startup (CPUID + XGETBV on x86-64, `getauxval` / `IsProcessorFeaturePresent` / Apple Silicon crypto baseline on arm64) and dispatches both ML-KEM and OHQC kernels in lockstep:

| Tier | Enum (`ohqc_oml_tier_t`) | Hardware Requirement | Accelerated ML-KEM & Interlock Kernels (+ Embedded OHQC Kernels) |
| :--- | :---: | :--- | :--- |
| **`avx512`** | `OHQC_OML_TIER_AVX512` (4) | x86-64 POPCNT + AVX-512F/BW/DQ/VL + VPCLMULQDQ + GFNI + OS ZMM | AVX-512 16-lane `int16_t` NTT / InvNTT, `PolyVecBaseMulAcc` (k in {3, 4}), constant-time `PolyNormalize`, `Encode12` / `Decode12Check`, CBD_2, 4-way ZMM Keccak-f[1600] (`SampleNTTx4`), fused register-resident `PRF_CBD2x4`, `VPTERNLOGQ` single-lane Keccak-f[1600], ZMM `CloakXOR`, plus AVX-512 9-VPCLMULQDQ hierarchical Karatsuba / GFNI Soft-Margin GMD-RS / 16-word register-resident ZMM scatter OHQC kernels |
| **`avx2`** | `OHQC_OML_TIER_AVX2` (3) | x86-64 SSE4.1 + PCLMULQDQ + AVX + AVX2 + BMI1 + OS YMM | AVX2 16-lane `int16_t` NTT / InvNTT, `PolyVecBaseMulAcc`, `PolyNormalize`, `Encode12` / `Decode12Check`, CBD_2, 4-way YMM Keccak-f[1600] (`SampleNTTx4`, `PRF_CBD2x4`) + BMI1 `ANDNQ` single-lane Keccak-f[1600], YMM `CloakXOR`, plus AVX2 Soft-Margin GMD-RS (with opportunistic VEX `VPCLMULQDQ` / `VGF2P8MULB` when available) + 8-word register-resident YMM scatter OHQC kernels |
| **`pclmul`** | `OHQC_OML_TIER_PCLMUL` (2) | x86-64 SSE4.1 + PCLMULQDQ | SSE4.1 8-lane `int16_t` NTT / InvNTT, `PolyVecBaseMulAcc`, `PolyNormalize`, `Encode12` / `Decode12Check`, CBD_2, 2-way XMM Keccak-f[1600], XMM `CloakXOR`, 64-bit GPR Keccak-f[1600], plus SSE4.1 + PCLMULQDQ Soft-Margin GMD-RS + 4-word register-resident XMM scatter OHQC kernels |
| **`arm64`** | `OHQC_OML_TIER_ARM64` (5) | ARM64 NEON + PMULL (FEAT_PMULL) | ARM64 NEON 8-lane `int16_t` NTT / InvNTT, 32-bit `SMLAL`/`SMLAL2` deferred-Montgomery `PolyVecBaseMulAcc`, `PolyNormalize`, `Encode12` / `Decode12Check`, CBD_2, register-resident 2-way NEON Keccak-f[1600] (`v0..v24`), fused register-resident `PRF_CBD2x2`, 25-lane GPR EOR+BIC+ROR Keccak-f[1600], 64-byte NEON `CloakXOR`, plus NEON + PMULL Soft-Margin GMD-RS + 9/10-stage coalesced monotone butterfly scatter OHQC kernels |
| **`purec`** | `OHQC_OML_TIER_PUREC` (1) | All 32-bit & 64-bit Little/Big-Endian CPUs (x86_64, aarch64, riscv64, s390x BE, ppc64le, arm, i386, mips64 BE, mips BE, loongarch64) | Constant-time signed Montgomery/Barrett C99 ML-KEM kernels (standard FIPS 203 natural-order normal-domain `[256]int16_t` boundary invariant), division-free codecs, and portable 320-bit 10-limb Floyd + SWAR Soft-Margin GMD-RS + 9/10-stage coalesced monotone butterfly scatter OHQC kernels |

- **Cross-OS & Cross-Assembler Support**: GNU GAS / Clang Integrated Assembler (`ohqc_oml_amd64.S`, `ohqc_oml_arm64.S`) for Linux ELF, macOS Mach-O, BSD, and Windows MinGW-w64 COFF, plus pre-generated Microsoft Visual Studio MASM (`msvc/ohqc_oml_amd64.asm`) and ARMASM64 (`msvc/ohqc_oml_arm64.asm`) sources selected automatically by `CMakeLists.txt`.
- **Zeroization & ELF Hardening**: All 31 x86-64 and 11 ARM64 ML-KEM/interlock assembly kernels (alongside the 37 x86-64 and 12 ARM64 embedded OHQC assembly kernels) execute with Intel CET `endbr64` (IBT|SHSTK) or ARM FEAT_BTI `bti c` landing pads, non-executable `.note.GNU-stack`, hidden internal symbol visibility (`libohqc_oml.so` exports strictly `ohqc_oml*` API symbols), and complete vector/GPR epilogue scrubbing before `ret`. Composite C routines scrub all secret buffers via DSE-resistant `ohqc_oml_secure_wipe`, scrub full-depth `NOINLINE` leaf and outer stack frames (`ohqc_oml_wipe_leaf_stack`, `ohqc_oml_wipe_stack`), and clobber volatile SIMD/GPR registers (`ohqc_oml_zeroize_test`).

---

## Benchmarks

### 1. Intel Core i7-11700K (3.60 GHz, x86_64 Linux)

Single-core latency in microseconds (µs/op, cycle counts at nominal 3.60 GHz via `python3 scripts/run_bench.py`, GCC 16.2 `-O3`, 0 heap allocations):

| Operation | `purec` (µs) | `pclmul` (µs) | `avx2` (µs) | `avx512` (µs / cycles) | Speedup (`avx512` vs `purec`) |
| :--- | ---: | ---: | ---: | ---: | :---: |
| **OHQC-OML-1 KeyGen** | 469.9 | 178.1 | 86.7 | **54.3** (195,394 cyc) | 8.7x |
| **OHQC-OML-1 EncapsPK (`ohqc_oml1_pk_t`)** | 882.1 | 338.8 | 196.3 | **138.0** (496,802 cyc) | 6.4x |
| **OHQC-OML-1 Encaps (raw pk bytes)** | 985.6 | 402.3 | 237.1 | **164.8** (593,135 cyc) | 6.0x |
| **OHQC-OML-1 Decaps (`ohqc_oml1_sk_t`)** | 2,427.5 | 674.7 | 363.1 | **271.8** (978,400 cyc) | 8.9x |
| **OHQC-OML-1 DecapsSeed** | 2,942.7 | 872.7 | 471.7 | **342.7** (1,233,842 cyc) | 8.6x |
| **OHQC-OML-3 KeyGen** | 1,068.5 | 314.8 | 160.8 | **100.5** (361,825 cyc) | 10.6x |
| **OHQC-OML-3 EncapsPK (`ohqc_oml3_pk_t`)** | 2,066.5 | 620.9 | 377.8 | **269.8** (971,210 cyc) | 7.7x |
| **OHQC-OML-3 Encaps (raw pk bytes)** | 2,291.8 | 733.6 | 451.9 | **314.3** (1,131,329 cyc) | 7.3x |
| **OHQC-OML-3 Decaps (`ohqc_oml3_sk_t`)** | 4,694.4 | 1,174.8 | 691.2 | **521.7** (1,878,067 cyc) | 9.0x |
| **OHQC-OML-3 DecapsSeed** | 5,779.1 | 1,521.9 | 888.9 | **645.7** (2,324,429 cyc) | 9.0x |
| **OHQC-OML-5 KeyGen** | 2,075.1 | 488.1 | 264.2 | **169.2** (608,937 cyc) | 12.3x |
| **OHQC-OML-5 EncapsPK (`ohqc_oml5_pk_t`)** | 4,124.9 | 967.9 | 619.1 | **447.0** (1,609,239 cyc) | 9.2x |
| **OHQC-OML-5 Encaps (raw pk bytes)** | 4,381.7 | 1,142.1 | 720.2 | **504.4** (1,815,821 cyc) | 8.7x |
| **OHQC-OML-5 Decaps (`ohqc_oml5_sk_t`)** | 13,104.1 | 2,183.5 | 1,181.5 | **879.9** (3,167,452 cyc) | 14.9x |
| **OHQC-OML-5 DecapsSeed** | 15,194.0 | 2,739.5 | 1,497.3 | **1,083.5** (3,900,458 cyc) | 14.0x |
| `MLKEM_NTT` (ns/op) | 2,528.5 ns | 133.4 ns | 71.9 ns | **55.1 ns** (198 cyc) | 45.9x |
| `MLKEM_InvNTT` (ns/op) | 1,789.9 ns | 171.7 ns | 76.1 ns | **62.4 ns** (225 cyc) | 28.7x |
| `MLKEM_BaseMulAcc` (k = 4, ns/op) | 2,177.2 ns | 245.2 ns | 122.7 ns | **81.3 ns** (293 cyc) | 26.8x |
| `CloakXOR` (1568 B, ns/op) | 46.1 ns | 51.7 ns | 31.0 ns | **15.6 ns** (56 cyc) | 2.9x |

> **Note on `avx2` sub-features (`OHQC_DISABLE_AVX2_SUBFEAT=1`):** On Rocket Lake (i7-11700K), default `avx2` utilizes VEX-encoded `VPCLMULQDQ` and `VGF2P8MULB` / `VGF2P8AFFINEINVQB` (GFNI) in the embedded `ohqc-c` backbone. With `OHQC_DISABLE_AVX2_SUBFEAT=1` (baseline Haswell/Skylake/Zen 1–3 AVX2 without VEX GFNI/VPCLMULQDQ), `ohqc-oml-c` `avx2` measures `KeyGen` 85.4 / 156.1 / 258.3 µs, `EncapsPK` 193.3 / 371.7 / 606.2 µs, `Encaps` (raw) 237.5 / 450.7 / 704.5 µs, `Decaps` 468.8 / 835.6 / 1,627.3 µs, and `DecapsSeed` 575.5 / 1,021.5 / 1,919.9 µs.

### 2. AWS Graviton4 Neoverse-V2 (c8g.4xlarge, aarch64 Linux)

Single-core latency in microseconds (µs/op, cycle counts at 3.00 GHz via `./ohqc_oml_test --bench`, GCC 15.2 `-O3`):

| Operation | `purec` (µs) | `arm64` NEON + PMULL (µs / cycles) | Speedup (`arm64` vs `purec`) |
| :--- | ---: | ---: | :---: |
| **OHQC-OML-1 KeyGen** | 446.0 | **147.0** (441,073 cyc) | 3.0x |
| **OHQC-OML-1 EncapsPK (`ohqc_oml1_pk_t`)** | 832.3 | **277.0** (830,993 cyc) | 3.0x |
| **OHQC-OML-1 Encaps (raw pk bytes)** | 946.6 | **346.9** (1,040,584 cyc) | 2.7x |
| **OHQC-OML-1 Decaps (`ohqc_oml1_sk_t`)** | 2,369.1 | **639.6** (1,918,902 cyc) | 3.7x |
| **OHQC-OML-1 DecapsSeed** | 2,852.9 | **813.0** (2,439,129 cyc) | 3.5x |
| **OHQC-OML-3 KeyGen** | 965.9 | **271.7** (815,031 cyc) | 3.6x |
| **OHQC-OML-3 EncapsPK (`ohqc_oml3_pk_t`)** | 1,878.6 | **525.5** (1,576,616 cyc) | 3.6x |
| **OHQC-OML-3 Encaps (raw pk bytes)** | 2,079.8 | **661.4** (1,984,247 cyc) | 3.1x |
| **OHQC-OML-3 Decaps (`ohqc_oml3_sk_t`)** | 4,419.3 | **1,138.3** (3,414,780 cyc) | 3.9x |
| **OHQC-OML-3 DecapsSeed** | 5,451.6 | **1,455.7** (4,367,230 cyc) | 3.7x |
| **OHQC-OML-5 KeyGen** | 1,788.3 | **439.9** (1,319,600 cyc) | 4.1x |
| **OHQC-OML-5 EncapsPK (`ohqc_oml5_pk_t`)** | 3,559.9 | **919.0** (2,757,085 cyc) | 3.9x |
| **OHQC-OML-5 Encaps (raw pk bytes)** | 3,837.2 | **1,033.0** (3,098,976 cyc) | 3.7x |
| **OHQC-OML-5 Decaps (`ohqc_oml5_sk_t`)** | 12,234.4 | **2,200.0** (6,600,102 cyc) | 5.6x |
| **OHQC-OML-5 DecapsSeed** | 14,114.0 | **2,713.5** (8,140,435 cyc) | 5.2x |
| `MLKEM_NTT` (ns/op) | 1,718.0 ns | **150.5 ns** (452 cyc) | 11.4x |
| `MLKEM_InvNTT` (ns/op) | 1,057.5 ns | **182.6 ns** (548 cyc) | 5.8x |
| `MLKEM_BaseMulAcc` (k = 4, ns/op) | 1,843.0 ns | **275.5 ns** (826 cyc) | 6.7x |
| `CloakXOR` (1568 B, ns/op) | 94.6 ns | **29.5 ns** (89 cyc) | 3.2x |

Adding the interlocked ML-KEM rung, Origami-512 ciphertext cloaking, and transcript-bound Origami-512 combiner (`OrigamiDerive`) adds ~6–14 µs (+6.3..+13.9 µs on `KeyGen`) and ~21–42 µs (+21.0..+41.4 µs on `Decaps`) on `avx512` over standalone `libohqc` for full dual-assumption code-based + module-lattice IND-CCA2 security.

---

## Security Scope & Physical Side-Channel Note

- **Dual-Assumption Composition & Epistemic Cloaking**: OHQC-OML combines hardened quasi-cyclic binary syndrome decoding (QCSD over prime-degree GF(2)[X]/(X^n - 1) at elevated Hamming weights 73 / 76, 76; 109 / 116, 116; 141 / 152, 152) and Module-LWE / Module-SIS (ML-KEM over Z_3329[X]/(X^256 + 1)) under a transcript-bound Origami-512 combiner (`OrigamiDerive` under `"OHQC-OML-v1-COMB"` with SHAKE256 component digests `pk_digest`, `h_1`, and `h_2`). Epistemic cloaking of `ct_2` (`OrigamiDerive` under `"OHQC-OML-v1-CLOAK"`) removes public Module-LWE ciphertext samples from passive wire transcripts at zero byte overhead unless the primary OHQC shared secret `ss_1` is compromised; note that `pk_2` remains part of the composite public key so active encapsulating peers can form `ct_2` non-interactively.
- **Physical Power / EM Side Channels**: Constant-time software execution across both OHQC and ML-KEM, branchless modulus and canonicality validation, division-free `Compress_d` and 320-bit 10-limb Floyd sampling, zero secret-indexed lookups in Soft-Margin GMD-RS decoding, and stack/register epilogue scrubbing defend against remote and co-resident software timing/cache observers, but do not by themselves defeat physical differential or correlation power/electromagnetic (DPA/CPA/EMA) attacks on unmasked Fujisaki-Okamoto re-encryption pipelines. Deployments exposed to physical power or EM measurement require dedicated hardware countermeasures or higher-order masking across decoding, NTT/InvNTT, AONT evaluation, and deterministic re-encryption.

---

## Cryptanalytic & Algebraic Verification Suite (`analysis/`)

[everanium/ohqc-oml/analysis/README.md](https://github.com/everanium/ohqc-oml/blob/main/analysis/README.md) provides reproducible verification tools validating the security, failure-rate, and algebraic properties of OHQC-OML:
- **Dual-Strand QROM IND-CCA2 Survival Bounds**: Evaluates hybrid split-PRF combiner bounds across OHQC-OML-1, OHQC-OML-3, and OHQC-OML-5 under unrestricted O(1) lattice uSVP and code ISD oracles (standalone code-backbone survival: 144.3 / 214.7 / 277.7 bits MAGE-Stern, 146.5 / 216.2 / 279.4 bits KEM-BJMM, 146.7 / 218.1 / 281.7 bits MAGE-Stern Key-Recovery, 147.8 / 218.9 / 282.4 bits 2L-BJMM Key-Recovery, and 81.6 / 118.1 / 150.7 bits KT17 quantum walk; standalone lattice survival: 184 / 167 bits ML-KEM-768 and 256 / 232 bits ML-KEM-1024).
- **Decryption Failure Rate (DFR) Isolation & 320-Bit Floyd Sampler Bounds**: Verifies certified Model 2 Soft-Margin GMD-RS failure upper bounds under elevated OHQC-{1,3,5} weights (<= 2^-138.52 / <= 2^-204.57 / <= 2^-263.31), 320-bit division-free Floyd fixed-weight sampler total-variation bounds (<= 2^-299.61 single-vector, <= 2^-298.02 joint 3-vector, < 2^-296), standalone ML-KEM discrete convolution DFR (2^-164.81 / 2^-174.76), and zero cross-strand reaction leakage under independent dual-FO implicit rejection.
- **Origami-512 Cloaking Indistinguishability, Ring Intervals, & Wire Efficiency**: Audits `ct_2_cloaked` bit/byte uniformity, first-order non-affinity, avalanche diffusion, exhaustive 16-bit signed Seiler/Barrett 7-layer NTT intervals, and zero-byte cloaking overhead across categories.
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
OHQC_DISABLE_AVX2_SUBFEAT=1 ./ohqc_oml_test --bench --tier=avx2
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
   Federal Information Processing Standards Publication 203 (FIPS 203), August 2024, [doi:10.6028/NIST.FIPS.203](https://doi.org/10.6028/NIST.FIPS.203).

2. **Hamming Quasi-Cyclic (HQC): A Code-Based Key Encapsulation Mechanism**
   Carlos Aguilar Melchor, Nicolas Aragon, Slim Bettaieb, Loic Bidoux, Olivier Blazy, Jean-Christophe Deneuville, Philippe Gaborit, Edoardo Persichetti, Gilles Zemor, Jurjen Bos.
   IEEE Transactions on Information Theory, vol. 64, no. 5, 2018, and NIST Post-Quantum Cryptography Standardization Selection (2025).

3. **Generalized Minimum Distance Decoding & Refined HQC DFR Analysis**
   G. David Forney Jr., IEEE Transactions on Information Theory, vol. 12, no. 2, pp. 125–131, 1966; and Sebastian Bitzer, Jean-Christophe Deneuville, Emma Munisamy, Bharath Purtipli, Stefan Ritterhoff, Antonia Wachter-Zeh, HQC Beyond the Standard: Ciphertext Compression and Refined DFR Analysis, Advances in Cryptology — EUROCRYPT 2026, [IACR ePrint 2025/2259](https://eprint.iacr.org/2025/2259).

4. **KEM Combiners**
   Federico Giacon, Felix Heuer, Bertram Poettering.
   Public-Key Cryptography (PKC 2018), Part I, LNCS vol. 10769, pp. 190–218, [IACR ePrint 2018/024](https://eprint.iacr.org/2018/024); and Nina Bindel, Jacqueline Brendel, Marc Fischlin, Brian Goncalves, Douglas Stebila, Hybrid Key Encapsulation Mechanisms and Authenticated Key Exchange, PQCrypto 2019, [IACR ePrint 2018/903](https://eprint.iacr.org/2018/903).

5. **A Modular Analysis of the Fujisaki-Okamoto Transformation**
   Dennis Hofheinz, Kathrin Hovelmanns, Eike Kiltz.
   Theory of Cryptography Conference (TCC 2017), Part I, LNCS vol. 10677, pp. 341–371, [IACR ePrint 2017/604](https://eprint.iacr.org/2017/604).

6. **SHA-3 Standard: Permutation-Based Hash and Extendable-Output Functions**
   National Institute of Standards and Technology (NIST).
   Federal Information Processing Standards Publication 202 (FIPS 202), August 2015, [doi:10.6028/NIST.FIPS.202](https://doi.org/10.6028/NIST.FIPS.202).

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
