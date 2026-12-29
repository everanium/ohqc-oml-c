## Public API Reference (`ohqc_oml.h`)

Complete ISO C99 / C11 / C++ (`extern "C"`) reference for all exported macros, constants, types, structures, functions, standalone FIPS 203 ML-KEM entry points, PQClean wrappers, and SUPERCOP (eBACS) wrappers in `libohqc_oml` ([ohqc_oml.h](ohqc_oml.h)).
For construction details, dual-assumption security composition, parameter sets, hardware dispatch tiers, and build instructions, see [README.md](README.md).
Companion Go + Plan 9 Assembly reference library: **[everanium/ohqc-oml](https://github.com/everanium/ohqc-oml)** (built upon **[everanium/ohqc](https://github.com/everanium/ohqc)** and **[everanium/ohqc-c](https://github.com/everanium/ohqc-c)**).

---

## Table of Contents

1. [Types, Structures, and Constants](#1-types-structures-and-constants)
2. [Runtime Dispatch, Self-Test, CSPRNG, and Memory Zeroization](#2-runtime-dispatch-self-test-csprng-and-memory-zeroization)
3. [Key-Encapsulation Mechanism APIs (OHQC-OML-1, OHQC-OML-3, OHQC-OML-5)](#3-key-encapsulation-mechanism-apis-ohqc-oml-1-ohqc-oml-3-ohqc-oml-5)
4. [Standalone NIST FIPS 203 Deterministic ML-KEM APIs (ML-KEM-768, ML-KEM-1024)](#4-standalone-nist-fips-203-deterministic-ml-kem-apis-ml-kem-768-ml-kem-1024)
5. [PQClean and SUPERCOP C99 Wrappers (`pqclean/`, `supercop/`)](#5-pqclean-and-supercop-c99-wrappers-pqclean-supercop)
6. [Zeroization, Canonicality, and ABI Guarantees](#6-zeroization-canonicality-and-abi-guarantees)
7. [Usage Examples](#7-usage-examples)

---

### 1. Types, Structures, and Constants

#### 1.1 Version & Visibility Macros

| Macro | Value | Description |
| :--- | :---: | :--- |
| `OHQC_OML_VERSION` | `"0.2.1"` | Null-terminated semantic version string |
| `OHQC_OML_VERSION_STRING` | `"0.2.1"` | Alias for `OHQC_OML_VERSION` |
| `OHQC_OML_VERSION_MAJOR` | `0` | Major version number |
| `OHQC_OML_VERSION_MINOR` | `2` | Minor version number |
| `OHQC_OML_VERSION_PATCH` | `1` | Patch version number |
| `OHQC_OML_API` | platform-specific | Shared-library symbol export attribute (`__attribute__((visibility("default")))` or `__declspec(dllexport)`); `libohqc_oml.so` exports strictly `ohqc_oml*` symbols while compiling internal `ohqc-c` objects with hidden visibility (`-DOHQC_API=`) |

#### 1.2 Parameter and Wire-Size Constants

Each parameter set pairs an asymmetrically and symmetrically hardened OHQC-{1,3,5} code-based backbone (elevated Hamming weights 73 / 76, 76; 109 / 116, 116; 141 / 152, 152 over primitive prime degrees n in {17,669, 35,851, 57,637}, 320-bit division-free 10-limb Floyd fixed-weight sampler with per-vector TV <= 2^-299.61, constant-time coset-equivariant Soft-Margin GMD-RS concatenated decoder with certified Model 2 DFR <= 2^-138.52 / <= 2^-204.57 / <= 2^-263.31, and Origami-512 / `OrigamiAONT` hardening) with an Origami-512-cloaked NIST FIPS 203 ML-KEM-{768,1024} rung at zero wire-byte increase:

| Macro (N in {1, 3, 5}) | OHQC-OML-1 | OHQC-OML-3 | OHQC-OML-5 | Description |
| :--- | :---: | :---: | :---: | :--- |
| `OHQC_OMLN_PARAM_ID` | 1 | 3 | 5 | NIST security category identifier |
| `OHQC_OMLN_MLKEM_K` | 3 | 4 | 4 | Underlying ML-KEM module rank (3 = ML-KEM-768, 4 = ML-KEM-1024) |
| `OHQC_OMLN_OHQC_PK_SIZE` | 2,241 | 4,514 | 7,237 | Primary OHQC-N public key byte length (`pk1`) |
| `OHQC_OMLN_MLKEM_PK_SIZE` | 1,184 | 1,568 | 1,568 | Secondary ML-KEM encapsulation key byte length (`pk2`) |
| `OHQC_OMLN_PUBLIC_KEY_SIZE` (`OHQC_OMLN_PK_SIZE`) | 3,425 | 6,082 | 8,805 | Composite public key byte length (`pk1` \|\| `pk2`; 0 B wire overhead) |
| `OHQC_OMLN_OHQC_CT_SIZE` | 4,433 | 8,978 | 14,421 | Primary OHQC-N ciphertext byte length (`ct1`) |
| `OHQC_OMLN_MLKEM_CT_SIZE` | 1,088 | 1,568 | 1,568 | Secondary Origami-512 cloaked ML-KEM ciphertext byte length (`ct2_cloaked`) |
| `OHQC_OMLN_CIPHERTEXT_SIZE` (`OHQC_OMLN_CT_SIZE`) | 5,521 | 10,546 | 15,989 | Composite ciphertext byte length (`ct1` \|\| `ct2_cloaked`; 0 B wire overhead) |
| `OHQC_OMLN_SECRET_KEY_SEED_SIZE` (`OHQC_OMLN_DK_SEED_SIZE`) | 96 | 96 | 96 | Compact composite decapsulation seed size (`dk1_seed`[32] \|\| `d_mlkem`[32] \|\| `z_mlkem`[32]) |
| `OHQC_OMLN_SHARED_SECRET_SIZE` (`OHQC_OMLN_SS_SIZE`) | 32 | 32 | 32 | Encapsulated shared secret size (`OHQC_OML_SHARED_SECRET_SIZE`) |
| `OHQC_OMLN_OHQC_COINS_SIZE` | 32 | 40 | 48 | Primary OHQC-N deterministic coins byte length (`coins1` = `m1`[k] \|\| `salt`[16]) |
| `OHQC_OMLN_MLKEM_COINS_SIZE` | 32 | 32 | 32 | Secondary ML-KEM deterministic message randomness size (`coins2`) |
| `OHQC_OMLN_COINS_SIZE` (`OHQC_OMLN_ENCAPS_COINS_SIZE`) | 64 | 72 | 80 | Composite deterministic encapsulation coins byte length (`coins1` \|\| `coins2`) |

Common and standalone ML-KEM constants:
- `OHQC_OML_SECRET_KEY_SEED_SIZE` (`OHQC_OML_DK_SEED_SIZE` = 96), `OHQC_OML_SHARED_SECRET_SIZE` (`OHQC_OML_SS_SIZE` = 32), `OHQC_OML_PK_DIGEST_SIZE` (32).
- `OHQC_OML_MLKEM_N` (256), `OHQC_OML_MLKEM_Q` (3329), `OHQC_OML_MLKEM_SEED_SIZE` (64), `OHQC_OML_MLKEM_MSG_SIZE` (32), `OHQC_OML_MLKEM_SHARED_SECRET_SIZE` (32).
- `OHQC_OML_MLKEM768_PUBLIC_KEY_SIZE` (1184), `OHQC_OML_MLKEM768_CIPHERTEXT_SIZE` (1088), `OHQC_OML_MLKEM1024_PUBLIC_KEY_SIZE` (1568), `OHQC_OML_MLKEM1024_CIPHERTEXT_SIZE` (1568).

#### 1.3 Dispatch Tier Enumeration (`ohqc_oml_tier_t`)

| Enumerator | Value | Canonical String | Accepted Aliases (`ohqc_oml_set_tier`) | Hardware Requirement |
| :--- | :---: | :---: | :--- | :--- |
| `OHQC_OML_TIER_AUTO` | 0 | (auto) | `"auto"` | Selects highest supported hardware tier |
| `OHQC_OML_TIER_PUREC` | 1 | `"purec"` | `"purec"`, `"purego"`, `"scalar"`, `"gpr"` | Portable constant-time C99 (always available) |
| `OHQC_OML_TIER_PCLMUL` | 2 | `"pclmul"` | `"pclmul"`, `"sse41"` | x86-64 SSE4.1 + PCLMULQDQ |
| `OHQC_OML_TIER_AVX2` | 3 | `"avx2"` | `"avx2"`, `"vex"`, `"vpclmulavx2"` | x86-64 SSE4.1 + PCLMULQDQ + AVX + AVX2 + BMI1 + OS XSAVE YMM |
| `OHQC_OML_TIER_AVX512` | 4 | `"avx512"` | `"avx512"` | x86-64 POPCNT + AVX-512F/BW/DQ/VL + VPCLMULQDQ + GFNI + OS XSAVE ZMM |
| `OHQC_OML_TIER_ARM64` | 5 | `"arm64"` | `"arm64"`, `"neon"`, `"pmull"`, `"sve"`, `"sve2"` | ARM64 NEON + PMULL (FEAT_PMULL) |

Environment variables checked at startup (in priority order): `OHQC_OML_FORCE_TIER`, `OHQC_OML_TIER`, `OHQC_FORCE_TIER`, `OHQC_TIER`. Calling `ohqc_oml_set_tier` or `ohqc_oml_set_tier_code` synchronizes both OHQC-OML and the embedded OHQC backbone tier in lockstep.

#### 1.4 Pre-Expanded Key Structures (`ohqc_oml{1,3,5}_pk_t`, `ohqc_oml{1,3,5}_sk_t`)

Value-type structs (containing zero heap pointers and zero external header dependencies in `ohqc_oml.h`; safe to allocate statically, on the stack, or on the heap and share concurrently across reader threads once initialized):
- `ohqc_oml{1,3,5}_pk_t`: Caches standalone pre-parsed `ohqc_oml_ohqc{1,3,5}_pk_storage_t pk1`, canonical decoded ML-KEM public vector `t_hat[k][256]`, pre-transposed expanded NTT matrix `a_hat_t[k][k][256]`, SHA3-256 hash `ek_hash[32]` of `pk_2`, composite `pk_digest[32]` under `"OHQC-OML-v1-PK"`, and serialized `pk_bytes`.
- `ohqc_oml{1,3,5}_sk_t`: Caches standalone pre-expanded `ohqc_oml_ohqc{1,3,5}_sk_storage_t sk1`, embedded `ohqc_oml{1,3,5}_pk_t pk`, secret ML-KEM NTT vector `s_hat[k][256]`, and implicit-rejection secret `z[32]`. Always scrub via `ohqc_oml{1,3,5}_sk_zeroize(&sk)` before disposal.

---

### 2. Runtime Dispatch, Self-Test, CSPRNG, and Memory Zeroization

| Function | C Prototype (`ohqc_oml.h`) | Description |
| :--- | :--- | :--- |
| `ohqc_oml_version` | `const char *ohqc_oml_version(void)` | Returns `"0.2.1"` |
| `ohqc_oml_tier` | `const char *ohqc_oml_tier(void)` | Returns active dispatch tier name (`"avx512"`, `"avx2"`, `"pclmul"`, `"arm64"`, or `"purec"`) |
| `ohqc_oml_tier_code` | `ohqc_oml_tier_t ohqc_oml_tier_code(void)` | Returns active `ohqc_oml_tier_t` value (`OHQC_OML_TIER_PUREC`..`OHQC_OML_TIER_ARM64`) |
| `ohqc_oml_available_tiers` | `size_t ohqc_oml_available_tiers(const char **out, size_t max_out)` | Populates `out[0..count-1]` with supported tier names on the host CPU (up to `max_out` entries) and returns total supported tier count (safe when `out` is `NULL`) |
| `ohqc_oml_set_tier` | `int ohqc_oml_set_tier(const char *name)` | Overrides active tier by name (case/whitespace-insensitive) and updates the embedded OHQC tier in lockstep; returns 0 on success, -1 if invalid or unsupported |
| `ohqc_oml_set_tier_code` | `int ohqc_oml_set_tier_code(ohqc_oml_tier_t id)` | Overrides active tier by `ohqc_oml_tier_t` (`OHQC_OML_TIER_AUTO` restores auto-detection) in lockstep with OHQC; returns 0 on success, -1 if invalid or unsupported |
| `ohqc_oml_tier_supported` | `bool ohqc_oml_tier_supported(ohqc_oml_tier_t tier)` | Returns `true` if `tier` is supported by the host CPU and OS SIMD state |
| `ohqc_oml_use_hardware_acceleration` | `bool ohqc_oml_use_hardware_acceleration(void)` | Returns `true` when hardware acceleration is supported and currently active (tier is not `OHQC_OML_TIER_PUREC`) |
| `ohqc_oml_selftest` | `int ohqc_oml_selftest(void)` | Deterministic Known-Answer Self-Test across embedded OHQC, ML-KEM-768, ML-KEM-1024, and OHQC-OML-1 KeyGen/Encaps/Decaps/Tamper (0 on pass, -1 on failure) |
| `ohqc_oml_zeroize` | `void ohqc_oml_zeroize(void *ptr, size_t len)` | DSE-resistant memory zeroization + caller-saved volatile register clobber (safe when `ptr` is `NULL` or `len` is 0) |
| `ohqc_oml_randombytes` | `int ohqc_oml_randombytes(uint8_t *buf, size_t len)` | Cross-platform OS CSPRNG (`getrandom` / `/dev/urandom`, `BCryptGenRandom`, `arc4random_buf`); returns 0 on success, -1 on failure |

---

### 3. Key-Encapsulation Mechanism APIs (OHQC-OML-1, OHQC-OML-3, OHQC-OML-5)

All `int`-returning KEM functions return 0 on success and -1 on error (`NULL` pointer, non-canonical `pk1` unused high bits, non-canonical `pk2` 12-bit coefficient >= 3329, or OS CSPRNG failure). Decapsulation uses implicit rejection on both rungs: tampering with either `ct1` or `ct2_cloaked` causes `Decaps` / `DecapsSeed` to return 0 and emit a deterministic pseudorandom 32-byte key indistinguishable from uniform without timing leakage.

#### 3.1 Seed-Based One-Shot KEM API

For N in {1, 3, 5}:

| Function | C Prototype (`ohqc_oml.h`) | Description |
| :--- | :--- | :--- |
| `ohqc_omlN_keygen_derand` | `int ohqc_omlN_keygen_derand(uint8_t pk[OHQC_OMLN_PUBLIC_KEY_SIZE], uint8_t dk_seed[96], const uint8_t seed[96])` | Deterministic keypair generation from a 96-byte `seed` (`dk1_seed`[32] \|\| `d_mlkem`[32] \|\| `z_mlkem`[32]; `dk_seed` may alias `seed`) |
| `ohqc_omlN_keygen` | `int ohqc_omlN_keygen(uint8_t pk[OHQC_OMLN_PUBLIC_KEY_SIZE], uint8_t dk_seed[96])` | Randomized keypair generation sampling 96 bytes from `ohqc_oml_randombytes` |
| `ohqc_omlN_encaps_derand` | `int ohqc_omlN_encaps_derand(uint8_t ct[OHQC_OMLN_CIPHERTEXT_SIZE], uint8_t ss[32], const uint8_t pk[OHQC_OMLN_PUBLIC_KEY_SIZE], const uint8_t coins[OHQC_OMLN_COINS_SIZE])` | Enforces `pk_1` high-bit canonicality and FIPS 203 `pk_2` < 3329 modulus check, computes `pk_digest` under `"OHQC-OML-v1-PK"`, passes `coins` = `coins_1` \|\| `coins_2` independently to OHQC and `ML-KEM.Encaps_internal`, computes `h_1` under `"OHQC-OML-v1-CT1"`, cloaks `ct_2_cloaked` via `OrigamiDerive` under `"OHQC-OML-v1-CLOAK"`, computes `h_2` under `"OHQC-OML-v1-CT2"`, and derives `ss` via `OrigamiDerive` under `"OHQC-OML-v1-COMB"`; returns -1 if `pk` is non-canonical |
| `ohqc_omlN_encaps` | `int ohqc_omlN_encaps(uint8_t ct[OHQC_OMLN_CIPHERTEXT_SIZE], uint8_t ss[32], const uint8_t pk[OHQC_OMLN_PUBLIC_KEY_SIZE])` | Validates `pk`, samples fresh `coins` via `ohqc_oml_randombytes`, and encapsulates `ss` |
| `ohqc_omlN_decaps_seed` | `int ohqc_omlN_decaps_seed(uint8_t ss[32], const uint8_t ct[OHQC_OMLN_CIPHERTEXT_SIZE], const uint8_t dk_seed[96])` | Expands `dk_seed`, computes `h_1` under `"OHQC-OML-v1-CT1"` and `h_2` under `"OHQC-OML-v1-CT2"`, decapsulates `ct_1` via Soft-Margin GMD-RS and FO re-encryption, uncloaks `ct_2_cloaked` via `OrigamiDerive` under `"OHQC-OML-v1-CLOAK"`, decapsulates `ct_2_hat` in constant time, derives `ss` via `OrigamiDerive` under `"OHQC-OML-v1-COMB"`, and scrubs all temporary state |

#### 3.2 Pre-Expanded High-Throughput KEM API

For N in {1, 3, 5}:

| Function | C Prototype (`ohqc_oml.h`) | Description |
| :--- | :--- | :--- |
| `ohqc_omlN_pk_parse` | `int ohqc_omlN_pk_parse(ohqc_omlN_pk_t *out_pk, const uint8_t pk_bytes[OHQC_OMLN_PUBLIC_KEY_SIZE])` | Enforces `pk_1` top-bit canonicality and constant-time FIPS 203 `pk_2` Decode12 < 3329 check across all k * 256 coefficients, expands h and pre-transposed `a_hat_t`, and caches `ek_hash` + `pk_digest`; returns -1 (and wipes `out_pk`) if invalid |
| `ohqc_omlN_sk_expand` | `int ohqc_omlN_sk_expand(ohqc_omlN_sk_t *out_sk, const uint8_t dk_seed[96])` | Expands the 96-byte `dk_seed` into cached (`sk1`, `pk`, `s_hat`, `z`) for high-throughput decapsulation |
| `ohqc_omlN_encaps_pk_derand` | `int ohqc_omlN_encaps_pk_derand(uint8_t ct[OHQC_OMLN_CIPHERTEXT_SIZE], uint8_t ss[32], const ohqc_omlN_pk_t *pk, const uint8_t coins[OHQC_OMLN_COINS_SIZE])` | Deterministic encapsulation using a pre-parsed `ohqc_omlN_pk_t` (skips repeated h expansion, `SampleNTT` matrix expansion, and `pk_digest` hashing) |
| `ohqc_omlN_encaps_pk` | `int ohqc_omlN_encaps_pk(uint8_t ct[OHQC_OMLN_CIPHERTEXT_SIZE], uint8_t ss[32], const ohqc_omlN_pk_t *pk)` | Randomized encapsulation using a pre-parsed `ohqc_omlN_pk_t` and `ohqc_oml_randombytes` |
| `ohqc_omlN_decaps` | `int ohqc_omlN_decaps(uint8_t ss[32], const uint8_t ct[OHQC_OMLN_CIPHERTEXT_SIZE], const ohqc_omlN_sk_t *sk)` | Constant-time decapsulation using a pre-expanded `ohqc_omlN_sk_t` (thread-safe for concurrent readers sharing `const ohqc_omlN_sk_t *`) |
| `ohqc_omlN_sk_zeroize` | `void ohqc_omlN_sk_zeroize(ohqc_omlN_sk_t *sk)` | Scrubs all fields of `*sk` via `ohqc_oml_zeroize` |

---

### 4. Standalone NIST FIPS 203 Deterministic ML-KEM APIs (ML-KEM-768, ML-KEM-1024)

Exact byte-for-byte NIST FIPS 203 deterministic entry points exposing the internal constant-time ML-KEM-768 (k = 3) and ML-KEM-1024 (k = 4) implementations:

| Function | C Prototype (`ohqc_oml.h`) | Description |
| :--- | :--- | :--- |
| `ohqc_oml_mlkem768_keygen_derand` | `int ohqc_oml_mlkem768_keygen_derand(uint8_t ek[1184], const uint8_t seed[64])` | Deterministic FIPS 203 `ML-KEM.KeyGen_internal` for ML-KEM-768 from `seed` = `d`[32] \|\| `z`[32] |
| `ohqc_oml_mlkem768_encaps_derand` | `int ohqc_oml_mlkem768_encaps_derand(uint8_t ct[1088], uint8_t ss[32], const uint8_t ek[1184], const uint8_t m[32])` | Deterministic FIPS 203 `ML-KEM.Encaps_internal` for ML-KEM-768 with constant-time `ek` < 3329 validation (-1 on non-canonical `ek`) |
| `ohqc_oml_mlkem768_decaps_seed` | `int ohqc_oml_mlkem768_decaps_seed(uint8_t ss[32], const uint8_t ct[1088], const uint8_t seed[64])` | Deterministic FIPS 203 `ML-KEM.Decaps_internal` for ML-KEM-768 from `seed` = `d`[32] \|\| `z`[32] with constant-time implicit rejection J(`z` \|\| `c`) |
| `ohqc_oml_mlkem1024_keygen_derand` | `int ohqc_oml_mlkem1024_keygen_derand(uint8_t ek[1568], const uint8_t seed[64])` | Deterministic FIPS 203 `ML-KEM.KeyGen_internal` for ML-KEM-1024 from `seed` = `d`[32] \|\| `z`[32] |
| `ohqc_oml_mlkem1024_encaps_derand` | `int ohqc_oml_mlkem1024_encaps_derand(uint8_t ct[1568], uint8_t ss[32], const uint8_t ek[1568], const uint8_t m[32])` | Deterministic FIPS 203 `ML-KEM.Encaps_internal` for ML-KEM-1024 with constant-time `ek` < 3329 validation (-1 on non-canonical `ek`) |
| `ohqc_oml_mlkem1024_decaps_seed` | `int ohqc_oml_mlkem1024_decaps_seed(uint8_t ss[32], const uint8_t ct[1568], const uint8_t seed[64])` | Deterministic FIPS 203 `ML-KEM.Decaps_internal` for ML-KEM-1024 from `seed` = `d`[32] \|\| `z`[32] with constant-time implicit rejection J(`z` \|\| `c`) |

---

### 5. PQClean and SUPERCOP C99 Wrappers (`pqclean/`, `supercop/`)

#### 5.1 PQClean C99 Wrappers (`pqclean/crypto_kem/ohqc-oml-{1,3,5}/clean/`)

| PQClean Directory | Primary Prefix (`<NS>`) | Alias Prefix (`<ALT_NS>`) | `CRYPTO_ALGNAME` | SK / PK / CT / SS |
| :--- | :--- | :--- | :---: | :---: |
| `pqclean/crypto_kem/ohqc-oml-1/clean/` | `PQCLEAN_OHQCOML1_CLEAN` | `PQCLEAN_OHQC_OML_1_CLEAN` | `"OHQC-OML-1"` | 96 / 3,425 / 5,521 / 32 B |
| `pqclean/crypto_kem/ohqc-oml-3/clean/` | `PQCLEAN_OHQCOML3_CLEAN` | `PQCLEAN_OHQC_OML_3_CLEAN` | `"OHQC-OML-3"` | 96 / 6,082 / 10,546 / 32 B |
| `pqclean/crypto_kem/ohqc-oml-5/clean/` | `PQCLEAN_OHQCOML5_CLEAN` | `PQCLEAN_OHQC_OML_5_CLEAN` | `"OHQC-OML-5"` | 96 / 8,805 / 15,989 / 32 B |

Each `api.h` defines `_CRYPTO_SECRETKEYBYTES`, `_CRYPTO_PUBLICKEYBYTES`, `_CRYPTO_CIPHERTEXTBYTES`, `_CRYPTO_BYTES`, `_CRYPTO_ALGNAME`, `_CRYPTO_VERSION` (`"0.2.1"`), and 5 functions (`0` on success, `-1` on invalid public key):
```c
int <NS>_crypto_kem_keypair_derand(uint8_t *pk, uint8_t *sk, const uint8_t *coins);
int <NS>_crypto_kem_keypair(uint8_t *pk, uint8_t *sk);
int <NS>_crypto_kem_enc_derand(uint8_t *ct, uint8_t *ss, const uint8_t *pk, const uint8_t *coins);
int <NS>_crypto_kem_enc(uint8_t *ct, uint8_t *ss, const uint8_t *pk);
int <NS>_crypto_kem_dec(uint8_t *ss, const uint8_t *ct, const uint8_t *sk);
```
Define `PQCLEAN_HAS_RANDOMBYTES` when linking against PQClean's external `randombytes` function; otherwise `ohqc_oml_randombytes` is used automatically.

#### 5.2 SUPERCOP (eBACS) C99 Wrappers (`supercop/crypto_kem/ohqcoml{1,3,5}/ref/`)

| SUPERCOP Directory | Interface | Underlying `libohqc_oml` Functions | SK / PK / CT / SS |
| :--- | :--- | :--- | :---: |
| `supercop/crypto_kem/ohqcoml1/ref/` | `crypto_kem` | `ohqc_oml1_keygen`, `ohqc_oml1_encaps`, `ohqc_oml1_decaps_seed` | 96 / 3,425 / 5,521 / 32 B |
| `supercop/crypto_kem/ohqcoml3/ref/` | `crypto_kem` | `ohqc_oml3_keygen`, `ohqc_oml3_encaps`, `ohqc_oml3_decaps_seed` | 96 / 6,082 / 10,546 / 32 B |
| `supercop/crypto_kem/ohqcoml5/ref/` | `crypto_kem` | `ohqc_oml5_keygen`, `ohqc_oml5_encaps`, `ohqc_oml5_decaps_seed` | 96 / 8,805 / 15,989 / 32 B |

Each `api.h` defines `CRYPTO_SECRETKEYBYTES`, `CRYPTO_PUBLICKEYBYTES`, `CRYPTO_CIPHERTEXTBYTES`, `CRYPTO_BYTES`, `CRYPTO_VERSION` (`"0.2.1"`), and:
```c
int crypto_kem_keypair(unsigned char *pk, unsigned char *sk);
int crypto_kem_enc(unsigned char *c, unsigned char *k, const unsigned char *pk);
int crypto_kem_dec(unsigned char *k, const unsigned char *c, const unsigned char *sk);
```
Define `SUPERCOP_HAS_RANDOMBYTES` when linking against SUPERCOP's external `randombytes` function; otherwise `ohqc_oml_randombytes` is used automatically.

---

### 6. Zeroization, Canonicality, and ABI Guarantees

1. **Dual-Rung Strict Public-Key Canonicality**: `ohqc_omlN_pk_parse`, `ohqc_omlN_encaps`, and `ohqc_omlN_encaps_derand` enforce both OHQC-N unused top-bit canonicality on `pk1` and constant-time FIPS 203 Section 7.2 `ByteDecode_12` < 3329 validation across all k * 256 coefficients of `pk2` (accumulating out-of-range flags branchlessly across all 384-byte polynomials before rejecting with -1).
2. **Division-Free Constant-Time Arithmetic Across Both Strands**: All ML-KEM modular reductions modulo q = 3329 (`ntt`, `invntt`, `basemul`, `poly_normalize`), `Compress_d` (24-bit multiply-shift by 5039 with branchless remainder correction, zero hardware integer division instructions), and `Decompress_d`, together with embedded OHQC 320-bit 10-limb multiply-carry Floyd fixed-weight sampling (zero `__uint128_t`, zero hardware integer divisions across 32-bit and 64-bit ISAs), Soft-Margin GMD-RS decoding (packed Batcher erasure ranking, modified-syndrome Berlekamp-Massey, and SWAR/SIMD binary concatenated Hamming distance with zero secret-indexed lookups), and dual Fujisaki-Okamoto re-encryption comparisons execute with secret-independent control flow and memory access patterns.
3. **Zero Dynamic Memory Allocation & Hidden Base Visibility**: No function in `libohqc_oml` calls `malloc`, `calloc`, `realloc`, or `free`. Multi-kilobyte transcripts stream incrementally through fixed-size stack SHAKE256, SHA3-256, SHA3-512, and Origami-512 sponges. When built as `libohqc_oml.so`, base `ohqc-c` objects are compiled with `-DOHQC_API=` (hidden visibility) so the dynamic symbol table exports strictly `ohqc_oml*` symbols.
4. **Endianness, Word-Width Portability & Epilogue Scrubbing**: Explicit Little-Endian load/store helpers produce bit-identical outputs across 32-bit and 64-bit Little-Endian and Big-Endian targets. Every assembly kernel wipes live vector/GPR state before `ret`, and composite C entry points wipe temporary stack buffers (`ohqc_oml_secure_wipe`), scrub full-depth `NOINLINE` leaf and outer stack frames (`ohqc_oml_wipe_leaf_stack`, `ohqc_oml_wipe_stack`), and clobber volatile SIMD/GPR registers (`ohqc_oml_zeroize_test`).

---

### 7. Usage Examples

#### Seed-Based Deterministic & Randomized KEM (OHQC-OML-3)

```c
#include "ohqc_oml.h"

int example_seed_kem(void) {
    uint8_t pk[OHQC_OML3_PUBLIC_KEY_SIZE];
    uint8_t dk_seed[OHQC_OML3_SECRET_KEY_SEED_SIZE];
    uint8_t ct[OHQC_OML3_CIPHERTEXT_SIZE];
    uint8_t ss_enc[OHQC_OML3_SHARED_SECRET_SIZE];
    uint8_t ss_dec[OHQC_OML3_SHARED_SECRET_SIZE];
    int rc = -1;

    if (ohqc_oml3_keygen(pk, dk_seed) == 0 &&
        ohqc_oml3_encaps(ct, ss_enc, pk) == 0 &&
        ohqc_oml3_decaps_seed(ss_dec, ct, dk_seed) == 0) {
        rc = 0;
    }

    ohqc_oml_zeroize(dk_seed, sizeof(dk_seed));
    ohqc_oml_zeroize(ss_enc, sizeof(ss_enc));
    ohqc_oml_zeroize(ss_dec, sizeof(ss_dec));
    return rc;
}
```
