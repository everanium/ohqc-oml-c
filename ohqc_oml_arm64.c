/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#include "ohqc_oml_internal.h"

#if (defined(__aarch64__) || defined(_M_ARM64)) && !defined(OHQC_OML_FORCE_PORTABLE) && !defined(OHQC_OML_PUREC_ONLY)

/* =========================================================================
 * External Assembly Kernels (ohqc_oml_arm64.S / msvc/ohqc_oml_arm64.asm)
 * ========================================================================= */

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
OHQC_OML_INTERNAL const void *ohqc_oml_arm64_consts_ptr(void);

/* =========================================================================
 * Precomputed 64-Byte-Aligned Immutable Constant Table (.rodata)
 * ========================================================================= */

static OHQC_OML_ALIGN64 const uint64_t k_oml_arm64_consts[600] = {
    0x0d010d010d010d01ULL, 0x0d010d010d010d01ULL, 0x0d010d010d010d01ULL, 0x0d010d010d010d01ULL,
    0x0d010d010d010d01ULL, 0x0d010d010d010d01ULL, 0x0d010d010d010d01ULL, 0x0d010d010d010d01ULL,
    0xf301f301f301f301ULL, 0xf301f301f301f301ULL, 0xf301f301f301f301ULL, 0xf301f301f301f301ULL,
    0xf301f301f301f301ULL, 0xf301f301f301f301ULL, 0xf301f301f301f301ULL, 0xf301f301f301f301ULL,
    0x4ebf4ebf4ebf4ebfULL, 0x4ebf4ebf4ebf4ebfULL, 0x4ebf4ebf4ebf4ebfULL, 0x4ebf4ebf4ebf4ebfULL,
    0x4ebf4ebf4ebf4ebfULL, 0x4ebf4ebf4ebf4ebfULL, 0x4ebf4ebf4ebf4ebfULL, 0x4ebf4ebf4ebf4ebfULL,
    0x0200020002000200ULL, 0x0200020002000200ULL, 0x0200020002000200ULL, 0x0200020002000200ULL,
    0x0200020002000200ULL, 0x0200020002000200ULL, 0x0200020002000200ULL, 0x0200020002000200ULL,
    0x0549054905490549ULL, 0x0549054905490549ULL, 0x0549054905490549ULL, 0x0549054905490549ULL,
    0x0549054905490549ULL, 0x0549054905490549ULL, 0x0549054905490549ULL, 0x0549054905490549ULL,
    0x5049504950495049ULL, 0x5049504950495049ULL, 0x5049504950495049ULL, 0x5049504950495049ULL,
    0x5049504950495049ULL, 0x5049504950495049ULL, 0x5049504950495049ULL, 0x5049504950495049ULL,
    0x0d000d000d000d00ULL, 0x0d000d000d000d00ULL, 0x0d000d000d000d00ULL, 0x0d000d000d000d00ULL,
    0x0d000d000d000d00ULL, 0x0d000d000d000d00ULL, 0x0d000d000d000d00ULL, 0x0d000d000d000d00ULL,
    0x5555555555555555ULL, 0x5555555555555555ULL, 0x5555555555555555ULL, 0x5555555555555555ULL,
    0x5555555555555555ULL, 0x5555555555555555ULL, 0x5555555555555555ULL, 0x5555555555555555ULL,
    0x0303030303030303ULL, 0x0303030303030303ULL, 0x0303030303030303ULL, 0x0303030303030303ULL,
    0x0303030303030303ULL, 0x0303030303030303ULL, 0x0303030303030303ULL, 0x0303030303030303ULL,
    0x0fff0fff0fff0fffULL, 0x0fff0fff0fff0fffULL, 0x0fff0fff0fff0fffULL, 0x0fff0fff0fff0fffULL,
    0x0fff0fff0fff0fffULL, 0x0fff0fff0fff0fffULL, 0x0fff0fff0fff0fffULL, 0x0fff0fff0fff0fffULL,
    0x00000fff00000fffULL, 0x00000fff00000fffULL, 0x00000fff00000fffULL, 0x00000fff00000fffULL,
    0x00000fff00000fffULL, 0x00000fff00000fffULL, 0x00000fff00000fffULL, 0x00000fff00000fffULL,
    0x00fff00000fff000ULL, 0x00fff00000fff000ULL, 0x00fff00000fff000ULL, 0x00fff00000fff000ULL,
    0x00fff00000fff000ULL, 0x00fff00000fff000ULL, 0x00fff00000fff000ULL, 0x00fff00000fff000ULL,
    0x0fff00000fff0000ULL, 0x0fff00000fff0000ULL, 0x0fff00000fff0000ULL, 0x0fff00000fff0000ULL,
    0x0fff00000fff0000ULL, 0x0fff00000fff0000ULL, 0x0fff00000fff0000ULL, 0x0fff00000fff0000ULL,
    0x0908060504020100ULL, 0x808080800e0d0c0aULL, 0x0908060504020100ULL, 0x808080800e0d0c0aULL,
    0x0908060504020100ULL, 0x808080800e0d0c0aULL, 0x0908060504020100ULL, 0x808080800e0d0c0aULL,
    0x0504040302010100ULL, 0x0b0a0a0908070706ULL, 0x0504040302010100ULL, 0x0b0a0a0908070706ULL,
    0x0504040302010100ULL, 0x0b0a0a0908070706ULL, 0x0504040302010100ULL, 0x0b0a0a0908070706ULL,
    0x0d0c090805040100ULL, 0x0f0e0b0a07060302ULL, 0x0d0c090805040100ULL, 0x0f0e0b0a07060302ULL,
    0x0d0c090805040100ULL, 0x0f0e0b0a07060302ULL, 0x0d0c090805040100ULL, 0x0f0e0b0a07060302ULL,
    0x0000000000000001ULL, 0x0000000000008082ULL, 0x800000000000808aULL, 0x8000000080008000ULL,
    0x000000000000808bULL, 0x0000000080000001ULL, 0x8000000080008081ULL, 0x8000000000008009ULL,
    0x000000000000008aULL, 0x0000000000000088ULL, 0x0000000080008009ULL, 0x000000008000000aULL,
    0x000000008000808bULL, 0x800000000000008bULL, 0x8000000000008089ULL, 0x8000000000008003ULL,
    0x8000000000008002ULL, 0x8000000000000080ULL, 0x000000000000800aULL, 0x800000008000000aULL,
    0x8000000080008081ULL, 0x8000000000008080ULL, 0x0000000080000001ULL, 0x8000000080008008ULL,
    0xfd0afd0afd0afd0aULL, 0xfd0afd0afd0afd0aULL, 0x7b0a7b0a7b0a7b0aULL, 0x7b0a7b0a7b0a7b0aULL,
    0xfe99fe99fe99fe99ULL, 0xfe99fe99fe99fe99ULL, 0x3999399939993999ULL, 0x3999399939993999ULL,
    0xfa13fa13fa13fa13ULL, 0xfa13fa13fa13fa13ULL, 0x0313031303130313ULL, 0x0313031303130313ULL,
    0x05d505d505d505d5ULL, 0x05d505d505d505d5ULL, 0x34d534d534d534d5ULL, 0x34d534d534d534d5ULL,
    0x058e058e058e058eULL, 0x058e058e058e058eULL, 0xcf8ecf8ecf8ecf8eULL, 0xcf8ecf8ecf8ecf8eULL,
    0x011f011f011f011fULL, 0x011f011f011f011fULL, 0x6e1f6e1f6e1f6e1fULL, 0x6e1f6e1f6e1f6e1fULL,
    0x00ca00ca00ca00caULL, 0x00ca00ca00ca00caULL, 0xbecabecabecabecaULL, 0xbecabecabecabecaULL,
    0xff55ff55ff55ff55ULL, 0xff55ff55ff55ff55ULL, 0xae55ae55ae55ae55ULL, 0xae55ae55ae55ae55ULL,
    0x026e026e026e026eULL, 0x026e026e026e026eULL, 0x6c6e6c6e6c6e6c6eULL, 0x6c6e6c6e6c6e6c6eULL,
    0x0629062906290629ULL, 0x0629062906290629ULL, 0xf129f129f129f129ULL, 0xf129f129f129f129ULL,
    0x00b600b600b600b6ULL, 0x00b600b600b600b6ULL, 0xc2b6c2b6c2b6c2b6ULL, 0xc2b6c2b6c2b6c2b6ULL,
    0x03c203c203c203c2ULL, 0x03c203c203c203c2ULL, 0x29c229c229c229c2ULL, 0x29c229c229c229c2ULL,
    0xfb4efb4efb4efb4eULL, 0xfb4efb4efb4efb4eULL, 0x054e054e054e054eULL, 0x054e054e054e054eULL,
    0xfa3efa3efa3efa3eULL, 0xfa3efa3efa3efa3eULL, 0xd43ed43ed43ed43eULL, 0xd43ed43ed43ed43eULL,
    0x05bc05bc05bc05bcULL, 0x05bc05bc05bc05bcULL, 0x79bc79bc79bc79bcULL, 0x79bc79bc79bc79bcULL,
    0x023d023d023d023dULL, 0x023d023d023d023dULL, 0xe93de93de93de93dULL, 0xe93de93de93de93dULL,
    0xfad3fad3fad3fad3ULL, 0xfad3fad3fad3fad3ULL, 0x43d343d343d343d3ULL, 0x43d343d343d343d3ULL,
    0x0108010801080108ULL, 0x0108010801080108ULL, 0x9908990899089908ULL, 0x9908990899089908ULL,
    0x017f017f017f017fULL, 0x017f017f017f017fULL, 0x8e7f8e7f8e7f8e7fULL, 0x8e7f8e7f8e7f8e7fULL,
    0xfcc3fcc3fcc3fcc3ULL, 0xfcc3fcc3fcc3fcc3ULL, 0x15c315c315c315c3ULL, 0x15c315c315c315c3ULL,
    0x05b205b205b205b2ULL, 0x05b205b205b205b2ULL, 0xfbb2fbb2fbb2fbb2ULL, 0xfbb2fbb2fbb2fbb2ULL,
    0xf9bef9bef9bef9beULL, 0xf9bef9bef9bef9beULL, 0x53be53be53be53beULL, 0x53be53be53be53beULL,
    0xff7eff7eff7eff7eULL, 0xff7eff7eff7eff7eULL, 0x997e997e997e997eULL, 0x997e997e997e997eULL,
    0xfd57fd57fd57fd57ULL, 0xfd57fd57fd57fd57ULL, 0x9257925792579257ULL, 0x9257925792579257ULL,
    0x03f903f903f903f9ULL, 0x03f903f903f903f9ULL, 0x5ef95ef95ef95ef9ULL, 0x5ef95ef95ef95ef9ULL,
    0x02dc02dc02dc02dcULL, 0x02dc02dc02dc02dcULL, 0xd6dcd6dcd6dcd6dcULL, 0xd6dcd6dcd6dcd6dcULL,
    0x0260026002600260ULL, 0x0260026002600260ULL, 0x2260226022602260ULL, 0x2260226022602260ULL,
    0xf9faf9faf9faf9faULL, 0xf9faf9faf9faf9faULL, 0x47fa47fa47fa47faULL, 0x47fa47fa47fa47faULL,
    0x019b019b019b019bULL, 0x019b019b019b019bULL, 0x229b229b229b229bULL, 0x229b229b229b229bULL,
    0xff33ff33ff33ff33ULL, 0xff33ff33ff33ff33ULL, 0x6833683368336833ULL, 0x6833683368336833ULL,
    0xf9ddf9ddf9ddf9ddULL, 0xf9ddf9ddf9ddf9ddULL, 0xc0ddc0ddc0ddc0ddULL, 0xc0ddc0ddc0ddc0ddULL,
    0x04c704c704c704c7ULL, 0x028c028c028c028cULL, 0xe9c7e9c7e9c7e9c7ULL, 0xe68ce68ce68ce68cULL,
    0xfdd8fdd8fdd8fdd8ULL, 0x03f703f703f703f7ULL, 0x05d805d805d805d8ULL, 0x78f778f778f778f7ULL,
    0xfaf3faf3faf3faf3ULL, 0x05d305d305d305d3ULL, 0xa3f3a3f3a3f3a3f3ULL, 0x4ed34ed34ed34ed3ULL,
    0xfee6fee6fee6fee6ULL, 0xf9f8f9f8f9f8f9f8ULL, 0x50e650e650e650e6ULL, 0x61f861f861f861f8ULL,
    0x0204020402040204ULL, 0xfff8fff8fff8fff8ULL, 0xce04ce04ce04ce04ULL, 0x67f867f867f867f8ULL,
    0xfec0fec0fec0fec0ULL, 0xfd66fd66fd66fd66ULL, 0x3ec03ec03ec03ec0ULL, 0xcf66cf66cf66cf66ULL,
    0xf9aef9aef9aef9aeULL, 0xfb76fb76fb76fb76ULL, 0x23ae23ae23ae23aeULL, 0xfd76fd76fd76fd76ULL,
    0x007e007e007e007eULL, 0x05bd05bd05bd05bdULL, 0x9a7e9a7e9a7e9a7eULL, 0x6cbd6cbd6cbd6cbdULL,
    0xfcabfcabfcabfcabULL, 0xffa6ffa6ffa6ffa6ULL, 0x4dab4dab4dab4dabULL, 0x91a691a691a691a6ULL,
    0xfef1fef1fef1fef1ULL, 0x033e033e033e033eULL, 0xc1f1c1f1c1f1c1f1ULL, 0xdd3edd3edd3edd3eULL,
    0x006b006b006b006bULL, 0xfa73fa73fa73fa73ULL, 0x916b916b916b916bULL, 0x2373237323732373ULL,
    0xff09ff09ff09ff09ULL, 0xfc49fc49fc49fc49ULL, 0x8a098a098a098a09ULL, 0x4749474947494749ULL,
    0xfe72fe72fe72fe72ULL, 0x03c103c103c103c1ULL, 0x3472347234723472ULL, 0x36c136c136c136c1ULL,
    0xfa1cfa1cfa1cfa1cULL, 0xfd2bfd2bfd2bfd2bULL, 0x8e1c8e1c8e1c8e1cULL, 0xce2bce2bce2bce2bULL,
    0x01c001c001c001c0ULL, 0xfbd7fbd7fbd7fbd7ULL, 0x41c041c041c041c0ULL, 0x10d710d710d710d7ULL,
    0x02a502a502a502a5ULL, 0xfb05fb05fb05fb05ULL, 0xa1a5a1a5a1a5a1a5ULL, 0xba05ba05ba05ba05ULL,
    0x022b022bfbb1fbb1ULL, 0x034b034b01ae01aeULL, 0xd32bd32bfeb1feb1ULL, 0x344b344b2bae2baeULL,
    0x060e060efb1dfb1dULL, 0x0069006903670367ULL, 0x500e500e821d821dULL, 0xab69ab69c867c867ULL,
    0x00b100b101a601a6ULL, 0xff15ff15024b024bULL, 0x03b103b193a693a6ULL, 0xee15ee15334b334bULL,
    0x06260626feddfeddULL, 0x06750675fe34fe34ULL, 0x18261826c5ddc5ddULL, 0x157515755a345a34ULL,
    0x04870487ff0aff0aULL, 0xff6dff6d030a030aULL, 0x298729877d0a7d0aULL, 0x766d766d810a810aULL,
    0xfda6fda6fcf7fcf7ULL, 0x045f045f05cb05cbULL, 0x8fa68fa671f771f7ULL, 0x315f315fb6cbb6cbULL,
    0xfc98fc98f9caf9caULL, 0x015d015d02840284ULL, 0x44984498b7cab7caULL, 0x485d485d4e844e84ULL,
    0xff64ff6401a201a2ULL, 0xffb5ffb501490149ULL, 0xeb64eb64c7a2c7a2ULL, 0xceb5ceb54c494c49ULL,
    0x025b025b03310331ULL, 0x0262026204490449ULL, 0x635b635b86318631ULL, 0x086208624f494f49ULL,
    0xfa47fa47052a052aULL, 0x01800180fafbfafbULL, 0x5f475f47e32ae32aULL, 0x818081803bfb3bfbULL,
    0x04c204c2fb41fb41ULL, 0xfac9fac9ff78ff78ULL, 0x2ac22ac2ae41ae41ULL, 0xc5c9c5c9e778e778ULL,
    0xfb5dfb5dfc96fc96ULL, 0xf985f98500dc00dcULL, 0x425d425d5e965e96ULL, 0x38853885d4dcd4dcULL,
    0xfb02fb02fb5ffb5fULL, 0x031a031afa06fa06ULL, 0xe102e102285f285fULL, 0xb11ab11aac06ac06ULL,
    0xfc9afc9afa1afa1aULL, 0x01de01defcaafcaaULL, 0x2a9a2a9aa81aa81aULL, 0xbbdebbde5aaa5aaaULL,
    0x03e403e4ff94ff94ULL, 0x03df03dffeccfeccULL, 0x6fe46fe47b947b94ULL, 0xb0dfb0dfa2cca2ccULL,
    0x05f205f203be03beULL, 0x065c065cfa4cfa4cULL, 0xbbf2bbf25dbe5dbeULL, 0x5a5c5a5c1e4c1e4cULL,
    0xfa4cfa4c065c065cULL, 0x03be03be05f205f2ULL, 0x1e4c1e4c5a5c5a5cULL, 0x5dbe5dbebbf2bbf2ULL,
    0xfeccfecc03df03dfULL, 0xff94ff9403e403e4ULL, 0xa2cca2ccb0dfb0dfULL, 0x7b947b946fe46fe4ULL,
    0xfcaafcaa01de01deULL, 0xfa1afa1afc9afc9aULL, 0x5aaa5aaabbdebbdeULL, 0xa81aa81a2a9a2a9aULL,
    0xfa06fa06031a031aULL, 0xfb5ffb5ffb02fb02ULL, 0xac06ac06b11ab11aULL, 0x285f285fe102e102ULL,
    0x00dc00dcf985f985ULL, 0xfc96fc96fb5dfb5dULL, 0xd4dcd4dc38853885ULL, 0x5e965e96425d425dULL,
    0xff78ff78fac9fac9ULL, 0xfb41fb4104c204c2ULL, 0xe778e778c5c9c5c9ULL, 0xae41ae412ac22ac2ULL,
    0xfafbfafb01800180ULL, 0x052a052afa47fa47ULL, 0x3bfb3bfb81808180ULL, 0xe32ae32a5f475f47ULL,
    0x0449044902620262ULL, 0x03310331025b025bULL, 0x4f494f4908620862ULL, 0x86318631635b635bULL,
    0x01490149ffb5ffb5ULL, 0x01a201a2ff64ff64ULL, 0x4c494c49ceb5ceb5ULL, 0xc7a2c7a2eb64eb64ULL,
    0x02840284015d015dULL, 0xf9caf9cafc98fc98ULL, 0x4e844e84485d485dULL, 0xb7cab7ca44984498ULL,
    0x05cb05cb045f045fULL, 0xfcf7fcf7fda6fda6ULL, 0xb6cbb6cb315f315fULL, 0x71f771f78fa68fa6ULL,
    0x030a030aff6dff6dULL, 0xff0aff0a04870487ULL, 0x810a810a766d766dULL, 0x7d0a7d0a29872987ULL,
    0xfe34fe3406750675ULL, 0xfeddfedd06260626ULL, 0x5a345a3415751575ULL, 0xc5ddc5dd18261826ULL,
    0x024b024bff15ff15ULL, 0x01a601a600b100b1ULL, 0x334b334bee15ee15ULL, 0x93a693a603b103b1ULL,
    0x0367036700690069ULL, 0xfb1dfb1d060e060eULL, 0xc867c867ab69ab69ULL, 0x821d821d500e500eULL,
    0x01ae01ae034b034bULL, 0xfbb1fbb1022b022bULL, 0x2bae2bae344b344bULL, 0xfeb1feb1d32bd32bULL,
    0xfb05fb05fb05fb05ULL, 0x02a502a502a502a5ULL, 0xba05ba05ba05ba05ULL, 0xa1a5a1a5a1a5a1a5ULL,
    0xfbd7fbd7fbd7fbd7ULL, 0x01c001c001c001c0ULL, 0x10d710d710d710d7ULL, 0x41c041c041c041c0ULL,
    0xfd2bfd2bfd2bfd2bULL, 0xfa1cfa1cfa1cfa1cULL, 0xce2bce2bce2bce2bULL, 0x8e1c8e1c8e1c8e1cULL,
    0x03c103c103c103c1ULL, 0xfe72fe72fe72fe72ULL, 0x36c136c136c136c1ULL, 0x3472347234723472ULL,
    0xfc49fc49fc49fc49ULL, 0xff09ff09ff09ff09ULL, 0x4749474947494749ULL, 0x8a098a098a098a09ULL,
    0xfa73fa73fa73fa73ULL, 0x006b006b006b006bULL, 0x2373237323732373ULL, 0x916b916b916b916bULL,
    0x033e033e033e033eULL, 0xfef1fef1fef1fef1ULL, 0xdd3edd3edd3edd3eULL, 0xc1f1c1f1c1f1c1f1ULL,
    0xffa6ffa6ffa6ffa6ULL, 0xfcabfcabfcabfcabULL, 0x91a691a691a691a6ULL, 0x4dab4dab4dab4dabULL,
    0x05bd05bd05bd05bdULL, 0x007e007e007e007eULL, 0x6cbd6cbd6cbd6cbdULL, 0x9a7e9a7e9a7e9a7eULL,
    0xfb76fb76fb76fb76ULL, 0xf9aef9aef9aef9aeULL, 0xfd76fd76fd76fd76ULL, 0x23ae23ae23ae23aeULL,
    0xfd66fd66fd66fd66ULL, 0xfec0fec0fec0fec0ULL, 0xcf66cf66cf66cf66ULL, 0x3ec03ec03ec03ec0ULL,
    0xfff8fff8fff8fff8ULL, 0x0204020402040204ULL, 0x67f867f867f867f8ULL, 0xce04ce04ce04ce04ULL,
    0xf9f8f9f8f9f8f9f8ULL, 0xfee6fee6fee6fee6ULL, 0x61f861f861f861f8ULL, 0x50e650e650e650e6ULL,
    0x05d305d305d305d3ULL, 0xfaf3faf3faf3faf3ULL, 0x4ed34ed34ed34ed3ULL, 0xa3f3a3f3a3f3a3f3ULL,
    0x03f703f703f703f7ULL, 0xfdd8fdd8fdd8fdd8ULL, 0x78f778f778f778f7ULL, 0x05d805d805d805d8ULL,
    0x028c028c028c028cULL, 0x04c704c704c704c7ULL, 0xe68ce68ce68ce68cULL, 0xe9c7e9c7e9c7e9c7ULL,
    0xfe5201ae044ffbb1ULL, 0xfcb5034bfdd5022bULL, 0xd4522bae014ffeb1ULL, 0xcbb5344b2cd5d32bULL,
    0xfc99036704e3fb1dULL, 0xff970069f9f2060eULL, 0x3799c8677de3821dULL, 0x5497ab69aff2500eULL,
    0xfdb5024bfe5a01a6ULL, 0x00ebff15ff4f00b1ULL, 0xccb5334b6c5a93a6ULL, 0x11ebee15fc4f03b1ULL,
    0x01ccfe340123feddULL, 0xf98b0675f9da0626ULL, 0xa5cc5a343a23c5ddULL, 0xea8b1575e7da1826ULL,
    0xfcf6030a00f6ff0aULL, 0x0093ff6dfb790487ULL, 0x7ef6810a82f67d0aULL, 0x8993766dd6792987ULL,
    0xfa3505cb0309fcf7ULL, 0xfba1045f025afda6ULL, 0x4935b6cb8e0971f7ULL, 0xcea1315f705a8fa6ULL,
    0xfd7c02840636f9caULL, 0xfea3015d0368fc98ULL, 0xb17c4e844836b7caULL, 0xb7a3485dbb684498ULL,
    0xfeb70149fe5e01a2ULL, 0x004bffb5009cff64ULL, 0xb3b74c49385ec7a2ULL, 0x314bceb5149ceb64ULL,
    0xfbb70449fccf0331ULL, 0xfd9e0262fda5025bULL, 0xb0b74f4979cf8631ULL, 0xf79e08629ca5635bULL,
    0x0505fafbfad6052aULL, 0xfe80018005b9fa47ULL, 0xc4053bfb1cd6e32aULL, 0x7e808180a0b95f47ULL,
    0x0088ff7804bffb41ULL, 0x0537fac9fb3e04c2ULL, 0x1888e77851bfae41ULL, 0x3a37c5c9d53e2ac2ULL,
    0xff2400dc036afc96ULL, 0x067bf98504a3fb5dULL, 0x2b24d4dca16a5e96ULL, 0xc77b3885bda3425dULL,
    0x05fafa0604a1fb5fULL, 0xfce6031a04fefb02ULL, 0x53faac06d7a1285fULL, 0x4ee6b11a1efee102ULL,
    0x0356fcaa05e6fa1aULL, 0xfe2201de0366fc9aULL, 0xa5565aaa57e6a81aULL, 0x4422bbded5662a9aULL,
    0x0134fecc006cff94ULL, 0xfc2103dffc1c03e4ULL, 0x5d34a2cc846c7b94ULL, 0x4f21b0df901c6fe4ULL,
    0x05b4fa4cfc4203beULL, 0xf9a4065cfa0e05f2ULL, 0xe1b41e4ca2425dbeULL, 0xa5a45a5c440ebbf2ULL,
    0x0000000000000000ULL, 0x0000000000000000ULL, 0x0000000000000000ULL, 0x0000000000000000ULL,
};

const void *ohqc_oml_arm64_consts_ptr(void) {
    return (const void *)k_oml_arm64_consts;
}

/* =========================================================================
 * Architecture Dispatch Implementations
 * ========================================================================= */

void ohqc_oml_ntt_dispatch(int16_t p[256]) {
    if (ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        ohqc_oml_ntt_arm64(p, k_oml_arm64_consts);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    ohqc_oml_ntt_purec(p);
}

void ohqc_oml_invntt_dispatch(int16_t p[256]) {
    if (ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        ohqc_oml_invntt_arm64(p, k_oml_arm64_consts);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    ohqc_oml_invntt_purec(p);
}

void ohqc_oml_polyvec_basemul_acc_dispatch(
    int16_t r[256], const int16_t a[][256], const int16_t b[][256], size_t k) {
    if (k <= 8U && ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        ohqc_oml_polyvec_basemul_acc_arm64(r, &a[0][0], &b[0][0], k, k_oml_arm64_consts);
        OHQC_OML_MSAN_UNPOISON(r, 512U);
        return;
    }
    ohqc_oml_polyvec_basemul_acc_purec(r, a, b, k);
}

void ohqc_oml_poly_normalize_dispatch(int16_t p[256]) {
    if (ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        ohqc_oml_poly_normalize_arm64(p, k_oml_arm64_consts);
        OHQC_OML_MSAN_UNPOISON(p, 512U);
        return;
    }
    ohqc_oml_poly_normalize_purec(p);
}

void ohqc_oml_cbd2_dispatch(int16_t r[256], const uint8_t buf[128]) {
    if (ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        ohqc_oml_cbd2_arm64(r, buf, k_oml_arm64_consts);
        OHQC_OML_MSAN_UNPOISON(r, 512U);
        return;
    }
    ohqc_oml_cbd2_purec(r, buf);
}

void ohqc_oml_encode12_dispatch(uint8_t out[384], const int16_t p[256]) {
    if (ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        ohqc_oml_encode12_arm64(out, p, k_oml_arm64_consts);
        OHQC_OML_MSAN_UNPOISON(out, 384U);
        return;
    }
    ohqc_oml_encode12_purec(out, p);
}

uint32_t ohqc_oml_decode12_check_dispatch(int16_t out[256], const uint8_t in[384]) {
    if (ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        uint32_t ok = ohqc_oml_decode12_check_arm64(out, in, k_oml_arm64_consts);
        OHQC_OML_MSAN_UNPOISON(out, 512U);
        return ok;
    }
    return ohqc_oml_decode12_check_purec(out, in);
}

static size_t parse_shake128_block_arm(
    int16_t dst[256], size_t count, const uint8_t blk[168]) {
    size_t pos = 0U;
    while (pos + 3U <= 168U && count < 256U) {
        uint32_t b0 = (uint32_t)blk[pos];
        uint32_t b1 = (uint32_t)blk[pos + 1U];
        uint32_t b2 = (uint32_t)blk[pos + 2U];
        uint16_t d1 = (uint16_t)(b0 | ((b1 & 0x0FU) << 8U));
        uint16_t d2 = (uint16_t)((b1 >> 4U) | (b2 << 4U));
        pos += 3U;
        if (d1 < 3329U) {
            dst[count++] = (int16_t)d1;
        }
        if (count < 256U && d2 < 3329U) {
            dst[count++] = (int16_t)d2;
        }
    }
    return count;
}

void ohqc_oml_sample_ntt_x4_dispatch(
    int16_t out[4][256], const uint8_t rho[32], const uint8_t coords[4][2]) {
    if (ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        if (coords[1][0] == coords[0][0] && coords[1][1] == coords[0][1] &&
            coords[2][0] == coords[0][0] && coords[2][1] == coords[0][1] &&
            coords[3][0] == coords[0][0] && coords[3][1] == coords[0][1]) {
            OHQC_OML_ALIGN64 uint64_t state[25];
            uint8_t blk[168];
            size_t c0 = 0U, w;

            memset(state, 0, sizeof(state));
            state[0] = ohqc_oml_load_le64(&rho[0]);
            state[1] = ohqc_oml_load_le64(&rho[8]);
            state[2] = ohqc_oml_load_le64(&rho[16]);
            state[3] = ohqc_oml_load_le64(&rho[24]);
            state[4] = (uint64_t)coords[0][0] | ((uint64_t)coords[0][1] << 8U) | (0x1FULL << 16U);
            state[20] = 0x8000000000000000ULL;

            while (c0 < 256U) {
                ohqc_oml_keccak_f1600_arm64(state, ohqc_oml_keccak_rc);
                OHQC_OML_MSAN_UNPOISON(state, sizeof(state));
                for (w = 0U; w < 21U; w++) {
                    ohqc_oml_store_le64(&blk[8U * w], state[w]);
                }
                c0 = parse_shake128_block_arm(out[0], c0, blk);
            }
            memcpy(out[1], out[0], 512U);
            memcpy(out[2], out[0], 512U);
            memcpy(out[3], out[0], 512U);
            ohqc_oml_secure_wipe(blk, sizeof(blk));
            ohqc_oml_secure_wipe(state, sizeof(state));
            return;
        }

        {
            OHQC_OML_ALIGN64 uint64_t state2[50];
            uint8_t blk[168];
            uint64_t r0 = ohqc_oml_load_le64(&rho[0]);
            uint64_t r1 = ohqc_oml_load_le64(&rho[8]);
            uint64_t r2 = ohqc_oml_load_le64(&rho[16]);
            uint64_t r3 = ohqc_oml_load_le64(&rho[24]);
            size_t pair, lane, w;

            for (pair = 0U; pair < 2U; pair++) {
                size_t c0 = 0U, c1 = 0U;
                size_t base = 2U * pair;
                if (pair == 1U &&
                    coords[2][0] == coords[0][0] && coords[2][1] == coords[0][1] &&
                    coords[3][0] == coords[1][0] && coords[3][1] == coords[1][1]) {
                    memcpy(out[2], out[0], 512U);
                    memcpy(out[3], out[1], 512U);
                    break;
                }
                memset(&state2[10], 0, 40U * sizeof(uint64_t));
                for (lane = 0U; lane < 2U; lane++) {
                    state2[lane] = r0;
                    state2[2U + lane] = r1;
                    state2[4U + lane] = r2;
                    state2[6U + lane] = r3;
                    state2[8U + lane] =
                        (uint64_t)coords[base + lane][0] |
                        ((uint64_t)coords[base + lane][1] << 8U) |
                        (0x1FULL << 16U);
                    state2[40U + lane] = 0x8000000000000000ULL;
                }
                while (c0 < 256U || c1 < 256U) {
                    ohqc_oml_keccak_f1600_x2_arm64(state2, ohqc_oml_keccak_rc);
                    OHQC_OML_MSAN_UNPOISON(state2, sizeof(state2));
                    if (c0 < 256U) {
                        for (w = 0U; w < 21U; w++) {
                            ohqc_oml_store_le64(&blk[8U * w], state2[w * 2U + 0U]);
                        }
                        c0 = parse_shake128_block_arm(out[base + 0U], c0, blk);
                    }
                    if (c1 < 256U) {
                        for (w = 0U; w < 21U; w++) {
                            ohqc_oml_store_le64(&blk[8U * w], state2[w * 2U + 1U]);
                        }
                        c1 = parse_shake128_block_arm(out[base + 1U], c1, blk);
                    }
                }
            }
            ohqc_oml_secure_wipe(blk, sizeof(blk));
            ohqc_oml_secure_wipe(state2, sizeof(state2));
            return;
        }
    }
    ohqc_oml_sample_ntt_x4_purec(out, rho, coords);
}

void ohqc_oml_prf_cbd2_x4_dispatch(
    int16_t out[4][256], const uint8_t sigma[32], const uint8_t nonces[4]) {
    if (ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        ohqc_oml_prf_cbd2_x2_arm64(&out[0][0], sigma, &nonces[0], k_oml_arm64_consts);
        ohqc_oml_prf_cbd2_x2_arm64(&out[2][0], sigma, &nonces[2], k_oml_arm64_consts);
        OHQC_OML_MSAN_UNPOISON(out, 2048U);
        return;
    }
    ohqc_oml_prf_cbd2_x4_purec(out, sigma, nonces);
}

void ohqc_oml_keccak_f1600_dispatch(uint64_t state[25]) {
    if (ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        ohqc_oml_keccak_f1600_arm64(state, ohqc_oml_keccak_rc);
        OHQC_OML_MSAN_UNPOISON(state, 200U);
        return;
    }
    ohqc_oml_keccak_f1600_purec(state);
}

void ohqc_oml_xor_bytes_dispatch(
    uint8_t *dst, const uint8_t *a, const uint8_t *b, size_t len) {
    if (len == 0U) {
        return;
    }
    if (ohqc_oml_active_tier() == OHQC_OML_TIER_ARM64) {
        ohqc_oml_xor_bytes_arm64(dst, a, b, len);
        OHQC_OML_MSAN_UNPOISON(dst, len);
        return;
    }
    ohqc_oml_xor_bytes_purec(dst, a, b, len);
}

#else
typedef int ohqc_oml_arm64_unused_t;
#endif
