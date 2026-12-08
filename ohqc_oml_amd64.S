/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#if !defined(OHQC_OML_PUREC_ONLY) && !defined(OHQC_OML_FORCE_PORTABLE) && \
    (defined(__x86_64__) || defined(_M_X64))
#include "asm_abi.h"

#if defined(__ELF__)
.section .rodata,"a",%progbits
#elif defined(__APPLE__)
.const_data
#else
.section .rdata,"dr"
#endif
.p2align 6
.Loml_x86_consts:
    .quad 0x0d010d010d010d01, 0x0d010d010d010d01
    .quad 0x0d010d010d010d01, 0x0d010d010d010d01
    .quad 0x0d010d010d010d01, 0x0d010d010d010d01
    .quad 0x0d010d010d010d01, 0x0d010d010d010d01
    .quad 0xf301f301f301f301, 0xf301f301f301f301
    .quad 0xf301f301f301f301, 0xf301f301f301f301
    .quad 0xf301f301f301f301, 0xf301f301f301f301
    .quad 0xf301f301f301f301, 0xf301f301f301f301
    .quad 0x4ebf4ebf4ebf4ebf, 0x4ebf4ebf4ebf4ebf
    .quad 0x4ebf4ebf4ebf4ebf, 0x4ebf4ebf4ebf4ebf
    .quad 0x4ebf4ebf4ebf4ebf, 0x4ebf4ebf4ebf4ebf
    .quad 0x4ebf4ebf4ebf4ebf, 0x4ebf4ebf4ebf4ebf
    .quad 0x0200020002000200, 0x0200020002000200
    .quad 0x0200020002000200, 0x0200020002000200
    .quad 0x0200020002000200, 0x0200020002000200
    .quad 0x0200020002000200, 0x0200020002000200
    .quad 0x0549054905490549, 0x0549054905490549
    .quad 0x0549054905490549, 0x0549054905490549
    .quad 0x0549054905490549, 0x0549054905490549
    .quad 0x0549054905490549, 0x0549054905490549
    .quad 0x5049504950495049, 0x5049504950495049
    .quad 0x5049504950495049, 0x5049504950495049
    .quad 0x5049504950495049, 0x5049504950495049
    .quad 0x5049504950495049, 0x5049504950495049
    .quad 0x0d000d000d000d00, 0x0d000d000d000d00
    .quad 0x0d000d000d000d00, 0x0d000d000d000d00
    .quad 0x0d000d000d000d00, 0x0d000d000d000d00
    .quad 0x0d000d000d000d00, 0x0d000d000d000d00
    .quad 0x5555555555555555, 0x5555555555555555
    .quad 0x5555555555555555, 0x5555555555555555
    .quad 0x5555555555555555, 0x5555555555555555
    .quad 0x5555555555555555, 0x5555555555555555
    .quad 0x0303030303030303, 0x0303030303030303
    .quad 0x0303030303030303, 0x0303030303030303
    .quad 0x0303030303030303, 0x0303030303030303
    .quad 0x0303030303030303, 0x0303030303030303
    .quad 0x0fff0fff0fff0fff, 0x0fff0fff0fff0fff
    .quad 0x0fff0fff0fff0fff, 0x0fff0fff0fff0fff
    .quad 0x0fff0fff0fff0fff, 0x0fff0fff0fff0fff
    .quad 0x0fff0fff0fff0fff, 0x0fff0fff0fff0fff
    .quad 0x00000fff00000fff, 0x00000fff00000fff
    .quad 0x00000fff00000fff, 0x00000fff00000fff
    .quad 0x00000fff00000fff, 0x00000fff00000fff
    .quad 0x00000fff00000fff, 0x00000fff00000fff
    .quad 0x00fff00000fff000, 0x00fff00000fff000
    .quad 0x00fff00000fff000, 0x00fff00000fff000
    .quad 0x00fff00000fff000, 0x00fff00000fff000
    .quad 0x00fff00000fff000, 0x00fff00000fff000
    .quad 0x0fff00000fff0000, 0x0fff00000fff0000
    .quad 0x0fff00000fff0000, 0x0fff00000fff0000
    .quad 0x0fff00000fff0000, 0x0fff00000fff0000
    .quad 0x0fff00000fff0000, 0x0fff00000fff0000
    .quad 0x0908060504020100, 0x808080800e0d0c0a
    .quad 0x0908060504020100, 0x808080800e0d0c0a
    .quad 0x0908060504020100, 0x808080800e0d0c0a
    .quad 0x0908060504020100, 0x808080800e0d0c0a
    .quad 0x0504040302010100, 0x0b0a0a0908070706
    .quad 0x0504040302010100, 0x0b0a0a0908070706
    .quad 0x0504040302010100, 0x0b0a0a0908070706
    .quad 0x0504040302010100, 0x0b0a0a0908070706
    .quad 0x0d0c090805040100, 0x0f0e0b0a07060302
    .quad 0x0d0c090805040100, 0x0f0e0b0a07060302
    .quad 0x0d0c090805040100, 0x0f0e0b0a07060302
    .quad 0x0d0c090805040100, 0x0f0e0b0a07060302
    .quad 0x0000000000000001, 0x0000000000008082
    .quad 0x800000000000808a, 0x8000000080008000
    .quad 0x000000000000808b, 0x0000000080000001
    .quad 0x8000000080008081, 0x8000000000008009
    .quad 0x000000000000008a, 0x0000000000000088
    .quad 0x0000000080008009, 0x000000008000000a
    .quad 0x000000008000808b, 0x800000000000008b
    .quad 0x8000000000008089, 0x8000000000008003
    .quad 0x8000000000008002, 0x8000000000000080
    .quad 0x000000000000800a, 0x800000008000000a
    .quad 0x8000000080008081, 0x8000000000008080
    .quad 0x0000000080000001, 0x8000000080008008
    .quad 0xfd0afd0afd0afd0a, 0xfd0afd0afd0afd0a
    .quad 0x7b0a7b0a7b0a7b0a, 0x7b0a7b0a7b0a7b0a
    .quad 0xfe99fe99fe99fe99, 0xfe99fe99fe99fe99
    .quad 0x3999399939993999, 0x3999399939993999
    .quad 0xfa13fa13fa13fa13, 0xfa13fa13fa13fa13
    .quad 0x0313031303130313, 0x0313031303130313
    .quad 0x05d505d505d505d5, 0x05d505d505d505d5
    .quad 0x34d534d534d534d5, 0x34d534d534d534d5
    .quad 0x058e058e058e058e, 0x058e058e058e058e
    .quad 0xcf8ecf8ecf8ecf8e, 0xcf8ecf8ecf8ecf8e
    .quad 0x011f011f011f011f, 0x011f011f011f011f
    .quad 0x6e1f6e1f6e1f6e1f, 0x6e1f6e1f6e1f6e1f
    .quad 0x00ca00ca00ca00ca, 0x00ca00ca00ca00ca
    .quad 0xbecabecabecabeca, 0xbecabecabecabeca
    .quad 0xff55ff55ff55ff55, 0xff55ff55ff55ff55
    .quad 0xae55ae55ae55ae55, 0xae55ae55ae55ae55
    .quad 0x026e026e026e026e, 0x026e026e026e026e
    .quad 0x6c6e6c6e6c6e6c6e, 0x6c6e6c6e6c6e6c6e
    .quad 0x0629062906290629, 0x0629062906290629
    .quad 0xf129f129f129f129, 0xf129f129f129f129
    .quad 0x00b600b600b600b6, 0x00b600b600b600b6
    .quad 0xc2b6c2b6c2b6c2b6, 0xc2b6c2b6c2b6c2b6
    .quad 0x03c203c203c203c2, 0x03c203c203c203c2
    .quad 0x29c229c229c229c2, 0x29c229c229c229c2
    .quad 0xfb4efb4efb4efb4e, 0xfb4efb4efb4efb4e
    .quad 0x054e054e054e054e, 0x054e054e054e054e
    .quad 0xfa3efa3efa3efa3e, 0xfa3efa3efa3efa3e
    .quad 0xd43ed43ed43ed43e, 0xd43ed43ed43ed43e
    .quad 0x05bc05bc05bc05bc, 0x05bc05bc05bc05bc
    .quad 0x79bc79bc79bc79bc, 0x79bc79bc79bc79bc
    .quad 0x023d023d023d023d, 0x023d023d023d023d
    .quad 0xe93de93de93de93d, 0xe93de93de93de93d
    .quad 0xfad3fad3fad3fad3, 0xfad3fad3fad3fad3
    .quad 0x43d343d343d343d3, 0x43d343d343d343d3
    .quad 0x0108010801080108, 0x0108010801080108
    .quad 0x9908990899089908, 0x9908990899089908
    .quad 0x017f017f017f017f, 0x017f017f017f017f
    .quad 0x8e7f8e7f8e7f8e7f, 0x8e7f8e7f8e7f8e7f
    .quad 0xfcc3fcc3fcc3fcc3, 0xfcc3fcc3fcc3fcc3
    .quad 0x15c315c315c315c3, 0x15c315c315c315c3
    .quad 0x05b205b205b205b2, 0x05b205b205b205b2
    .quad 0xfbb2fbb2fbb2fbb2, 0xfbb2fbb2fbb2fbb2
    .quad 0xf9bef9bef9bef9be, 0xf9bef9bef9bef9be
    .quad 0x53be53be53be53be, 0x53be53be53be53be
    .quad 0xff7eff7eff7eff7e, 0xff7eff7eff7eff7e
    .quad 0x997e997e997e997e, 0x997e997e997e997e
    .quad 0xfd57fd57fd57fd57, 0xfd57fd57fd57fd57
    .quad 0x9257925792579257, 0x9257925792579257
    .quad 0x03f903f903f903f9, 0x03f903f903f903f9
    .quad 0x5ef95ef95ef95ef9, 0x5ef95ef95ef95ef9
    .quad 0x02dc02dc02dc02dc, 0x02dc02dc02dc02dc
    .quad 0xd6dcd6dcd6dcd6dc, 0xd6dcd6dcd6dcd6dc
    .quad 0x0260026002600260, 0x0260026002600260
    .quad 0x2260226022602260, 0x2260226022602260
    .quad 0xf9faf9faf9faf9fa, 0xf9faf9faf9faf9fa
    .quad 0x47fa47fa47fa47fa, 0x47fa47fa47fa47fa
    .quad 0x019b019b019b019b, 0x019b019b019b019b
    .quad 0x229b229b229b229b, 0x229b229b229b229b
    .quad 0xff33ff33ff33ff33, 0xff33ff33ff33ff33
    .quad 0x6833683368336833, 0x6833683368336833
    .quad 0xf9ddf9ddf9ddf9dd, 0xf9ddf9ddf9ddf9dd
    .quad 0xc0ddc0ddc0ddc0dd, 0xc0ddc0ddc0ddc0dd
    .quad 0x04c704c704c704c7, 0x028c028c028c028c
    .quad 0xe9c7e9c7e9c7e9c7, 0xe68ce68ce68ce68c
    .quad 0xfdd8fdd8fdd8fdd8, 0x03f703f703f703f7
    .quad 0x05d805d805d805d8, 0x78f778f778f778f7
    .quad 0xfaf3faf3faf3faf3, 0x05d305d305d305d3
    .quad 0xa3f3a3f3a3f3a3f3, 0x4ed34ed34ed34ed3
    .quad 0xfee6fee6fee6fee6, 0xf9f8f9f8f9f8f9f8
    .quad 0x50e650e650e650e6, 0x61f861f861f861f8
    .quad 0x0204020402040204, 0xfff8fff8fff8fff8
    .quad 0xce04ce04ce04ce04, 0x67f867f867f867f8
    .quad 0xfec0fec0fec0fec0, 0xfd66fd66fd66fd66
    .quad 0x3ec03ec03ec03ec0, 0xcf66cf66cf66cf66
    .quad 0xf9aef9aef9aef9ae, 0xfb76fb76fb76fb76
    .quad 0x23ae23ae23ae23ae, 0xfd76fd76fd76fd76
    .quad 0x007e007e007e007e, 0x05bd05bd05bd05bd
    .quad 0x9a7e9a7e9a7e9a7e, 0x6cbd6cbd6cbd6cbd
    .quad 0xfcabfcabfcabfcab, 0xffa6ffa6ffa6ffa6
    .quad 0x4dab4dab4dab4dab, 0x91a691a691a691a6
    .quad 0xfef1fef1fef1fef1, 0x033e033e033e033e
    .quad 0xc1f1c1f1c1f1c1f1, 0xdd3edd3edd3edd3e
    .quad 0x006b006b006b006b, 0xfa73fa73fa73fa73
    .quad 0x916b916b916b916b, 0x2373237323732373
    .quad 0xff09ff09ff09ff09, 0xfc49fc49fc49fc49
    .quad 0x8a098a098a098a09, 0x4749474947494749
    .quad 0xfe72fe72fe72fe72, 0x03c103c103c103c1
    .quad 0x3472347234723472, 0x36c136c136c136c1
    .quad 0xfa1cfa1cfa1cfa1c, 0xfd2bfd2bfd2bfd2b
    .quad 0x8e1c8e1c8e1c8e1c, 0xce2bce2bce2bce2b
    .quad 0x01c001c001c001c0, 0xfbd7fbd7fbd7fbd7
    .quad 0x41c041c041c041c0, 0x10d710d710d710d7
    .quad 0x02a502a502a502a5, 0xfb05fb05fb05fb05
    .quad 0xa1a5a1a5a1a5a1a5, 0xba05ba05ba05ba05
    .quad 0x022b022bfbb1fbb1, 0x034b034b01ae01ae
    .quad 0xd32bd32bfeb1feb1, 0x344b344b2bae2bae
    .quad 0x060e060efb1dfb1d, 0x0069006903670367
    .quad 0x500e500e821d821d, 0xab69ab69c867c867
    .quad 0x00b100b101a601a6, 0xff15ff15024b024b
    .quad 0x03b103b193a693a6, 0xee15ee15334b334b
    .quad 0x06260626feddfedd, 0x06750675fe34fe34
    .quad 0x18261826c5ddc5dd, 0x157515755a345a34
    .quad 0x04870487ff0aff0a, 0xff6dff6d030a030a
    .quad 0x298729877d0a7d0a, 0x766d766d810a810a
    .quad 0xfda6fda6fcf7fcf7, 0x045f045f05cb05cb
    .quad 0x8fa68fa671f771f7, 0x315f315fb6cbb6cb
    .quad 0xfc98fc98f9caf9ca, 0x015d015d02840284
    .quad 0x44984498b7cab7ca, 0x485d485d4e844e84
    .quad 0xff64ff6401a201a2, 0xffb5ffb501490149
    .quad 0xeb64eb64c7a2c7a2, 0xceb5ceb54c494c49
    .quad 0x025b025b03310331, 0x0262026204490449
    .quad 0x635b635b86318631, 0x086208624f494f49
    .quad 0xfa47fa47052a052a, 0x01800180fafbfafb
    .quad 0x5f475f47e32ae32a, 0x818081803bfb3bfb
    .quad 0x04c204c2fb41fb41, 0xfac9fac9ff78ff78
    .quad 0x2ac22ac2ae41ae41, 0xc5c9c5c9e778e778
    .quad 0xfb5dfb5dfc96fc96, 0xf985f98500dc00dc
    .quad 0x425d425d5e965e96, 0x38853885d4dcd4dc
    .quad 0xfb02fb02fb5ffb5f, 0x031a031afa06fa06
    .quad 0xe102e102285f285f, 0xb11ab11aac06ac06
    .quad 0xfc9afc9afa1afa1a, 0x01de01defcaafcaa
    .quad 0x2a9a2a9aa81aa81a, 0xbbdebbde5aaa5aaa
    .quad 0x03e403e4ff94ff94, 0x03df03dffeccfecc
    .quad 0x6fe46fe47b947b94, 0xb0dfb0dfa2cca2cc
    .quad 0x05f205f203be03be, 0x065c065cfa4cfa4c
    .quad 0xbbf2bbf25dbe5dbe, 0x5a5c5a5c1e4c1e4c
    .quad 0xfa4cfa4c065c065c, 0x03be03be05f205f2
    .quad 0x1e4c1e4c5a5c5a5c, 0x5dbe5dbebbf2bbf2
    .quad 0xfeccfecc03df03df, 0xff94ff9403e403e4
    .quad 0xa2cca2ccb0dfb0df, 0x7b947b946fe46fe4
    .quad 0xfcaafcaa01de01de, 0xfa1afa1afc9afc9a
    .quad 0x5aaa5aaabbdebbde, 0xa81aa81a2a9a2a9a
    .quad 0xfa06fa06031a031a, 0xfb5ffb5ffb02fb02
    .quad 0xac06ac06b11ab11a, 0x285f285fe102e102
    .quad 0x00dc00dcf985f985, 0xfc96fc96fb5dfb5d
    .quad 0xd4dcd4dc38853885, 0x5e965e96425d425d
    .quad 0xff78ff78fac9fac9, 0xfb41fb4104c204c2
    .quad 0xe778e778c5c9c5c9, 0xae41ae412ac22ac2
    .quad 0xfafbfafb01800180, 0x052a052afa47fa47
    .quad 0x3bfb3bfb81808180, 0xe32ae32a5f475f47
    .quad 0x0449044902620262, 0x03310331025b025b
    .quad 0x4f494f4908620862, 0x86318631635b635b
    .quad 0x01490149ffb5ffb5, 0x01a201a2ff64ff64
    .quad 0x4c494c49ceb5ceb5, 0xc7a2c7a2eb64eb64
    .quad 0x02840284015d015d, 0xf9caf9cafc98fc98
    .quad 0x4e844e84485d485d, 0xb7cab7ca44984498
    .quad 0x05cb05cb045f045f, 0xfcf7fcf7fda6fda6
    .quad 0xb6cbb6cb315f315f, 0x71f771f78fa68fa6
    .quad 0x030a030aff6dff6d, 0xff0aff0a04870487
    .quad 0x810a810a766d766d, 0x7d0a7d0a29872987
    .quad 0xfe34fe3406750675, 0xfeddfedd06260626
    .quad 0x5a345a3415751575, 0xc5ddc5dd18261826
    .quad 0x024b024bff15ff15, 0x01a601a600b100b1
    .quad 0x334b334bee15ee15, 0x93a693a603b103b1
    .quad 0x0367036700690069, 0xfb1dfb1d060e060e
    .quad 0xc867c867ab69ab69, 0x821d821d500e500e
    .quad 0x01ae01ae034b034b, 0xfbb1fbb1022b022b
    .quad 0x2bae2bae344b344b, 0xfeb1feb1d32bd32b
    .quad 0xfb05fb05fb05fb05, 0x02a502a502a502a5
    .quad 0xba05ba05ba05ba05, 0xa1a5a1a5a1a5a1a5
    .quad 0xfbd7fbd7fbd7fbd7, 0x01c001c001c001c0
    .quad 0x10d710d710d710d7, 0x41c041c041c041c0
    .quad 0xfd2bfd2bfd2bfd2b, 0xfa1cfa1cfa1cfa1c
    .quad 0xce2bce2bce2bce2b, 0x8e1c8e1c8e1c8e1c
    .quad 0x03c103c103c103c1, 0xfe72fe72fe72fe72
    .quad 0x36c136c136c136c1, 0x3472347234723472
    .quad 0xfc49fc49fc49fc49, 0xff09ff09ff09ff09
    .quad 0x4749474947494749, 0x8a098a098a098a09
    .quad 0xfa73fa73fa73fa73, 0x006b006b006b006b
    .quad 0x2373237323732373, 0x916b916b916b916b
    .quad 0x033e033e033e033e, 0xfef1fef1fef1fef1
    .quad 0xdd3edd3edd3edd3e, 0xc1f1c1f1c1f1c1f1
    .quad 0xffa6ffa6ffa6ffa6, 0xfcabfcabfcabfcab
    .quad 0x91a691a691a691a6, 0x4dab4dab4dab4dab
    .quad 0x05bd05bd05bd05bd, 0x007e007e007e007e
    .quad 0x6cbd6cbd6cbd6cbd, 0x9a7e9a7e9a7e9a7e
    .quad 0xfb76fb76fb76fb76, 0xf9aef9aef9aef9ae
    .quad 0xfd76fd76fd76fd76, 0x23ae23ae23ae23ae
    .quad 0xfd66fd66fd66fd66, 0xfec0fec0fec0fec0
    .quad 0xcf66cf66cf66cf66, 0x3ec03ec03ec03ec0
    .quad 0xfff8fff8fff8fff8, 0x0204020402040204
    .quad 0x67f867f867f867f8, 0xce04ce04ce04ce04
    .quad 0xf9f8f9f8f9f8f9f8, 0xfee6fee6fee6fee6
    .quad 0x61f861f861f861f8, 0x50e650e650e650e6
    .quad 0x05d305d305d305d3, 0xfaf3faf3faf3faf3
    .quad 0x4ed34ed34ed34ed3, 0xa3f3a3f3a3f3a3f3
    .quad 0x03f703f703f703f7, 0xfdd8fdd8fdd8fdd8
    .quad 0x78f778f778f778f7, 0x05d805d805d805d8
    .quad 0x028c028c028c028c, 0x04c704c704c704c7
    .quad 0xe68ce68ce68ce68c, 0xe9c7e9c7e9c7e9c7
    .quad 0xfe5201ae044ffbb1, 0xfcb5034bfdd5022b
    .quad 0xd4522bae014ffeb1, 0xcbb5344b2cd5d32b
    .quad 0xfc99036704e3fb1d, 0xff970069f9f2060e
    .quad 0x3799c8677de3821d, 0x5497ab69aff2500e
    .quad 0xfdb5024bfe5a01a6, 0x00ebff15ff4f00b1
    .quad 0xccb5334b6c5a93a6, 0x11ebee15fc4f03b1
    .quad 0x01ccfe340123fedd, 0xf98b0675f9da0626
    .quad 0xa5cc5a343a23c5dd, 0xea8b1575e7da1826
    .quad 0xfcf6030a00f6ff0a, 0x0093ff6dfb790487
    .quad 0x7ef6810a82f67d0a, 0x8993766dd6792987
    .quad 0xfa3505cb0309fcf7, 0xfba1045f025afda6
    .quad 0x4935b6cb8e0971f7, 0xcea1315f705a8fa6
    .quad 0xfd7c02840636f9ca, 0xfea3015d0368fc98
    .quad 0xb17c4e844836b7ca, 0xb7a3485dbb684498
    .quad 0xfeb70149fe5e01a2, 0x004bffb5009cff64
    .quad 0xb3b74c49385ec7a2, 0x314bceb5149ceb64
    .quad 0xfbb70449fccf0331, 0xfd9e0262fda5025b
    .quad 0xb0b74f4979cf8631, 0xf79e08629ca5635b
    .quad 0x0505fafbfad6052a, 0xfe80018005b9fa47
    .quad 0xc4053bfb1cd6e32a, 0x7e808180a0b95f47
    .quad 0x0088ff7804bffb41, 0x0537fac9fb3e04c2
    .quad 0x1888e77851bfae41, 0x3a37c5c9d53e2ac2
    .quad 0xff2400dc036afc96, 0x067bf98504a3fb5d
    .quad 0x2b24d4dca16a5e96, 0xc77b3885bda3425d
    .quad 0x05fafa0604a1fb5f, 0xfce6031a04fefb02
    .quad 0x53faac06d7a1285f, 0x4ee6b11a1efee102
    .quad 0x0356fcaa05e6fa1a, 0xfe2201de0366fc9a
    .quad 0xa5565aaa57e6a81a, 0x4422bbded5662a9a
    .quad 0x0134fecc006cff94, 0xfc2103dffc1c03e4
    .quad 0x5d34a2cc846c7b94, 0x4f21b0df901c6fe4
    .quad 0x05b4fa4cfc4203be, 0xf9a4065cfa0e05f2
    .quad 0xe1b41e4ca2425dbe, 0xa5a45a5c440ebbf2
    .quad 0xfd0afd0afd0afd0a, 0xfd0afd0afd0afd0a
    .quad 0xfd0afd0afd0afd0a, 0xfd0afd0afd0afd0a
    .quad 0x7b0a7b0a7b0a7b0a, 0x7b0a7b0a7b0a7b0a
    .quad 0x7b0a7b0a7b0a7b0a, 0x7b0a7b0a7b0a7b0a
    .quad 0xfe99fe99fe99fe99, 0xfe99fe99fe99fe99
    .quad 0xfe99fe99fe99fe99, 0xfe99fe99fe99fe99
    .quad 0x3999399939993999, 0x3999399939993999
    .quad 0x3999399939993999, 0x3999399939993999
    .quad 0xfa13fa13fa13fa13, 0xfa13fa13fa13fa13
    .quad 0xfa13fa13fa13fa13, 0xfa13fa13fa13fa13
    .quad 0x0313031303130313, 0x0313031303130313
    .quad 0x0313031303130313, 0x0313031303130313
    .quad 0x05d505d505d505d5, 0x05d505d505d505d5
    .quad 0x05d505d505d505d5, 0x05d505d505d505d5
    .quad 0x34d534d534d534d5, 0x34d534d534d534d5
    .quad 0x34d534d534d534d5, 0x34d534d534d534d5
    .quad 0x058e058e058e058e, 0x058e058e058e058e
    .quad 0x058e058e058e058e, 0x058e058e058e058e
    .quad 0xcf8ecf8ecf8ecf8e, 0xcf8ecf8ecf8ecf8e
    .quad 0xcf8ecf8ecf8ecf8e, 0xcf8ecf8ecf8ecf8e
    .quad 0x011f011f011f011f, 0x011f011f011f011f
    .quad 0x011f011f011f011f, 0x011f011f011f011f
    .quad 0x6e1f6e1f6e1f6e1f, 0x6e1f6e1f6e1f6e1f
    .quad 0x6e1f6e1f6e1f6e1f, 0x6e1f6e1f6e1f6e1f
    .quad 0x00ca00ca00ca00ca, 0x00ca00ca00ca00ca
    .quad 0x00ca00ca00ca00ca, 0x00ca00ca00ca00ca
    .quad 0xbecabecabecabeca, 0xbecabecabecabeca
    .quad 0xbecabecabecabeca, 0xbecabecabecabeca
    .quad 0xff55ff55ff55ff55, 0xff55ff55ff55ff55
    .quad 0xff55ff55ff55ff55, 0xff55ff55ff55ff55
    .quad 0xae55ae55ae55ae55, 0xae55ae55ae55ae55
    .quad 0xae55ae55ae55ae55, 0xae55ae55ae55ae55
    .quad 0x026e026e026e026e, 0x026e026e026e026e
    .quad 0x026e026e026e026e, 0x026e026e026e026e
    .quad 0x6c6e6c6e6c6e6c6e, 0x6c6e6c6e6c6e6c6e
    .quad 0x6c6e6c6e6c6e6c6e, 0x6c6e6c6e6c6e6c6e
    .quad 0x0629062906290629, 0x0629062906290629
    .quad 0x0629062906290629, 0x0629062906290629
    .quad 0xf129f129f129f129, 0xf129f129f129f129
    .quad 0xf129f129f129f129, 0xf129f129f129f129
    .quad 0x00b600b600b600b6, 0x00b600b600b600b6
    .quad 0x00b600b600b600b6, 0x00b600b600b600b6
    .quad 0xc2b6c2b6c2b6c2b6, 0xc2b6c2b6c2b6c2b6
    .quad 0xc2b6c2b6c2b6c2b6, 0xc2b6c2b6c2b6c2b6
    .quad 0x03c203c203c203c2, 0x03c203c203c203c2
    .quad 0x03c203c203c203c2, 0x03c203c203c203c2
    .quad 0x29c229c229c229c2, 0x29c229c229c229c2
    .quad 0x29c229c229c229c2, 0x29c229c229c229c2
    .quad 0xfb4efb4efb4efb4e, 0xfb4efb4efb4efb4e
    .quad 0xfb4efb4efb4efb4e, 0xfb4efb4efb4efb4e
    .quad 0x054e054e054e054e, 0x054e054e054e054e
    .quad 0x054e054e054e054e, 0x054e054e054e054e
    .quad 0xfa3efa3efa3efa3e, 0xfa3efa3efa3efa3e
    .quad 0xfa3efa3efa3efa3e, 0xfa3efa3efa3efa3e
    .quad 0xd43ed43ed43ed43e, 0xd43ed43ed43ed43e
    .quad 0xd43ed43ed43ed43e, 0xd43ed43ed43ed43e
    .quad 0x05bc05bc05bc05bc, 0x05bc05bc05bc05bc
    .quad 0x05bc05bc05bc05bc, 0x05bc05bc05bc05bc
    .quad 0x79bc79bc79bc79bc, 0x79bc79bc79bc79bc
    .quad 0x79bc79bc79bc79bc, 0x79bc79bc79bc79bc
    .quad 0x023d023d023d023d, 0x023d023d023d023d
    .quad 0xfad3fad3fad3fad3, 0xfad3fad3fad3fad3
    .quad 0xe93de93de93de93d, 0xe93de93de93de93d
    .quad 0x43d343d343d343d3, 0x43d343d343d343d3
    .quad 0x0108010801080108, 0x0108010801080108
    .quad 0x017f017f017f017f, 0x017f017f017f017f
    .quad 0x9908990899089908, 0x9908990899089908
    .quad 0x8e7f8e7f8e7f8e7f, 0x8e7f8e7f8e7f8e7f
    .quad 0xfcc3fcc3fcc3fcc3, 0xfcc3fcc3fcc3fcc3
    .quad 0x05b205b205b205b2, 0x05b205b205b205b2
    .quad 0x15c315c315c315c3, 0x15c315c315c315c3
    .quad 0xfbb2fbb2fbb2fbb2, 0xfbb2fbb2fbb2fbb2
    .quad 0xf9bef9bef9bef9be, 0xf9bef9bef9bef9be
    .quad 0xff7eff7eff7eff7e, 0xff7eff7eff7eff7e
    .quad 0x53be53be53be53be, 0x53be53be53be53be
    .quad 0x997e997e997e997e, 0x997e997e997e997e
    .quad 0xfd57fd57fd57fd57, 0xfd57fd57fd57fd57
    .quad 0x03f903f903f903f9, 0x03f903f903f903f9
    .quad 0x9257925792579257, 0x9257925792579257
    .quad 0x5ef95ef95ef95ef9, 0x5ef95ef95ef95ef9
    .quad 0x02dc02dc02dc02dc, 0x02dc02dc02dc02dc
    .quad 0x0260026002600260, 0x0260026002600260
    .quad 0xd6dcd6dcd6dcd6dc, 0xd6dcd6dcd6dcd6dc
    .quad 0x2260226022602260, 0x2260226022602260
    .quad 0xf9faf9faf9faf9fa, 0xf9faf9faf9faf9fa
    .quad 0x019b019b019b019b, 0x019b019b019b019b
    .quad 0x47fa47fa47fa47fa, 0x47fa47fa47fa47fa
    .quad 0x229b229b229b229b, 0x229b229b229b229b
    .quad 0xff33ff33ff33ff33, 0xff33ff33ff33ff33
    .quad 0xf9ddf9ddf9ddf9dd, 0xf9ddf9ddf9ddf9dd
    .quad 0x6833683368336833, 0x6833683368336833
    .quad 0xc0ddc0ddc0ddc0dd, 0xc0ddc0ddc0ddc0dd
    .quad 0x04c704c704c704c7, 0xfdd8fdd8fdd8fdd8
    .quad 0x028c028c028c028c, 0x03f703f703f703f7
    .quad 0xe9c7e9c7e9c7e9c7, 0x05d805d805d805d8
    .quad 0xe68ce68ce68ce68c, 0x78f778f778f778f7
    .quad 0xfaf3faf3faf3faf3, 0xfee6fee6fee6fee6
    .quad 0x05d305d305d305d3, 0xf9f8f9f8f9f8f9f8
    .quad 0xa3f3a3f3a3f3a3f3, 0x50e650e650e650e6
    .quad 0x4ed34ed34ed34ed3, 0x61f861f861f861f8
    .quad 0x0204020402040204, 0xfec0fec0fec0fec0
    .quad 0xfff8fff8fff8fff8, 0xfd66fd66fd66fd66
    .quad 0xce04ce04ce04ce04, 0x3ec03ec03ec03ec0
    .quad 0x67f867f867f867f8, 0xcf66cf66cf66cf66
    .quad 0xf9aef9aef9aef9ae, 0x007e007e007e007e
    .quad 0xfb76fb76fb76fb76, 0x05bd05bd05bd05bd
    .quad 0x23ae23ae23ae23ae, 0x9a7e9a7e9a7e9a7e
    .quad 0xfd76fd76fd76fd76, 0x6cbd6cbd6cbd6cbd
    .quad 0xfcabfcabfcabfcab, 0xfef1fef1fef1fef1
    .quad 0xffa6ffa6ffa6ffa6, 0x033e033e033e033e
    .quad 0x4dab4dab4dab4dab, 0xc1f1c1f1c1f1c1f1
    .quad 0x91a691a691a691a6, 0xdd3edd3edd3edd3e
    .quad 0x006b006b006b006b, 0xff09ff09ff09ff09
    .quad 0xfa73fa73fa73fa73, 0xfc49fc49fc49fc49
    .quad 0x916b916b916b916b, 0x8a098a098a098a09
    .quad 0x2373237323732373, 0x4749474947494749
    .quad 0xfe72fe72fe72fe72, 0xfa1cfa1cfa1cfa1c
    .quad 0x03c103c103c103c1, 0xfd2bfd2bfd2bfd2b
    .quad 0x3472347234723472, 0x8e1c8e1c8e1c8e1c
    .quad 0x36c136c136c136c1, 0xce2bce2bce2bce2b
    .quad 0x01c001c001c001c0, 0x02a502a502a502a5
    .quad 0xfbd7fbd7fbd7fbd7, 0xfb05fb05fb05fb05
    .quad 0x41c041c041c041c0, 0xa1a5a1a5a1a5a1a5
    .quad 0x10d710d710d710d7, 0xba05ba05ba05ba05
    .quad 0xfb1dfb1dfbb1fbb1, 0x0367036701ae01ae
    .quad 0x060e060e022b022b, 0x00690069034b034b
    .quad 0x821d821dfeb1feb1, 0xc867c8672bae2bae
    .quad 0x500e500ed32bd32b, 0xab69ab69344b344b
    .quad 0xfeddfedd01a601a6, 0xfe34fe34024b024b
    .quad 0x0626062600b100b1, 0x06750675ff15ff15
    .quad 0xc5ddc5dd93a693a6, 0x5a345a34334b334b
    .quad 0x1826182603b103b1, 0x15751575ee15ee15
    .quad 0xfcf7fcf7ff0aff0a, 0x05cb05cb030a030a
    .quad 0xfda6fda604870487, 0x045f045fff6dff6d
    .quad 0x71f771f77d0a7d0a, 0xb6cbb6cb810a810a
    .quad 0x8fa68fa629872987, 0x315f315f766d766d
    .quad 0x01a201a2f9caf9ca, 0x0149014902840284
    .quad 0xff64ff64fc98fc98, 0xffb5ffb5015d015d
    .quad 0xc7a2c7a2b7cab7ca, 0x4c494c494e844e84
    .quad 0xeb64eb6444984498, 0xceb5ceb5485d485d
    .quad 0x052a052a03310331, 0xfafbfafb04490449
    .quad 0xfa47fa47025b025b, 0x0180018002620262
    .quad 0xe32ae32a86318631, 0x3bfb3bfb4f494f49
    .quad 0x5f475f47635b635b, 0x8180818008620862
    .quad 0xfc96fc96fb41fb41, 0x00dc00dcff78ff78
    .quad 0xfb5dfb5d04c204c2, 0xf985f985fac9fac9
    .quad 0x5e965e96ae41ae41, 0xd4dcd4dce778e778
    .quad 0x425d425d2ac22ac2, 0x38853885c5c9c5c9
    .quad 0xfa1afa1afb5ffb5f, 0xfcaafcaafa06fa06
    .quad 0xfc9afc9afb02fb02, 0x01de01de031a031a
    .quad 0xa81aa81a285f285f, 0x5aaa5aaaac06ac06
    .quad 0x2a9a2a9ae102e102, 0xbbdebbdeb11ab11a
    .quad 0x03be03beff94ff94, 0xfa4cfa4cfeccfecc
    .quad 0x05f205f203e403e4, 0x065c065c03df03df
    .quad 0x5dbe5dbe7b947b94, 0x1e4c1e4ca2cca2cc
    .quad 0xbbf2bbf26fe46fe4, 0x5a5c5a5cb0dfb0df
    .quad 0x03df03df065c065c, 0x03e403e405f205f2
    .quad 0xfeccfeccfa4cfa4c, 0xff94ff9403be03be
    .quad 0xb0dfb0df5a5c5a5c, 0x6fe46fe4bbf2bbf2
    .quad 0xa2cca2cc1e4c1e4c, 0x7b947b945dbe5dbe
    .quad 0x031a031a01de01de, 0xfb02fb02fc9afc9a
    .quad 0xfa06fa06fcaafcaa, 0xfb5ffb5ffa1afa1a
    .quad 0xb11ab11abbdebbde, 0xe102e1022a9a2a9a
    .quad 0xac06ac065aaa5aaa, 0x285f285fa81aa81a
    .quad 0xfac9fac9f985f985, 0x04c204c2fb5dfb5d
    .quad 0xff78ff7800dc00dc, 0xfb41fb41fc96fc96
    .quad 0xc5c9c5c938853885, 0x2ac22ac2425d425d
    .quad 0xe778e778d4dcd4dc, 0xae41ae415e965e96
    .quad 0x0262026201800180, 0x025b025bfa47fa47
    .quad 0x04490449fafbfafb, 0x03310331052a052a
    .quad 0x0862086281808180, 0x635b635b5f475f47
    .quad 0x4f494f493bfb3bfb, 0x86318631e32ae32a
    .quad 0x015d015dffb5ffb5, 0xfc98fc98ff64ff64
    .quad 0x0284028401490149, 0xf9caf9ca01a201a2
    .quad 0x485d485dceb5ceb5, 0x44984498eb64eb64
    .quad 0x4e844e844c494c49, 0xb7cab7cac7a2c7a2
    .quad 0xff6dff6d045f045f, 0x04870487fda6fda6
    .quad 0x030a030a05cb05cb, 0xff0aff0afcf7fcf7
    .quad 0x766d766d315f315f, 0x298729878fa68fa6
    .quad 0x810a810ab6cbb6cb, 0x7d0a7d0a71f771f7
    .quad 0xff15ff1506750675, 0x00b100b106260626
    .quad 0x024b024bfe34fe34, 0x01a601a6feddfedd
    .quad 0xee15ee1515751575, 0x03b103b118261826
    .quad 0x334b334b5a345a34, 0x93a693a6c5ddc5dd
    .quad 0x034b034b00690069, 0x022b022b060e060e
    .quad 0x01ae01ae03670367, 0xfbb1fbb1fb1dfb1d
    .quad 0x344b344bab69ab69, 0xd32bd32b500e500e
    .quad 0x2bae2baec867c867, 0xfeb1feb1821d821d
    .quad 0xfb05fb05fb05fb05, 0xfbd7fbd7fbd7fbd7
    .quad 0x02a502a502a502a5, 0x01c001c001c001c0
    .quad 0xba05ba05ba05ba05, 0x10d710d710d710d7
    .quad 0xa1a5a1a5a1a5a1a5, 0x41c041c041c041c0
    .quad 0xfd2bfd2bfd2bfd2b, 0x03c103c103c103c1
    .quad 0xfa1cfa1cfa1cfa1c, 0xfe72fe72fe72fe72
    .quad 0xce2bce2bce2bce2b, 0x36c136c136c136c1
    .quad 0x8e1c8e1c8e1c8e1c, 0x3472347234723472
    .quad 0xfc49fc49fc49fc49, 0xfa73fa73fa73fa73
    .quad 0xff09ff09ff09ff09, 0x006b006b006b006b
    .quad 0x4749474947494749, 0x2373237323732373
    .quad 0x8a098a098a098a09, 0x916b916b916b916b
    .quad 0x033e033e033e033e, 0xffa6ffa6ffa6ffa6
    .quad 0xfef1fef1fef1fef1, 0xfcabfcabfcabfcab
    .quad 0xdd3edd3edd3edd3e, 0x91a691a691a691a6
    .quad 0xc1f1c1f1c1f1c1f1, 0x4dab4dab4dab4dab
    .quad 0x05bd05bd05bd05bd, 0xfb76fb76fb76fb76
    .quad 0x007e007e007e007e, 0xf9aef9aef9aef9ae
    .quad 0x6cbd6cbd6cbd6cbd, 0xfd76fd76fd76fd76
    .quad 0x9a7e9a7e9a7e9a7e, 0x23ae23ae23ae23ae
    .quad 0xfd66fd66fd66fd66, 0xfff8fff8fff8fff8
    .quad 0xfec0fec0fec0fec0, 0x0204020402040204
    .quad 0xcf66cf66cf66cf66, 0x67f867f867f867f8
    .quad 0x3ec03ec03ec03ec0, 0xce04ce04ce04ce04
    .quad 0xf9f8f9f8f9f8f9f8, 0x05d305d305d305d3
    .quad 0xfee6fee6fee6fee6, 0xfaf3faf3faf3faf3
    .quad 0x61f861f861f861f8, 0x4ed34ed34ed34ed3
    .quad 0x50e650e650e650e6, 0xa3f3a3f3a3f3a3f3
    .quad 0x03f703f703f703f7, 0x028c028c028c028c
    .quad 0xfdd8fdd8fdd8fdd8, 0x04c704c704c704c7
    .quad 0x78f778f778f778f7, 0xe68ce68ce68ce68c
    .quad 0x05d805d805d805d8, 0xe9c7e9c7e9c7e9c7
    .quad 0xf9ddf9ddf9ddf9dd, 0xf9ddf9ddf9ddf9dd
    .quad 0xff33ff33ff33ff33, 0xff33ff33ff33ff33
    .quad 0xc0ddc0ddc0ddc0dd, 0xc0ddc0ddc0ddc0dd
    .quad 0x6833683368336833, 0x6833683368336833
    .quad 0x019b019b019b019b, 0x019b019b019b019b
    .quad 0xf9faf9faf9faf9fa, 0xf9faf9faf9faf9fa
    .quad 0x229b229b229b229b, 0x229b229b229b229b
    .quad 0x47fa47fa47fa47fa, 0x47fa47fa47fa47fa
    .quad 0x0260026002600260, 0x0260026002600260
    .quad 0x02dc02dc02dc02dc, 0x02dc02dc02dc02dc
    .quad 0x2260226022602260, 0x2260226022602260
    .quad 0xd6dcd6dcd6dcd6dc, 0xd6dcd6dcd6dcd6dc
    .quad 0x03f903f903f903f9, 0x03f903f903f903f9
    .quad 0xfd57fd57fd57fd57, 0xfd57fd57fd57fd57
    .quad 0x5ef95ef95ef95ef9, 0x5ef95ef95ef95ef9
    .quad 0x9257925792579257, 0x9257925792579257
    .quad 0xff7eff7eff7eff7e, 0xff7eff7eff7eff7e
    .quad 0xf9bef9bef9bef9be, 0xf9bef9bef9bef9be
    .quad 0x997e997e997e997e, 0x997e997e997e997e
    .quad 0x53be53be53be53be, 0x53be53be53be53be
    .quad 0x05b205b205b205b2, 0x05b205b205b205b2
    .quad 0xfcc3fcc3fcc3fcc3, 0xfcc3fcc3fcc3fcc3
    .quad 0xfbb2fbb2fbb2fbb2, 0xfbb2fbb2fbb2fbb2
    .quad 0x15c315c315c315c3, 0x15c315c315c315c3
    .quad 0x017f017f017f017f, 0x017f017f017f017f
    .quad 0x0108010801080108, 0x0108010801080108
    .quad 0x8e7f8e7f8e7f8e7f, 0x8e7f8e7f8e7f8e7f
    .quad 0x9908990899089908, 0x9908990899089908
    .quad 0xfad3fad3fad3fad3, 0xfad3fad3fad3fad3
    .quad 0x023d023d023d023d, 0x023d023d023d023d
    .quad 0x43d343d343d343d3, 0x43d343d343d343d3
    .quad 0xe93de93de93de93d, 0xe93de93de93de93d
    .quad 0xfe5201ae044ffbb1, 0xfc99036704e3fb1d
    .quad 0xfcb5034bfdd5022b, 0xff970069f9f2060e
    .quad 0xd4522bae014ffeb1, 0x3799c8677de3821d
    .quad 0xcbb5344b2cd5d32b, 0x5497ab69aff2500e
    .quad 0xfdb5024bfe5a01a6, 0x01ccfe340123fedd
    .quad 0x00ebff15ff4f00b1, 0xf98b0675f9da0626
    .quad 0xccb5334b6c5a93a6, 0xa5cc5a343a23c5dd
    .quad 0x11ebee15fc4f03b1, 0xea8b1575e7da1826
    .quad 0xfcf6030a00f6ff0a, 0xfa3505cb0309fcf7
    .quad 0x0093ff6dfb790487, 0xfba1045f025afda6
    .quad 0x7ef6810a82f67d0a, 0x4935b6cb8e0971f7
    .quad 0x8993766dd6792987, 0xcea1315f705a8fa6
    .quad 0xfd7c02840636f9ca, 0xfeb70149fe5e01a2
    .quad 0xfea3015d0368fc98, 0x004bffb5009cff64
    .quad 0xb17c4e844836b7ca, 0xb3b74c49385ec7a2
    .quad 0xb7a3485dbb684498, 0x314bceb5149ceb64
    .quad 0xfbb70449fccf0331, 0x0505fafbfad6052a
    .quad 0xfd9e0262fda5025b, 0xfe80018005b9fa47
    .quad 0xb0b74f4979cf8631, 0xc4053bfb1cd6e32a
    .quad 0xf79e08629ca5635b, 0x7e808180a0b95f47
    .quad 0x0088ff7804bffb41, 0xff2400dc036afc96
    .quad 0x0537fac9fb3e04c2, 0x067bf98504a3fb5d
    .quad 0x1888e77851bfae41, 0x2b24d4dca16a5e96
    .quad 0x3a37c5c9d53e2ac2, 0xc77b3885bda3425d
    .quad 0x05fafa0604a1fb5f, 0x0356fcaa05e6fa1a
    .quad 0xfce6031a04fefb02, 0xfe2201de0366fc9a
    .quad 0x53faac06d7a1285f, 0xa5565aaa57e6a81a
    .quad 0x4ee6b11a1efee102, 0x4422bbded5662a9a
    .quad 0x0134fecc006cff94, 0x05b4fa4cfc4203be
    .quad 0xfc2103dffc1c03e4, 0xf9a4065cfa0e05f2
    .quad 0x5d34a2cc846c7b94, 0xe1b41e4ca2425dbe
    .quad 0x4f21b0df901c6fe4, 0xa5a45a5c440ebbf2
    .quad 0x0000000000000000, 0x0000000000000000
    .quad 0x0000000000000000, 0x0000000000000000
    .quad 0xfe5201ae044ffbb1, 0xfdb5024bfe5a01a6
    .quad 0xfcb5034bfdd5022b, 0x00ebff15ff4f00b1
    .quad 0xfc99036704e3fb1d, 0x01ccfe340123fedd
    .quad 0xff970069f9f2060e, 0xf98b0675f9da0626
    .quad 0xd4522bae014ffeb1, 0xccb5334b6c5a93a6
    .quad 0xcbb5344b2cd5d32b, 0x11ebee15fc4f03b1
    .quad 0x3799c8677de3821d, 0xa5cc5a343a23c5dd
    .quad 0x5497ab69aff2500e, 0xea8b1575e7da1826
    .quad 0xfcf6030a00f6ff0a, 0xfd7c02840636f9ca
    .quad 0x0093ff6dfb790487, 0xfea3015d0368fc98
    .quad 0xfa3505cb0309fcf7, 0xfeb70149fe5e01a2
    .quad 0xfba1045f025afda6, 0x004bffb5009cff64
    .quad 0x7ef6810a82f67d0a, 0xb17c4e844836b7ca
    .quad 0x8993766dd6792987, 0xb7a3485dbb684498
    .quad 0x4935b6cb8e0971f7, 0xb3b74c49385ec7a2
    .quad 0xcea1315f705a8fa6, 0x314bceb5149ceb64
    .quad 0xfbb70449fccf0331, 0x0088ff7804bffb41
    .quad 0xfd9e0262fda5025b, 0x0537fac9fb3e04c2
    .quad 0x0505fafbfad6052a, 0xff2400dc036afc96
    .quad 0xfe80018005b9fa47, 0x067bf98504a3fb5d
    .quad 0xb0b74f4979cf8631, 0x1888e77851bfae41
    .quad 0xf79e08629ca5635b, 0x3a37c5c9d53e2ac2
    .quad 0xc4053bfb1cd6e32a, 0x2b24d4dca16a5e96
    .quad 0x7e808180a0b95f47, 0xc77b3885bda3425d
    .quad 0x05fafa0604a1fb5f, 0x0134fecc006cff94
    .quad 0xfce6031a04fefb02, 0xfc2103dffc1c03e4
    .quad 0x0356fcaa05e6fa1a, 0x05b4fa4cfc4203be
    .quad 0xfe2201de0366fc9a, 0xf9a4065cfa0e05f2
    .quad 0x53faac06d7a1285f, 0x5d34a2cc846c7b94
    .quad 0x4ee6b11a1efee102, 0x4f21b0df901c6fe4
    .quad 0xa5565aaa57e6a81a, 0xe1b41e4ca2425dbe
    .quad 0x4422bbded5662a9a, 0xa5a45a5c440ebbf2

.text

OHQC_OML_FUNC_START(ohqc_oml_ntt_avx512)
#if defined(_WIN64)
    subq $8, %rsp
    movq %rdi, 0(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa64 0(%r10), %ymm0
    vmovdqu64 0(%rdi), %ymm16
    vmovdqu64 32(%rdi), %ymm17
    vmovdqu64 64(%rdi), %ymm18
    vmovdqu64 96(%rdi), %ymm19
    vmovdqu64 128(%rdi), %ymm20
    vmovdqu64 160(%rdi), %ymm21
    vmovdqu64 192(%rdi), %ymm22
    vmovdqu64 224(%rdi), %ymm23
    vmovdqu64 256(%rdi), %ymm24
    vmovdqu64 288(%rdi), %ymm25
    vmovdqu64 320(%rdi), %ymm26
    vmovdqu64 352(%rdi), %ymm27
    vmovdqu64 384(%rdi), %ymm28
    vmovdqu64 416(%rdi), %ymm29
    vmovdqu64 448(%rdi), %ymm30
    vmovdqu64 480(%rdi), %ymm31
    vmovdqa64 4768(%r10), %ymm3
    vmovdqa64 4800(%r10), %ymm4
    vpmullw %ymm4, %ymm24, %ymm5
    vpmulhw %ymm3, %ymm24, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm16, %ymm24
    vpaddw %ymm2, %ymm16, %ymm16
    vpmullw %ymm4, %ymm25, %ymm5
    vpmulhw %ymm3, %ymm25, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm17, %ymm25
    vpaddw %ymm2, %ymm17, %ymm17
    vpmullw %ymm4, %ymm26, %ymm5
    vpmulhw %ymm3, %ymm26, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm18, %ymm26
    vpaddw %ymm2, %ymm18, %ymm18
    vpmullw %ymm4, %ymm27, %ymm5
    vpmulhw %ymm3, %ymm27, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm19, %ymm27
    vpaddw %ymm2, %ymm19, %ymm19
    vpmullw %ymm4, %ymm28, %ymm5
    vpmulhw %ymm3, %ymm28, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm20, %ymm28
    vpaddw %ymm2, %ymm20, %ymm20
    vpmullw %ymm4, %ymm29, %ymm5
    vpmulhw %ymm3, %ymm29, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm21, %ymm29
    vpaddw %ymm2, %ymm21, %ymm21
    vpmullw %ymm4, %ymm30, %ymm5
    vpmulhw %ymm3, %ymm30, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm22, %ymm30
    vpaddw %ymm2, %ymm22, %ymm22
    vpmullw %ymm4, %ymm31, %ymm5
    vpmulhw %ymm3, %ymm31, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm23, %ymm31
    vpaddw %ymm2, %ymm23, %ymm23
    vmovdqa64 4832(%r10), %ymm3
    vmovdqa64 4864(%r10), %ymm4
    vpmullw %ymm4, %ymm20, %ymm5
    vpmulhw %ymm3, %ymm20, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm16, %ymm20
    vpaddw %ymm2, %ymm16, %ymm16
    vpmullw %ymm4, %ymm21, %ymm5
    vpmulhw %ymm3, %ymm21, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm17, %ymm21
    vpaddw %ymm2, %ymm17, %ymm17
    vpmullw %ymm4, %ymm22, %ymm5
    vpmulhw %ymm3, %ymm22, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm18, %ymm22
    vpaddw %ymm2, %ymm18, %ymm18
    vpmullw %ymm4, %ymm23, %ymm5
    vpmulhw %ymm3, %ymm23, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm19, %ymm23
    vpaddw %ymm2, %ymm19, %ymm19
    vmovdqa64 4896(%r10), %ymm3
    vmovdqa64 4928(%r10), %ymm4
    vpmullw %ymm4, %ymm28, %ymm5
    vpmulhw %ymm3, %ymm28, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm24, %ymm28
    vpaddw %ymm2, %ymm24, %ymm24
    vpmullw %ymm4, %ymm29, %ymm5
    vpmulhw %ymm3, %ymm29, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm25, %ymm29
    vpaddw %ymm2, %ymm25, %ymm25
    vpmullw %ymm4, %ymm30, %ymm5
    vpmulhw %ymm3, %ymm30, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm26, %ymm30
    vpaddw %ymm2, %ymm26, %ymm26
    vpmullw %ymm4, %ymm31, %ymm5
    vpmulhw %ymm3, %ymm31, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm27, %ymm31
    vpaddw %ymm2, %ymm27, %ymm27
    vmovdqa64 4960(%r10), %ymm3
    vmovdqa64 4992(%r10), %ymm4
    vpmullw %ymm4, %ymm18, %ymm5
    vpmulhw %ymm3, %ymm18, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm16, %ymm18
    vpaddw %ymm2, %ymm16, %ymm16
    vpmullw %ymm4, %ymm19, %ymm5
    vpmulhw %ymm3, %ymm19, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm17, %ymm19
    vpaddw %ymm2, %ymm17, %ymm17
    vmovdqa64 5024(%r10), %ymm3
    vmovdqa64 5056(%r10), %ymm4
    vpmullw %ymm4, %ymm22, %ymm5
    vpmulhw %ymm3, %ymm22, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm20, %ymm22
    vpaddw %ymm2, %ymm20, %ymm20
    vpmullw %ymm4, %ymm23, %ymm5
    vpmulhw %ymm3, %ymm23, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm21, %ymm23
    vpaddw %ymm2, %ymm21, %ymm21
    vmovdqa64 5088(%r10), %ymm3
    vmovdqa64 5120(%r10), %ymm4
    vpmullw %ymm4, %ymm26, %ymm5
    vpmulhw %ymm3, %ymm26, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm24, %ymm26
    vpaddw %ymm2, %ymm24, %ymm24
    vpmullw %ymm4, %ymm27, %ymm5
    vpmulhw %ymm3, %ymm27, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm25, %ymm27
    vpaddw %ymm2, %ymm25, %ymm25
    vmovdqa64 5152(%r10), %ymm3
    vmovdqa64 5184(%r10), %ymm4
    vpmullw %ymm4, %ymm30, %ymm5
    vpmulhw %ymm3, %ymm30, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm28, %ymm30
    vpaddw %ymm2, %ymm28, %ymm28
    vpmullw %ymm4, %ymm31, %ymm5
    vpmulhw %ymm3, %ymm31, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm29, %ymm31
    vpaddw %ymm2, %ymm29, %ymm29
    vmovdqa64 5216(%r10), %ymm3
    vmovdqa64 5248(%r10), %ymm4
    vpmullw %ymm4, %ymm17, %ymm5
    vpmulhw %ymm3, %ymm17, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm16, %ymm17
    vpaddw %ymm2, %ymm16, %ymm16
    vmovdqa64 5280(%r10), %ymm3
    vmovdqa64 5312(%r10), %ymm4
    vpmullw %ymm4, %ymm19, %ymm5
    vpmulhw %ymm3, %ymm19, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm18, %ymm19
    vpaddw %ymm2, %ymm18, %ymm18
    vmovdqa64 5344(%r10), %ymm3
    vmovdqa64 5376(%r10), %ymm4
    vpmullw %ymm4, %ymm21, %ymm5
    vpmulhw %ymm3, %ymm21, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm20, %ymm21
    vpaddw %ymm2, %ymm20, %ymm20
    vmovdqa64 5408(%r10), %ymm3
    vmovdqa64 5440(%r10), %ymm4
    vpmullw %ymm4, %ymm23, %ymm5
    vpmulhw %ymm3, %ymm23, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm22, %ymm23
    vpaddw %ymm2, %ymm22, %ymm22
    vmovdqa64 5472(%r10), %ymm3
    vmovdqa64 5504(%r10), %ymm4
    vpmullw %ymm4, %ymm25, %ymm5
    vpmulhw %ymm3, %ymm25, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm24, %ymm25
    vpaddw %ymm2, %ymm24, %ymm24
    vmovdqa64 5536(%r10), %ymm3
    vmovdqa64 5568(%r10), %ymm4
    vpmullw %ymm4, %ymm27, %ymm5
    vpmulhw %ymm3, %ymm27, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm26, %ymm27
    vpaddw %ymm2, %ymm26, %ymm26
    vmovdqa64 5600(%r10), %ymm3
    vmovdqa64 5632(%r10), %ymm4
    vpmullw %ymm4, %ymm29, %ymm5
    vpmulhw %ymm3, %ymm29, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm28, %ymm29
    vpaddw %ymm2, %ymm28, %ymm28
    vmovdqa64 5664(%r10), %ymm3
    vmovdqa64 5696(%r10), %ymm4
    vpmullw %ymm4, %ymm31, %ymm5
    vpmulhw %ymm3, %ymm31, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpsubw %ymm2, %ymm30, %ymm31
    vpaddw %ymm2, %ymm30, %ymm30
    vshufi64x2 $0x00, %ymm17, %ymm16, %ymm1
    vshufi64x2 $0x03, %ymm17, %ymm16, %ymm2
    vmovdqa64 5728(%r10), %ymm3
    vmovdqa64 5760(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm16
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm16, %ymm16
    vpsubw %ymm16, %ymm1, %ymm2
    vpaddw %ymm16, %ymm1, %ymm1
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm16
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm17
    vshufi64x2 $0x00, %ymm19, %ymm18, %ymm1
    vshufi64x2 $0x03, %ymm19, %ymm18, %ymm2
    vmovdqa64 5792(%r10), %ymm3
    vmovdqa64 5824(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm18
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm18, %ymm18
    vpsubw %ymm18, %ymm1, %ymm2
    vpaddw %ymm18, %ymm1, %ymm1
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm18
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm19
    vshufi64x2 $0x00, %ymm21, %ymm20, %ymm1
    vshufi64x2 $0x03, %ymm21, %ymm20, %ymm2
    vmovdqa64 5856(%r10), %ymm3
    vmovdqa64 5888(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm20
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm20, %ymm20
    vpsubw %ymm20, %ymm1, %ymm2
    vpaddw %ymm20, %ymm1, %ymm1
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm20
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm21
    vshufi64x2 $0x00, %ymm23, %ymm22, %ymm1
    vshufi64x2 $0x03, %ymm23, %ymm22, %ymm2
    vmovdqa64 5920(%r10), %ymm3
    vmovdqa64 5952(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm22
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm22, %ymm22
    vpsubw %ymm22, %ymm1, %ymm2
    vpaddw %ymm22, %ymm1, %ymm1
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm22
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm23
    vshufi64x2 $0x00, %ymm25, %ymm24, %ymm1
    vshufi64x2 $0x03, %ymm25, %ymm24, %ymm2
    vmovdqa64 5984(%r10), %ymm3
    vmovdqa64 6016(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm24
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm24, %ymm24
    vpsubw %ymm24, %ymm1, %ymm2
    vpaddw %ymm24, %ymm1, %ymm1
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm24
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm25
    vshufi64x2 $0x00, %ymm27, %ymm26, %ymm1
    vshufi64x2 $0x03, %ymm27, %ymm26, %ymm2
    vmovdqa64 6048(%r10), %ymm3
    vmovdqa64 6080(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm26
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm26, %ymm26
    vpsubw %ymm26, %ymm1, %ymm2
    vpaddw %ymm26, %ymm1, %ymm1
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm26
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm27
    vshufi64x2 $0x00, %ymm29, %ymm28, %ymm1
    vshufi64x2 $0x03, %ymm29, %ymm28, %ymm2
    vmovdqa64 6112(%r10), %ymm3
    vmovdqa64 6144(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm28
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm28, %ymm28
    vpsubw %ymm28, %ymm1, %ymm2
    vpaddw %ymm28, %ymm1, %ymm1
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm28
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm29
    vshufi64x2 $0x00, %ymm31, %ymm30, %ymm1
    vshufi64x2 $0x03, %ymm31, %ymm30, %ymm2
    vmovdqa64 6176(%r10), %ymm3
    vmovdqa64 6208(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm30
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm30, %ymm30
    vpsubw %ymm30, %ymm1, %ymm2
    vpaddw %ymm30, %ymm1, %ymm1
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm30
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm31
    vpunpcklqdq %ymm17, %ymm16, %ymm1
    vpunpckhqdq %ymm17, %ymm16, %ymm2
    vmovdqa64 6240(%r10), %ymm3
    vmovdqa64 6272(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm16
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm16, %ymm16
    vpsubw %ymm16, %ymm1, %ymm2
    vpaddw %ymm16, %ymm1, %ymm1
    vpunpcklqdq %ymm2, %ymm1, %ymm16
    vpunpckhqdq %ymm2, %ymm1, %ymm17
    vpunpcklqdq %ymm19, %ymm18, %ymm1
    vpunpckhqdq %ymm19, %ymm18, %ymm2
    vmovdqa64 6304(%r10), %ymm3
    vmovdqa64 6336(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm18
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm18, %ymm18
    vpsubw %ymm18, %ymm1, %ymm2
    vpaddw %ymm18, %ymm1, %ymm1
    vpunpcklqdq %ymm2, %ymm1, %ymm18
    vpunpckhqdq %ymm2, %ymm1, %ymm19
    vpunpcklqdq %ymm21, %ymm20, %ymm1
    vpunpckhqdq %ymm21, %ymm20, %ymm2
    vmovdqa64 6368(%r10), %ymm3
    vmovdqa64 6400(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm20
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm20, %ymm20
    vpsubw %ymm20, %ymm1, %ymm2
    vpaddw %ymm20, %ymm1, %ymm1
    vpunpcklqdq %ymm2, %ymm1, %ymm20
    vpunpckhqdq %ymm2, %ymm1, %ymm21
    vpunpcklqdq %ymm23, %ymm22, %ymm1
    vpunpckhqdq %ymm23, %ymm22, %ymm2
    vmovdqa64 6432(%r10), %ymm3
    vmovdqa64 6464(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm22
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm22, %ymm22
    vpsubw %ymm22, %ymm1, %ymm2
    vpaddw %ymm22, %ymm1, %ymm1
    vpunpcklqdq %ymm2, %ymm1, %ymm22
    vpunpckhqdq %ymm2, %ymm1, %ymm23
    vpunpcklqdq %ymm25, %ymm24, %ymm1
    vpunpckhqdq %ymm25, %ymm24, %ymm2
    vmovdqa64 6496(%r10), %ymm3
    vmovdqa64 6528(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm24
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm24, %ymm24
    vpsubw %ymm24, %ymm1, %ymm2
    vpaddw %ymm24, %ymm1, %ymm1
    vpunpcklqdq %ymm2, %ymm1, %ymm24
    vpunpckhqdq %ymm2, %ymm1, %ymm25
    vpunpcklqdq %ymm27, %ymm26, %ymm1
    vpunpckhqdq %ymm27, %ymm26, %ymm2
    vmovdqa64 6560(%r10), %ymm3
    vmovdqa64 6592(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm26
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm26, %ymm26
    vpsubw %ymm26, %ymm1, %ymm2
    vpaddw %ymm26, %ymm1, %ymm1
    vpunpcklqdq %ymm2, %ymm1, %ymm26
    vpunpckhqdq %ymm2, %ymm1, %ymm27
    vpunpcklqdq %ymm29, %ymm28, %ymm1
    vpunpckhqdq %ymm29, %ymm28, %ymm2
    vmovdqa64 6624(%r10), %ymm3
    vmovdqa64 6656(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm28
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm28, %ymm28
    vpsubw %ymm28, %ymm1, %ymm2
    vpaddw %ymm28, %ymm1, %ymm1
    vpunpcklqdq %ymm2, %ymm1, %ymm28
    vpunpckhqdq %ymm2, %ymm1, %ymm29
    vpunpcklqdq %ymm31, %ymm30, %ymm1
    vpunpckhqdq %ymm31, %ymm30, %ymm2
    vmovdqa64 6688(%r10), %ymm3
    vmovdqa64 6720(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm30
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm30, %ymm30
    vpsubw %ymm30, %ymm1, %ymm2
    vpaddw %ymm30, %ymm1, %ymm1
    vpunpcklqdq %ymm2, %ymm1, %ymm30
    vpunpckhqdq %ymm2, %ymm1, %ymm31
    vpunpckldq %ymm17, %ymm16, %ymm3
    vpunpckhdq %ymm17, %ymm16, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vmovdqa64 6752(%r10), %ymm3
    vmovdqa64 6784(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm16
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm16, %ymm16
    vpsubw %ymm16, %ymm1, %ymm2
    vpaddw %ymm16, %ymm1, %ymm1
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm16
    vpunpckhqdq %ymm4, %ymm3, %ymm17
    vpunpckldq %ymm19, %ymm18, %ymm3
    vpunpckhdq %ymm19, %ymm18, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vmovdqa64 6816(%r10), %ymm3
    vmovdqa64 6848(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm18
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm18, %ymm18
    vpsubw %ymm18, %ymm1, %ymm2
    vpaddw %ymm18, %ymm1, %ymm1
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm18
    vpunpckhqdq %ymm4, %ymm3, %ymm19
    vpunpckldq %ymm21, %ymm20, %ymm3
    vpunpckhdq %ymm21, %ymm20, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vmovdqa64 6880(%r10), %ymm3
    vmovdqa64 6912(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm20
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm20, %ymm20
    vpsubw %ymm20, %ymm1, %ymm2
    vpaddw %ymm20, %ymm1, %ymm1
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm20
    vpunpckhqdq %ymm4, %ymm3, %ymm21
    vpunpckldq %ymm23, %ymm22, %ymm3
    vpunpckhdq %ymm23, %ymm22, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vmovdqa64 6944(%r10), %ymm3
    vmovdqa64 6976(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm22
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm22, %ymm22
    vpsubw %ymm22, %ymm1, %ymm2
    vpaddw %ymm22, %ymm1, %ymm1
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm22
    vpunpckhqdq %ymm4, %ymm3, %ymm23
    vpunpckldq %ymm25, %ymm24, %ymm3
    vpunpckhdq %ymm25, %ymm24, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vmovdqa64 7008(%r10), %ymm3
    vmovdqa64 7040(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm24
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm24, %ymm24
    vpsubw %ymm24, %ymm1, %ymm2
    vpaddw %ymm24, %ymm1, %ymm1
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm24
    vpunpckhqdq %ymm4, %ymm3, %ymm25
    vpunpckldq %ymm27, %ymm26, %ymm3
    vpunpckhdq %ymm27, %ymm26, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vmovdqa64 7072(%r10), %ymm3
    vmovdqa64 7104(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm26
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm26, %ymm26
    vpsubw %ymm26, %ymm1, %ymm2
    vpaddw %ymm26, %ymm1, %ymm1
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm26
    vpunpckhqdq %ymm4, %ymm3, %ymm27
    vpunpckldq %ymm29, %ymm28, %ymm3
    vpunpckhdq %ymm29, %ymm28, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vmovdqa64 7136(%r10), %ymm3
    vmovdqa64 7168(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm28
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm28, %ymm28
    vpsubw %ymm28, %ymm1, %ymm2
    vpaddw %ymm28, %ymm1, %ymm1
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm28
    vpunpckhqdq %ymm4, %ymm3, %ymm29
    vpunpckldq %ymm31, %ymm30, %ymm3
    vpunpckhdq %ymm31, %ymm30, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vmovdqa64 7200(%r10), %ymm3
    vmovdqa64 7232(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm30
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm30, %ymm30
    vpsubw %ymm30, %ymm1, %ymm2
    vpaddw %ymm30, %ymm1, %ymm1
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm30
    vpunpckhqdq %ymm4, %ymm3, %ymm31
    vmovdqa64 128(%r10), %ymm1
    vmovdqa64 192(%r10), %ymm2
    vpmulhw %ymm1, %ymm16, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm16, %ymm16
    vpsraw $15, %ymm16, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm16, %ymm16
    vmovdqu64 %ymm16, 0(%rdi)
    vpmulhw %ymm1, %ymm17, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm17, %ymm17
    vpsraw $15, %ymm17, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm17, %ymm17
    vmovdqu64 %ymm17, 32(%rdi)
    vpmulhw %ymm1, %ymm18, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm18, %ymm18
    vpsraw $15, %ymm18, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm18, %ymm18
    vmovdqu64 %ymm18, 64(%rdi)
    vpmulhw %ymm1, %ymm19, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm19, %ymm19
    vpsraw $15, %ymm19, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm19, %ymm19
    vmovdqu64 %ymm19, 96(%rdi)
    vpmulhw %ymm1, %ymm20, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm20, %ymm20
    vpsraw $15, %ymm20, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm20, %ymm20
    vmovdqu64 %ymm20, 128(%rdi)
    vpmulhw %ymm1, %ymm21, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm21, %ymm21
    vpsraw $15, %ymm21, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm21, %ymm21
    vmovdqu64 %ymm21, 160(%rdi)
    vpmulhw %ymm1, %ymm22, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm22, %ymm22
    vpsraw $15, %ymm22, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm22, %ymm22
    vmovdqu64 %ymm22, 192(%rdi)
    vpmulhw %ymm1, %ymm23, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm23, %ymm23
    vpsraw $15, %ymm23, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm23, %ymm23
    vmovdqu64 %ymm23, 224(%rdi)
    vpmulhw %ymm1, %ymm24, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm24, %ymm24
    vpsraw $15, %ymm24, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm24, %ymm24
    vmovdqu64 %ymm24, 256(%rdi)
    vpmulhw %ymm1, %ymm25, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm25, %ymm25
    vpsraw $15, %ymm25, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm25, %ymm25
    vmovdqu64 %ymm25, 288(%rdi)
    vpmulhw %ymm1, %ymm26, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm26, %ymm26
    vpsraw $15, %ymm26, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm26, %ymm26
    vmovdqu64 %ymm26, 320(%rdi)
    vpmulhw %ymm1, %ymm27, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm27, %ymm27
    vpsraw $15, %ymm27, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm27, %ymm27
    vmovdqu64 %ymm27, 352(%rdi)
    vpmulhw %ymm1, %ymm28, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm28, %ymm28
    vpsraw $15, %ymm28, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm28, %ymm28
    vmovdqu64 %ymm28, 384(%rdi)
    vpmulhw %ymm1, %ymm29, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm29, %ymm29
    vpsraw $15, %ymm29, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm29, %ymm29
    vmovdqu64 %ymm29, 416(%rdi)
    vpmulhw %ymm1, %ymm30, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm30, %ymm30
    vpsraw $15, %ymm30, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm30, %ymm30
    vmovdqu64 %ymm30, 448(%rdi)
    vpmulhw %ymm1, %ymm31, %ymm5
    vpaddw %ymm2, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm31, %ymm31
    vpsraw $15, %ymm31, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm31, %ymm31
    vmovdqu64 %ymm31, 480(%rdi)
    vpxord %ymm0, %ymm0, %ymm0
    vpxord %ymm1, %ymm1, %ymm1
    vpxord %ymm2, %ymm2, %ymm2
    vpxord %ymm3, %ymm3, %ymm3
    vpxord %ymm4, %ymm4, %ymm4
    vpxord %ymm5, %ymm5, %ymm5
    vpxord %ymm16, %ymm16, %ymm16
    vpxord %ymm17, %ymm17, %ymm17
    vpxord %ymm18, %ymm18, %ymm18
    vpxord %ymm19, %ymm19, %ymm19
    vpxord %ymm20, %ymm20, %ymm20
    vpxord %ymm21, %ymm21, %ymm21
    vpxord %ymm22, %ymm22, %ymm22
    vpxord %ymm23, %ymm23, %ymm23
    vpxord %ymm24, %ymm24, %ymm24
    vpxord %ymm25, %ymm25, %ymm25
    vpxord %ymm26, %ymm26, %ymm26
    vpxord %ymm27, %ymm27, %ymm27
    vpxord %ymm28, %ymm28, %ymm28
    vpxord %ymm29, %ymm29, %ymm29
    vpxord %ymm30, %ymm30, %ymm30
    vpxord %ymm31, %ymm31, %ymm31
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $8, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_ntt_avx512)

OHQC_OML_FUNC_START(ohqc_oml_ntt_avx2)
#if defined(_WIN64)
    subq $184, %rsp
    movq %rdi, 0(%rsp)
    vmovdqu %xmm6, 16(%rsp)
    vmovdqu %xmm7, 32(%rsp)
    vmovdqu %xmm8, 48(%rsp)
    vmovdqu %xmm9, 64(%rsp)
    vmovdqu %xmm10, 80(%rsp)
    vmovdqu %xmm11, 96(%rsp)
    vmovdqu %xmm12, 112(%rsp)
    vmovdqu %xmm13, 128(%rsp)
    vmovdqu %xmm14, 144(%rsp)
    vmovdqu %xmm15, 160(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa 0(%r10), %ymm15
    vmovdqa 4768(%r10), %ymm8
    vmovdqa 4800(%r10), %ymm9
    vmovdqu 0(%rdi), %ymm0
    vmovdqu 256(%rdi), %ymm4
    vpmullw %ymm9, %ymm4, %ymm10
    vpmulhw %ymm8, %ymm4, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm0, %ymm4
    vpaddw %ymm11, %ymm0, %ymm0
    vmovdqu %ymm4, 256(%rdi)
    vmovdqu 32(%rdi), %ymm1
    vmovdqu 288(%rdi), %ymm5
    vpmullw %ymm9, %ymm5, %ymm10
    vpmulhw %ymm8, %ymm5, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm1, %ymm5
    vpaddw %ymm11, %ymm1, %ymm1
    vmovdqu %ymm5, 288(%rdi)
    vmovdqu 64(%rdi), %ymm2
    vmovdqu 320(%rdi), %ymm6
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm2, %ymm6
    vpaddw %ymm11, %ymm2, %ymm2
    vmovdqu %ymm6, 320(%rdi)
    vmovdqu 96(%rdi), %ymm3
    vmovdqu 352(%rdi), %ymm7
    vpmullw %ymm9, %ymm7, %ymm10
    vpmulhw %ymm8, %ymm7, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm3, %ymm7
    vpaddw %ymm11, %ymm3, %ymm3
    vmovdqu %ymm7, 352(%rdi)
    vmovdqu 128(%rdi), %ymm4
    vmovdqu 384(%rdi), %ymm12
    vpmullw %ymm9, %ymm12, %ymm10
    vpmulhw %ymm8, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm4, %ymm12
    vpaddw %ymm11, %ymm4, %ymm4
    vmovdqu %ymm12, 384(%rdi)
    vmovdqu 160(%rdi), %ymm5
    vmovdqu 416(%rdi), %ymm12
    vpmullw %ymm9, %ymm12, %ymm10
    vpmulhw %ymm8, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm5, %ymm12
    vpaddw %ymm11, %ymm5, %ymm5
    vmovdqu %ymm12, 416(%rdi)
    vmovdqu 192(%rdi), %ymm6
    vmovdqu 448(%rdi), %ymm12
    vpmullw %ymm9, %ymm12, %ymm10
    vpmulhw %ymm8, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm6, %ymm12
    vpaddw %ymm11, %ymm6, %ymm6
    vmovdqu %ymm12, 448(%rdi)
    vmovdqu 224(%rdi), %ymm7
    vmovdqu 480(%rdi), %ymm12
    vpmullw %ymm9, %ymm12, %ymm10
    vpmulhw %ymm8, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm7, %ymm12
    vpaddw %ymm11, %ymm7, %ymm7
    vmovdqu %ymm12, 480(%rdi)
    vmovdqa 4832(%r10), %ymm8
    vmovdqa 4864(%r10), %ymm9
    vpmullw %ymm9, %ymm4, %ymm10
    vpmulhw %ymm8, %ymm4, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm0, %ymm4
    vpaddw %ymm11, %ymm0, %ymm0
    vpmullw %ymm9, %ymm5, %ymm10
    vpmulhw %ymm8, %ymm5, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm1, %ymm5
    vpaddw %ymm11, %ymm1, %ymm1
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm2, %ymm6
    vpaddw %ymm11, %ymm2, %ymm2
    vpmullw %ymm9, %ymm7, %ymm10
    vpmulhw %ymm8, %ymm7, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm3, %ymm7
    vpaddw %ymm11, %ymm3, %ymm3
    vmovdqa 4960(%r10), %ymm8
    vmovdqa 4992(%r10), %ymm9
    vpmullw %ymm9, %ymm2, %ymm10
    vpmulhw %ymm8, %ymm2, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm0, %ymm2
    vpaddw %ymm11, %ymm0, %ymm0
    vpmullw %ymm9, %ymm3, %ymm10
    vpmulhw %ymm8, %ymm3, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm1, %ymm3
    vpaddw %ymm11, %ymm1, %ymm1
    vmovdqa 5024(%r10), %ymm8
    vmovdqa 5056(%r10), %ymm9
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm4, %ymm6
    vpaddw %ymm11, %ymm4, %ymm4
    vpmullw %ymm9, %ymm7, %ymm10
    vpmulhw %ymm8, %ymm7, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm5, %ymm7
    vpaddw %ymm11, %ymm5, %ymm5
    vmovdqa 5216(%r10), %ymm8
    vmovdqa 5248(%r10), %ymm9
    vpmullw %ymm9, %ymm1, %ymm10
    vpmulhw %ymm8, %ymm1, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm0, %ymm1
    vpaddw %ymm11, %ymm0, %ymm0
    vmovdqa 5280(%r10), %ymm8
    vmovdqa 5312(%r10), %ymm9
    vpmullw %ymm9, %ymm3, %ymm10
    vpmulhw %ymm8, %ymm3, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm2, %ymm3
    vpaddw %ymm11, %ymm2, %ymm2
    vmovdqa 5344(%r10), %ymm8
    vmovdqa 5376(%r10), %ymm9
    vpmullw %ymm9, %ymm5, %ymm10
    vpmulhw %ymm8, %ymm5, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm4, %ymm5
    vpaddw %ymm11, %ymm4, %ymm4
    vmovdqa 5408(%r10), %ymm8
    vmovdqa 5440(%r10), %ymm9
    vpmullw %ymm9, %ymm7, %ymm10
    vpmulhw %ymm8, %ymm7, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm6, %ymm7
    vpaddw %ymm11, %ymm6, %ymm6
    vperm2i128 $0x20, %ymm1, %ymm0, %ymm12
    vperm2i128 $0x31, %ymm1, %ymm0, %ymm13
    vmovdqa 5728(%r10), %ymm8
    vmovdqa 5760(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm0
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm1
    vperm2i128 $0x20, %ymm3, %ymm2, %ymm12
    vperm2i128 $0x31, %ymm3, %ymm2, %ymm13
    vmovdqa 5792(%r10), %ymm8
    vmovdqa 5824(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm2
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm3
    vperm2i128 $0x20, %ymm5, %ymm4, %ymm12
    vperm2i128 $0x31, %ymm5, %ymm4, %ymm13
    vmovdqa 5856(%r10), %ymm8
    vmovdqa 5888(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm4
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm5
    vperm2i128 $0x20, %ymm7, %ymm6, %ymm12
    vperm2i128 $0x31, %ymm7, %ymm6, %ymm13
    vmovdqa 5920(%r10), %ymm8
    vmovdqa 5952(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm6
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm7
    vpunpcklqdq %ymm1, %ymm0, %ymm12
    vpunpckhqdq %ymm1, %ymm0, %ymm13
    vmovdqa 6240(%r10), %ymm8
    vmovdqa 6272(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpcklqdq %ymm13, %ymm12, %ymm0
    vpunpckhqdq %ymm13, %ymm12, %ymm1
    vpunpcklqdq %ymm3, %ymm2, %ymm12
    vpunpckhqdq %ymm3, %ymm2, %ymm13
    vmovdqa 6304(%r10), %ymm8
    vmovdqa 6336(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpcklqdq %ymm13, %ymm12, %ymm2
    vpunpckhqdq %ymm13, %ymm12, %ymm3
    vpunpcklqdq %ymm5, %ymm4, %ymm12
    vpunpckhqdq %ymm5, %ymm4, %ymm13
    vmovdqa 6368(%r10), %ymm8
    vmovdqa 6400(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpcklqdq %ymm13, %ymm12, %ymm4
    vpunpckhqdq %ymm13, %ymm12, %ymm5
    vpunpcklqdq %ymm7, %ymm6, %ymm12
    vpunpckhqdq %ymm7, %ymm6, %ymm13
    vmovdqa 6432(%r10), %ymm8
    vmovdqa 6464(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpcklqdq %ymm13, %ymm12, %ymm6
    vpunpckhqdq %ymm13, %ymm12, %ymm7
    vpunpckldq %ymm1, %ymm0, %ymm8
    vpunpckhdq %ymm1, %ymm0, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vmovdqa 6752(%r10), %ymm8
    vmovdqa 6784(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm0
    vpunpckhqdq %ymm9, %ymm8, %ymm1
    vpunpckldq %ymm3, %ymm2, %ymm8
    vpunpckhdq %ymm3, %ymm2, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vmovdqa 6816(%r10), %ymm8
    vmovdqa 6848(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm2
    vpunpckhqdq %ymm9, %ymm8, %ymm3
    vpunpckldq %ymm5, %ymm4, %ymm8
    vpunpckhdq %ymm5, %ymm4, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vmovdqa 6880(%r10), %ymm8
    vmovdqa 6912(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm4
    vpunpckhqdq %ymm9, %ymm8, %ymm5
    vpunpckldq %ymm7, %ymm6, %ymm8
    vpunpckhdq %ymm7, %ymm6, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vmovdqa 6944(%r10), %ymm8
    vmovdqa 6976(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm6
    vpunpckhqdq %ymm9, %ymm8, %ymm7
    vmovdqa 128(%r10), %ymm13
    vmovdqa 192(%r10), %ymm14
    vpmulhw %ymm13, %ymm0, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm0, %ymm0
    vmovdqu %ymm0, 0(%rdi)
    vpmulhw %ymm13, %ymm1, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm1, %ymm1
    vpsraw $15, %ymm1, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm1, %ymm1
    vmovdqu %ymm1, 32(%rdi)
    vpmulhw %ymm13, %ymm2, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm2, %ymm2
    vpsraw $15, %ymm2, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm2, %ymm2
    vmovdqu %ymm2, 64(%rdi)
    vpmulhw %ymm13, %ymm3, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm3, %ymm3
    vpsraw $15, %ymm3, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm3, %ymm3
    vmovdqu %ymm3, 96(%rdi)
    vpmulhw %ymm13, %ymm4, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm4, %ymm4
    vpsraw $15, %ymm4, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm4, %ymm4
    vmovdqu %ymm4, 128(%rdi)
    vpmulhw %ymm13, %ymm5, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm5, %ymm5
    vpsraw $15, %ymm5, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm5, %ymm5
    vmovdqu %ymm5, 160(%rdi)
    vpmulhw %ymm13, %ymm6, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm6, %ymm6
    vpsraw $15, %ymm6, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm6, %ymm6
    vmovdqu %ymm6, 192(%rdi)
    vpmulhw %ymm13, %ymm7, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm7, %ymm7
    vpsraw $15, %ymm7, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm7, %ymm7
    vmovdqu %ymm7, 224(%rdi)
    vmovdqu 256(%rdi), %ymm0
    vmovdqu 288(%rdi), %ymm1
    vmovdqu 320(%rdi), %ymm2
    vmovdqu 352(%rdi), %ymm3
    vmovdqu 384(%rdi), %ymm4
    vmovdqu 416(%rdi), %ymm5
    vmovdqu 448(%rdi), %ymm6
    vmovdqu 480(%rdi), %ymm7
    vmovdqa 4896(%r10), %ymm8
    vmovdqa 4928(%r10), %ymm9
    vpmullw %ymm9, %ymm4, %ymm10
    vpmulhw %ymm8, %ymm4, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm0, %ymm4
    vpaddw %ymm11, %ymm0, %ymm0
    vpmullw %ymm9, %ymm5, %ymm10
    vpmulhw %ymm8, %ymm5, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm1, %ymm5
    vpaddw %ymm11, %ymm1, %ymm1
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm2, %ymm6
    vpaddw %ymm11, %ymm2, %ymm2
    vpmullw %ymm9, %ymm7, %ymm10
    vpmulhw %ymm8, %ymm7, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm3, %ymm7
    vpaddw %ymm11, %ymm3, %ymm3
    vmovdqa 5088(%r10), %ymm8
    vmovdqa 5120(%r10), %ymm9
    vpmullw %ymm9, %ymm2, %ymm10
    vpmulhw %ymm8, %ymm2, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm0, %ymm2
    vpaddw %ymm11, %ymm0, %ymm0
    vpmullw %ymm9, %ymm3, %ymm10
    vpmulhw %ymm8, %ymm3, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm1, %ymm3
    vpaddw %ymm11, %ymm1, %ymm1
    vmovdqa 5152(%r10), %ymm8
    vmovdqa 5184(%r10), %ymm9
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm4, %ymm6
    vpaddw %ymm11, %ymm4, %ymm4
    vpmullw %ymm9, %ymm7, %ymm10
    vpmulhw %ymm8, %ymm7, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm5, %ymm7
    vpaddw %ymm11, %ymm5, %ymm5
    vmovdqa 5472(%r10), %ymm8
    vmovdqa 5504(%r10), %ymm9
    vpmullw %ymm9, %ymm1, %ymm10
    vpmulhw %ymm8, %ymm1, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm0, %ymm1
    vpaddw %ymm11, %ymm0, %ymm0
    vmovdqa 5536(%r10), %ymm8
    vmovdqa 5568(%r10), %ymm9
    vpmullw %ymm9, %ymm3, %ymm10
    vpmulhw %ymm8, %ymm3, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm2, %ymm3
    vpaddw %ymm11, %ymm2, %ymm2
    vmovdqa 5600(%r10), %ymm8
    vmovdqa 5632(%r10), %ymm9
    vpmullw %ymm9, %ymm5, %ymm10
    vpmulhw %ymm8, %ymm5, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm4, %ymm5
    vpaddw %ymm11, %ymm4, %ymm4
    vmovdqa 5664(%r10), %ymm8
    vmovdqa 5696(%r10), %ymm9
    vpmullw %ymm9, %ymm7, %ymm10
    vpmulhw %ymm8, %ymm7, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm6, %ymm7
    vpaddw %ymm11, %ymm6, %ymm6
    vperm2i128 $0x20, %ymm1, %ymm0, %ymm12
    vperm2i128 $0x31, %ymm1, %ymm0, %ymm13
    vmovdqa 5984(%r10), %ymm8
    vmovdqa 6016(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm0
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm1
    vperm2i128 $0x20, %ymm3, %ymm2, %ymm12
    vperm2i128 $0x31, %ymm3, %ymm2, %ymm13
    vmovdqa 6048(%r10), %ymm8
    vmovdqa 6080(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm2
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm3
    vperm2i128 $0x20, %ymm5, %ymm4, %ymm12
    vperm2i128 $0x31, %ymm5, %ymm4, %ymm13
    vmovdqa 6112(%r10), %ymm8
    vmovdqa 6144(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm4
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm5
    vperm2i128 $0x20, %ymm7, %ymm6, %ymm12
    vperm2i128 $0x31, %ymm7, %ymm6, %ymm13
    vmovdqa 6176(%r10), %ymm8
    vmovdqa 6208(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm6
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm7
    vpunpcklqdq %ymm1, %ymm0, %ymm12
    vpunpckhqdq %ymm1, %ymm0, %ymm13
    vmovdqa 6496(%r10), %ymm8
    vmovdqa 6528(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpcklqdq %ymm13, %ymm12, %ymm0
    vpunpckhqdq %ymm13, %ymm12, %ymm1
    vpunpcklqdq %ymm3, %ymm2, %ymm12
    vpunpckhqdq %ymm3, %ymm2, %ymm13
    vmovdqa 6560(%r10), %ymm8
    vmovdqa 6592(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpcklqdq %ymm13, %ymm12, %ymm2
    vpunpckhqdq %ymm13, %ymm12, %ymm3
    vpunpcklqdq %ymm5, %ymm4, %ymm12
    vpunpckhqdq %ymm5, %ymm4, %ymm13
    vmovdqa 6624(%r10), %ymm8
    vmovdqa 6656(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpcklqdq %ymm13, %ymm12, %ymm4
    vpunpckhqdq %ymm13, %ymm12, %ymm5
    vpunpcklqdq %ymm7, %ymm6, %ymm12
    vpunpckhqdq %ymm7, %ymm6, %ymm13
    vmovdqa 6688(%r10), %ymm8
    vmovdqa 6720(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpcklqdq %ymm13, %ymm12, %ymm6
    vpunpckhqdq %ymm13, %ymm12, %ymm7
    vpunpckldq %ymm1, %ymm0, %ymm8
    vpunpckhdq %ymm1, %ymm0, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vmovdqa 7008(%r10), %ymm8
    vmovdqa 7040(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm0
    vpunpckhqdq %ymm9, %ymm8, %ymm1
    vpunpckldq %ymm3, %ymm2, %ymm8
    vpunpckhdq %ymm3, %ymm2, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vmovdqa 7072(%r10), %ymm8
    vmovdqa 7104(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm2
    vpunpckhqdq %ymm9, %ymm8, %ymm3
    vpunpckldq %ymm5, %ymm4, %ymm8
    vpunpckhdq %ymm5, %ymm4, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vmovdqa 7136(%r10), %ymm8
    vmovdqa 7168(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm4
    vpunpckhqdq %ymm9, %ymm8, %ymm5
    vpunpckldq %ymm7, %ymm6, %ymm8
    vpunpckhdq %ymm7, %ymm6, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vmovdqa 7200(%r10), %ymm8
    vmovdqa 7232(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm11
    vpsubw %ymm11, %ymm12, %ymm13
    vpaddw %ymm11, %ymm12, %ymm12
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm6
    vpunpckhqdq %ymm9, %ymm8, %ymm7
    vmovdqa 128(%r10), %ymm13
    vmovdqa 192(%r10), %ymm14
    vpmulhw %ymm13, %ymm0, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm0, %ymm0
    vmovdqu %ymm0, 256(%rdi)
    vpmulhw %ymm13, %ymm1, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm1, %ymm1
    vpsraw $15, %ymm1, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm1, %ymm1
    vmovdqu %ymm1, 288(%rdi)
    vpmulhw %ymm13, %ymm2, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm2, %ymm2
    vpsraw $15, %ymm2, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm2, %ymm2
    vmovdqu %ymm2, 320(%rdi)
    vpmulhw %ymm13, %ymm3, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm3, %ymm3
    vpsraw $15, %ymm3, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm3, %ymm3
    vmovdqu %ymm3, 352(%rdi)
    vpmulhw %ymm13, %ymm4, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm4, %ymm4
    vpsraw $15, %ymm4, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm4, %ymm4
    vmovdqu %ymm4, 384(%rdi)
    vpmulhw %ymm13, %ymm5, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm5, %ymm5
    vpsraw $15, %ymm5, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm5, %ymm5
    vmovdqu %ymm5, 416(%rdi)
    vpmulhw %ymm13, %ymm6, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm6, %ymm6
    vpsraw $15, %ymm6, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm6, %ymm6
    vmovdqu %ymm6, 448(%rdi)
    vpmulhw %ymm13, %ymm7, %ymm10
    vpaddw %ymm14, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm7, %ymm7
    vpsraw $15, %ymm7, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm7, %ymm7
    vmovdqu %ymm7, 480(%rdi)
    vpxor %ymm0, %ymm0, %ymm0
    vpxor %ymm1, %ymm1, %ymm1
    vpxor %ymm2, %ymm2, %ymm2
    vpxor %ymm3, %ymm3, %ymm3
    vpxor %ymm4, %ymm4, %ymm4
    vpxor %ymm5, %ymm5, %ymm5
    vpxor %ymm6, %ymm6, %ymm6
    vpxor %ymm7, %ymm7, %ymm7
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm9, %ymm9, %ymm9
    vpxor %ymm10, %ymm10, %ymm10
    vpxor %ymm11, %ymm11, %ymm11
    vpxor %ymm12, %ymm12, %ymm12
    vpxor %ymm13, %ymm13, %ymm13
    vpxor %ymm14, %ymm14, %ymm14
    vpxor %ymm15, %ymm15, %ymm15
#if defined(_WIN64)
    vmovdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    vmovdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    vmovdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    vmovdqu 64(%rsp), %xmm9
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    vmovdqu 80(%rsp), %xmm10
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    vmovdqu 96(%rsp), %xmm11
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    vmovdqu 112(%rsp), %xmm12
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    vmovdqu 128(%rsp), %xmm13
    movq $0, 128(%rsp)
    movq $0, 136(%rsp)
    vmovdqu 144(%rsp), %xmm14
    movq $0, 144(%rsp)
    movq $0, 152(%rsp)
    vmovdqu 160(%rsp), %xmm15
    movq $0, 160(%rsp)
    movq $0, 168(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $184, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_ntt_avx2)

OHQC_OML_FUNC_START(ohqc_oml_ntt_sse41)
#if defined(_WIN64)
    subq $184, %rsp
    movq %rdi, 0(%rsp)
    movdqu %xmm6, 16(%rsp)
    movdqu %xmm7, 32(%rsp)
    movdqu %xmm8, 48(%rsp)
    movdqu %xmm9, 64(%rsp)
    movdqu %xmm10, 80(%rsp)
    movdqu %xmm11, 96(%rsp)
    movdqu %xmm12, 112(%rsp)
    movdqu %xmm13, 128(%rsp)
    movdqu %xmm14, 144(%rsp)
    movdqu %xmm15, 160(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    movdqa 0(%r10), %xmm15
    movdqu 0(%rdi), %xmm0
    movdqu 256(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 0(%rdi)
    movdqu %xmm1, 256(%rdi)
    movdqu 16(%rdi), %xmm0
    movdqu 272(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 16(%rdi)
    movdqu %xmm1, 272(%rdi)
    movdqu 32(%rdi), %xmm0
    movdqu 288(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 32(%rdi)
    movdqu %xmm1, 288(%rdi)
    movdqu 48(%rdi), %xmm0
    movdqu 304(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 48(%rdi)
    movdqu %xmm1, 304(%rdi)
    movdqu 64(%rdi), %xmm0
    movdqu 320(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 64(%rdi)
    movdqu %xmm1, 320(%rdi)
    movdqu 80(%rdi), %xmm0
    movdqu 336(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 80(%rdi)
    movdqu %xmm1, 336(%rdi)
    movdqu 96(%rdi), %xmm0
    movdqu 352(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 96(%rdi)
    movdqu %xmm1, 352(%rdi)
    movdqu 112(%rdi), %xmm0
    movdqu 368(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 112(%rdi)
    movdqu %xmm1, 368(%rdi)
    movdqu 128(%rdi), %xmm0
    movdqu 384(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 128(%rdi)
    movdqu %xmm1, 384(%rdi)
    movdqu 144(%rdi), %xmm0
    movdqu 400(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 144(%rdi)
    movdqu %xmm1, 400(%rdi)
    movdqu 160(%rdi), %xmm0
    movdqu 416(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 160(%rdi)
    movdqu %xmm1, 416(%rdi)
    movdqu 176(%rdi), %xmm0
    movdqu 432(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 176(%rdi)
    movdqu %xmm1, 432(%rdi)
    movdqu 192(%rdi), %xmm0
    movdqu 448(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 192(%rdi)
    movdqu %xmm1, 448(%rdi)
    movdqu 208(%rdi), %xmm0
    movdqu 464(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 208(%rdi)
    movdqu %xmm1, 464(%rdi)
    movdqu 224(%rdi), %xmm0
    movdqu 480(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 224(%rdi)
    movdqu %xmm1, 480(%rdi)
    movdqu 240(%rdi), %xmm0
    movdqu 496(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 240(%rdi)
    movdqu %xmm1, 496(%rdi)
    movdqu 0(%rdi), %xmm0
    movdqu 128(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 0(%rdi)
    movdqu %xmm1, 128(%rdi)
    movdqu 16(%rdi), %xmm0
    movdqu 144(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 16(%rdi)
    movdqu %xmm1, 144(%rdi)
    movdqu 32(%rdi), %xmm0
    movdqu 160(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 32(%rdi)
    movdqu %xmm1, 160(%rdi)
    movdqu 48(%rdi), %xmm0
    movdqu 176(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 48(%rdi)
    movdqu %xmm1, 176(%rdi)
    movdqu 64(%rdi), %xmm0
    movdqu 192(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 64(%rdi)
    movdqu %xmm1, 192(%rdi)
    movdqu 80(%rdi), %xmm0
    movdqu 208(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 80(%rdi)
    movdqu %xmm1, 208(%rdi)
    movdqu 96(%rdi), %xmm0
    movdqu 224(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 96(%rdi)
    movdqu %xmm1, 224(%rdi)
    movdqu 112(%rdi), %xmm0
    movdqu 240(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 112(%rdi)
    movdqu %xmm1, 240(%rdi)
    movdqu 256(%rdi), %xmm0
    movdqu 384(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 256(%rdi)
    movdqu %xmm1, 384(%rdi)
    movdqu 272(%rdi), %xmm0
    movdqu 400(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 272(%rdi)
    movdqu %xmm1, 400(%rdi)
    movdqu 288(%rdi), %xmm0
    movdqu 416(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 288(%rdi)
    movdqu %xmm1, 416(%rdi)
    movdqu 304(%rdi), %xmm0
    movdqu 432(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 304(%rdi)
    movdqu %xmm1, 432(%rdi)
    movdqu 320(%rdi), %xmm0
    movdqu 448(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 320(%rdi)
    movdqu %xmm1, 448(%rdi)
    movdqu 336(%rdi), %xmm0
    movdqu 464(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 336(%rdi)
    movdqu %xmm1, 464(%rdi)
    movdqu 352(%rdi), %xmm0
    movdqu 480(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 352(%rdi)
    movdqu %xmm1, 480(%rdi)
    movdqu 368(%rdi), %xmm0
    movdqu 496(%rdi), %xmm1
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqu %xmm0, 368(%rdi)
    movdqu %xmm1, 496(%rdi)
    movdqa 128(%r10), %xmm14
    movdqa 192(%r10), %xmm13
    movdqu 0(%rdi), %xmm0
    movdqu 16(%rdi), %xmm1
    movdqu 32(%rdi), %xmm2
    movdqu 48(%rdi), %xmm3
    movdqu 64(%rdi), %xmm4
    movdqu 80(%rdi), %xmm5
    movdqu 96(%rdi), %xmm6
    movdqu 112(%rdi), %xmm7
    movdqa %xmm4, %xmm8
    movdqa %xmm4, %xmm9
    pmullw 1328(%r10), %xmm8
    pmulhw 1312(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm4
    psubw %xmm9, %xmm4
    paddw %xmm9, %xmm0
    movdqa %xmm5, %xmm8
    movdqa %xmm5, %xmm9
    pmullw 1328(%r10), %xmm8
    pmulhw 1312(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm1, %xmm5
    psubw %xmm9, %xmm5
    paddw %xmm9, %xmm1
    movdqa %xmm6, %xmm8
    movdqa %xmm6, %xmm9
    pmullw 1328(%r10), %xmm8
    pmulhw 1312(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm2, %xmm6
    psubw %xmm9, %xmm6
    paddw %xmm9, %xmm2
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 1328(%r10), %xmm8
    pmulhw 1312(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm3, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm3
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1456(%r10), %xmm8
    pmulhw 1440(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm2
    psubw %xmm9, %xmm2
    paddw %xmm9, %xmm0
    movdqa %xmm3, %xmm8
    movdqa %xmm3, %xmm9
    pmullw 1456(%r10), %xmm8
    pmulhw 1440(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm1, %xmm3
    psubw %xmm9, %xmm3
    paddw %xmm9, %xmm1
    movdqa %xmm6, %xmm8
    movdqa %xmm6, %xmm9
    pmullw 1488(%r10), %xmm8
    pmulhw 1472(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm4, %xmm6
    psubw %xmm9, %xmm6
    paddw %xmm9, %xmm4
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 1488(%r10), %xmm8
    pmulhw 1472(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm5, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm5
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1712(%r10), %xmm8
    pmulhw 1696(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqa %xmm3, %xmm8
    movdqa %xmm3, %xmm9
    pmullw 1744(%r10), %xmm8
    pmulhw 1728(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm2, %xmm3
    psubw %xmm9, %xmm3
    paddw %xmm9, %xmm2
    movdqa %xmm5, %xmm8
    movdqa %xmm5, %xmm9
    pmullw 1776(%r10), %xmm8
    pmulhw 1760(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm4, %xmm5
    psubw %xmm9, %xmm5
    paddw %xmm9, %xmm4
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 1808(%r10), %xmm8
    pmulhw 1792(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm6, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm6
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm11
    punpckhqdq %xmm1, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2224(%r10), %xmm8
    pmulhw 2208(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm0
    punpcklqdq %xmm11, %xmm0
    movdqa %xmm10, %xmm1
    punpckhqdq %xmm11, %xmm1
    movdqa %xmm2, %xmm10
    punpcklqdq %xmm3, %xmm10
    movdqa %xmm2, %xmm11
    punpckhqdq %xmm3, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2256(%r10), %xmm8
    pmulhw 2240(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm2
    punpcklqdq %xmm11, %xmm2
    movdqa %xmm10, %xmm3
    punpckhqdq %xmm11, %xmm3
    movdqa %xmm4, %xmm10
    punpcklqdq %xmm5, %xmm10
    movdqa %xmm4, %xmm11
    punpckhqdq %xmm5, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2288(%r10), %xmm8
    pmulhw 2272(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm4
    punpcklqdq %xmm11, %xmm4
    movdqa %xmm10, %xmm5
    punpckhqdq %xmm11, %xmm5
    movdqa %xmm6, %xmm10
    punpcklqdq %xmm7, %xmm10
    movdqa %xmm6, %xmm11
    punpckhqdq %xmm7, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2320(%r10), %xmm8
    pmulhw 2304(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm6
    punpcklqdq %xmm11, %xmm6
    movdqa %xmm10, %xmm7
    punpckhqdq %xmm11, %xmm7
    movdqa %xmm0, %xmm12
    punpckldq %xmm1, %xmm12
    movdqa %xmm0, %xmm8
    punpckhdq %xmm1, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2736(%r10), %xmm8
    pmulhw 2720(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm0
    punpcklqdq %xmm8, %xmm0
    movdqa %xmm12, %xmm1
    punpckhqdq %xmm8, %xmm1
    movdqa %xmm2, %xmm12
    punpckldq %xmm3, %xmm12
    movdqa %xmm2, %xmm8
    punpckhdq %xmm3, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2768(%r10), %xmm8
    pmulhw 2752(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm2
    punpcklqdq %xmm8, %xmm2
    movdqa %xmm12, %xmm3
    punpckhqdq %xmm8, %xmm3
    movdqa %xmm4, %xmm12
    punpckldq %xmm5, %xmm12
    movdqa %xmm4, %xmm8
    punpckhdq %xmm5, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2800(%r10), %xmm8
    pmulhw 2784(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm4
    punpcklqdq %xmm8, %xmm4
    movdqa %xmm12, %xmm5
    punpckhqdq %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    punpckldq %xmm7, %xmm12
    movdqa %xmm6, %xmm8
    punpckhdq %xmm7, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2832(%r10), %xmm8
    pmulhw 2816(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm6
    punpcklqdq %xmm8, %xmm6
    movdqa %xmm12, %xmm7
    punpckhqdq %xmm8, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqa %xmm0, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm0
    movdqu %xmm0, 0(%rdi)
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm1, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm1
    movdqu %xmm1, 16(%rdi)
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm2, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm2
    movdqu %xmm2, 32(%rdi)
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 48(%rdi)
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 64(%rdi)
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm5, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm5
    movdqu %xmm5, 80(%rdi)
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm6, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm6
    movdqu %xmm6, 96(%rdi)
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm7, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm7
    movdqu %xmm7, 112(%rdi)
    movdqu 128(%rdi), %xmm0
    movdqu 144(%rdi), %xmm1
    movdqu 160(%rdi), %xmm2
    movdqu 176(%rdi), %xmm3
    movdqu 192(%rdi), %xmm4
    movdqu 208(%rdi), %xmm5
    movdqu 224(%rdi), %xmm6
    movdqu 240(%rdi), %xmm7
    movdqa %xmm4, %xmm8
    movdqa %xmm4, %xmm9
    pmullw 1360(%r10), %xmm8
    pmulhw 1344(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm4
    psubw %xmm9, %xmm4
    paddw %xmm9, %xmm0
    movdqa %xmm5, %xmm8
    movdqa %xmm5, %xmm9
    pmullw 1360(%r10), %xmm8
    pmulhw 1344(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm1, %xmm5
    psubw %xmm9, %xmm5
    paddw %xmm9, %xmm1
    movdqa %xmm6, %xmm8
    movdqa %xmm6, %xmm9
    pmullw 1360(%r10), %xmm8
    pmulhw 1344(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm2, %xmm6
    psubw %xmm9, %xmm6
    paddw %xmm9, %xmm2
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 1360(%r10), %xmm8
    pmulhw 1344(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm3, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm3
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1520(%r10), %xmm8
    pmulhw 1504(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm2
    psubw %xmm9, %xmm2
    paddw %xmm9, %xmm0
    movdqa %xmm3, %xmm8
    movdqa %xmm3, %xmm9
    pmullw 1520(%r10), %xmm8
    pmulhw 1504(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm1, %xmm3
    psubw %xmm9, %xmm3
    paddw %xmm9, %xmm1
    movdqa %xmm6, %xmm8
    movdqa %xmm6, %xmm9
    pmullw 1552(%r10), %xmm8
    pmulhw 1536(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm4, %xmm6
    psubw %xmm9, %xmm6
    paddw %xmm9, %xmm4
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 1552(%r10), %xmm8
    pmulhw 1536(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm5, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm5
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1840(%r10), %xmm8
    pmulhw 1824(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqa %xmm3, %xmm8
    movdqa %xmm3, %xmm9
    pmullw 1872(%r10), %xmm8
    pmulhw 1856(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm2, %xmm3
    psubw %xmm9, %xmm3
    paddw %xmm9, %xmm2
    movdqa %xmm5, %xmm8
    movdqa %xmm5, %xmm9
    pmullw 1904(%r10), %xmm8
    pmulhw 1888(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm4, %xmm5
    psubw %xmm9, %xmm5
    paddw %xmm9, %xmm4
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 1936(%r10), %xmm8
    pmulhw 1920(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm6, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm6
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm11
    punpckhqdq %xmm1, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2352(%r10), %xmm8
    pmulhw 2336(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm0
    punpcklqdq %xmm11, %xmm0
    movdqa %xmm10, %xmm1
    punpckhqdq %xmm11, %xmm1
    movdqa %xmm2, %xmm10
    punpcklqdq %xmm3, %xmm10
    movdqa %xmm2, %xmm11
    punpckhqdq %xmm3, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2384(%r10), %xmm8
    pmulhw 2368(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm2
    punpcklqdq %xmm11, %xmm2
    movdqa %xmm10, %xmm3
    punpckhqdq %xmm11, %xmm3
    movdqa %xmm4, %xmm10
    punpcklqdq %xmm5, %xmm10
    movdqa %xmm4, %xmm11
    punpckhqdq %xmm5, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2416(%r10), %xmm8
    pmulhw 2400(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm4
    punpcklqdq %xmm11, %xmm4
    movdqa %xmm10, %xmm5
    punpckhqdq %xmm11, %xmm5
    movdqa %xmm6, %xmm10
    punpcklqdq %xmm7, %xmm10
    movdqa %xmm6, %xmm11
    punpckhqdq %xmm7, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2448(%r10), %xmm8
    pmulhw 2432(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm6
    punpcklqdq %xmm11, %xmm6
    movdqa %xmm10, %xmm7
    punpckhqdq %xmm11, %xmm7
    movdqa %xmm0, %xmm12
    punpckldq %xmm1, %xmm12
    movdqa %xmm0, %xmm8
    punpckhdq %xmm1, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2864(%r10), %xmm8
    pmulhw 2848(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm0
    punpcklqdq %xmm8, %xmm0
    movdqa %xmm12, %xmm1
    punpckhqdq %xmm8, %xmm1
    movdqa %xmm2, %xmm12
    punpckldq %xmm3, %xmm12
    movdqa %xmm2, %xmm8
    punpckhdq %xmm3, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2896(%r10), %xmm8
    pmulhw 2880(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm2
    punpcklqdq %xmm8, %xmm2
    movdqa %xmm12, %xmm3
    punpckhqdq %xmm8, %xmm3
    movdqa %xmm4, %xmm12
    punpckldq %xmm5, %xmm12
    movdqa %xmm4, %xmm8
    punpckhdq %xmm5, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2928(%r10), %xmm8
    pmulhw 2912(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm4
    punpcklqdq %xmm8, %xmm4
    movdqa %xmm12, %xmm5
    punpckhqdq %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    punpckldq %xmm7, %xmm12
    movdqa %xmm6, %xmm8
    punpckhdq %xmm7, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2960(%r10), %xmm8
    pmulhw 2944(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm6
    punpcklqdq %xmm8, %xmm6
    movdqa %xmm12, %xmm7
    punpckhqdq %xmm8, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqa %xmm0, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm0
    movdqu %xmm0, 128(%rdi)
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm1, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm1
    movdqu %xmm1, 144(%rdi)
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm2, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm2
    movdqu %xmm2, 160(%rdi)
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 176(%rdi)
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 192(%rdi)
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm5, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm5
    movdqu %xmm5, 208(%rdi)
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm6, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm6
    movdqu %xmm6, 224(%rdi)
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm7, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm7
    movdqu %xmm7, 240(%rdi)
    movdqu 256(%rdi), %xmm0
    movdqu 272(%rdi), %xmm1
    movdqu 288(%rdi), %xmm2
    movdqu 304(%rdi), %xmm3
    movdqu 320(%rdi), %xmm4
    movdqu 336(%rdi), %xmm5
    movdqu 352(%rdi), %xmm6
    movdqu 368(%rdi), %xmm7
    movdqa %xmm4, %xmm8
    movdqa %xmm4, %xmm9
    pmullw 1392(%r10), %xmm8
    pmulhw 1376(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm4
    psubw %xmm9, %xmm4
    paddw %xmm9, %xmm0
    movdqa %xmm5, %xmm8
    movdqa %xmm5, %xmm9
    pmullw 1392(%r10), %xmm8
    pmulhw 1376(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm1, %xmm5
    psubw %xmm9, %xmm5
    paddw %xmm9, %xmm1
    movdqa %xmm6, %xmm8
    movdqa %xmm6, %xmm9
    pmullw 1392(%r10), %xmm8
    pmulhw 1376(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm2, %xmm6
    psubw %xmm9, %xmm6
    paddw %xmm9, %xmm2
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 1392(%r10), %xmm8
    pmulhw 1376(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm3, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm3
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1584(%r10), %xmm8
    pmulhw 1568(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm2
    psubw %xmm9, %xmm2
    paddw %xmm9, %xmm0
    movdqa %xmm3, %xmm8
    movdqa %xmm3, %xmm9
    pmullw 1584(%r10), %xmm8
    pmulhw 1568(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm1, %xmm3
    psubw %xmm9, %xmm3
    paddw %xmm9, %xmm1
    movdqa %xmm6, %xmm8
    movdqa %xmm6, %xmm9
    pmullw 1616(%r10), %xmm8
    pmulhw 1600(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm4, %xmm6
    psubw %xmm9, %xmm6
    paddw %xmm9, %xmm4
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 1616(%r10), %xmm8
    pmulhw 1600(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm5, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm5
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 1968(%r10), %xmm8
    pmulhw 1952(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqa %xmm3, %xmm8
    movdqa %xmm3, %xmm9
    pmullw 2000(%r10), %xmm8
    pmulhw 1984(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm2, %xmm3
    psubw %xmm9, %xmm3
    paddw %xmm9, %xmm2
    movdqa %xmm5, %xmm8
    movdqa %xmm5, %xmm9
    pmullw 2032(%r10), %xmm8
    pmulhw 2016(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm4, %xmm5
    psubw %xmm9, %xmm5
    paddw %xmm9, %xmm4
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 2064(%r10), %xmm8
    pmulhw 2048(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm6, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm6
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm11
    punpckhqdq %xmm1, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2480(%r10), %xmm8
    pmulhw 2464(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm0
    punpcklqdq %xmm11, %xmm0
    movdqa %xmm10, %xmm1
    punpckhqdq %xmm11, %xmm1
    movdqa %xmm2, %xmm10
    punpcklqdq %xmm3, %xmm10
    movdqa %xmm2, %xmm11
    punpckhqdq %xmm3, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2512(%r10), %xmm8
    pmulhw 2496(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm2
    punpcklqdq %xmm11, %xmm2
    movdqa %xmm10, %xmm3
    punpckhqdq %xmm11, %xmm3
    movdqa %xmm4, %xmm10
    punpcklqdq %xmm5, %xmm10
    movdqa %xmm4, %xmm11
    punpckhqdq %xmm5, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2544(%r10), %xmm8
    pmulhw 2528(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm4
    punpcklqdq %xmm11, %xmm4
    movdqa %xmm10, %xmm5
    punpckhqdq %xmm11, %xmm5
    movdqa %xmm6, %xmm10
    punpcklqdq %xmm7, %xmm10
    movdqa %xmm6, %xmm11
    punpckhqdq %xmm7, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2576(%r10), %xmm8
    pmulhw 2560(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm6
    punpcklqdq %xmm11, %xmm6
    movdqa %xmm10, %xmm7
    punpckhqdq %xmm11, %xmm7
    movdqa %xmm0, %xmm12
    punpckldq %xmm1, %xmm12
    movdqa %xmm0, %xmm8
    punpckhdq %xmm1, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2992(%r10), %xmm8
    pmulhw 2976(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm0
    punpcklqdq %xmm8, %xmm0
    movdqa %xmm12, %xmm1
    punpckhqdq %xmm8, %xmm1
    movdqa %xmm2, %xmm12
    punpckldq %xmm3, %xmm12
    movdqa %xmm2, %xmm8
    punpckhdq %xmm3, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 3024(%r10), %xmm8
    pmulhw 3008(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm2
    punpcklqdq %xmm8, %xmm2
    movdqa %xmm12, %xmm3
    punpckhqdq %xmm8, %xmm3
    movdqa %xmm4, %xmm12
    punpckldq %xmm5, %xmm12
    movdqa %xmm4, %xmm8
    punpckhdq %xmm5, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 3056(%r10), %xmm8
    pmulhw 3040(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm4
    punpcklqdq %xmm8, %xmm4
    movdqa %xmm12, %xmm5
    punpckhqdq %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    punpckldq %xmm7, %xmm12
    movdqa %xmm6, %xmm8
    punpckhdq %xmm7, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 3088(%r10), %xmm8
    pmulhw 3072(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm6
    punpcklqdq %xmm8, %xmm6
    movdqa %xmm12, %xmm7
    punpckhqdq %xmm8, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqa %xmm0, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm0
    movdqu %xmm0, 256(%rdi)
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm1, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm1
    movdqu %xmm1, 272(%rdi)
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm2, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm2
    movdqu %xmm2, 288(%rdi)
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 304(%rdi)
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 320(%rdi)
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm5, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm5
    movdqu %xmm5, 336(%rdi)
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm6, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm6
    movdqu %xmm6, 352(%rdi)
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm7, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm7
    movdqu %xmm7, 368(%rdi)
    movdqu 384(%rdi), %xmm0
    movdqu 400(%rdi), %xmm1
    movdqu 416(%rdi), %xmm2
    movdqu 432(%rdi), %xmm3
    movdqu 448(%rdi), %xmm4
    movdqu 464(%rdi), %xmm5
    movdqu 480(%rdi), %xmm6
    movdqu 496(%rdi), %xmm7
    movdqa %xmm4, %xmm8
    movdqa %xmm4, %xmm9
    pmullw 1424(%r10), %xmm8
    pmulhw 1408(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm4
    psubw %xmm9, %xmm4
    paddw %xmm9, %xmm0
    movdqa %xmm5, %xmm8
    movdqa %xmm5, %xmm9
    pmullw 1424(%r10), %xmm8
    pmulhw 1408(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm1, %xmm5
    psubw %xmm9, %xmm5
    paddw %xmm9, %xmm1
    movdqa %xmm6, %xmm8
    movdqa %xmm6, %xmm9
    pmullw 1424(%r10), %xmm8
    pmulhw 1408(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm2, %xmm6
    psubw %xmm9, %xmm6
    paddw %xmm9, %xmm2
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 1424(%r10), %xmm8
    pmulhw 1408(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm3, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm3
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1648(%r10), %xmm8
    pmulhw 1632(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm2
    psubw %xmm9, %xmm2
    paddw %xmm9, %xmm0
    movdqa %xmm3, %xmm8
    movdqa %xmm3, %xmm9
    pmullw 1648(%r10), %xmm8
    pmulhw 1632(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm1, %xmm3
    psubw %xmm9, %xmm3
    paddw %xmm9, %xmm1
    movdqa %xmm6, %xmm8
    movdqa %xmm6, %xmm9
    pmullw 1680(%r10), %xmm8
    pmulhw 1664(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm4, %xmm6
    psubw %xmm9, %xmm6
    paddw %xmm9, %xmm4
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 1680(%r10), %xmm8
    pmulhw 1664(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm5, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm5
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm9
    pmullw 2096(%r10), %xmm8
    pmulhw 2080(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm0, %xmm1
    psubw %xmm9, %xmm1
    paddw %xmm9, %xmm0
    movdqa %xmm3, %xmm8
    movdqa %xmm3, %xmm9
    pmullw 2128(%r10), %xmm8
    pmulhw 2112(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm2, %xmm3
    psubw %xmm9, %xmm3
    paddw %xmm9, %xmm2
    movdqa %xmm5, %xmm8
    movdqa %xmm5, %xmm9
    pmullw 2160(%r10), %xmm8
    pmulhw 2144(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm4, %xmm5
    psubw %xmm9, %xmm5
    paddw %xmm9, %xmm4
    movdqa %xmm7, %xmm8
    movdqa %xmm7, %xmm9
    pmullw 2192(%r10), %xmm8
    pmulhw 2176(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm6, %xmm7
    psubw %xmm9, %xmm7
    paddw %xmm9, %xmm6
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm11
    punpckhqdq %xmm1, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2608(%r10), %xmm8
    pmulhw 2592(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm0
    punpcklqdq %xmm11, %xmm0
    movdqa %xmm10, %xmm1
    punpckhqdq %xmm11, %xmm1
    movdqa %xmm2, %xmm10
    punpcklqdq %xmm3, %xmm10
    movdqa %xmm2, %xmm11
    punpckhqdq %xmm3, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2640(%r10), %xmm8
    pmulhw 2624(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm2
    punpcklqdq %xmm11, %xmm2
    movdqa %xmm10, %xmm3
    punpckhqdq %xmm11, %xmm3
    movdqa %xmm4, %xmm10
    punpcklqdq %xmm5, %xmm10
    movdqa %xmm4, %xmm11
    punpckhqdq %xmm5, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2672(%r10), %xmm8
    pmulhw 2656(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm4
    punpcklqdq %xmm11, %xmm4
    movdqa %xmm10, %xmm5
    punpckhqdq %xmm11, %xmm5
    movdqa %xmm6, %xmm10
    punpcklqdq %xmm7, %xmm10
    movdqa %xmm6, %xmm11
    punpckhqdq %xmm7, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 2704(%r10), %xmm8
    pmulhw 2688(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm6
    punpcklqdq %xmm11, %xmm6
    movdqa %xmm10, %xmm7
    punpckhqdq %xmm11, %xmm7
    movdqa %xmm0, %xmm12
    punpckldq %xmm1, %xmm12
    movdqa %xmm0, %xmm8
    punpckhdq %xmm1, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 3120(%r10), %xmm8
    pmulhw 3104(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm0
    punpcklqdq %xmm8, %xmm0
    movdqa %xmm12, %xmm1
    punpckhqdq %xmm8, %xmm1
    movdqa %xmm2, %xmm12
    punpckldq %xmm3, %xmm12
    movdqa %xmm2, %xmm8
    punpckhdq %xmm3, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 3152(%r10), %xmm8
    pmulhw 3136(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm2
    punpcklqdq %xmm8, %xmm2
    movdqa %xmm12, %xmm3
    punpckhqdq %xmm8, %xmm3
    movdqa %xmm4, %xmm12
    punpckldq %xmm5, %xmm12
    movdqa %xmm4, %xmm8
    punpckhdq %xmm5, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 3184(%r10), %xmm8
    pmulhw 3168(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm4
    punpcklqdq %xmm8, %xmm4
    movdqa %xmm12, %xmm5
    punpckhqdq %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    punpckldq %xmm7, %xmm12
    movdqa %xmm6, %xmm8
    punpckhdq %xmm7, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm8
    movdqa %xmm11, %xmm9
    pmullw 3216(%r10), %xmm8
    pmulhw 3200(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqa %xmm10, %xmm11
    psubw %xmm9, %xmm11
    paddw %xmm9, %xmm10
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm6
    punpcklqdq %xmm8, %xmm6
    movdqa %xmm12, %xmm7
    punpckhqdq %xmm8, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqa %xmm0, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm0
    movdqu %xmm0, 384(%rdi)
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm1, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm1
    movdqu %xmm1, 400(%rdi)
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm2, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm2
    movdqu %xmm2, 416(%rdi)
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 432(%rdi)
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 448(%rdi)
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm5, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm5
    movdqu %xmm5, 464(%rdi)
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm6, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm6
    movdqu %xmm6, 480(%rdi)
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm7, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm7
    movdqu %xmm7, 496(%rdi)
    pxor %xmm0, %xmm0
    pxor %xmm1, %xmm1
    pxor %xmm2, %xmm2
    pxor %xmm3, %xmm3
    pxor %xmm4, %xmm4
    pxor %xmm5, %xmm5
    pxor %xmm6, %xmm6
    pxor %xmm7, %xmm7
    pxor %xmm8, %xmm8
    pxor %xmm9, %xmm9
    pxor %xmm10, %xmm10
    pxor %xmm11, %xmm11
    pxor %xmm12, %xmm12
    pxor %xmm13, %xmm13
    pxor %xmm14, %xmm14
    pxor %xmm15, %xmm15
#if defined(_WIN64)
    movdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    movdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    movdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    movdqu 64(%rsp), %xmm9
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    movdqu 80(%rsp), %xmm10
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    movdqu 96(%rsp), %xmm11
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    movdqu 112(%rsp), %xmm12
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    movdqu 128(%rsp), %xmm13
    movq $0, 128(%rsp)
    movq $0, 136(%rsp)
    movdqu 144(%rsp), %xmm14
    movq $0, 144(%rsp)
    movq $0, 152(%rsp)
    movdqu 160(%rsp), %xmm15
    movq $0, 160(%rsp)
    movq $0, 168(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $184, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_ntt_sse41)

OHQC_OML_FUNC_START(ohqc_oml_invntt_avx512)
#if defined(_WIN64)
    subq $8, %rsp
    movq %rdi, 0(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa64 0(%r10), %ymm0
    vmovdqu64 0(%rdi), %ymm16
    vmovdqu64 32(%rdi), %ymm17
    vmovdqu64 64(%rdi), %ymm18
    vmovdqu64 96(%rdi), %ymm19
    vmovdqu64 128(%rdi), %ymm20
    vmovdqu64 160(%rdi), %ymm21
    vmovdqu64 192(%rdi), %ymm22
    vmovdqu64 224(%rdi), %ymm23
    vmovdqu64 256(%rdi), %ymm24
    vmovdqu64 288(%rdi), %ymm25
    vmovdqu64 320(%rdi), %ymm26
    vmovdqu64 352(%rdi), %ymm27
    vmovdqu64 384(%rdi), %ymm28
    vmovdqu64 416(%rdi), %ymm29
    vmovdqu64 448(%rdi), %ymm30
    vmovdqu64 480(%rdi), %ymm31
    vpunpckldq %ymm17, %ymm16, %ymm3
    vpunpckhdq %ymm17, %ymm16, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vpsubw %ymm1, %ymm2, %ymm16
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7264(%r10), %ymm3
    vmovdqa64 7296(%r10), %ymm4
    vpmullw %ymm4, %ymm16, %ymm5
    vpmulhw %ymm3, %ymm16, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm16
    vpunpckhqdq %ymm4, %ymm3, %ymm17
    vpunpckldq %ymm19, %ymm18, %ymm3
    vpunpckhdq %ymm19, %ymm18, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vpsubw %ymm1, %ymm2, %ymm18
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7328(%r10), %ymm3
    vmovdqa64 7360(%r10), %ymm4
    vpmullw %ymm4, %ymm18, %ymm5
    vpmulhw %ymm3, %ymm18, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm18
    vpunpckhqdq %ymm4, %ymm3, %ymm19
    vpunpckldq %ymm21, %ymm20, %ymm3
    vpunpckhdq %ymm21, %ymm20, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vpsubw %ymm1, %ymm2, %ymm20
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7392(%r10), %ymm3
    vmovdqa64 7424(%r10), %ymm4
    vpmullw %ymm4, %ymm20, %ymm5
    vpmulhw %ymm3, %ymm20, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm20
    vpunpckhqdq %ymm4, %ymm3, %ymm21
    vpunpckldq %ymm23, %ymm22, %ymm3
    vpunpckhdq %ymm23, %ymm22, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vpsubw %ymm1, %ymm2, %ymm22
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7456(%r10), %ymm3
    vmovdqa64 7488(%r10), %ymm4
    vpmullw %ymm4, %ymm22, %ymm5
    vpmulhw %ymm3, %ymm22, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm22
    vpunpckhqdq %ymm4, %ymm3, %ymm23
    vpunpckldq %ymm25, %ymm24, %ymm3
    vpunpckhdq %ymm25, %ymm24, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vpsubw %ymm1, %ymm2, %ymm24
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7520(%r10), %ymm3
    vmovdqa64 7552(%r10), %ymm4
    vpmullw %ymm4, %ymm24, %ymm5
    vpmulhw %ymm3, %ymm24, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm24
    vpunpckhqdq %ymm4, %ymm3, %ymm25
    vpunpckldq %ymm27, %ymm26, %ymm3
    vpunpckhdq %ymm27, %ymm26, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vpsubw %ymm1, %ymm2, %ymm26
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7584(%r10), %ymm3
    vmovdqa64 7616(%r10), %ymm4
    vpmullw %ymm4, %ymm26, %ymm5
    vpmulhw %ymm3, %ymm26, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm26
    vpunpckhqdq %ymm4, %ymm3, %ymm27
    vpunpckldq %ymm29, %ymm28, %ymm3
    vpunpckhdq %ymm29, %ymm28, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vpsubw %ymm1, %ymm2, %ymm28
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7648(%r10), %ymm3
    vmovdqa64 7680(%r10), %ymm4
    vpmullw %ymm4, %ymm28, %ymm5
    vpmulhw %ymm3, %ymm28, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm28
    vpunpckhqdq %ymm4, %ymm3, %ymm29
    vpunpckldq %ymm31, %ymm30, %ymm3
    vpunpckhdq %ymm31, %ymm30, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm1
    vpunpckhqdq %ymm4, %ymm3, %ymm2
    vpsubw %ymm1, %ymm2, %ymm30
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7712(%r10), %ymm3
    vmovdqa64 7744(%r10), %ymm4
    vpmullw %ymm4, %ymm30, %ymm5
    vpmulhw %ymm3, %ymm30, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpckldq %ymm2, %ymm1, %ymm3
    vpunpckhdq %ymm2, %ymm1, %ymm4
    vpunpcklqdq %ymm4, %ymm3, %ymm30
    vpunpckhqdq %ymm4, %ymm3, %ymm31
    vpunpcklqdq %ymm17, %ymm16, %ymm1
    vpunpckhqdq %ymm17, %ymm16, %ymm2
    vpsubw %ymm1, %ymm2, %ymm16
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7776(%r10), %ymm3
    vmovdqa64 7808(%r10), %ymm4
    vpmullw %ymm4, %ymm16, %ymm5
    vpmulhw %ymm3, %ymm16, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpcklqdq %ymm2, %ymm1, %ymm16
    vpunpckhqdq %ymm2, %ymm1, %ymm17
    vpunpcklqdq %ymm19, %ymm18, %ymm1
    vpunpckhqdq %ymm19, %ymm18, %ymm2
    vpsubw %ymm1, %ymm2, %ymm18
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7840(%r10), %ymm3
    vmovdqa64 7872(%r10), %ymm4
    vpmullw %ymm4, %ymm18, %ymm5
    vpmulhw %ymm3, %ymm18, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpcklqdq %ymm2, %ymm1, %ymm18
    vpunpckhqdq %ymm2, %ymm1, %ymm19
    vpunpcklqdq %ymm21, %ymm20, %ymm1
    vpunpckhqdq %ymm21, %ymm20, %ymm2
    vpsubw %ymm1, %ymm2, %ymm20
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7904(%r10), %ymm3
    vmovdqa64 7936(%r10), %ymm4
    vpmullw %ymm4, %ymm20, %ymm5
    vpmulhw %ymm3, %ymm20, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpcklqdq %ymm2, %ymm1, %ymm20
    vpunpckhqdq %ymm2, %ymm1, %ymm21
    vpunpcklqdq %ymm23, %ymm22, %ymm1
    vpunpckhqdq %ymm23, %ymm22, %ymm2
    vpsubw %ymm1, %ymm2, %ymm22
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 7968(%r10), %ymm3
    vmovdqa64 8000(%r10), %ymm4
    vpmullw %ymm4, %ymm22, %ymm5
    vpmulhw %ymm3, %ymm22, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpcklqdq %ymm2, %ymm1, %ymm22
    vpunpckhqdq %ymm2, %ymm1, %ymm23
    vpunpcklqdq %ymm25, %ymm24, %ymm1
    vpunpckhqdq %ymm25, %ymm24, %ymm2
    vpsubw %ymm1, %ymm2, %ymm24
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8032(%r10), %ymm3
    vmovdqa64 8064(%r10), %ymm4
    vpmullw %ymm4, %ymm24, %ymm5
    vpmulhw %ymm3, %ymm24, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpcklqdq %ymm2, %ymm1, %ymm24
    vpunpckhqdq %ymm2, %ymm1, %ymm25
    vpunpcklqdq %ymm27, %ymm26, %ymm1
    vpunpckhqdq %ymm27, %ymm26, %ymm2
    vpsubw %ymm1, %ymm2, %ymm26
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8096(%r10), %ymm3
    vmovdqa64 8128(%r10), %ymm4
    vpmullw %ymm4, %ymm26, %ymm5
    vpmulhw %ymm3, %ymm26, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpcklqdq %ymm2, %ymm1, %ymm26
    vpunpckhqdq %ymm2, %ymm1, %ymm27
    vpunpcklqdq %ymm29, %ymm28, %ymm1
    vpunpckhqdq %ymm29, %ymm28, %ymm2
    vpsubw %ymm1, %ymm2, %ymm28
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8160(%r10), %ymm3
    vmovdqa64 8192(%r10), %ymm4
    vpmullw %ymm4, %ymm28, %ymm5
    vpmulhw %ymm3, %ymm28, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpcklqdq %ymm2, %ymm1, %ymm28
    vpunpckhqdq %ymm2, %ymm1, %ymm29
    vpunpcklqdq %ymm31, %ymm30, %ymm1
    vpunpckhqdq %ymm31, %ymm30, %ymm2
    vpsubw %ymm1, %ymm2, %ymm30
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8224(%r10), %ymm3
    vmovdqa64 8256(%r10), %ymm4
    vpmullw %ymm4, %ymm30, %ymm5
    vpmulhw %ymm3, %ymm30, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vpunpcklqdq %ymm2, %ymm1, %ymm30
    vpunpckhqdq %ymm2, %ymm1, %ymm31
    vmovdqa64 128(%r10), %ymm3
    vmovdqa64 192(%r10), %ymm4
    vpmulhw %ymm3, %ymm16, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm16, %ymm16
    vpmulhw %ymm3, %ymm17, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm17, %ymm17
    vpmulhw %ymm3, %ymm18, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm18, %ymm18
    vpmulhw %ymm3, %ymm19, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm19, %ymm19
    vpmulhw %ymm3, %ymm20, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm20, %ymm20
    vpmulhw %ymm3, %ymm21, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm21, %ymm21
    vpmulhw %ymm3, %ymm22, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm22, %ymm22
    vpmulhw %ymm3, %ymm23, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm23, %ymm23
    vpmulhw %ymm3, %ymm24, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm24, %ymm24
    vpmulhw %ymm3, %ymm25, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm25, %ymm25
    vpmulhw %ymm3, %ymm26, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm26, %ymm26
    vpmulhw %ymm3, %ymm27, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm27, %ymm27
    vpmulhw %ymm3, %ymm28, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm28, %ymm28
    vpmulhw %ymm3, %ymm29, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm29, %ymm29
    vpmulhw %ymm3, %ymm30, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm30, %ymm30
    vpmulhw %ymm3, %ymm31, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm31, %ymm31
    vshufi64x2 $0x00, %ymm17, %ymm16, %ymm1
    vshufi64x2 $0x03, %ymm17, %ymm16, %ymm2
    vpsubw %ymm1, %ymm2, %ymm16
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8288(%r10), %ymm3
    vmovdqa64 8320(%r10), %ymm4
    vpmullw %ymm4, %ymm16, %ymm5
    vpmulhw %ymm3, %ymm16, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm16
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm17
    vshufi64x2 $0x00, %ymm19, %ymm18, %ymm1
    vshufi64x2 $0x03, %ymm19, %ymm18, %ymm2
    vpsubw %ymm1, %ymm2, %ymm18
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8352(%r10), %ymm3
    vmovdqa64 8384(%r10), %ymm4
    vpmullw %ymm4, %ymm18, %ymm5
    vpmulhw %ymm3, %ymm18, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm18
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm19
    vshufi64x2 $0x00, %ymm21, %ymm20, %ymm1
    vshufi64x2 $0x03, %ymm21, %ymm20, %ymm2
    vpsubw %ymm1, %ymm2, %ymm20
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8416(%r10), %ymm3
    vmovdqa64 8448(%r10), %ymm4
    vpmullw %ymm4, %ymm20, %ymm5
    vpmulhw %ymm3, %ymm20, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm20
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm21
    vshufi64x2 $0x00, %ymm23, %ymm22, %ymm1
    vshufi64x2 $0x03, %ymm23, %ymm22, %ymm2
    vpsubw %ymm1, %ymm2, %ymm22
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8480(%r10), %ymm3
    vmovdqa64 8512(%r10), %ymm4
    vpmullw %ymm4, %ymm22, %ymm5
    vpmulhw %ymm3, %ymm22, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm22
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm23
    vshufi64x2 $0x00, %ymm25, %ymm24, %ymm1
    vshufi64x2 $0x03, %ymm25, %ymm24, %ymm2
    vpsubw %ymm1, %ymm2, %ymm24
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8544(%r10), %ymm3
    vmovdqa64 8576(%r10), %ymm4
    vpmullw %ymm4, %ymm24, %ymm5
    vpmulhw %ymm3, %ymm24, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm24
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm25
    vshufi64x2 $0x00, %ymm27, %ymm26, %ymm1
    vshufi64x2 $0x03, %ymm27, %ymm26, %ymm2
    vpsubw %ymm1, %ymm2, %ymm26
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8608(%r10), %ymm3
    vmovdqa64 8640(%r10), %ymm4
    vpmullw %ymm4, %ymm26, %ymm5
    vpmulhw %ymm3, %ymm26, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm26
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm27
    vshufi64x2 $0x00, %ymm29, %ymm28, %ymm1
    vshufi64x2 $0x03, %ymm29, %ymm28, %ymm2
    vpsubw %ymm1, %ymm2, %ymm28
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8672(%r10), %ymm3
    vmovdqa64 8704(%r10), %ymm4
    vpmullw %ymm4, %ymm28, %ymm5
    vpmulhw %ymm3, %ymm28, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm28
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm29
    vshufi64x2 $0x00, %ymm31, %ymm30, %ymm1
    vshufi64x2 $0x03, %ymm31, %ymm30, %ymm2
    vpsubw %ymm1, %ymm2, %ymm30
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqa64 8736(%r10), %ymm3
    vmovdqa64 8768(%r10), %ymm4
    vpmullw %ymm4, %ymm30, %ymm5
    vpmulhw %ymm3, %ymm30, %ymm2
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm2, %ymm2
    vshufi64x2 $0x00, %ymm2, %ymm1, %ymm30
    vshufi64x2 $0x03, %ymm2, %ymm1, %ymm31
    vpsubw %ymm16, %ymm17, %ymm2
    vpaddw %ymm17, %ymm16, %ymm16
    vmovdqa64 5664(%r10), %ymm3
    vmovdqa64 5696(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm17
    vpsubw %ymm18, %ymm19, %ymm2
    vpaddw %ymm19, %ymm18, %ymm18
    vmovdqa64 5600(%r10), %ymm3
    vmovdqa64 5632(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm19
    vpsubw %ymm20, %ymm21, %ymm2
    vpaddw %ymm21, %ymm20, %ymm20
    vmovdqa64 5536(%r10), %ymm3
    vmovdqa64 5568(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm21
    vpsubw %ymm22, %ymm23, %ymm2
    vpaddw %ymm23, %ymm22, %ymm22
    vmovdqa64 5472(%r10), %ymm3
    vmovdqa64 5504(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm23
    vpsubw %ymm24, %ymm25, %ymm2
    vpaddw %ymm25, %ymm24, %ymm24
    vmovdqa64 5408(%r10), %ymm3
    vmovdqa64 5440(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm25
    vpsubw %ymm26, %ymm27, %ymm2
    vpaddw %ymm27, %ymm26, %ymm26
    vmovdqa64 5344(%r10), %ymm3
    vmovdqa64 5376(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm27
    vpsubw %ymm28, %ymm29, %ymm2
    vpaddw %ymm29, %ymm28, %ymm28
    vmovdqa64 5280(%r10), %ymm3
    vmovdqa64 5312(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm29
    vpsubw %ymm30, %ymm31, %ymm2
    vpaddw %ymm31, %ymm30, %ymm30
    vmovdqa64 5216(%r10), %ymm3
    vmovdqa64 5248(%r10), %ymm4
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm31
    vmovdqa64 5152(%r10), %ymm3
    vmovdqa64 5184(%r10), %ymm4
    vpsubw %ymm16, %ymm18, %ymm2
    vpaddw %ymm18, %ymm16, %ymm16
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm18
    vpsubw %ymm17, %ymm19, %ymm2
    vpaddw %ymm19, %ymm17, %ymm17
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm19
    vmovdqa64 5088(%r10), %ymm3
    vmovdqa64 5120(%r10), %ymm4
    vpsubw %ymm20, %ymm22, %ymm2
    vpaddw %ymm22, %ymm20, %ymm20
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm22
    vpsubw %ymm21, %ymm23, %ymm2
    vpaddw %ymm23, %ymm21, %ymm21
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm23
    vmovdqa64 5024(%r10), %ymm3
    vmovdqa64 5056(%r10), %ymm4
    vpsubw %ymm24, %ymm26, %ymm2
    vpaddw %ymm26, %ymm24, %ymm24
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm26
    vpsubw %ymm25, %ymm27, %ymm2
    vpaddw %ymm27, %ymm25, %ymm25
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm27
    vmovdqa64 4960(%r10), %ymm3
    vmovdqa64 4992(%r10), %ymm4
    vpsubw %ymm28, %ymm30, %ymm2
    vpaddw %ymm30, %ymm28, %ymm28
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm30
    vpsubw %ymm29, %ymm31, %ymm2
    vpaddw %ymm31, %ymm29, %ymm29
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm31
    vmovdqa64 128(%r10), %ymm3
    vmovdqa64 192(%r10), %ymm4
    vpmulhw %ymm3, %ymm16, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm16, %ymm16
    vpmulhw %ymm3, %ymm17, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm17, %ymm17
    vpmulhw %ymm3, %ymm18, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm18, %ymm18
    vpmulhw %ymm3, %ymm19, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm19, %ymm19
    vpmulhw %ymm3, %ymm20, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm20, %ymm20
    vpmulhw %ymm3, %ymm21, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm21, %ymm21
    vpmulhw %ymm3, %ymm22, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm22, %ymm22
    vpmulhw %ymm3, %ymm23, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm23, %ymm23
    vpmulhw %ymm3, %ymm24, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm24, %ymm24
    vpmulhw %ymm3, %ymm25, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm25, %ymm25
    vpmulhw %ymm3, %ymm26, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm26, %ymm26
    vpmulhw %ymm3, %ymm27, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm27, %ymm27
    vpmulhw %ymm3, %ymm28, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm28, %ymm28
    vpmulhw %ymm3, %ymm29, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm29, %ymm29
    vpmulhw %ymm3, %ymm30, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm30, %ymm30
    vpmulhw %ymm3, %ymm31, %ymm5
    vpaddw %ymm4, %ymm5, %ymm5
    vpsraw $10, %ymm5, %ymm5
    vpmullw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm31, %ymm31
    vmovdqa64 4896(%r10), %ymm3
    vmovdqa64 4928(%r10), %ymm4
    vpsubw %ymm16, %ymm20, %ymm2
    vpaddw %ymm20, %ymm16, %ymm16
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm20
    vpsubw %ymm17, %ymm21, %ymm2
    vpaddw %ymm21, %ymm17, %ymm17
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm21
    vpsubw %ymm18, %ymm22, %ymm2
    vpaddw %ymm22, %ymm18, %ymm18
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm22
    vpsubw %ymm19, %ymm23, %ymm2
    vpaddw %ymm23, %ymm19, %ymm19
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm23
    vmovdqa64 4832(%r10), %ymm3
    vmovdqa64 4864(%r10), %ymm4
    vpsubw %ymm24, %ymm28, %ymm2
    vpaddw %ymm28, %ymm24, %ymm24
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm28
    vpsubw %ymm25, %ymm29, %ymm2
    vpaddw %ymm29, %ymm25, %ymm25
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm29
    vpsubw %ymm26, %ymm30, %ymm2
    vpaddw %ymm30, %ymm26, %ymm26
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm30
    vpsubw %ymm27, %ymm31, %ymm2
    vpaddw %ymm31, %ymm27, %ymm27
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm31
    vmovdqa64 4768(%r10), %ymm3
    vmovdqa64 4800(%r10), %ymm4
    vpsubw %ymm16, %ymm24, %ymm2
    vpaddw %ymm24, %ymm16, %ymm16
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm24
    vpsubw %ymm17, %ymm25, %ymm2
    vpaddw %ymm25, %ymm17, %ymm17
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm25
    vpsubw %ymm18, %ymm26, %ymm2
    vpaddw %ymm26, %ymm18, %ymm18
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm26
    vpsubw %ymm19, %ymm27, %ymm2
    vpaddw %ymm27, %ymm19, %ymm19
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm27
    vpsubw %ymm20, %ymm28, %ymm2
    vpaddw %ymm28, %ymm20, %ymm20
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm28
    vpsubw %ymm21, %ymm29, %ymm2
    vpaddw %ymm29, %ymm21, %ymm21
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm29
    vpsubw %ymm22, %ymm30, %ymm2
    vpaddw %ymm30, %ymm22, %ymm22
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm30
    vpsubw %ymm23, %ymm31, %ymm2
    vpaddw %ymm31, %ymm23, %ymm23
    vpmullw %ymm4, %ymm2, %ymm5
    vpmulhw %ymm3, %ymm2, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm31
    vmovdqa64 192(%r10), %ymm3
    vpmullw %ymm3, %ymm16, %ymm5
    vpmulhw %ymm3, %ymm16, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm16
    vpsraw $15, %ymm16, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm16, %ymm16
    vmovdqu64 %ymm16, 0(%rdi)
    vpmullw %ymm3, %ymm17, %ymm5
    vpmulhw %ymm3, %ymm17, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm17
    vpsraw $15, %ymm17, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm17, %ymm17
    vmovdqu64 %ymm17, 32(%rdi)
    vpmullw %ymm3, %ymm18, %ymm5
    vpmulhw %ymm3, %ymm18, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm18
    vpsraw $15, %ymm18, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm18, %ymm18
    vmovdqu64 %ymm18, 64(%rdi)
    vpmullw %ymm3, %ymm19, %ymm5
    vpmulhw %ymm3, %ymm19, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm19
    vpsraw $15, %ymm19, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm19, %ymm19
    vmovdqu64 %ymm19, 96(%rdi)
    vpmullw %ymm3, %ymm20, %ymm5
    vpmulhw %ymm3, %ymm20, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm20
    vpsraw $15, %ymm20, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm20, %ymm20
    vmovdqu64 %ymm20, 128(%rdi)
    vpmullw %ymm3, %ymm21, %ymm5
    vpmulhw %ymm3, %ymm21, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm21
    vpsraw $15, %ymm21, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm21, %ymm21
    vmovdqu64 %ymm21, 160(%rdi)
    vpmullw %ymm3, %ymm22, %ymm5
    vpmulhw %ymm3, %ymm22, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm22
    vpsraw $15, %ymm22, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm22, %ymm22
    vmovdqu64 %ymm22, 192(%rdi)
    vpmullw %ymm3, %ymm23, %ymm5
    vpmulhw %ymm3, %ymm23, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm23
    vpsraw $15, %ymm23, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm23, %ymm23
    vmovdqu64 %ymm23, 224(%rdi)
    vpmullw %ymm3, %ymm24, %ymm5
    vpmulhw %ymm3, %ymm24, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm24
    vpsraw $15, %ymm24, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm24, %ymm24
    vmovdqu64 %ymm24, 256(%rdi)
    vpmullw %ymm3, %ymm25, %ymm5
    vpmulhw %ymm3, %ymm25, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm25
    vpsraw $15, %ymm25, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm25, %ymm25
    vmovdqu64 %ymm25, 288(%rdi)
    vpmullw %ymm3, %ymm26, %ymm5
    vpmulhw %ymm3, %ymm26, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm26
    vpsraw $15, %ymm26, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm26, %ymm26
    vmovdqu64 %ymm26, 320(%rdi)
    vpmullw %ymm3, %ymm27, %ymm5
    vpmulhw %ymm3, %ymm27, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm27
    vpsraw $15, %ymm27, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm27, %ymm27
    vmovdqu64 %ymm27, 352(%rdi)
    vpmullw %ymm3, %ymm28, %ymm5
    vpmulhw %ymm3, %ymm28, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm28
    vpsraw $15, %ymm28, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm28, %ymm28
    vmovdqu64 %ymm28, 384(%rdi)
    vpmullw %ymm3, %ymm29, %ymm5
    vpmulhw %ymm3, %ymm29, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm29
    vpsraw $15, %ymm29, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm29, %ymm29
    vmovdqu64 %ymm29, 416(%rdi)
    vpmullw %ymm3, %ymm30, %ymm5
    vpmulhw %ymm3, %ymm30, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm30
    vpsraw $15, %ymm30, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm30, %ymm30
    vmovdqu64 %ymm30, 448(%rdi)
    vpmullw %ymm3, %ymm31, %ymm5
    vpmulhw %ymm3, %ymm31, %ymm1
    vpmulhw %ymm0, %ymm5, %ymm5
    vpsubw %ymm5, %ymm1, %ymm31
    vpsraw $15, %ymm31, %ymm5
    vpandd %ymm0, %ymm5, %ymm5
    vpaddw %ymm5, %ymm31, %ymm31
    vmovdqu64 %ymm31, 480(%rdi)
    vpxord %ymm0, %ymm0, %ymm0
    vpxord %ymm1, %ymm1, %ymm1
    vpxord %ymm2, %ymm2, %ymm2
    vpxord %ymm3, %ymm3, %ymm3
    vpxord %ymm4, %ymm4, %ymm4
    vpxord %ymm5, %ymm5, %ymm5
    vpxord %ymm16, %ymm16, %ymm16
    vpxord %ymm17, %ymm17, %ymm17
    vpxord %ymm18, %ymm18, %ymm18
    vpxord %ymm19, %ymm19, %ymm19
    vpxord %ymm20, %ymm20, %ymm20
    vpxord %ymm21, %ymm21, %ymm21
    vpxord %ymm22, %ymm22, %ymm22
    vpxord %ymm23, %ymm23, %ymm23
    vpxord %ymm24, %ymm24, %ymm24
    vpxord %ymm25, %ymm25, %ymm25
    vpxord %ymm26, %ymm26, %ymm26
    vpxord %ymm27, %ymm27, %ymm27
    vpxord %ymm28, %ymm28, %ymm28
    vpxord %ymm29, %ymm29, %ymm29
    vpxord %ymm30, %ymm30, %ymm30
    vpxord %ymm31, %ymm31, %ymm31
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $8, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_invntt_avx512)

OHQC_OML_FUNC_START(ohqc_oml_invntt_avx2)
#if defined(_WIN64)
    subq $184, %rsp
    movq %rdi, 0(%rsp)
    vmovdqu %xmm6, 16(%rsp)
    vmovdqu %xmm7, 32(%rsp)
    vmovdqu %xmm8, 48(%rsp)
    vmovdqu %xmm9, 64(%rsp)
    vmovdqu %xmm10, 80(%rsp)
    vmovdqu %xmm11, 96(%rsp)
    vmovdqu %xmm12, 112(%rsp)
    vmovdqu %xmm13, 128(%rsp)
    vmovdqu %xmm14, 144(%rsp)
    vmovdqu %xmm15, 160(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa 0(%r10), %ymm15
    vmovdqu 0(%rdi), %ymm0
    vmovdqu 32(%rdi), %ymm1
    vmovdqu 64(%rdi), %ymm2
    vmovdqu 96(%rdi), %ymm3
    vmovdqu 128(%rdi), %ymm4
    vmovdqu 160(%rdi), %ymm5
    vmovdqu 192(%rdi), %ymm6
    vmovdqu 224(%rdi), %ymm7
    vpunpckldq %ymm1, %ymm0, %ymm8
    vpunpckhdq %ymm1, %ymm0, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vpsubw %ymm12, %ymm13, %ymm0
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7264(%r10), %ymm8
    vmovdqa 7296(%r10), %ymm9
    vpmullw %ymm9, %ymm0, %ymm10
    vpmulhw %ymm8, %ymm0, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm0
    vpunpckhqdq %ymm9, %ymm8, %ymm1
    vpunpckldq %ymm3, %ymm2, %ymm8
    vpunpckhdq %ymm3, %ymm2, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vpsubw %ymm12, %ymm13, %ymm2
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7328(%r10), %ymm8
    vmovdqa 7360(%r10), %ymm9
    vpmullw %ymm9, %ymm2, %ymm10
    vpmulhw %ymm8, %ymm2, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm2
    vpunpckhqdq %ymm9, %ymm8, %ymm3
    vpunpckldq %ymm5, %ymm4, %ymm8
    vpunpckhdq %ymm5, %ymm4, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vpsubw %ymm12, %ymm13, %ymm4
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7392(%r10), %ymm8
    vmovdqa 7424(%r10), %ymm9
    vpmullw %ymm9, %ymm4, %ymm10
    vpmulhw %ymm8, %ymm4, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm4
    vpunpckhqdq %ymm9, %ymm8, %ymm5
    vpunpckldq %ymm7, %ymm6, %ymm8
    vpunpckhdq %ymm7, %ymm6, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vpsubw %ymm12, %ymm13, %ymm6
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7456(%r10), %ymm8
    vmovdqa 7488(%r10), %ymm9
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm6
    vpunpckhqdq %ymm9, %ymm8, %ymm7
    vpunpcklqdq %ymm1, %ymm0, %ymm12
    vpunpckhqdq %ymm1, %ymm0, %ymm13
    vpsubw %ymm12, %ymm13, %ymm0
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7776(%r10), %ymm8
    vmovdqa 7808(%r10), %ymm9
    vpmullw %ymm9, %ymm0, %ymm10
    vpmulhw %ymm8, %ymm0, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpcklqdq %ymm13, %ymm12, %ymm0
    vpunpckhqdq %ymm13, %ymm12, %ymm1
    vpunpcklqdq %ymm3, %ymm2, %ymm12
    vpunpckhqdq %ymm3, %ymm2, %ymm13
    vpsubw %ymm12, %ymm13, %ymm2
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7840(%r10), %ymm8
    vmovdqa 7872(%r10), %ymm9
    vpmullw %ymm9, %ymm2, %ymm10
    vpmulhw %ymm8, %ymm2, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpcklqdq %ymm13, %ymm12, %ymm2
    vpunpckhqdq %ymm13, %ymm12, %ymm3
    vpunpcklqdq %ymm5, %ymm4, %ymm12
    vpunpckhqdq %ymm5, %ymm4, %ymm13
    vpsubw %ymm12, %ymm13, %ymm4
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7904(%r10), %ymm8
    vmovdqa 7936(%r10), %ymm9
    vpmullw %ymm9, %ymm4, %ymm10
    vpmulhw %ymm8, %ymm4, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpcklqdq %ymm13, %ymm12, %ymm4
    vpunpckhqdq %ymm13, %ymm12, %ymm5
    vpunpcklqdq %ymm7, %ymm6, %ymm12
    vpunpckhqdq %ymm7, %ymm6, %ymm13
    vpsubw %ymm12, %ymm13, %ymm6
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7968(%r10), %ymm8
    vmovdqa 8000(%r10), %ymm9
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpcklqdq %ymm13, %ymm12, %ymm6
    vpunpckhqdq %ymm13, %ymm12, %ymm7
    vmovdqa 128(%r10), %ymm8
    vmovdqa 192(%r10), %ymm9
    vpmulhw %ymm8, %ymm0, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm0, %ymm0
    vpmulhw %ymm8, %ymm1, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm1, %ymm1
    vpmulhw %ymm8, %ymm2, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm2, %ymm2
    vpmulhw %ymm8, %ymm3, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm3, %ymm3
    vpmulhw %ymm8, %ymm4, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm4, %ymm4
    vpmulhw %ymm8, %ymm5, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm5, %ymm5
    vpmulhw %ymm8, %ymm6, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm6, %ymm6
    vpmulhw %ymm8, %ymm7, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm7, %ymm7
    vperm2i128 $0x20, %ymm1, %ymm0, %ymm12
    vperm2i128 $0x31, %ymm1, %ymm0, %ymm13
    vpsubw %ymm12, %ymm13, %ymm0
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8288(%r10), %ymm8
    vmovdqa 8320(%r10), %ymm9
    vpmullw %ymm9, %ymm0, %ymm10
    vpmulhw %ymm8, %ymm0, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm0
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm1
    vperm2i128 $0x20, %ymm3, %ymm2, %ymm12
    vperm2i128 $0x31, %ymm3, %ymm2, %ymm13
    vpsubw %ymm12, %ymm13, %ymm2
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8352(%r10), %ymm8
    vmovdqa 8384(%r10), %ymm9
    vpmullw %ymm9, %ymm2, %ymm10
    vpmulhw %ymm8, %ymm2, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm2
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm3
    vperm2i128 $0x20, %ymm5, %ymm4, %ymm12
    vperm2i128 $0x31, %ymm5, %ymm4, %ymm13
    vpsubw %ymm12, %ymm13, %ymm4
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8416(%r10), %ymm8
    vmovdqa 8448(%r10), %ymm9
    vpmullw %ymm9, %ymm4, %ymm10
    vpmulhw %ymm8, %ymm4, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm4
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm5
    vperm2i128 $0x20, %ymm7, %ymm6, %ymm12
    vperm2i128 $0x31, %ymm7, %ymm6, %ymm13
    vpsubw %ymm12, %ymm13, %ymm6
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8480(%r10), %ymm8
    vmovdqa 8512(%r10), %ymm9
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm6
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm7
    vpsubw %ymm0, %ymm1, %ymm13
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqa 5664(%r10), %ymm8
    vmovdqa 5696(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm1
    vpsubw %ymm2, %ymm3, %ymm13
    vpaddw %ymm3, %ymm2, %ymm2
    vmovdqa 5600(%r10), %ymm8
    vmovdqa 5632(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm3
    vpsubw %ymm4, %ymm5, %ymm13
    vpaddw %ymm5, %ymm4, %ymm4
    vmovdqa 5536(%r10), %ymm8
    vmovdqa 5568(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm5
    vpsubw %ymm6, %ymm7, %ymm13
    vpaddw %ymm7, %ymm6, %ymm6
    vmovdqa 5472(%r10), %ymm8
    vmovdqa 5504(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm7
    vmovdqa 5152(%r10), %ymm8
    vmovdqa 5184(%r10), %ymm9
    vpsubw %ymm0, %ymm2, %ymm13
    vpaddw %ymm2, %ymm0, %ymm0
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm2
    vpsubw %ymm1, %ymm3, %ymm13
    vpaddw %ymm3, %ymm1, %ymm1
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm3
    vmovdqa 5088(%r10), %ymm8
    vmovdqa 5120(%r10), %ymm9
    vpsubw %ymm4, %ymm6, %ymm13
    vpaddw %ymm6, %ymm4, %ymm4
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm6
    vpsubw %ymm5, %ymm7, %ymm13
    vpaddw %ymm7, %ymm5, %ymm5
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm7
    vmovdqa 128(%r10), %ymm8
    vmovdqa 192(%r10), %ymm9
    vpmulhw %ymm8, %ymm0, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm0, %ymm0
    vpmulhw %ymm8, %ymm1, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm1, %ymm1
    vpmulhw %ymm8, %ymm2, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm2, %ymm2
    vpmulhw %ymm8, %ymm3, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm3, %ymm3
    vpmulhw %ymm8, %ymm4, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm4, %ymm4
    vpmulhw %ymm8, %ymm5, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm5, %ymm5
    vpmulhw %ymm8, %ymm6, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm6, %ymm6
    vpmulhw %ymm8, %ymm7, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm7, %ymm7
    vmovdqa 4896(%r10), %ymm8
    vmovdqa 4928(%r10), %ymm9
    vpsubw %ymm0, %ymm4, %ymm13
    vpaddw %ymm4, %ymm0, %ymm0
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm4
    vpsubw %ymm1, %ymm5, %ymm13
    vpaddw %ymm5, %ymm1, %ymm1
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm5
    vpsubw %ymm2, %ymm6, %ymm13
    vpaddw %ymm6, %ymm2, %ymm2
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm6
    vpsubw %ymm3, %ymm7, %ymm13
    vpaddw %ymm7, %ymm3, %ymm3
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm7
    vmovdqu %ymm0, 0(%rdi)
    vmovdqu %ymm1, 32(%rdi)
    vmovdqu %ymm2, 64(%rdi)
    vmovdqu %ymm3, 96(%rdi)
    vmovdqu %ymm4, 128(%rdi)
    vmovdqu %ymm5, 160(%rdi)
    vmovdqu %ymm6, 192(%rdi)
    vmovdqu %ymm7, 224(%rdi)
    vmovdqu 256(%rdi), %ymm0
    vmovdqu 288(%rdi), %ymm1
    vmovdqu 320(%rdi), %ymm2
    vmovdqu 352(%rdi), %ymm3
    vmovdqu 384(%rdi), %ymm4
    vmovdqu 416(%rdi), %ymm5
    vmovdqu 448(%rdi), %ymm6
    vmovdqu 480(%rdi), %ymm7
    vpunpckldq %ymm1, %ymm0, %ymm8
    vpunpckhdq %ymm1, %ymm0, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vpsubw %ymm12, %ymm13, %ymm0
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7520(%r10), %ymm8
    vmovdqa 7552(%r10), %ymm9
    vpmullw %ymm9, %ymm0, %ymm10
    vpmulhw %ymm8, %ymm0, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm0
    vpunpckhqdq %ymm9, %ymm8, %ymm1
    vpunpckldq %ymm3, %ymm2, %ymm8
    vpunpckhdq %ymm3, %ymm2, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vpsubw %ymm12, %ymm13, %ymm2
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7584(%r10), %ymm8
    vmovdqa 7616(%r10), %ymm9
    vpmullw %ymm9, %ymm2, %ymm10
    vpmulhw %ymm8, %ymm2, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm2
    vpunpckhqdq %ymm9, %ymm8, %ymm3
    vpunpckldq %ymm5, %ymm4, %ymm8
    vpunpckhdq %ymm5, %ymm4, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vpsubw %ymm12, %ymm13, %ymm4
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7648(%r10), %ymm8
    vmovdqa 7680(%r10), %ymm9
    vpmullw %ymm9, %ymm4, %ymm10
    vpmulhw %ymm8, %ymm4, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm4
    vpunpckhqdq %ymm9, %ymm8, %ymm5
    vpunpckldq %ymm7, %ymm6, %ymm8
    vpunpckhdq %ymm7, %ymm6, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm12
    vpunpckhqdq %ymm9, %ymm8, %ymm13
    vpsubw %ymm12, %ymm13, %ymm6
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 7712(%r10), %ymm8
    vmovdqa 7744(%r10), %ymm9
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpckldq %ymm13, %ymm12, %ymm8
    vpunpckhdq %ymm13, %ymm12, %ymm9
    vpunpcklqdq %ymm9, %ymm8, %ymm6
    vpunpckhqdq %ymm9, %ymm8, %ymm7
    vpunpcklqdq %ymm1, %ymm0, %ymm12
    vpunpckhqdq %ymm1, %ymm0, %ymm13
    vpsubw %ymm12, %ymm13, %ymm0
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8032(%r10), %ymm8
    vmovdqa 8064(%r10), %ymm9
    vpmullw %ymm9, %ymm0, %ymm10
    vpmulhw %ymm8, %ymm0, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpcklqdq %ymm13, %ymm12, %ymm0
    vpunpckhqdq %ymm13, %ymm12, %ymm1
    vpunpcklqdq %ymm3, %ymm2, %ymm12
    vpunpckhqdq %ymm3, %ymm2, %ymm13
    vpsubw %ymm12, %ymm13, %ymm2
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8096(%r10), %ymm8
    vmovdqa 8128(%r10), %ymm9
    vpmullw %ymm9, %ymm2, %ymm10
    vpmulhw %ymm8, %ymm2, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpcklqdq %ymm13, %ymm12, %ymm2
    vpunpckhqdq %ymm13, %ymm12, %ymm3
    vpunpcklqdq %ymm5, %ymm4, %ymm12
    vpunpckhqdq %ymm5, %ymm4, %ymm13
    vpsubw %ymm12, %ymm13, %ymm4
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8160(%r10), %ymm8
    vmovdqa 8192(%r10), %ymm9
    vpmullw %ymm9, %ymm4, %ymm10
    vpmulhw %ymm8, %ymm4, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpcklqdq %ymm13, %ymm12, %ymm4
    vpunpckhqdq %ymm13, %ymm12, %ymm5
    vpunpcklqdq %ymm7, %ymm6, %ymm12
    vpunpckhqdq %ymm7, %ymm6, %ymm13
    vpsubw %ymm12, %ymm13, %ymm6
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8224(%r10), %ymm8
    vmovdqa 8256(%r10), %ymm9
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vpunpcklqdq %ymm13, %ymm12, %ymm6
    vpunpckhqdq %ymm13, %ymm12, %ymm7
    vmovdqa 128(%r10), %ymm8
    vmovdqa 192(%r10), %ymm9
    vpmulhw %ymm8, %ymm0, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm0, %ymm0
    vpmulhw %ymm8, %ymm1, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm1, %ymm1
    vpmulhw %ymm8, %ymm2, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm2, %ymm2
    vpmulhw %ymm8, %ymm3, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm3, %ymm3
    vpmulhw %ymm8, %ymm4, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm4, %ymm4
    vpmulhw %ymm8, %ymm5, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm5, %ymm5
    vpmulhw %ymm8, %ymm6, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm6, %ymm6
    vpmulhw %ymm8, %ymm7, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm7, %ymm7
    vperm2i128 $0x20, %ymm1, %ymm0, %ymm12
    vperm2i128 $0x31, %ymm1, %ymm0, %ymm13
    vpsubw %ymm12, %ymm13, %ymm0
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8544(%r10), %ymm8
    vmovdqa 8576(%r10), %ymm9
    vpmullw %ymm9, %ymm0, %ymm10
    vpmulhw %ymm8, %ymm0, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm0
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm1
    vperm2i128 $0x20, %ymm3, %ymm2, %ymm12
    vperm2i128 $0x31, %ymm3, %ymm2, %ymm13
    vpsubw %ymm12, %ymm13, %ymm2
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8608(%r10), %ymm8
    vmovdqa 8640(%r10), %ymm9
    vpmullw %ymm9, %ymm2, %ymm10
    vpmulhw %ymm8, %ymm2, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm2
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm3
    vperm2i128 $0x20, %ymm5, %ymm4, %ymm12
    vperm2i128 $0x31, %ymm5, %ymm4, %ymm13
    vpsubw %ymm12, %ymm13, %ymm4
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8672(%r10), %ymm8
    vmovdqa 8704(%r10), %ymm9
    vpmullw %ymm9, %ymm4, %ymm10
    vpmulhw %ymm8, %ymm4, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm4
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm5
    vperm2i128 $0x20, %ymm7, %ymm6, %ymm12
    vperm2i128 $0x31, %ymm7, %ymm6, %ymm13
    vpsubw %ymm12, %ymm13, %ymm6
    vpaddw %ymm13, %ymm12, %ymm12
    vmovdqa 8736(%r10), %ymm8
    vmovdqa 8768(%r10), %ymm9
    vpmullw %ymm9, %ymm6, %ymm10
    vpmulhw %ymm8, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm13
    vperm2i128 $0x20, %ymm13, %ymm12, %ymm6
    vperm2i128 $0x31, %ymm13, %ymm12, %ymm7
    vpsubw %ymm0, %ymm1, %ymm13
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqa 5408(%r10), %ymm8
    vmovdqa 5440(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm1
    vpsubw %ymm2, %ymm3, %ymm13
    vpaddw %ymm3, %ymm2, %ymm2
    vmovdqa 5344(%r10), %ymm8
    vmovdqa 5376(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm3
    vpsubw %ymm4, %ymm5, %ymm13
    vpaddw %ymm5, %ymm4, %ymm4
    vmovdqa 5280(%r10), %ymm8
    vmovdqa 5312(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm5
    vpsubw %ymm6, %ymm7, %ymm13
    vpaddw %ymm7, %ymm6, %ymm6
    vmovdqa 5216(%r10), %ymm8
    vmovdqa 5248(%r10), %ymm9
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm7
    vmovdqa 5024(%r10), %ymm8
    vmovdqa 5056(%r10), %ymm9
    vpsubw %ymm0, %ymm2, %ymm13
    vpaddw %ymm2, %ymm0, %ymm0
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm2
    vpsubw %ymm1, %ymm3, %ymm13
    vpaddw %ymm3, %ymm1, %ymm1
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm3
    vmovdqa 4960(%r10), %ymm8
    vmovdqa 4992(%r10), %ymm9
    vpsubw %ymm4, %ymm6, %ymm13
    vpaddw %ymm6, %ymm4, %ymm4
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm6
    vpsubw %ymm5, %ymm7, %ymm13
    vpaddw %ymm7, %ymm5, %ymm5
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm7
    vmovdqa 128(%r10), %ymm8
    vmovdqa 192(%r10), %ymm9
    vpmulhw %ymm8, %ymm0, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm0, %ymm0
    vpmulhw %ymm8, %ymm1, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm1, %ymm1
    vpmulhw %ymm8, %ymm2, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm2, %ymm2
    vpmulhw %ymm8, %ymm3, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm3, %ymm3
    vpmulhw %ymm8, %ymm4, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm4, %ymm4
    vpmulhw %ymm8, %ymm5, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm5, %ymm5
    vpmulhw %ymm8, %ymm6, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm6, %ymm6
    vpmulhw %ymm8, %ymm7, %ymm10
    vpaddw %ymm9, %ymm10, %ymm10
    vpsraw $10, %ymm10, %ymm10
    vpmullw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm7, %ymm7
    vmovdqa 4832(%r10), %ymm8
    vmovdqa 4864(%r10), %ymm9
    vpsubw %ymm0, %ymm4, %ymm13
    vpaddw %ymm4, %ymm0, %ymm0
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm4
    vpsubw %ymm1, %ymm5, %ymm13
    vpaddw %ymm5, %ymm1, %ymm1
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm5
    vpsubw %ymm2, %ymm6, %ymm13
    vpaddw %ymm6, %ymm2, %ymm2
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm6
    vpsubw %ymm3, %ymm7, %ymm13
    vpaddw %ymm7, %ymm3, %ymm3
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm7
    vmovdqa 4768(%r10), %ymm8
    vmovdqa 4800(%r10), %ymm9
    vmovdqa 192(%r10), %ymm14
    vmovdqu 0(%rdi), %ymm12
    vpsubw %ymm12, %ymm0, %ymm13
    vpaddw %ymm0, %ymm12, %ymm12
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm0
    vpmullw %ymm14, %ymm12, %ymm10
    vpmulhw %ymm14, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm12
    vpsraw $15, %ymm12, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm12, %ymm12
    vmovdqu %ymm12, 0(%rdi)
    vpmullw %ymm14, %ymm0, %ymm10
    vpmulhw %ymm14, %ymm0, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm0
    vpsraw $15, %ymm0, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm0, %ymm0
    vmovdqu %ymm0, 256(%rdi)
    vmovdqu 32(%rdi), %ymm12
    vpsubw %ymm12, %ymm1, %ymm13
    vpaddw %ymm1, %ymm12, %ymm12
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm1
    vpmullw %ymm14, %ymm12, %ymm10
    vpmulhw %ymm14, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm12
    vpsraw $15, %ymm12, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm12, %ymm12
    vmovdqu %ymm12, 32(%rdi)
    vpmullw %ymm14, %ymm1, %ymm10
    vpmulhw %ymm14, %ymm1, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm1
    vpsraw $15, %ymm1, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm1, %ymm1
    vmovdqu %ymm1, 288(%rdi)
    vmovdqu 64(%rdi), %ymm12
    vpsubw %ymm12, %ymm2, %ymm13
    vpaddw %ymm2, %ymm12, %ymm12
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm2
    vpmullw %ymm14, %ymm12, %ymm10
    vpmulhw %ymm14, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm12
    vpsraw $15, %ymm12, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm12, %ymm12
    vmovdqu %ymm12, 64(%rdi)
    vpmullw %ymm14, %ymm2, %ymm10
    vpmulhw %ymm14, %ymm2, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm2
    vpsraw $15, %ymm2, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm2, %ymm2
    vmovdqu %ymm2, 320(%rdi)
    vmovdqu 96(%rdi), %ymm12
    vpsubw %ymm12, %ymm3, %ymm13
    vpaddw %ymm3, %ymm12, %ymm12
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm3
    vpmullw %ymm14, %ymm12, %ymm10
    vpmulhw %ymm14, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm12
    vpsraw $15, %ymm12, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm12, %ymm12
    vmovdqu %ymm12, 96(%rdi)
    vpmullw %ymm14, %ymm3, %ymm10
    vpmulhw %ymm14, %ymm3, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm3
    vpsraw $15, %ymm3, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm3, %ymm3
    vmovdqu %ymm3, 352(%rdi)
    vmovdqu 128(%rdi), %ymm12
    vpsubw %ymm12, %ymm4, %ymm13
    vpaddw %ymm4, %ymm12, %ymm12
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm4
    vpmullw %ymm14, %ymm12, %ymm10
    vpmulhw %ymm14, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm12
    vpsraw $15, %ymm12, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm12, %ymm12
    vmovdqu %ymm12, 128(%rdi)
    vpmullw %ymm14, %ymm4, %ymm10
    vpmulhw %ymm14, %ymm4, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm4
    vpsraw $15, %ymm4, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm4, %ymm4
    vmovdqu %ymm4, 384(%rdi)
    vmovdqu 160(%rdi), %ymm12
    vpsubw %ymm12, %ymm5, %ymm13
    vpaddw %ymm5, %ymm12, %ymm12
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm5
    vpmullw %ymm14, %ymm12, %ymm10
    vpmulhw %ymm14, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm12
    vpsraw $15, %ymm12, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm12, %ymm12
    vmovdqu %ymm12, 160(%rdi)
    vpmullw %ymm14, %ymm5, %ymm10
    vpmulhw %ymm14, %ymm5, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm5
    vpsraw $15, %ymm5, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm5, %ymm5
    vmovdqu %ymm5, 416(%rdi)
    vmovdqu 192(%rdi), %ymm12
    vpsubw %ymm12, %ymm6, %ymm13
    vpaddw %ymm6, %ymm12, %ymm12
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm6
    vpmullw %ymm14, %ymm12, %ymm10
    vpmulhw %ymm14, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm12
    vpsraw $15, %ymm12, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm12, %ymm12
    vmovdqu %ymm12, 192(%rdi)
    vpmullw %ymm14, %ymm6, %ymm10
    vpmulhw %ymm14, %ymm6, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm6
    vpsraw $15, %ymm6, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm6, %ymm6
    vmovdqu %ymm6, 448(%rdi)
    vmovdqu 224(%rdi), %ymm12
    vpsubw %ymm12, %ymm7, %ymm13
    vpaddw %ymm7, %ymm12, %ymm12
    vpmullw %ymm9, %ymm13, %ymm10
    vpmulhw %ymm8, %ymm13, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm7
    vpmullw %ymm14, %ymm12, %ymm10
    vpmulhw %ymm14, %ymm12, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm12
    vpsraw $15, %ymm12, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm12, %ymm12
    vmovdqu %ymm12, 224(%rdi)
    vpmullw %ymm14, %ymm7, %ymm10
    vpmulhw %ymm14, %ymm7, %ymm11
    vpmulhw %ymm15, %ymm10, %ymm10
    vpsubw %ymm10, %ymm11, %ymm7
    vpsraw $15, %ymm7, %ymm10
    vpand %ymm15, %ymm10, %ymm10
    vpaddw %ymm10, %ymm7, %ymm7
    vmovdqu %ymm7, 480(%rdi)
    vpxor %ymm0, %ymm0, %ymm0
    vpxor %ymm1, %ymm1, %ymm1
    vpxor %ymm2, %ymm2, %ymm2
    vpxor %ymm3, %ymm3, %ymm3
    vpxor %ymm4, %ymm4, %ymm4
    vpxor %ymm5, %ymm5, %ymm5
    vpxor %ymm6, %ymm6, %ymm6
    vpxor %ymm7, %ymm7, %ymm7
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm9, %ymm9, %ymm9
    vpxor %ymm10, %ymm10, %ymm10
    vpxor %ymm11, %ymm11, %ymm11
    vpxor %ymm12, %ymm12, %ymm12
    vpxor %ymm13, %ymm13, %ymm13
    vpxor %ymm14, %ymm14, %ymm14
    vpxor %ymm15, %ymm15, %ymm15
#if defined(_WIN64)
    vmovdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    vmovdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    vmovdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    vmovdqu 64(%rsp), %xmm9
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    vmovdqu 80(%rsp), %xmm10
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    vmovdqu 96(%rsp), %xmm11
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    vmovdqu 112(%rsp), %xmm12
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    vmovdqu 128(%rsp), %xmm13
    movq $0, 128(%rsp)
    movq $0, 136(%rsp)
    vmovdqu 144(%rsp), %xmm14
    movq $0, 144(%rsp)
    movq $0, 152(%rsp)
    vmovdqu 160(%rsp), %xmm15
    movq $0, 160(%rsp)
    movq $0, 168(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $184, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_invntt_avx2)

OHQC_OML_FUNC_START(ohqc_oml_invntt_sse41)
#if defined(_WIN64)
    subq $184, %rsp
    movq %rdi, 0(%rsp)
    movdqu %xmm6, 16(%rsp)
    movdqu %xmm7, 32(%rsp)
    movdqu %xmm8, 48(%rsp)
    movdqu %xmm9, 64(%rsp)
    movdqu %xmm10, 80(%rsp)
    movdqu %xmm11, 96(%rsp)
    movdqu %xmm12, 112(%rsp)
    movdqu %xmm13, 128(%rsp)
    movdqu %xmm14, 144(%rsp)
    movdqu %xmm15, 160(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    movdqa 0(%r10), %xmm15
    movdqa 128(%r10), %xmm14
    movdqa 192(%r10), %xmm13
    movdqu 0(%rdi), %xmm0
    movdqu 16(%rdi), %xmm1
    movdqu 32(%rdi), %xmm2
    movdqu 48(%rdi), %xmm3
    movdqu 64(%rdi), %xmm4
    movdqu 80(%rdi), %xmm5
    movdqu 96(%rdi), %xmm6
    movdqu 112(%rdi), %xmm7
    movdqa %xmm0, %xmm12
    punpckldq %xmm1, %xmm12
    movdqa %xmm0, %xmm8
    punpckhdq %xmm1, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3248(%r10), %xmm8
    pmulhw 3232(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm0
    punpcklqdq %xmm8, %xmm0
    movdqa %xmm12, %xmm1
    punpckhqdq %xmm8, %xmm1
    movdqa %xmm2, %xmm12
    punpckldq %xmm3, %xmm12
    movdqa %xmm2, %xmm8
    punpckhdq %xmm3, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3280(%r10), %xmm8
    pmulhw 3264(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm2
    punpcklqdq %xmm8, %xmm2
    movdqa %xmm12, %xmm3
    punpckhqdq %xmm8, %xmm3
    movdqa %xmm4, %xmm12
    punpckldq %xmm5, %xmm12
    movdqa %xmm4, %xmm8
    punpckhdq %xmm5, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3312(%r10), %xmm8
    pmulhw 3296(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm4
    punpcklqdq %xmm8, %xmm4
    movdqa %xmm12, %xmm5
    punpckhqdq %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    punpckldq %xmm7, %xmm12
    movdqa %xmm6, %xmm8
    punpckhdq %xmm7, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3344(%r10), %xmm8
    pmulhw 3328(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm6
    punpcklqdq %xmm8, %xmm6
    movdqa %xmm12, %xmm7
    punpckhqdq %xmm8, %xmm7
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm11
    punpckhqdq %xmm1, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3760(%r10), %xmm8
    pmulhw 3744(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm0
    punpcklqdq %xmm11, %xmm0
    movdqa %xmm10, %xmm1
    punpckhqdq %xmm11, %xmm1
    movdqa %xmm2, %xmm10
    punpcklqdq %xmm3, %xmm10
    movdqa %xmm2, %xmm11
    punpckhqdq %xmm3, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3792(%r10), %xmm8
    pmulhw 3776(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm2
    punpcklqdq %xmm11, %xmm2
    movdqa %xmm10, %xmm3
    punpckhqdq %xmm11, %xmm3
    movdqa %xmm4, %xmm10
    punpcklqdq %xmm5, %xmm10
    movdqa %xmm4, %xmm11
    punpckhqdq %xmm5, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3824(%r10), %xmm8
    pmulhw 3808(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm4
    punpcklqdq %xmm11, %xmm4
    movdqa %xmm10, %xmm5
    punpckhqdq %xmm11, %xmm5
    movdqa %xmm6, %xmm10
    punpcklqdq %xmm7, %xmm10
    movdqa %xmm6, %xmm11
    punpckhqdq %xmm7, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3856(%r10), %xmm8
    pmulhw 3840(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm6
    punpcklqdq %xmm11, %xmm6
    movdqa %xmm10, %xmm7
    punpckhqdq %xmm11, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm1, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm1, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm1
    pmullw 2192(%r10), %xmm8
    pmulhw 2176(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm3, %xmm12
    psubw %xmm2, %xmm12
    paddw %xmm3, %xmm2
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm3
    pmullw 2160(%r10), %xmm8
    pmulhw 2144(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm5, %xmm12
    psubw %xmm4, %xmm12
    paddw %xmm5, %xmm4
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm5
    pmullw 2128(%r10), %xmm8
    pmulhw 2112(%r10), %xmm5
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm7, %xmm12
    psubw %xmm6, %xmm12
    paddw %xmm7, %xmm6
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 2096(%r10), %xmm8
    pmulhw 2080(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm2, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm2, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm2
    pmullw 1680(%r10), %xmm8
    pmulhw 1664(%r10), %xmm2
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm3, %xmm12
    psubw %xmm1, %xmm12
    paddw %xmm3, %xmm1
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm3
    pmullw 1680(%r10), %xmm8
    pmulhw 1664(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm6, %xmm12
    psubw %xmm4, %xmm12
    paddw %xmm6, %xmm4
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm6
    pmullw 1648(%r10), %xmm8
    pmulhw 1632(%r10), %xmm6
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm12
    psubw %xmm5, %xmm12
    paddw %xmm7, %xmm5
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1648(%r10), %xmm8
    pmulhw 1632(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm4, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm4, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm4
    pmullw 1424(%r10), %xmm8
    pmulhw 1408(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm5, %xmm12
    psubw %xmm1, %xmm12
    paddw %xmm5, %xmm1
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm5
    pmullw 1424(%r10), %xmm8
    pmulhw 1408(%r10), %xmm5
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    psubw %xmm2, %xmm12
    paddw %xmm6, %xmm2
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm6
    pmullw 1424(%r10), %xmm8
    pmulhw 1408(%r10), %xmm6
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm12
    psubw %xmm3, %xmm12
    paddw %xmm7, %xmm3
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1424(%r10), %xmm8
    pmulhw 1408(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqu %xmm0, 0(%rdi)
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqu %xmm1, 16(%rdi)
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqu %xmm2, 32(%rdi)
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqu %xmm3, 48(%rdi)
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqu %xmm4, 64(%rdi)
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqu %xmm5, 80(%rdi)
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqu %xmm6, 96(%rdi)
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqu %xmm7, 112(%rdi)
    movdqu 128(%rdi), %xmm0
    movdqu 144(%rdi), %xmm1
    movdqu 160(%rdi), %xmm2
    movdqu 176(%rdi), %xmm3
    movdqu 192(%rdi), %xmm4
    movdqu 208(%rdi), %xmm5
    movdqu 224(%rdi), %xmm6
    movdqu 240(%rdi), %xmm7
    movdqa %xmm0, %xmm12
    punpckldq %xmm1, %xmm12
    movdqa %xmm0, %xmm8
    punpckhdq %xmm1, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3376(%r10), %xmm8
    pmulhw 3360(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm0
    punpcklqdq %xmm8, %xmm0
    movdqa %xmm12, %xmm1
    punpckhqdq %xmm8, %xmm1
    movdqa %xmm2, %xmm12
    punpckldq %xmm3, %xmm12
    movdqa %xmm2, %xmm8
    punpckhdq %xmm3, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3408(%r10), %xmm8
    pmulhw 3392(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm2
    punpcklqdq %xmm8, %xmm2
    movdqa %xmm12, %xmm3
    punpckhqdq %xmm8, %xmm3
    movdqa %xmm4, %xmm12
    punpckldq %xmm5, %xmm12
    movdqa %xmm4, %xmm8
    punpckhdq %xmm5, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3440(%r10), %xmm8
    pmulhw 3424(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm4
    punpcklqdq %xmm8, %xmm4
    movdqa %xmm12, %xmm5
    punpckhqdq %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    punpckldq %xmm7, %xmm12
    movdqa %xmm6, %xmm8
    punpckhdq %xmm7, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3472(%r10), %xmm8
    pmulhw 3456(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm6
    punpcklqdq %xmm8, %xmm6
    movdqa %xmm12, %xmm7
    punpckhqdq %xmm8, %xmm7
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm11
    punpckhqdq %xmm1, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3888(%r10), %xmm8
    pmulhw 3872(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm0
    punpcklqdq %xmm11, %xmm0
    movdqa %xmm10, %xmm1
    punpckhqdq %xmm11, %xmm1
    movdqa %xmm2, %xmm10
    punpcklqdq %xmm3, %xmm10
    movdqa %xmm2, %xmm11
    punpckhqdq %xmm3, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3920(%r10), %xmm8
    pmulhw 3904(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm2
    punpcklqdq %xmm11, %xmm2
    movdqa %xmm10, %xmm3
    punpckhqdq %xmm11, %xmm3
    movdqa %xmm4, %xmm10
    punpcklqdq %xmm5, %xmm10
    movdqa %xmm4, %xmm11
    punpckhqdq %xmm5, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3952(%r10), %xmm8
    pmulhw 3936(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm4
    punpcklqdq %xmm11, %xmm4
    movdqa %xmm10, %xmm5
    punpckhqdq %xmm11, %xmm5
    movdqa %xmm6, %xmm10
    punpcklqdq %xmm7, %xmm10
    movdqa %xmm6, %xmm11
    punpckhqdq %xmm7, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3984(%r10), %xmm8
    pmulhw 3968(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm6
    punpcklqdq %xmm11, %xmm6
    movdqa %xmm10, %xmm7
    punpckhqdq %xmm11, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm1, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm1, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm1
    pmullw 2064(%r10), %xmm8
    pmulhw 2048(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm3, %xmm12
    psubw %xmm2, %xmm12
    paddw %xmm3, %xmm2
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm3
    pmullw 2032(%r10), %xmm8
    pmulhw 2016(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm5, %xmm12
    psubw %xmm4, %xmm12
    paddw %xmm5, %xmm4
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm5
    pmullw 2000(%r10), %xmm8
    pmulhw 1984(%r10), %xmm5
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm7, %xmm12
    psubw %xmm6, %xmm12
    paddw %xmm7, %xmm6
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1968(%r10), %xmm8
    pmulhw 1952(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm2, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm2, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm2
    pmullw 1616(%r10), %xmm8
    pmulhw 1600(%r10), %xmm2
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm3, %xmm12
    psubw %xmm1, %xmm12
    paddw %xmm3, %xmm1
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm3
    pmullw 1616(%r10), %xmm8
    pmulhw 1600(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm6, %xmm12
    psubw %xmm4, %xmm12
    paddw %xmm6, %xmm4
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm6
    pmullw 1584(%r10), %xmm8
    pmulhw 1568(%r10), %xmm6
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm12
    psubw %xmm5, %xmm12
    paddw %xmm7, %xmm5
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1584(%r10), %xmm8
    pmulhw 1568(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm4, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm4, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm4
    pmullw 1392(%r10), %xmm8
    pmulhw 1376(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm5, %xmm12
    psubw %xmm1, %xmm12
    paddw %xmm5, %xmm1
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm5
    pmullw 1392(%r10), %xmm8
    pmulhw 1376(%r10), %xmm5
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    psubw %xmm2, %xmm12
    paddw %xmm6, %xmm2
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm6
    pmullw 1392(%r10), %xmm8
    pmulhw 1376(%r10), %xmm6
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm12
    psubw %xmm3, %xmm12
    paddw %xmm7, %xmm3
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1392(%r10), %xmm8
    pmulhw 1376(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqu %xmm0, 128(%rdi)
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqu %xmm1, 144(%rdi)
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqu %xmm2, 160(%rdi)
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqu %xmm3, 176(%rdi)
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqu %xmm4, 192(%rdi)
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqu %xmm5, 208(%rdi)
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqu %xmm6, 224(%rdi)
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqu %xmm7, 240(%rdi)
    movdqu 256(%rdi), %xmm0
    movdqu 272(%rdi), %xmm1
    movdqu 288(%rdi), %xmm2
    movdqu 304(%rdi), %xmm3
    movdqu 320(%rdi), %xmm4
    movdqu 336(%rdi), %xmm5
    movdqu 352(%rdi), %xmm6
    movdqu 368(%rdi), %xmm7
    movdqa %xmm0, %xmm12
    punpckldq %xmm1, %xmm12
    movdqa %xmm0, %xmm8
    punpckhdq %xmm1, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3504(%r10), %xmm8
    pmulhw 3488(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm0
    punpcklqdq %xmm8, %xmm0
    movdqa %xmm12, %xmm1
    punpckhqdq %xmm8, %xmm1
    movdqa %xmm2, %xmm12
    punpckldq %xmm3, %xmm12
    movdqa %xmm2, %xmm8
    punpckhdq %xmm3, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3536(%r10), %xmm8
    pmulhw 3520(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm2
    punpcklqdq %xmm8, %xmm2
    movdqa %xmm12, %xmm3
    punpckhqdq %xmm8, %xmm3
    movdqa %xmm4, %xmm12
    punpckldq %xmm5, %xmm12
    movdqa %xmm4, %xmm8
    punpckhdq %xmm5, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3568(%r10), %xmm8
    pmulhw 3552(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm4
    punpcklqdq %xmm8, %xmm4
    movdqa %xmm12, %xmm5
    punpckhqdq %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    punpckldq %xmm7, %xmm12
    movdqa %xmm6, %xmm8
    punpckhdq %xmm7, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3600(%r10), %xmm8
    pmulhw 3584(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm6
    punpcklqdq %xmm8, %xmm6
    movdqa %xmm12, %xmm7
    punpckhqdq %xmm8, %xmm7
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm11
    punpckhqdq %xmm1, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 4016(%r10), %xmm8
    pmulhw 4000(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm0
    punpcklqdq %xmm11, %xmm0
    movdqa %xmm10, %xmm1
    punpckhqdq %xmm11, %xmm1
    movdqa %xmm2, %xmm10
    punpcklqdq %xmm3, %xmm10
    movdqa %xmm2, %xmm11
    punpckhqdq %xmm3, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 4048(%r10), %xmm8
    pmulhw 4032(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm2
    punpcklqdq %xmm11, %xmm2
    movdqa %xmm10, %xmm3
    punpckhqdq %xmm11, %xmm3
    movdqa %xmm4, %xmm10
    punpcklqdq %xmm5, %xmm10
    movdqa %xmm4, %xmm11
    punpckhqdq %xmm5, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 4080(%r10), %xmm8
    pmulhw 4064(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm4
    punpcklqdq %xmm11, %xmm4
    movdqa %xmm10, %xmm5
    punpckhqdq %xmm11, %xmm5
    movdqa %xmm6, %xmm10
    punpcklqdq %xmm7, %xmm10
    movdqa %xmm6, %xmm11
    punpckhqdq %xmm7, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 4112(%r10), %xmm8
    pmulhw 4096(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm6
    punpcklqdq %xmm11, %xmm6
    movdqa %xmm10, %xmm7
    punpckhqdq %xmm11, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm1, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm1, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm1
    pmullw 1936(%r10), %xmm8
    pmulhw 1920(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm3, %xmm12
    psubw %xmm2, %xmm12
    paddw %xmm3, %xmm2
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm3
    pmullw 1904(%r10), %xmm8
    pmulhw 1888(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm5, %xmm12
    psubw %xmm4, %xmm12
    paddw %xmm5, %xmm4
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm5
    pmullw 1872(%r10), %xmm8
    pmulhw 1856(%r10), %xmm5
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm7, %xmm12
    psubw %xmm6, %xmm12
    paddw %xmm7, %xmm6
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1840(%r10), %xmm8
    pmulhw 1824(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm2, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm2, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm2
    pmullw 1552(%r10), %xmm8
    pmulhw 1536(%r10), %xmm2
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm3, %xmm12
    psubw %xmm1, %xmm12
    paddw %xmm3, %xmm1
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm3
    pmullw 1552(%r10), %xmm8
    pmulhw 1536(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm6, %xmm12
    psubw %xmm4, %xmm12
    paddw %xmm6, %xmm4
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm6
    pmullw 1520(%r10), %xmm8
    pmulhw 1504(%r10), %xmm6
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm12
    psubw %xmm5, %xmm12
    paddw %xmm7, %xmm5
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1520(%r10), %xmm8
    pmulhw 1504(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm4, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm4, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm4
    pmullw 1360(%r10), %xmm8
    pmulhw 1344(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm5, %xmm12
    psubw %xmm1, %xmm12
    paddw %xmm5, %xmm1
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm5
    pmullw 1360(%r10), %xmm8
    pmulhw 1344(%r10), %xmm5
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    psubw %xmm2, %xmm12
    paddw %xmm6, %xmm2
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm6
    pmullw 1360(%r10), %xmm8
    pmulhw 1344(%r10), %xmm6
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm12
    psubw %xmm3, %xmm12
    paddw %xmm7, %xmm3
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1360(%r10), %xmm8
    pmulhw 1344(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqu %xmm0, 256(%rdi)
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqu %xmm1, 272(%rdi)
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqu %xmm2, 288(%rdi)
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqu %xmm3, 304(%rdi)
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqu %xmm4, 320(%rdi)
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqu %xmm5, 336(%rdi)
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqu %xmm6, 352(%rdi)
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqu %xmm7, 368(%rdi)
    movdqu 384(%rdi), %xmm0
    movdqu 400(%rdi), %xmm1
    movdqu 416(%rdi), %xmm2
    movdqu 432(%rdi), %xmm3
    movdqu 448(%rdi), %xmm4
    movdqu 464(%rdi), %xmm5
    movdqu 480(%rdi), %xmm6
    movdqu 496(%rdi), %xmm7
    movdqa %xmm0, %xmm12
    punpckldq %xmm1, %xmm12
    movdqa %xmm0, %xmm8
    punpckhdq %xmm1, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3632(%r10), %xmm8
    pmulhw 3616(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm0
    punpcklqdq %xmm8, %xmm0
    movdqa %xmm12, %xmm1
    punpckhqdq %xmm8, %xmm1
    movdqa %xmm2, %xmm12
    punpckldq %xmm3, %xmm12
    movdqa %xmm2, %xmm8
    punpckhdq %xmm3, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3664(%r10), %xmm8
    pmulhw 3648(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm2
    punpcklqdq %xmm8, %xmm2
    movdqa %xmm12, %xmm3
    punpckhqdq %xmm8, %xmm3
    movdqa %xmm4, %xmm12
    punpckldq %xmm5, %xmm12
    movdqa %xmm4, %xmm8
    punpckhdq %xmm5, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3696(%r10), %xmm8
    pmulhw 3680(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm4
    punpcklqdq %xmm8, %xmm4
    movdqa %xmm12, %xmm5
    punpckhqdq %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    punpckldq %xmm7, %xmm12
    movdqa %xmm6, %xmm8
    punpckhdq %xmm7, %xmm8
    movdqa %xmm12, %xmm10
    punpcklqdq %xmm8, %xmm10
    movdqa %xmm12, %xmm11
    punpckhqdq %xmm8, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 3728(%r10), %xmm8
    pmulhw 3712(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm12
    punpckldq %xmm11, %xmm12
    movdqa %xmm10, %xmm8
    punpckhdq %xmm11, %xmm8
    movdqa %xmm12, %xmm6
    punpcklqdq %xmm8, %xmm6
    movdqa %xmm12, %xmm7
    punpckhqdq %xmm8, %xmm7
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm11
    punpckhqdq %xmm1, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 4144(%r10), %xmm8
    pmulhw 4128(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm0
    punpcklqdq %xmm11, %xmm0
    movdqa %xmm10, %xmm1
    punpckhqdq %xmm11, %xmm1
    movdqa %xmm2, %xmm10
    punpcklqdq %xmm3, %xmm10
    movdqa %xmm2, %xmm11
    punpckhqdq %xmm3, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 4176(%r10), %xmm8
    pmulhw 4160(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm2
    punpcklqdq %xmm11, %xmm2
    movdqa %xmm10, %xmm3
    punpckhqdq %xmm11, %xmm3
    movdqa %xmm4, %xmm10
    punpcklqdq %xmm5, %xmm10
    movdqa %xmm4, %xmm11
    punpckhqdq %xmm5, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 4208(%r10), %xmm8
    pmulhw 4192(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm4
    punpcklqdq %xmm11, %xmm4
    movdqa %xmm10, %xmm5
    punpckhqdq %xmm11, %xmm5
    movdqa %xmm6, %xmm10
    punpcklqdq %xmm7, %xmm10
    movdqa %xmm6, %xmm11
    punpckhqdq %xmm7, %xmm11
    movdqa %xmm11, %xmm12
    psubw %xmm10, %xmm12
    paddw %xmm11, %xmm10
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm11
    pmullw 4240(%r10), %xmm8
    pmulhw 4224(%r10), %xmm11
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm11
    movdqa %xmm10, %xmm6
    punpcklqdq %xmm11, %xmm6
    movdqa %xmm10, %xmm7
    punpckhqdq %xmm11, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm1, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm1, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm1
    pmullw 1808(%r10), %xmm8
    pmulhw 1792(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm3, %xmm12
    psubw %xmm2, %xmm12
    paddw %xmm3, %xmm2
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm3
    pmullw 1776(%r10), %xmm8
    pmulhw 1760(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm5, %xmm12
    psubw %xmm4, %xmm12
    paddw %xmm5, %xmm4
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm5
    pmullw 1744(%r10), %xmm8
    pmulhw 1728(%r10), %xmm5
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm7, %xmm12
    psubw %xmm6, %xmm12
    paddw %xmm7, %xmm6
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1712(%r10), %xmm8
    pmulhw 1696(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm2, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm2, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm2
    pmullw 1488(%r10), %xmm8
    pmulhw 1472(%r10), %xmm2
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqa %xmm3, %xmm12
    psubw %xmm1, %xmm12
    paddw %xmm3, %xmm1
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm3
    pmullw 1488(%r10), %xmm8
    pmulhw 1472(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm6, %xmm12
    psubw %xmm4, %xmm12
    paddw %xmm6, %xmm4
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm6
    pmullw 1456(%r10), %xmm8
    pmulhw 1440(%r10), %xmm6
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm12
    psubw %xmm5, %xmm12
    paddw %xmm7, %xmm5
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1456(%r10), %xmm8
    pmulhw 1440(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm4, %xmm12
    psubw %xmm0, %xmm12
    paddw %xmm4, %xmm0
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm4
    pmullw 1328(%r10), %xmm8
    pmulhw 1312(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm5, %xmm12
    psubw %xmm1, %xmm12
    paddw %xmm5, %xmm1
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm5
    pmullw 1328(%r10), %xmm8
    pmulhw 1312(%r10), %xmm5
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqa %xmm6, %xmm12
    psubw %xmm2, %xmm12
    paddw %xmm6, %xmm2
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm6
    pmullw 1328(%r10), %xmm8
    pmulhw 1312(%r10), %xmm6
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqa %xmm7, %xmm12
    psubw %xmm3, %xmm12
    paddw %xmm7, %xmm3
    movdqa %xmm12, %xmm8
    movdqa %xmm12, %xmm7
    pmullw 1328(%r10), %xmm8
    pmulhw 1312(%r10), %xmm7
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqa %xmm0, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm0
    movdqu %xmm0, 384(%rdi)
    movdqa %xmm1, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqu %xmm1, 400(%rdi)
    movdqa %xmm2, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm2
    movdqu %xmm2, 416(%rdi)
    movdqa %xmm3, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqu %xmm3, 432(%rdi)
    movdqa %xmm4, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqu %xmm4, 448(%rdi)
    movdqa %xmm5, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm5
    movdqu %xmm5, 464(%rdi)
    movdqa %xmm6, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm6
    movdqu %xmm6, 480(%rdi)
    movdqa %xmm7, %xmm8
    pmulhw %xmm14, %xmm8
    paddw %xmm13, %xmm8
    psraw $10, %xmm8
    pmullw %xmm15, %xmm8
    psubw %xmm8, %xmm7
    movdqu %xmm7, 496(%rdi)
    movdqu 0(%rdi), %xmm0
    movdqu 128(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 0(%rdi)
    movdqu %xmm9, 128(%rdi)
    movdqu 16(%rdi), %xmm0
    movdqu 144(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 16(%rdi)
    movdqu %xmm9, 144(%rdi)
    movdqu 32(%rdi), %xmm0
    movdqu 160(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 32(%rdi)
    movdqu %xmm9, 160(%rdi)
    movdqu 48(%rdi), %xmm0
    movdqu 176(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 48(%rdi)
    movdqu %xmm9, 176(%rdi)
    movdqu 64(%rdi), %xmm0
    movdqu 192(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 64(%rdi)
    movdqu %xmm9, 192(%rdi)
    movdqu 80(%rdi), %xmm0
    movdqu 208(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 80(%rdi)
    movdqu %xmm9, 208(%rdi)
    movdqu 96(%rdi), %xmm0
    movdqu 224(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 96(%rdi)
    movdqu %xmm9, 224(%rdi)
    movdqu 112(%rdi), %xmm0
    movdqu 240(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1296(%r10), %xmm8
    pmulhw 1280(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 112(%rdi)
    movdqu %xmm9, 240(%rdi)
    movdqu 256(%rdi), %xmm0
    movdqu 384(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 256(%rdi)
    movdqu %xmm9, 384(%rdi)
    movdqu 272(%rdi), %xmm0
    movdqu 400(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 272(%rdi)
    movdqu %xmm9, 400(%rdi)
    movdqu 288(%rdi), %xmm0
    movdqu 416(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 288(%rdi)
    movdqu %xmm9, 416(%rdi)
    movdqu 304(%rdi), %xmm0
    movdqu 432(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 304(%rdi)
    movdqu %xmm9, 432(%rdi)
    movdqu 320(%rdi), %xmm0
    movdqu 448(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 320(%rdi)
    movdqu %xmm9, 448(%rdi)
    movdqu 336(%rdi), %xmm0
    movdqu 464(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 336(%rdi)
    movdqu %xmm9, 464(%rdi)
    movdqu 352(%rdi), %xmm0
    movdqu 480(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 352(%rdi)
    movdqu %xmm9, 480(%rdi)
    movdqu 368(%rdi), %xmm0
    movdqu 496(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm9
    pmullw 1264(%r10), %xmm8
    pmulhw 1248(%r10), %xmm9
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm9
    movdqu %xmm0, 368(%rdi)
    movdqu %xmm9, 496(%rdi)
    movdqu 0(%rdi), %xmm0
    movdqu 256(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 0(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 256(%rdi)
    movdqu 16(%rdi), %xmm0
    movdqu 272(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 16(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 272(%rdi)
    movdqu 32(%rdi), %xmm0
    movdqu 288(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 32(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 288(%rdi)
    movdqu 48(%rdi), %xmm0
    movdqu 304(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 48(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 304(%rdi)
    movdqu 64(%rdi), %xmm0
    movdqu 320(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 64(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 320(%rdi)
    movdqu 80(%rdi), %xmm0
    movdqu 336(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 80(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 336(%rdi)
    movdqu 96(%rdi), %xmm0
    movdqu 352(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 96(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 352(%rdi)
    movdqu 112(%rdi), %xmm0
    movdqu 368(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 112(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 368(%rdi)
    movdqu 128(%rdi), %xmm0
    movdqu 384(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 128(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 384(%rdi)
    movdqu 144(%rdi), %xmm0
    movdqu 400(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 144(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 400(%rdi)
    movdqu 160(%rdi), %xmm0
    movdqu 416(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 160(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 416(%rdi)
    movdqu 176(%rdi), %xmm0
    movdqu 432(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 176(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 432(%rdi)
    movdqu 192(%rdi), %xmm0
    movdqu 448(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 192(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 448(%rdi)
    movdqu 208(%rdi), %xmm0
    movdqu 464(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 208(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 464(%rdi)
    movdqu 224(%rdi), %xmm0
    movdqu 480(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 224(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 480(%rdi)
    movdqu 240(%rdi), %xmm0
    movdqu 496(%rdi), %xmm1
    movdqa %xmm1, %xmm2
    psubw %xmm0, %xmm2
    paddw %xmm1, %xmm0
    movdqa %xmm2, %xmm8
    movdqa %xmm2, %xmm1
    pmullw 1232(%r10), %xmm8
    pmulhw 1216(%r10), %xmm1
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm1
    movdqa %xmm0, %xmm8
    movdqa %xmm0, %xmm3
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm3
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm3
    movdqa %xmm3, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm3
    movdqu %xmm3, 240(%rdi)
    movdqa %xmm1, %xmm8
    movdqa %xmm1, %xmm4
    pmullw 192(%r10), %xmm8
    pmulhw 192(%r10), %xmm4
    pmulhw %xmm15, %xmm8
    psubw %xmm8, %xmm4
    movdqa %xmm4, %xmm8
    psraw $15, %xmm8
    pand %xmm15, %xmm8
    paddw %xmm8, %xmm4
    movdqu %xmm4, 496(%rdi)
    pxor %xmm0, %xmm0
    pxor %xmm1, %xmm1
    pxor %xmm2, %xmm2
    pxor %xmm3, %xmm3
    pxor %xmm4, %xmm4
    pxor %xmm5, %xmm5
    pxor %xmm6, %xmm6
    pxor %xmm7, %xmm7
    pxor %xmm8, %xmm8
    pxor %xmm9, %xmm9
    pxor %xmm10, %xmm10
    pxor %xmm11, %xmm11
    pxor %xmm12, %xmm12
    pxor %xmm13, %xmm13
    pxor %xmm14, %xmm14
    pxor %xmm15, %xmm15
#if defined(_WIN64)
    movdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    movdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    movdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    movdqu 64(%rsp), %xmm9
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    movdqu 80(%rsp), %xmm10
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    movdqu 96(%rsp), %xmm11
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    movdqu 112(%rsp), %xmm12
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    movdqu 128(%rsp), %xmm13
    movq $0, 128(%rsp)
    movq $0, 136(%rsp)
    movdqu 144(%rsp), %xmm14
    movq $0, 144(%rsp)
    movq $0, 152(%rsp)
    movdqu 160(%rsp), %xmm15
    movq $0, 160(%rsp)
    movq $0, 168(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $184, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_invntt_sse41)

OHQC_OML_FUNC_START(ohqc_oml_polyvec_basemul_acc_avx512)
#if defined(_WIN64)
    subq $24, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
    movq %r8, %rdx
    movq %r9, %rcx
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa64 0(%r10), %zmm16
    vmovdqa64 64(%r10), %zmm17
    vmovdqa64 960(%r10), %zmm18
    vmovdqa64 256(%r10), %zmm19
    vmovdqa64 320(%r10), %zmm20
    vmovdqa64 9344(%r10), %zmm21
    vmovdqa64 9408(%r10), %zmm22
    vpxord %zmm23, %zmm23, %zmm23
    vpxord %zmm24, %zmm24, %zmm24
    testq %rcx, %rcx
    jz .Lbm512_done_0
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm512_loop_0:
    vmovdqu64 0(%r8), %zmm1
    vmovdqu64 64(%r8), %zmm2
    vpshufb %zmm18, %zmm1, %zmm1
    vpshufb %zmm18, %zmm2, %zmm2
    vpunpcklqdq %zmm2, %zmm1, %zmm25
    vpunpckhqdq %zmm2, %zmm1, %zmm26
    vmovdqu64 0(%r9), %zmm1
    vmovdqu64 64(%r9), %zmm2
    vpshufb %zmm18, %zmm1, %zmm1
    vpshufb %zmm18, %zmm2, %zmm2
    vpunpcklqdq %zmm2, %zmm1, %zmm27
    vpunpckhqdq %zmm2, %zmm1, %zmm0
    vpmullw %zmm0, %zmm26, %zmm1
    vpmulhw %zmm0, %zmm26, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpmullw %zmm22, %zmm3, %zmm1
    vpmulhw %zmm21, %zmm3, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm23, %zmm23
    vpmullw %zmm27, %zmm25, %zmm1
    vpmulhw %zmm27, %zmm25, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm23, %zmm23
    vpmullw %zmm0, %zmm25, %zmm1
    vpmulhw %zmm0, %zmm25, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm24, %zmm24
    vpmullw %zmm27, %zmm26, %zmm1
    vpmulhw %zmm27, %zmm26, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm24, %zmm24
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm512_loop_0
.Lbm512_done_0:
    vpmullw %zmm20, %zmm23, %zmm1
    vpmulhw %zmm19, %zmm23, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm23
    vpsraw $15, %zmm23, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm23, %zmm23
    vpmullw %zmm20, %zmm24, %zmm1
    vpmulhw %zmm19, %zmm24, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm24
    vpsraw $15, %zmm24, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm24, %zmm24
    vpunpcklwd %zmm24, %zmm23, %zmm1
    vpunpckhwd %zmm24, %zmm23, %zmm2
    vmovdqu64 %zmm1, 0(%rdi)
    vmovdqu64 %zmm2, 64(%rdi)
    vmovdqa64 9472(%r10), %zmm21
    vmovdqa64 9536(%r10), %zmm22
    vpxord %zmm23, %zmm23, %zmm23
    vpxord %zmm24, %zmm24, %zmm24
    testq %rcx, %rcx
    jz .Lbm512_done_1
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm512_loop_1:
    vmovdqu64 128(%r8), %zmm1
    vmovdqu64 192(%r8), %zmm2
    vpshufb %zmm18, %zmm1, %zmm1
    vpshufb %zmm18, %zmm2, %zmm2
    vpunpcklqdq %zmm2, %zmm1, %zmm25
    vpunpckhqdq %zmm2, %zmm1, %zmm26
    vmovdqu64 128(%r9), %zmm1
    vmovdqu64 192(%r9), %zmm2
    vpshufb %zmm18, %zmm1, %zmm1
    vpshufb %zmm18, %zmm2, %zmm2
    vpunpcklqdq %zmm2, %zmm1, %zmm27
    vpunpckhqdq %zmm2, %zmm1, %zmm0
    vpmullw %zmm0, %zmm26, %zmm1
    vpmulhw %zmm0, %zmm26, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpmullw %zmm22, %zmm3, %zmm1
    vpmulhw %zmm21, %zmm3, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm23, %zmm23
    vpmullw %zmm27, %zmm25, %zmm1
    vpmulhw %zmm27, %zmm25, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm23, %zmm23
    vpmullw %zmm0, %zmm25, %zmm1
    vpmulhw %zmm0, %zmm25, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm24, %zmm24
    vpmullw %zmm27, %zmm26, %zmm1
    vpmulhw %zmm27, %zmm26, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm24, %zmm24
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm512_loop_1
.Lbm512_done_1:
    vpmullw %zmm20, %zmm23, %zmm1
    vpmulhw %zmm19, %zmm23, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm23
    vpsraw $15, %zmm23, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm23, %zmm23
    vpmullw %zmm20, %zmm24, %zmm1
    vpmulhw %zmm19, %zmm24, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm24
    vpsraw $15, %zmm24, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm24, %zmm24
    vpunpcklwd %zmm24, %zmm23, %zmm1
    vpunpckhwd %zmm24, %zmm23, %zmm2
    vmovdqu64 %zmm1, 128(%rdi)
    vmovdqu64 %zmm2, 192(%rdi)
    vmovdqa64 9600(%r10), %zmm21
    vmovdqa64 9664(%r10), %zmm22
    vpxord %zmm23, %zmm23, %zmm23
    vpxord %zmm24, %zmm24, %zmm24
    testq %rcx, %rcx
    jz .Lbm512_done_2
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm512_loop_2:
    vmovdqu64 256(%r8), %zmm1
    vmovdqu64 320(%r8), %zmm2
    vpshufb %zmm18, %zmm1, %zmm1
    vpshufb %zmm18, %zmm2, %zmm2
    vpunpcklqdq %zmm2, %zmm1, %zmm25
    vpunpckhqdq %zmm2, %zmm1, %zmm26
    vmovdqu64 256(%r9), %zmm1
    vmovdqu64 320(%r9), %zmm2
    vpshufb %zmm18, %zmm1, %zmm1
    vpshufb %zmm18, %zmm2, %zmm2
    vpunpcklqdq %zmm2, %zmm1, %zmm27
    vpunpckhqdq %zmm2, %zmm1, %zmm0
    vpmullw %zmm0, %zmm26, %zmm1
    vpmulhw %zmm0, %zmm26, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpmullw %zmm22, %zmm3, %zmm1
    vpmulhw %zmm21, %zmm3, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm23, %zmm23
    vpmullw %zmm27, %zmm25, %zmm1
    vpmulhw %zmm27, %zmm25, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm23, %zmm23
    vpmullw %zmm0, %zmm25, %zmm1
    vpmulhw %zmm0, %zmm25, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm24, %zmm24
    vpmullw %zmm27, %zmm26, %zmm1
    vpmulhw %zmm27, %zmm26, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm24, %zmm24
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm512_loop_2
.Lbm512_done_2:
    vpmullw %zmm20, %zmm23, %zmm1
    vpmulhw %zmm19, %zmm23, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm23
    vpsraw $15, %zmm23, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm23, %zmm23
    vpmullw %zmm20, %zmm24, %zmm1
    vpmulhw %zmm19, %zmm24, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm24
    vpsraw $15, %zmm24, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm24, %zmm24
    vpunpcklwd %zmm24, %zmm23, %zmm1
    vpunpckhwd %zmm24, %zmm23, %zmm2
    vmovdqu64 %zmm1, 256(%rdi)
    vmovdqu64 %zmm2, 320(%rdi)
    vmovdqa64 9728(%r10), %zmm21
    vmovdqa64 9792(%r10), %zmm22
    vpxord %zmm23, %zmm23, %zmm23
    vpxord %zmm24, %zmm24, %zmm24
    testq %rcx, %rcx
    jz .Lbm512_done_3
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm512_loop_3:
    vmovdqu64 384(%r8), %zmm1
    vmovdqu64 448(%r8), %zmm2
    vpshufb %zmm18, %zmm1, %zmm1
    vpshufb %zmm18, %zmm2, %zmm2
    vpunpcklqdq %zmm2, %zmm1, %zmm25
    vpunpckhqdq %zmm2, %zmm1, %zmm26
    vmovdqu64 384(%r9), %zmm1
    vmovdqu64 448(%r9), %zmm2
    vpshufb %zmm18, %zmm1, %zmm1
    vpshufb %zmm18, %zmm2, %zmm2
    vpunpcklqdq %zmm2, %zmm1, %zmm27
    vpunpckhqdq %zmm2, %zmm1, %zmm0
    vpmullw %zmm0, %zmm26, %zmm1
    vpmulhw %zmm0, %zmm26, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpmullw %zmm22, %zmm3, %zmm1
    vpmulhw %zmm21, %zmm3, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm23, %zmm23
    vpmullw %zmm27, %zmm25, %zmm1
    vpmulhw %zmm27, %zmm25, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm23, %zmm23
    vpmullw %zmm0, %zmm25, %zmm1
    vpmulhw %zmm0, %zmm25, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm24, %zmm24
    vpmullw %zmm27, %zmm26, %zmm1
    vpmulhw %zmm27, %zmm26, %zmm2
    vpmullw %zmm17, %zmm1, %zmm1
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm3
    vpaddw %zmm3, %zmm24, %zmm24
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm512_loop_3
.Lbm512_done_3:
    vpmullw %zmm20, %zmm23, %zmm1
    vpmulhw %zmm19, %zmm23, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm23
    vpsraw $15, %zmm23, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm23, %zmm23
    vpmullw %zmm20, %zmm24, %zmm1
    vpmulhw %zmm19, %zmm24, %zmm2
    vpmulhw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm2, %zmm24
    vpsraw $15, %zmm24, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm24, %zmm24
    vpunpcklwd %zmm24, %zmm23, %zmm1
    vpunpckhwd %zmm24, %zmm23, %zmm2
    vmovdqu64 %zmm1, 384(%rdi)
    vmovdqu64 %zmm2, 448(%rdi)
    vpxord %zmm0, %zmm0, %zmm0
    vpxord %zmm1, %zmm1, %zmm1
    vpxord %zmm2, %zmm2, %zmm2
    vpxord %zmm3, %zmm3, %zmm3
    vpxord %zmm16, %zmm16, %zmm16
    vpxord %zmm17, %zmm17, %zmm17
    vpxord %zmm18, %zmm18, %zmm18
    vpxord %zmm19, %zmm19, %zmm19
    vpxord %zmm20, %zmm20, %zmm20
    vpxord %zmm21, %zmm21, %zmm21
    vpxord %zmm22, %zmm22, %zmm22
    vpxord %zmm23, %zmm23, %zmm23
    vpxord %zmm24, %zmm24, %zmm24
    vpxord %zmm25, %zmm25, %zmm25
    vpxord %zmm26, %zmm26, %zmm26
    vpxord %zmm27, %zmm27, %zmm27
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $24, %rsp
    xorq %r10, %r10
    xorq %r11, %r11
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %r11, %r11
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rcx, %rcx
    xorq %rdi, %rdi
    xorq %rdx, %rdx
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_polyvec_basemul_acc_avx512)

OHQC_OML_FUNC_START(ohqc_oml_polyvec_basemul_acc_avx2)
#if defined(_WIN64)
    subq $184, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    vmovdqu %xmm6, 16(%rsp)
    vmovdqu %xmm7, 32(%rsp)
    vmovdqu %xmm8, 48(%rsp)
    vmovdqu %xmm9, 64(%rsp)
    vmovdqu %xmm10, 80(%rsp)
    vmovdqu %xmm11, 96(%rsp)
    vmovdqu %xmm12, 112(%rsp)
    vmovdqu %xmm13, 128(%rsp)
    vmovdqu %xmm14, 144(%rsp)
    vmovdqu %xmm15, 160(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
    movq %r8, %rdx
    movq %r9, %rcx
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa 0(%r10), %ymm15
    vmovdqa 64(%r10), %ymm14
    vmovdqa 960(%r10), %ymm13
    vmovdqa 256(%r10), %ymm12
    vmovdqa 320(%r10), %ymm11
    vmovdqa 8800(%r10), %ymm10
    vmovdqa 8832(%r10), %ymm9
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm7, %ymm7, %ymm7
    testq %rcx, %rcx
    jz .Lbm256_done_0
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm256_loop_0:
    vmovdqu 0(%r8), %ymm0
    vmovdqu 32(%r8), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm6
    vpunpckhqdq %ymm1, %ymm0, %ymm5
    vmovdqu 0(%r9), %ymm0
    vmovdqu 32(%r9), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm4
    vpunpckhqdq %ymm1, %ymm0, %ymm3
    vpmullw %ymm3, %ymm5, %ymm0
    vpmulhw %ymm3, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpmullw %ymm9, %ymm2, %ymm0
    vpmulhw %ymm10, %ymm2, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm4, %ymm6, %ymm0
    vpmulhw %ymm4, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm3, %ymm6, %ymm0
    vpmulhw %ymm3, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    vpmullw %ymm4, %ymm5, %ymm0
    vpmulhw %ymm4, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm256_loop_0
.Lbm256_done_0:
    vpmullw %ymm11, %ymm8, %ymm0
    vpmulhw %ymm12, %ymm8, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm8
    vpsraw $15, %ymm8, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm8, %ymm8
    vpmullw %ymm11, %ymm7, %ymm0
    vpmulhw %ymm12, %ymm7, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm7
    vpsraw $15, %ymm7, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm7, %ymm7
    vpunpcklwd %ymm7, %ymm8, %ymm0
    vpunpckhwd %ymm7, %ymm8, %ymm1
    vmovdqu %ymm0, 0(%rdi)
    vmovdqu %ymm1, 32(%rdi)
    vmovdqa 8864(%r10), %ymm10
    vmovdqa 8896(%r10), %ymm9
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm7, %ymm7, %ymm7
    testq %rcx, %rcx
    jz .Lbm256_done_1
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm256_loop_1:
    vmovdqu 64(%r8), %ymm0
    vmovdqu 96(%r8), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm6
    vpunpckhqdq %ymm1, %ymm0, %ymm5
    vmovdqu 64(%r9), %ymm0
    vmovdqu 96(%r9), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm4
    vpunpckhqdq %ymm1, %ymm0, %ymm3
    vpmullw %ymm3, %ymm5, %ymm0
    vpmulhw %ymm3, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpmullw %ymm9, %ymm2, %ymm0
    vpmulhw %ymm10, %ymm2, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm4, %ymm6, %ymm0
    vpmulhw %ymm4, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm3, %ymm6, %ymm0
    vpmulhw %ymm3, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    vpmullw %ymm4, %ymm5, %ymm0
    vpmulhw %ymm4, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm256_loop_1
.Lbm256_done_1:
    vpmullw %ymm11, %ymm8, %ymm0
    vpmulhw %ymm12, %ymm8, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm8
    vpsraw $15, %ymm8, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm8, %ymm8
    vpmullw %ymm11, %ymm7, %ymm0
    vpmulhw %ymm12, %ymm7, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm7
    vpsraw $15, %ymm7, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm7, %ymm7
    vpunpcklwd %ymm7, %ymm8, %ymm0
    vpunpckhwd %ymm7, %ymm8, %ymm1
    vmovdqu %ymm0, 64(%rdi)
    vmovdqu %ymm1, 96(%rdi)
    vmovdqa 8928(%r10), %ymm10
    vmovdqa 8960(%r10), %ymm9
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm7, %ymm7, %ymm7
    testq %rcx, %rcx
    jz .Lbm256_done_2
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm256_loop_2:
    vmovdqu 128(%r8), %ymm0
    vmovdqu 160(%r8), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm6
    vpunpckhqdq %ymm1, %ymm0, %ymm5
    vmovdqu 128(%r9), %ymm0
    vmovdqu 160(%r9), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm4
    vpunpckhqdq %ymm1, %ymm0, %ymm3
    vpmullw %ymm3, %ymm5, %ymm0
    vpmulhw %ymm3, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpmullw %ymm9, %ymm2, %ymm0
    vpmulhw %ymm10, %ymm2, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm4, %ymm6, %ymm0
    vpmulhw %ymm4, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm3, %ymm6, %ymm0
    vpmulhw %ymm3, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    vpmullw %ymm4, %ymm5, %ymm0
    vpmulhw %ymm4, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm256_loop_2
.Lbm256_done_2:
    vpmullw %ymm11, %ymm8, %ymm0
    vpmulhw %ymm12, %ymm8, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm8
    vpsraw $15, %ymm8, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm8, %ymm8
    vpmullw %ymm11, %ymm7, %ymm0
    vpmulhw %ymm12, %ymm7, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm7
    vpsraw $15, %ymm7, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm7, %ymm7
    vpunpcklwd %ymm7, %ymm8, %ymm0
    vpunpckhwd %ymm7, %ymm8, %ymm1
    vmovdqu %ymm0, 128(%rdi)
    vmovdqu %ymm1, 160(%rdi)
    vmovdqa 8992(%r10), %ymm10
    vmovdqa 9024(%r10), %ymm9
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm7, %ymm7, %ymm7
    testq %rcx, %rcx
    jz .Lbm256_done_3
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm256_loop_3:
    vmovdqu 192(%r8), %ymm0
    vmovdqu 224(%r8), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm6
    vpunpckhqdq %ymm1, %ymm0, %ymm5
    vmovdqu 192(%r9), %ymm0
    vmovdqu 224(%r9), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm4
    vpunpckhqdq %ymm1, %ymm0, %ymm3
    vpmullw %ymm3, %ymm5, %ymm0
    vpmulhw %ymm3, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpmullw %ymm9, %ymm2, %ymm0
    vpmulhw %ymm10, %ymm2, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm4, %ymm6, %ymm0
    vpmulhw %ymm4, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm3, %ymm6, %ymm0
    vpmulhw %ymm3, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    vpmullw %ymm4, %ymm5, %ymm0
    vpmulhw %ymm4, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm256_loop_3
.Lbm256_done_3:
    vpmullw %ymm11, %ymm8, %ymm0
    vpmulhw %ymm12, %ymm8, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm8
    vpsraw $15, %ymm8, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm8, %ymm8
    vpmullw %ymm11, %ymm7, %ymm0
    vpmulhw %ymm12, %ymm7, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm7
    vpsraw $15, %ymm7, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm7, %ymm7
    vpunpcklwd %ymm7, %ymm8, %ymm0
    vpunpckhwd %ymm7, %ymm8, %ymm1
    vmovdqu %ymm0, 192(%rdi)
    vmovdqu %ymm1, 224(%rdi)
    vmovdqa 9056(%r10), %ymm10
    vmovdqa 9088(%r10), %ymm9
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm7, %ymm7, %ymm7
    testq %rcx, %rcx
    jz .Lbm256_done_4
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm256_loop_4:
    vmovdqu 256(%r8), %ymm0
    vmovdqu 288(%r8), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm6
    vpunpckhqdq %ymm1, %ymm0, %ymm5
    vmovdqu 256(%r9), %ymm0
    vmovdqu 288(%r9), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm4
    vpunpckhqdq %ymm1, %ymm0, %ymm3
    vpmullw %ymm3, %ymm5, %ymm0
    vpmulhw %ymm3, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpmullw %ymm9, %ymm2, %ymm0
    vpmulhw %ymm10, %ymm2, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm4, %ymm6, %ymm0
    vpmulhw %ymm4, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm3, %ymm6, %ymm0
    vpmulhw %ymm3, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    vpmullw %ymm4, %ymm5, %ymm0
    vpmulhw %ymm4, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm256_loop_4
.Lbm256_done_4:
    vpmullw %ymm11, %ymm8, %ymm0
    vpmulhw %ymm12, %ymm8, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm8
    vpsraw $15, %ymm8, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm8, %ymm8
    vpmullw %ymm11, %ymm7, %ymm0
    vpmulhw %ymm12, %ymm7, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm7
    vpsraw $15, %ymm7, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm7, %ymm7
    vpunpcklwd %ymm7, %ymm8, %ymm0
    vpunpckhwd %ymm7, %ymm8, %ymm1
    vmovdqu %ymm0, 256(%rdi)
    vmovdqu %ymm1, 288(%rdi)
    vmovdqa 9120(%r10), %ymm10
    vmovdqa 9152(%r10), %ymm9
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm7, %ymm7, %ymm7
    testq %rcx, %rcx
    jz .Lbm256_done_5
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm256_loop_5:
    vmovdqu 320(%r8), %ymm0
    vmovdqu 352(%r8), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm6
    vpunpckhqdq %ymm1, %ymm0, %ymm5
    vmovdqu 320(%r9), %ymm0
    vmovdqu 352(%r9), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm4
    vpunpckhqdq %ymm1, %ymm0, %ymm3
    vpmullw %ymm3, %ymm5, %ymm0
    vpmulhw %ymm3, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpmullw %ymm9, %ymm2, %ymm0
    vpmulhw %ymm10, %ymm2, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm4, %ymm6, %ymm0
    vpmulhw %ymm4, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm3, %ymm6, %ymm0
    vpmulhw %ymm3, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    vpmullw %ymm4, %ymm5, %ymm0
    vpmulhw %ymm4, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm256_loop_5
.Lbm256_done_5:
    vpmullw %ymm11, %ymm8, %ymm0
    vpmulhw %ymm12, %ymm8, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm8
    vpsraw $15, %ymm8, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm8, %ymm8
    vpmullw %ymm11, %ymm7, %ymm0
    vpmulhw %ymm12, %ymm7, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm7
    vpsraw $15, %ymm7, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm7, %ymm7
    vpunpcklwd %ymm7, %ymm8, %ymm0
    vpunpckhwd %ymm7, %ymm8, %ymm1
    vmovdqu %ymm0, 320(%rdi)
    vmovdqu %ymm1, 352(%rdi)
    vmovdqa 9184(%r10), %ymm10
    vmovdqa 9216(%r10), %ymm9
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm7, %ymm7, %ymm7
    testq %rcx, %rcx
    jz .Lbm256_done_6
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm256_loop_6:
    vmovdqu 384(%r8), %ymm0
    vmovdqu 416(%r8), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm6
    vpunpckhqdq %ymm1, %ymm0, %ymm5
    vmovdqu 384(%r9), %ymm0
    vmovdqu 416(%r9), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm4
    vpunpckhqdq %ymm1, %ymm0, %ymm3
    vpmullw %ymm3, %ymm5, %ymm0
    vpmulhw %ymm3, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpmullw %ymm9, %ymm2, %ymm0
    vpmulhw %ymm10, %ymm2, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm4, %ymm6, %ymm0
    vpmulhw %ymm4, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm3, %ymm6, %ymm0
    vpmulhw %ymm3, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    vpmullw %ymm4, %ymm5, %ymm0
    vpmulhw %ymm4, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm256_loop_6
.Lbm256_done_6:
    vpmullw %ymm11, %ymm8, %ymm0
    vpmulhw %ymm12, %ymm8, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm8
    vpsraw $15, %ymm8, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm8, %ymm8
    vpmullw %ymm11, %ymm7, %ymm0
    vpmulhw %ymm12, %ymm7, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm7
    vpsraw $15, %ymm7, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm7, %ymm7
    vpunpcklwd %ymm7, %ymm8, %ymm0
    vpunpckhwd %ymm7, %ymm8, %ymm1
    vmovdqu %ymm0, 384(%rdi)
    vmovdqu %ymm1, 416(%rdi)
    vmovdqa 9248(%r10), %ymm10
    vmovdqa 9280(%r10), %ymm9
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm7, %ymm7, %ymm7
    testq %rcx, %rcx
    jz .Lbm256_done_7
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm256_loop_7:
    vmovdqu 448(%r8), %ymm0
    vmovdqu 480(%r8), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm6
    vpunpckhqdq %ymm1, %ymm0, %ymm5
    vmovdqu 448(%r9), %ymm0
    vmovdqu 480(%r9), %ymm1
    vpshufb %ymm13, %ymm0, %ymm0
    vpshufb %ymm13, %ymm1, %ymm1
    vpunpcklqdq %ymm1, %ymm0, %ymm4
    vpunpckhqdq %ymm1, %ymm0, %ymm3
    vpmullw %ymm3, %ymm5, %ymm0
    vpmulhw %ymm3, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpmullw %ymm9, %ymm2, %ymm0
    vpmulhw %ymm10, %ymm2, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm4, %ymm6, %ymm0
    vpmulhw %ymm4, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm8, %ymm8
    vpmullw %ymm3, %ymm6, %ymm0
    vpmulhw %ymm3, %ymm6, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    vpmullw %ymm4, %ymm5, %ymm0
    vpmulhw %ymm4, %ymm5, %ymm1
    vpmullw %ymm14, %ymm0, %ymm0
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm2
    vpaddw %ymm2, %ymm7, %ymm7
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm256_loop_7
.Lbm256_done_7:
    vpmullw %ymm11, %ymm8, %ymm0
    vpmulhw %ymm12, %ymm8, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm8
    vpsraw $15, %ymm8, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm8, %ymm8
    vpmullw %ymm11, %ymm7, %ymm0
    vpmulhw %ymm12, %ymm7, %ymm1
    vpmulhw %ymm15, %ymm0, %ymm0
    vpsubw %ymm0, %ymm1, %ymm7
    vpsraw $15, %ymm7, %ymm0
    vpand %ymm15, %ymm0, %ymm0
    vpaddw %ymm0, %ymm7, %ymm7
    vpunpcklwd %ymm7, %ymm8, %ymm0
    vpunpckhwd %ymm7, %ymm8, %ymm1
    vmovdqu %ymm0, 448(%rdi)
    vmovdqu %ymm1, 480(%rdi)
    vpxor %ymm0, %ymm0, %ymm0
    vpxor %ymm1, %ymm1, %ymm1
    vpxor %ymm2, %ymm2, %ymm2
    vpxor %ymm3, %ymm3, %ymm3
    vpxor %ymm4, %ymm4, %ymm4
    vpxor %ymm5, %ymm5, %ymm5
    vpxor %ymm6, %ymm6, %ymm6
    vpxor %ymm7, %ymm7, %ymm7
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm9, %ymm9, %ymm9
    vpxor %ymm10, %ymm10, %ymm10
    vpxor %ymm11, %ymm11, %ymm11
    vpxor %ymm12, %ymm12, %ymm12
    vpxor %ymm13, %ymm13, %ymm13
    vpxor %ymm14, %ymm14, %ymm14
    vpxor %ymm15, %ymm15, %ymm15
#if defined(_WIN64)
    vmovdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    vmovdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    vmovdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    vmovdqu 64(%rsp), %xmm9
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    vmovdqu 80(%rsp), %xmm10
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    vmovdqu 96(%rsp), %xmm11
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    vmovdqu 112(%rsp), %xmm12
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    vmovdqu 128(%rsp), %xmm13
    movq $0, 128(%rsp)
    movq $0, 136(%rsp)
    vmovdqu 144(%rsp), %xmm14
    movq $0, 144(%rsp)
    movq $0, 152(%rsp)
    vmovdqu 160(%rsp), %xmm15
    movq $0, 160(%rsp)
    movq $0, 168(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $184, %rsp
    xorq %r10, %r10
    xorq %r11, %r11
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %r11, %r11
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rcx, %rcx
    xorq %rdi, %rdi
    xorq %rdx, %rdx
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_polyvec_basemul_acc_avx2)

OHQC_OML_FUNC_START(ohqc_oml_polyvec_basemul_acc_sse41)
#if defined(_WIN64)
    subq $168, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movdqu %xmm7, 16(%rsp)
    movdqu %xmm8, 32(%rsp)
    movdqu %xmm9, 48(%rsp)
    movdqu %xmm10, 64(%rsp)
    movdqu %xmm11, 80(%rsp)
    movdqu %xmm12, 96(%rsp)
    movdqu %xmm13, 112(%rsp)
    movdqu %xmm14, 128(%rsp)
    movdqu %xmm15, 144(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
    movq %r8, %rdx
    movq %r9, %rcx
#endif
    leaq .Loml_x86_consts(%rip), %r10
    movdqa 0(%r10), %xmm15
    movdqa 64(%r10), %xmm14
    movdqa 960(%r10), %xmm13
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_0
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_0:
    movdqu 0(%r8), %xmm0
    movdqu 16(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 0(%r9), %xmm0
    movdqu 16(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4272(%r10), %xmm0
    pmulhw 4256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_0
.Lbm128_done_0:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 0(%rdi)
    movdqu %xmm2, 16(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_1
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_1:
    movdqu 32(%r8), %xmm0
    movdqu 48(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 32(%r9), %xmm0
    movdqu 48(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4304(%r10), %xmm0
    pmulhw 4288(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_1
.Lbm128_done_1:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 32(%rdi)
    movdqu %xmm2, 48(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_2
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_2:
    movdqu 64(%r8), %xmm0
    movdqu 80(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 64(%r9), %xmm0
    movdqu 80(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4336(%r10), %xmm0
    pmulhw 4320(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_2
.Lbm128_done_2:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 64(%rdi)
    movdqu %xmm2, 80(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_3
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_3:
    movdqu 96(%r8), %xmm0
    movdqu 112(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 96(%r9), %xmm0
    movdqu 112(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4368(%r10), %xmm0
    pmulhw 4352(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_3
.Lbm128_done_3:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 96(%rdi)
    movdqu %xmm2, 112(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_4
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_4:
    movdqu 128(%r8), %xmm0
    movdqu 144(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 128(%r9), %xmm0
    movdqu 144(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4400(%r10), %xmm0
    pmulhw 4384(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_4
.Lbm128_done_4:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 128(%rdi)
    movdqu %xmm2, 144(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_5
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_5:
    movdqu 160(%r8), %xmm0
    movdqu 176(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 160(%r9), %xmm0
    movdqu 176(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4432(%r10), %xmm0
    pmulhw 4416(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_5
.Lbm128_done_5:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 160(%rdi)
    movdqu %xmm2, 176(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_6
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_6:
    movdqu 192(%r8), %xmm0
    movdqu 208(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 192(%r9), %xmm0
    movdqu 208(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4464(%r10), %xmm0
    pmulhw 4448(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_6
.Lbm128_done_6:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 192(%rdi)
    movdqu %xmm2, 208(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_7
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_7:
    movdqu 224(%r8), %xmm0
    movdqu 240(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 224(%r9), %xmm0
    movdqu 240(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4496(%r10), %xmm0
    pmulhw 4480(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_7
.Lbm128_done_7:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 224(%rdi)
    movdqu %xmm2, 240(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_8
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_8:
    movdqu 256(%r8), %xmm0
    movdqu 272(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 256(%r9), %xmm0
    movdqu 272(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4528(%r10), %xmm0
    pmulhw 4512(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_8
.Lbm128_done_8:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 256(%rdi)
    movdqu %xmm2, 272(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_9
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_9:
    movdqu 288(%r8), %xmm0
    movdqu 304(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 288(%r9), %xmm0
    movdqu 304(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4560(%r10), %xmm0
    pmulhw 4544(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_9
.Lbm128_done_9:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 288(%rdi)
    movdqu %xmm2, 304(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_10
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_10:
    movdqu 320(%r8), %xmm0
    movdqu 336(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 320(%r9), %xmm0
    movdqu 336(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4592(%r10), %xmm0
    pmulhw 4576(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_10
.Lbm128_done_10:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 320(%rdi)
    movdqu %xmm2, 336(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_11
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_11:
    movdqu 352(%r8), %xmm0
    movdqu 368(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 352(%r9), %xmm0
    movdqu 368(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4624(%r10), %xmm0
    pmulhw 4608(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_11
.Lbm128_done_11:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 352(%rdi)
    movdqu %xmm2, 368(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_12
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_12:
    movdqu 384(%r8), %xmm0
    movdqu 400(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 384(%r9), %xmm0
    movdqu 400(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4656(%r10), %xmm0
    pmulhw 4640(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_12
.Lbm128_done_12:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 384(%rdi)
    movdqu %xmm2, 400(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_13
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_13:
    movdqu 416(%r8), %xmm0
    movdqu 432(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 416(%r9), %xmm0
    movdqu 432(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4688(%r10), %xmm0
    pmulhw 4672(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_13
.Lbm128_done_13:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 416(%rdi)
    movdqu %xmm2, 432(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_14
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_14:
    movdqu 448(%r8), %xmm0
    movdqu 464(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 448(%r9), %xmm0
    movdqu 464(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4720(%r10), %xmm0
    pmulhw 4704(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_14
.Lbm128_done_14:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 448(%rdi)
    movdqu %xmm2, 464(%rdi)
    pxor %xmm12, %xmm12
    pxor %xmm11, %xmm11
    testq %rcx, %rcx
    jz .Lbm128_done_15
    movq %rsi, %r8
    movq %rdx, %r9
    movq %rcx, %r11
.Lbm128_loop_15:
    movdqu 480(%r8), %xmm0
    movdqu 496(%r8), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm10
    punpcklqdq %xmm1, %xmm10
    movdqa %xmm0, %xmm9
    punpckhqdq %xmm1, %xmm9
    movdqu 480(%r9), %xmm0
    movdqu 496(%r9), %xmm1
    pshufb %xmm13, %xmm0
    pshufb %xmm13, %xmm1
    movdqa %xmm0, %xmm8
    punpcklqdq %xmm1, %xmm8
    movdqa %xmm0, %xmm7
    punpckhqdq %xmm1, %xmm7
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm2
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm2
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    movdqa %xmm2, %xmm1
    pmullw 4752(%r10), %xmm0
    pmulhw 4736(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm12
    movdqa %xmm10, %xmm0
    movdqa %xmm10, %xmm1
    pmullw %xmm7, %xmm0
    pmulhw %xmm7, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    movdqa %xmm9, %xmm0
    movdqa %xmm9, %xmm1
    pmullw %xmm8, %xmm0
    pmulhw %xmm8, %xmm1
    pmullw %xmm14, %xmm0
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    paddw %xmm1, %xmm11
    addq $512, %r8
    addq $512, %r9
    decq %r11
    jnz .Lbm128_loop_15
.Lbm128_done_15:
    movdqa %xmm12, %xmm0
    movdqa %xmm12, %xmm2
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm2
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm2
    movdqa %xmm2, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm2
    movdqa %xmm11, %xmm0
    movdqa %xmm11, %xmm1
    pmullw 320(%r10), %xmm0
    pmulhw 256(%r10), %xmm1
    pmulhw %xmm15, %xmm0
    psubw %xmm0, %xmm1
    movdqa %xmm1, %xmm0
    psraw $15, %xmm0
    pand %xmm15, %xmm0
    paddw %xmm0, %xmm1
    movdqa %xmm2, %xmm0
    punpcklwd %xmm1, %xmm0
    punpckhwd %xmm1, %xmm2
    movdqu %xmm0, 480(%rdi)
    movdqu %xmm2, 496(%rdi)
    pxor %xmm0, %xmm0
    pxor %xmm1, %xmm1
    pxor %xmm2, %xmm2
    pxor %xmm7, %xmm7
    pxor %xmm8, %xmm8
    pxor %xmm9, %xmm9
    pxor %xmm10, %xmm10
    pxor %xmm11, %xmm11
    pxor %xmm12, %xmm12
    pxor %xmm13, %xmm13
    pxor %xmm14, %xmm14
    pxor %xmm15, %xmm15
#if defined(_WIN64)
    movdqu 16(%rsp), %xmm7
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    movdqu 32(%rsp), %xmm8
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    movdqu 48(%rsp), %xmm9
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    movdqu 64(%rsp), %xmm10
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    movdqu 80(%rsp), %xmm11
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    movdqu 96(%rsp), %xmm12
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    movdqu 112(%rsp), %xmm13
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    movdqu 128(%rsp), %xmm14
    movq $0, 128(%rsp)
    movq $0, 136(%rsp)
    movdqu 144(%rsp), %xmm15
    movq $0, 144(%rsp)
    movq $0, 152(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $168, %rsp
    xorq %r10, %r10
    xorq %r11, %r11
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %r11, %r11
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rcx, %rcx
    xorq %rdi, %rdi
    xorq %rdx, %rdx
    xorq %rsi, %rsi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_polyvec_basemul_acc_sse41)

OHQC_OML_FUNC_START(ohqc_oml_poly_normalize_avx512)
#if defined(_WIN64)
    subq $8, %rsp
    movq %rdi, 0(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa64 0(%r10), %zmm16
    vmovdqa64 128(%r10), %zmm17
    vmovdqa64 192(%r10), %zmm18
    vmovdqu64 0(%rdi), %zmm0
    vpmulhw %zmm17, %zmm0, %zmm1
    vpaddw %zmm18, %zmm1, %zmm1
    vpsraw $10, %zmm1, %zmm1
    vpmullw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm0, %zmm0
    vpsraw $15, %zmm0, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm0, %zmm0
    vmovdqu64 %zmm0, 0(%rdi)
    vmovdqu64 64(%rdi), %zmm0
    vpmulhw %zmm17, %zmm0, %zmm1
    vpaddw %zmm18, %zmm1, %zmm1
    vpsraw $10, %zmm1, %zmm1
    vpmullw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm0, %zmm0
    vpsraw $15, %zmm0, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm0, %zmm0
    vmovdqu64 %zmm0, 64(%rdi)
    vmovdqu64 128(%rdi), %zmm0
    vpmulhw %zmm17, %zmm0, %zmm1
    vpaddw %zmm18, %zmm1, %zmm1
    vpsraw $10, %zmm1, %zmm1
    vpmullw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm0, %zmm0
    vpsraw $15, %zmm0, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm0, %zmm0
    vmovdqu64 %zmm0, 128(%rdi)
    vmovdqu64 192(%rdi), %zmm0
    vpmulhw %zmm17, %zmm0, %zmm1
    vpaddw %zmm18, %zmm1, %zmm1
    vpsraw $10, %zmm1, %zmm1
    vpmullw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm0, %zmm0
    vpsraw $15, %zmm0, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm0, %zmm0
    vmovdqu64 %zmm0, 192(%rdi)
    vmovdqu64 256(%rdi), %zmm0
    vpmulhw %zmm17, %zmm0, %zmm1
    vpaddw %zmm18, %zmm1, %zmm1
    vpsraw $10, %zmm1, %zmm1
    vpmullw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm0, %zmm0
    vpsraw $15, %zmm0, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm0, %zmm0
    vmovdqu64 %zmm0, 256(%rdi)
    vmovdqu64 320(%rdi), %zmm0
    vpmulhw %zmm17, %zmm0, %zmm1
    vpaddw %zmm18, %zmm1, %zmm1
    vpsraw $10, %zmm1, %zmm1
    vpmullw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm0, %zmm0
    vpsraw $15, %zmm0, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm0, %zmm0
    vmovdqu64 %zmm0, 320(%rdi)
    vmovdqu64 384(%rdi), %zmm0
    vpmulhw %zmm17, %zmm0, %zmm1
    vpaddw %zmm18, %zmm1, %zmm1
    vpsraw $10, %zmm1, %zmm1
    vpmullw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm0, %zmm0
    vpsraw $15, %zmm0, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm0, %zmm0
    vmovdqu64 %zmm0, 384(%rdi)
    vmovdqu64 448(%rdi), %zmm0
    vpmulhw %zmm17, %zmm0, %zmm1
    vpaddw %zmm18, %zmm1, %zmm1
    vpsraw $10, %zmm1, %zmm1
    vpmullw %zmm16, %zmm1, %zmm1
    vpsubw %zmm1, %zmm0, %zmm0
    vpsraw $15, %zmm0, %zmm1
    vpandd %zmm16, %zmm1, %zmm1
    vpaddw %zmm1, %zmm0, %zmm0
    vmovdqu64 %zmm0, 448(%rdi)
    vpxord %zmm0, %zmm0, %zmm0
    vpxord %zmm1, %zmm1, %zmm1
    vpxord %zmm16, %zmm16, %zmm16
    vpxord %zmm17, %zmm17, %zmm17
    vpxord %zmm18, %zmm18, %zmm18
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $8, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_poly_normalize_avx512)

OHQC_OML_FUNC_START(ohqc_oml_poly_normalize_avx2)
#if defined(_WIN64)
    subq $8, %rsp
    movq %rdi, 0(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa 0(%r10), %ymm2
    vmovdqa 128(%r10), %ymm3
    vmovdqa 192(%r10), %ymm4
    vmovdqu 0(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 0(%rdi)
    vmovdqu 32(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 32(%rdi)
    vmovdqu 64(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 64(%rdi)
    vmovdqu 96(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 96(%rdi)
    vmovdqu 128(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 128(%rdi)
    vmovdqu 160(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 160(%rdi)
    vmovdqu 192(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 192(%rdi)
    vmovdqu 224(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 224(%rdi)
    vmovdqu 256(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 256(%rdi)
    vmovdqu 288(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 288(%rdi)
    vmovdqu 320(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 320(%rdi)
    vmovdqu 352(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 352(%rdi)
    vmovdqu 384(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 384(%rdi)
    vmovdqu 416(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 416(%rdi)
    vmovdqu 448(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 448(%rdi)
    vmovdqu 480(%rdi), %ymm0
    vpmulhw %ymm3, %ymm0, %ymm1
    vpaddw %ymm4, %ymm1, %ymm1
    vpsraw $10, %ymm1, %ymm1
    vpmullw %ymm2, %ymm1, %ymm1
    vpsubw %ymm1, %ymm0, %ymm0
    vpsraw $15, %ymm0, %ymm1
    vpand %ymm2, %ymm1, %ymm1
    vpaddw %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 480(%rdi)
    vpxor %ymm0, %ymm0, %ymm0
    vpxor %ymm1, %ymm1, %ymm1
    vpxor %ymm2, %ymm2, %ymm2
    vpxor %ymm3, %ymm3, %ymm3
    vpxor %ymm4, %ymm4, %ymm4
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $8, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_poly_normalize_avx2)

OHQC_OML_FUNC_START(ohqc_oml_poly_normalize_sse41)
#if defined(_WIN64)
    subq $8, %rsp
    movq %rdi, 0(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    movdqa 0(%r10), %xmm2
    movdqa 128(%r10), %xmm3
    movdqa 192(%r10), %xmm4
    movdqu 0(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 0(%rdi)
    movdqu 16(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 16(%rdi)
    movdqu 32(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 32(%rdi)
    movdqu 48(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 48(%rdi)
    movdqu 64(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 64(%rdi)
    movdqu 80(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 80(%rdi)
    movdqu 96(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 96(%rdi)
    movdqu 112(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 112(%rdi)
    movdqu 128(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 128(%rdi)
    movdqu 144(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 144(%rdi)
    movdqu 160(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 160(%rdi)
    movdqu 176(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 176(%rdi)
    movdqu 192(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 192(%rdi)
    movdqu 208(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 208(%rdi)
    movdqu 224(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 224(%rdi)
    movdqu 240(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 240(%rdi)
    movdqu 256(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 256(%rdi)
    movdqu 272(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 272(%rdi)
    movdqu 288(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 288(%rdi)
    movdqu 304(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 304(%rdi)
    movdqu 320(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 320(%rdi)
    movdqu 336(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 336(%rdi)
    movdqu 352(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 352(%rdi)
    movdqu 368(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 368(%rdi)
    movdqu 384(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 384(%rdi)
    movdqu 400(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 400(%rdi)
    movdqu 416(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 416(%rdi)
    movdqu 432(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 432(%rdi)
    movdqu 448(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 448(%rdi)
    movdqu 464(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 464(%rdi)
    movdqu 480(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 480(%rdi)
    movdqu 496(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    pmulhw %xmm3, %xmm1
    paddw %xmm4, %xmm1
    psraw $10, %xmm1
    pmullw %xmm2, %xmm1
    psubw %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    psraw $15, %xmm1
    pand %xmm2, %xmm1
    paddw %xmm1, %xmm0
    movdqu %xmm0, 496(%rdi)
    pxor %xmm0, %xmm0
    pxor %xmm1, %xmm1
    pxor %xmm2, %xmm2
    pxor %xmm3, %xmm3
    pxor %xmm4, %xmm4
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $8, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_poly_normalize_sse41)

OHQC_OML_FUNC_START(ohqc_oml_cbd2_avx512)
#if defined(_WIN64)
    subq $24, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa64 448(%r10), %ymm16
    vmovdqa64 512(%r10), %ymm17
    vmovdqa64 0(%r10), %zmm18
    vmovdqu64 0(%rsi), %ymm0
    vpsrlw $1, %ymm0, %ymm1
    vpandd %ymm16, %ymm0, %ymm0
    vpandd %ymm16, %ymm1, %ymm1
    vpaddb %ymm1, %ymm0, %ymm0
    vpandd %ymm17, %ymm0, %ymm1
    vpsrlw $2, %ymm0, %ymm2
    vpandd %ymm17, %ymm2, %ymm2
    vpsubb %ymm2, %ymm1, %ymm1
    vpsrlw $4, %ymm0, %ymm2
    vpandd %ymm17, %ymm2, %ymm2
    vpsrlw $6, %ymm0, %ymm3
    vpandd %ymm17, %ymm3, %ymm3
    vpsubb %ymm3, %ymm2, %ymm2
    vextracti32x4 $1, %ymm1, %xmm3
    vextracti32x4 $1, %ymm2, %xmm4
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm5
    vinserti32x4 $1, %xmm5, %ymm0, %ymm0
    vpmovsxbw %ymm0, %zmm19
    vpsraw $15, %zmm19, %zmm20
    vpandd %zmm18, %zmm20, %zmm20
    vpaddw %zmm20, %zmm19, %zmm19
    vmovdqu64 %zmm19, 0(%rdi)
    vpunpcklbw %xmm4, %xmm3, %xmm0
    vpunpckhbw %xmm4, %xmm3, %xmm5
    vinserti32x4 $1, %xmm5, %ymm0, %ymm0
    vpmovsxbw %ymm0, %zmm19
    vpsraw $15, %zmm19, %zmm20
    vpandd %zmm18, %zmm20, %zmm20
    vpaddw %zmm20, %zmm19, %zmm19
    vmovdqu64 %zmm19, 64(%rdi)
    vmovdqu64 32(%rsi), %ymm0
    vpsrlw $1, %ymm0, %ymm1
    vpandd %ymm16, %ymm0, %ymm0
    vpandd %ymm16, %ymm1, %ymm1
    vpaddb %ymm1, %ymm0, %ymm0
    vpandd %ymm17, %ymm0, %ymm1
    vpsrlw $2, %ymm0, %ymm2
    vpandd %ymm17, %ymm2, %ymm2
    vpsubb %ymm2, %ymm1, %ymm1
    vpsrlw $4, %ymm0, %ymm2
    vpandd %ymm17, %ymm2, %ymm2
    vpsrlw $6, %ymm0, %ymm3
    vpandd %ymm17, %ymm3, %ymm3
    vpsubb %ymm3, %ymm2, %ymm2
    vextracti32x4 $1, %ymm1, %xmm3
    vextracti32x4 $1, %ymm2, %xmm4
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm5
    vinserti32x4 $1, %xmm5, %ymm0, %ymm0
    vpmovsxbw %ymm0, %zmm19
    vpsraw $15, %zmm19, %zmm20
    vpandd %zmm18, %zmm20, %zmm20
    vpaddw %zmm20, %zmm19, %zmm19
    vmovdqu64 %zmm19, 128(%rdi)
    vpunpcklbw %xmm4, %xmm3, %xmm0
    vpunpckhbw %xmm4, %xmm3, %xmm5
    vinserti32x4 $1, %xmm5, %ymm0, %ymm0
    vpmovsxbw %ymm0, %zmm19
    vpsraw $15, %zmm19, %zmm20
    vpandd %zmm18, %zmm20, %zmm20
    vpaddw %zmm20, %zmm19, %zmm19
    vmovdqu64 %zmm19, 192(%rdi)
    vmovdqu64 64(%rsi), %ymm0
    vpsrlw $1, %ymm0, %ymm1
    vpandd %ymm16, %ymm0, %ymm0
    vpandd %ymm16, %ymm1, %ymm1
    vpaddb %ymm1, %ymm0, %ymm0
    vpandd %ymm17, %ymm0, %ymm1
    vpsrlw $2, %ymm0, %ymm2
    vpandd %ymm17, %ymm2, %ymm2
    vpsubb %ymm2, %ymm1, %ymm1
    vpsrlw $4, %ymm0, %ymm2
    vpandd %ymm17, %ymm2, %ymm2
    vpsrlw $6, %ymm0, %ymm3
    vpandd %ymm17, %ymm3, %ymm3
    vpsubb %ymm3, %ymm2, %ymm2
    vextracti32x4 $1, %ymm1, %xmm3
    vextracti32x4 $1, %ymm2, %xmm4
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm5
    vinserti32x4 $1, %xmm5, %ymm0, %ymm0
    vpmovsxbw %ymm0, %zmm19
    vpsraw $15, %zmm19, %zmm20
    vpandd %zmm18, %zmm20, %zmm20
    vpaddw %zmm20, %zmm19, %zmm19
    vmovdqu64 %zmm19, 256(%rdi)
    vpunpcklbw %xmm4, %xmm3, %xmm0
    vpunpckhbw %xmm4, %xmm3, %xmm5
    vinserti32x4 $1, %xmm5, %ymm0, %ymm0
    vpmovsxbw %ymm0, %zmm19
    vpsraw $15, %zmm19, %zmm20
    vpandd %zmm18, %zmm20, %zmm20
    vpaddw %zmm20, %zmm19, %zmm19
    vmovdqu64 %zmm19, 320(%rdi)
    vmovdqu64 96(%rsi), %ymm0
    vpsrlw $1, %ymm0, %ymm1
    vpandd %ymm16, %ymm0, %ymm0
    vpandd %ymm16, %ymm1, %ymm1
    vpaddb %ymm1, %ymm0, %ymm0
    vpandd %ymm17, %ymm0, %ymm1
    vpsrlw $2, %ymm0, %ymm2
    vpandd %ymm17, %ymm2, %ymm2
    vpsubb %ymm2, %ymm1, %ymm1
    vpsrlw $4, %ymm0, %ymm2
    vpandd %ymm17, %ymm2, %ymm2
    vpsrlw $6, %ymm0, %ymm3
    vpandd %ymm17, %ymm3, %ymm3
    vpsubb %ymm3, %ymm2, %ymm2
    vextracti32x4 $1, %ymm1, %xmm3
    vextracti32x4 $1, %ymm2, %xmm4
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm5
    vinserti32x4 $1, %xmm5, %ymm0, %ymm0
    vpmovsxbw %ymm0, %zmm19
    vpsraw $15, %zmm19, %zmm20
    vpandd %zmm18, %zmm20, %zmm20
    vpaddw %zmm20, %zmm19, %zmm19
    vmovdqu64 %zmm19, 384(%rdi)
    vpunpcklbw %xmm4, %xmm3, %xmm0
    vpunpckhbw %xmm4, %xmm3, %xmm5
    vinserti32x4 $1, %xmm5, %ymm0, %ymm0
    vpmovsxbw %ymm0, %zmm19
    vpsraw $15, %zmm19, %zmm20
    vpandd %zmm18, %zmm20, %zmm20
    vpaddw %zmm20, %zmm19, %zmm19
    vmovdqu64 %zmm19, 448(%rdi)
    vpxord %zmm0, %zmm0, %zmm0
    vpxord %zmm1, %zmm1, %zmm1
    vpxord %zmm2, %zmm2, %zmm2
    vpxord %zmm3, %zmm3, %zmm3
    vpxord %zmm4, %zmm4, %zmm4
    vpxord %zmm5, %zmm5, %zmm5
    vpxord %zmm16, %zmm16, %zmm16
    vpxord %zmm17, %zmm17, %zmm17
    vpxord %zmm18, %zmm18, %zmm18
    vpxord %zmm19, %zmm19, %zmm19
    vpxord %zmm20, %zmm20, %zmm20
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $24, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_cbd2_avx512)

OHQC_OML_FUNC_START(ohqc_oml_cbd2_avx2)
#if defined(_WIN64)
    subq $24, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa 448(%r10), %xmm3
    vmovdqa 512(%r10), %xmm4
    vmovdqa 0(%r10), %ymm5
    vmovdqu 0(%rsi), %xmm0
    vpsrlw $1, %xmm0, %xmm1
    vpand %xmm3, %xmm0, %xmm0
    vpand %xmm3, %xmm1, %xmm1
    vpaddb %xmm1, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm1
    vpsrlw $2, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsubb %xmm2, %xmm1, %xmm1
    vpsrlw $4, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsrlw $6, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm0
    vpsubb %xmm0, %xmm2, %xmm2
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm1
    vpmovsxbw %xmm0, %ymm0
    vpmovsxbw %xmm1, %ymm1
    vpsraw $15, %ymm0, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm0, %ymm0
    vpsraw $15, %ymm1, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqu %ymm0, 0(%rdi)
    vmovdqu %ymm1, 32(%rdi)
    vmovdqu 16(%rsi), %xmm0
    vpsrlw $1, %xmm0, %xmm1
    vpand %xmm3, %xmm0, %xmm0
    vpand %xmm3, %xmm1, %xmm1
    vpaddb %xmm1, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm1
    vpsrlw $2, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsubb %xmm2, %xmm1, %xmm1
    vpsrlw $4, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsrlw $6, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm0
    vpsubb %xmm0, %xmm2, %xmm2
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm1
    vpmovsxbw %xmm0, %ymm0
    vpmovsxbw %xmm1, %ymm1
    vpsraw $15, %ymm0, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm0, %ymm0
    vpsraw $15, %ymm1, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqu %ymm0, 64(%rdi)
    vmovdqu %ymm1, 96(%rdi)
    vmovdqu 32(%rsi), %xmm0
    vpsrlw $1, %xmm0, %xmm1
    vpand %xmm3, %xmm0, %xmm0
    vpand %xmm3, %xmm1, %xmm1
    vpaddb %xmm1, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm1
    vpsrlw $2, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsubb %xmm2, %xmm1, %xmm1
    vpsrlw $4, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsrlw $6, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm0
    vpsubb %xmm0, %xmm2, %xmm2
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm1
    vpmovsxbw %xmm0, %ymm0
    vpmovsxbw %xmm1, %ymm1
    vpsraw $15, %ymm0, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm0, %ymm0
    vpsraw $15, %ymm1, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqu %ymm0, 128(%rdi)
    vmovdqu %ymm1, 160(%rdi)
    vmovdqu 48(%rsi), %xmm0
    vpsrlw $1, %xmm0, %xmm1
    vpand %xmm3, %xmm0, %xmm0
    vpand %xmm3, %xmm1, %xmm1
    vpaddb %xmm1, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm1
    vpsrlw $2, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsubb %xmm2, %xmm1, %xmm1
    vpsrlw $4, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsrlw $6, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm0
    vpsubb %xmm0, %xmm2, %xmm2
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm1
    vpmovsxbw %xmm0, %ymm0
    vpmovsxbw %xmm1, %ymm1
    vpsraw $15, %ymm0, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm0, %ymm0
    vpsraw $15, %ymm1, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqu %ymm0, 192(%rdi)
    vmovdqu %ymm1, 224(%rdi)
    vmovdqu 64(%rsi), %xmm0
    vpsrlw $1, %xmm0, %xmm1
    vpand %xmm3, %xmm0, %xmm0
    vpand %xmm3, %xmm1, %xmm1
    vpaddb %xmm1, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm1
    vpsrlw $2, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsubb %xmm2, %xmm1, %xmm1
    vpsrlw $4, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsrlw $6, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm0
    vpsubb %xmm0, %xmm2, %xmm2
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm1
    vpmovsxbw %xmm0, %ymm0
    vpmovsxbw %xmm1, %ymm1
    vpsraw $15, %ymm0, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm0, %ymm0
    vpsraw $15, %ymm1, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqu %ymm0, 256(%rdi)
    vmovdqu %ymm1, 288(%rdi)
    vmovdqu 80(%rsi), %xmm0
    vpsrlw $1, %xmm0, %xmm1
    vpand %xmm3, %xmm0, %xmm0
    vpand %xmm3, %xmm1, %xmm1
    vpaddb %xmm1, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm1
    vpsrlw $2, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsubb %xmm2, %xmm1, %xmm1
    vpsrlw $4, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsrlw $6, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm0
    vpsubb %xmm0, %xmm2, %xmm2
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm1
    vpmovsxbw %xmm0, %ymm0
    vpmovsxbw %xmm1, %ymm1
    vpsraw $15, %ymm0, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm0, %ymm0
    vpsraw $15, %ymm1, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqu %ymm0, 320(%rdi)
    vmovdqu %ymm1, 352(%rdi)
    vmovdqu 96(%rsi), %xmm0
    vpsrlw $1, %xmm0, %xmm1
    vpand %xmm3, %xmm0, %xmm0
    vpand %xmm3, %xmm1, %xmm1
    vpaddb %xmm1, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm1
    vpsrlw $2, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsubb %xmm2, %xmm1, %xmm1
    vpsrlw $4, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsrlw $6, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm0
    vpsubb %xmm0, %xmm2, %xmm2
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm1
    vpmovsxbw %xmm0, %ymm0
    vpmovsxbw %xmm1, %ymm1
    vpsraw $15, %ymm0, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm0, %ymm0
    vpsraw $15, %ymm1, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqu %ymm0, 384(%rdi)
    vmovdqu %ymm1, 416(%rdi)
    vmovdqu 112(%rsi), %xmm0
    vpsrlw $1, %xmm0, %xmm1
    vpand %xmm3, %xmm0, %xmm0
    vpand %xmm3, %xmm1, %xmm1
    vpaddb %xmm1, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm1
    vpsrlw $2, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsubb %xmm2, %xmm1, %xmm1
    vpsrlw $4, %xmm0, %xmm2
    vpand %xmm4, %xmm2, %xmm2
    vpsrlw $6, %xmm0, %xmm0
    vpand %xmm4, %xmm0, %xmm0
    vpsubb %xmm0, %xmm2, %xmm2
    vpunpcklbw %xmm2, %xmm1, %xmm0
    vpunpckhbw %xmm2, %xmm1, %xmm1
    vpmovsxbw %xmm0, %ymm0
    vpmovsxbw %xmm1, %ymm1
    vpsraw $15, %ymm0, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm0, %ymm0
    vpsraw $15, %ymm1, %ymm2
    vpand %ymm5, %ymm2, %ymm2
    vpaddw %ymm2, %ymm1, %ymm1
    vmovdqu %ymm0, 448(%rdi)
    vmovdqu %ymm1, 480(%rdi)
    vpxor %ymm0, %ymm0, %ymm0
    vpxor %ymm1, %ymm1, %ymm1
    vpxor %ymm2, %ymm2, %ymm2
    vpxor %ymm3, %ymm3, %ymm3
    vpxor %ymm4, %ymm4, %ymm4
    vpxor %ymm5, %ymm5, %ymm5
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $24, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_cbd2_avx2)

OHQC_OML_FUNC_START(ohqc_oml_cbd2_sse41)
#if defined(_WIN64)
    subq $40, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movdqu %xmm6, 16(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    movdqa 448(%r10), %xmm3
    movdqa 512(%r10), %xmm4
    movdqa 0(%r10), %xmm5
    movdqu 0(%rsi), %xmm0
    movdqa %xmm0, %xmm1
    psrlw $1, %xmm1
    pand %xmm3, %xmm0
    pand %xmm3, %xmm1
    paddb %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    pand %xmm4, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $2, %xmm2
    pand %xmm4, %xmm2
    psubb %xmm2, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $4, %xmm2
    pand %xmm4, %xmm2
    psrlw $6, %xmm0
    pand %xmm4, %xmm0
    psubb %xmm0, %xmm2
    movdqa %xmm1, %xmm0
    punpcklbw %xmm2, %xmm0
    punpckhbw %xmm2, %xmm1
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 0(%rdi)
    psrldq $8, %xmm0
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 16(%rdi)
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 32(%rdi)
    psrldq $8, %xmm1
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 48(%rdi)
    movdqu 16(%rsi), %xmm0
    movdqa %xmm0, %xmm1
    psrlw $1, %xmm1
    pand %xmm3, %xmm0
    pand %xmm3, %xmm1
    paddb %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    pand %xmm4, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $2, %xmm2
    pand %xmm4, %xmm2
    psubb %xmm2, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $4, %xmm2
    pand %xmm4, %xmm2
    psrlw $6, %xmm0
    pand %xmm4, %xmm0
    psubb %xmm0, %xmm2
    movdqa %xmm1, %xmm0
    punpcklbw %xmm2, %xmm0
    punpckhbw %xmm2, %xmm1
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 64(%rdi)
    psrldq $8, %xmm0
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 80(%rdi)
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 96(%rdi)
    psrldq $8, %xmm1
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 112(%rdi)
    movdqu 32(%rsi), %xmm0
    movdqa %xmm0, %xmm1
    psrlw $1, %xmm1
    pand %xmm3, %xmm0
    pand %xmm3, %xmm1
    paddb %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    pand %xmm4, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $2, %xmm2
    pand %xmm4, %xmm2
    psubb %xmm2, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $4, %xmm2
    pand %xmm4, %xmm2
    psrlw $6, %xmm0
    pand %xmm4, %xmm0
    psubb %xmm0, %xmm2
    movdqa %xmm1, %xmm0
    punpcklbw %xmm2, %xmm0
    punpckhbw %xmm2, %xmm1
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 128(%rdi)
    psrldq $8, %xmm0
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 144(%rdi)
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 160(%rdi)
    psrldq $8, %xmm1
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 176(%rdi)
    movdqu 48(%rsi), %xmm0
    movdqa %xmm0, %xmm1
    psrlw $1, %xmm1
    pand %xmm3, %xmm0
    pand %xmm3, %xmm1
    paddb %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    pand %xmm4, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $2, %xmm2
    pand %xmm4, %xmm2
    psubb %xmm2, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $4, %xmm2
    pand %xmm4, %xmm2
    psrlw $6, %xmm0
    pand %xmm4, %xmm0
    psubb %xmm0, %xmm2
    movdqa %xmm1, %xmm0
    punpcklbw %xmm2, %xmm0
    punpckhbw %xmm2, %xmm1
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 192(%rdi)
    psrldq $8, %xmm0
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 208(%rdi)
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 224(%rdi)
    psrldq $8, %xmm1
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 240(%rdi)
    movdqu 64(%rsi), %xmm0
    movdqa %xmm0, %xmm1
    psrlw $1, %xmm1
    pand %xmm3, %xmm0
    pand %xmm3, %xmm1
    paddb %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    pand %xmm4, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $2, %xmm2
    pand %xmm4, %xmm2
    psubb %xmm2, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $4, %xmm2
    pand %xmm4, %xmm2
    psrlw $6, %xmm0
    pand %xmm4, %xmm0
    psubb %xmm0, %xmm2
    movdqa %xmm1, %xmm0
    punpcklbw %xmm2, %xmm0
    punpckhbw %xmm2, %xmm1
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 256(%rdi)
    psrldq $8, %xmm0
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 272(%rdi)
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 288(%rdi)
    psrldq $8, %xmm1
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 304(%rdi)
    movdqu 80(%rsi), %xmm0
    movdqa %xmm0, %xmm1
    psrlw $1, %xmm1
    pand %xmm3, %xmm0
    pand %xmm3, %xmm1
    paddb %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    pand %xmm4, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $2, %xmm2
    pand %xmm4, %xmm2
    psubb %xmm2, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $4, %xmm2
    pand %xmm4, %xmm2
    psrlw $6, %xmm0
    pand %xmm4, %xmm0
    psubb %xmm0, %xmm2
    movdqa %xmm1, %xmm0
    punpcklbw %xmm2, %xmm0
    punpckhbw %xmm2, %xmm1
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 320(%rdi)
    psrldq $8, %xmm0
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 336(%rdi)
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 352(%rdi)
    psrldq $8, %xmm1
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 368(%rdi)
    movdqu 96(%rsi), %xmm0
    movdqa %xmm0, %xmm1
    psrlw $1, %xmm1
    pand %xmm3, %xmm0
    pand %xmm3, %xmm1
    paddb %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    pand %xmm4, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $2, %xmm2
    pand %xmm4, %xmm2
    psubb %xmm2, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $4, %xmm2
    pand %xmm4, %xmm2
    psrlw $6, %xmm0
    pand %xmm4, %xmm0
    psubb %xmm0, %xmm2
    movdqa %xmm1, %xmm0
    punpcklbw %xmm2, %xmm0
    punpckhbw %xmm2, %xmm1
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 384(%rdi)
    psrldq $8, %xmm0
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 400(%rdi)
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 416(%rdi)
    psrldq $8, %xmm1
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 432(%rdi)
    movdqu 112(%rsi), %xmm0
    movdqa %xmm0, %xmm1
    psrlw $1, %xmm1
    pand %xmm3, %xmm0
    pand %xmm3, %xmm1
    paddb %xmm1, %xmm0
    movdqa %xmm0, %xmm1
    pand %xmm4, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $2, %xmm2
    pand %xmm4, %xmm2
    psubb %xmm2, %xmm1
    movdqa %xmm0, %xmm2
    psrlw $4, %xmm2
    pand %xmm4, %xmm2
    psrlw $6, %xmm0
    pand %xmm4, %xmm0
    psubb %xmm0, %xmm2
    movdqa %xmm1, %xmm0
    punpcklbw %xmm2, %xmm0
    punpckhbw %xmm2, %xmm1
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 448(%rdi)
    psrldq $8, %xmm0
    pmovsxbw %xmm0, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 464(%rdi)
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 480(%rdi)
    psrldq $8, %xmm1
    pmovsxbw %xmm1, %xmm2
    movdqa %xmm2, %xmm6
    psraw $15, %xmm6
    pand %xmm5, %xmm6
    paddw %xmm6, %xmm2
    movdqu %xmm2, 496(%rdi)
    pxor %xmm0, %xmm0
    pxor %xmm1, %xmm1
    pxor %xmm2, %xmm2
    pxor %xmm3, %xmm3
    pxor %xmm4, %xmm4
    pxor %xmm5, %xmm5
    pxor %xmm6, %xmm6
#if defined(_WIN64)
    movdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $40, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
    xorq %rsi, %rsi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_cbd2_sse41)

OHQC_OML_FUNC_START(ohqc_oml_encode12_avx512)
#if defined(_WIN64)
    subq $24, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa64 640(%r10), %ymm16
    vmovdqa64 704(%r10), %ymm17
    vmovdqa64 832(%r10), %ymm18
    vmovdqu64 0(%rsi), %ymm19
    vmovdqu64 32(%rsi), %ymm20
    vpsrld $4, %ymm19, %ymm21
    vpandd %ymm16, %ymm19, %ymm19
    vpandd %ymm17, %ymm21, %ymm21
    vpord %ymm21, %ymm19, %ymm19
    vpshufb %ymm18, %ymm19, %ymm19
    vpsrld $4, %ymm20, %ymm22
    vpandd %ymm16, %ymm20, %ymm20
    vpandd %ymm17, %ymm22, %ymm22
    vpord %ymm22, %ymm20, %ymm20
    vpshufb %ymm18, %ymm20, %ymm20
    vextracti32x4 $1, %ymm19, %xmm23
    vextracti32x4 $1, %ymm20, %xmm24
    vpslldq $12, %xmm23, %xmm25
    vpord %xmm25, %xmm19, %xmm25
    vmovdqu64 %xmm25, 0(%rdi)
    vpsrldq $4, %xmm23, %xmm25
    vpslldq $8, %xmm20, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 16(%rdi)
    vpsrldq $8, %xmm20, %xmm25
    vpslldq $4, %xmm24, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 32(%rdi)
    vmovdqu64 64(%rsi), %ymm19
    vmovdqu64 96(%rsi), %ymm20
    vpsrld $4, %ymm19, %ymm21
    vpandd %ymm16, %ymm19, %ymm19
    vpandd %ymm17, %ymm21, %ymm21
    vpord %ymm21, %ymm19, %ymm19
    vpshufb %ymm18, %ymm19, %ymm19
    vpsrld $4, %ymm20, %ymm22
    vpandd %ymm16, %ymm20, %ymm20
    vpandd %ymm17, %ymm22, %ymm22
    vpord %ymm22, %ymm20, %ymm20
    vpshufb %ymm18, %ymm20, %ymm20
    vextracti32x4 $1, %ymm19, %xmm23
    vextracti32x4 $1, %ymm20, %xmm24
    vpslldq $12, %xmm23, %xmm25
    vpord %xmm25, %xmm19, %xmm25
    vmovdqu64 %xmm25, 48(%rdi)
    vpsrldq $4, %xmm23, %xmm25
    vpslldq $8, %xmm20, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 64(%rdi)
    vpsrldq $8, %xmm20, %xmm25
    vpslldq $4, %xmm24, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 80(%rdi)
    vmovdqu64 128(%rsi), %ymm19
    vmovdqu64 160(%rsi), %ymm20
    vpsrld $4, %ymm19, %ymm21
    vpandd %ymm16, %ymm19, %ymm19
    vpandd %ymm17, %ymm21, %ymm21
    vpord %ymm21, %ymm19, %ymm19
    vpshufb %ymm18, %ymm19, %ymm19
    vpsrld $4, %ymm20, %ymm22
    vpandd %ymm16, %ymm20, %ymm20
    vpandd %ymm17, %ymm22, %ymm22
    vpord %ymm22, %ymm20, %ymm20
    vpshufb %ymm18, %ymm20, %ymm20
    vextracti32x4 $1, %ymm19, %xmm23
    vextracti32x4 $1, %ymm20, %xmm24
    vpslldq $12, %xmm23, %xmm25
    vpord %xmm25, %xmm19, %xmm25
    vmovdqu64 %xmm25, 96(%rdi)
    vpsrldq $4, %xmm23, %xmm25
    vpslldq $8, %xmm20, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 112(%rdi)
    vpsrldq $8, %xmm20, %xmm25
    vpslldq $4, %xmm24, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 128(%rdi)
    vmovdqu64 192(%rsi), %ymm19
    vmovdqu64 224(%rsi), %ymm20
    vpsrld $4, %ymm19, %ymm21
    vpandd %ymm16, %ymm19, %ymm19
    vpandd %ymm17, %ymm21, %ymm21
    vpord %ymm21, %ymm19, %ymm19
    vpshufb %ymm18, %ymm19, %ymm19
    vpsrld $4, %ymm20, %ymm22
    vpandd %ymm16, %ymm20, %ymm20
    vpandd %ymm17, %ymm22, %ymm22
    vpord %ymm22, %ymm20, %ymm20
    vpshufb %ymm18, %ymm20, %ymm20
    vextracti32x4 $1, %ymm19, %xmm23
    vextracti32x4 $1, %ymm20, %xmm24
    vpslldq $12, %xmm23, %xmm25
    vpord %xmm25, %xmm19, %xmm25
    vmovdqu64 %xmm25, 144(%rdi)
    vpsrldq $4, %xmm23, %xmm25
    vpslldq $8, %xmm20, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 160(%rdi)
    vpsrldq $8, %xmm20, %xmm25
    vpslldq $4, %xmm24, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 176(%rdi)
    vmovdqu64 256(%rsi), %ymm19
    vmovdqu64 288(%rsi), %ymm20
    vpsrld $4, %ymm19, %ymm21
    vpandd %ymm16, %ymm19, %ymm19
    vpandd %ymm17, %ymm21, %ymm21
    vpord %ymm21, %ymm19, %ymm19
    vpshufb %ymm18, %ymm19, %ymm19
    vpsrld $4, %ymm20, %ymm22
    vpandd %ymm16, %ymm20, %ymm20
    vpandd %ymm17, %ymm22, %ymm22
    vpord %ymm22, %ymm20, %ymm20
    vpshufb %ymm18, %ymm20, %ymm20
    vextracti32x4 $1, %ymm19, %xmm23
    vextracti32x4 $1, %ymm20, %xmm24
    vpslldq $12, %xmm23, %xmm25
    vpord %xmm25, %xmm19, %xmm25
    vmovdqu64 %xmm25, 192(%rdi)
    vpsrldq $4, %xmm23, %xmm25
    vpslldq $8, %xmm20, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 208(%rdi)
    vpsrldq $8, %xmm20, %xmm25
    vpslldq $4, %xmm24, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 224(%rdi)
    vmovdqu64 320(%rsi), %ymm19
    vmovdqu64 352(%rsi), %ymm20
    vpsrld $4, %ymm19, %ymm21
    vpandd %ymm16, %ymm19, %ymm19
    vpandd %ymm17, %ymm21, %ymm21
    vpord %ymm21, %ymm19, %ymm19
    vpshufb %ymm18, %ymm19, %ymm19
    vpsrld $4, %ymm20, %ymm22
    vpandd %ymm16, %ymm20, %ymm20
    vpandd %ymm17, %ymm22, %ymm22
    vpord %ymm22, %ymm20, %ymm20
    vpshufb %ymm18, %ymm20, %ymm20
    vextracti32x4 $1, %ymm19, %xmm23
    vextracti32x4 $1, %ymm20, %xmm24
    vpslldq $12, %xmm23, %xmm25
    vpord %xmm25, %xmm19, %xmm25
    vmovdqu64 %xmm25, 240(%rdi)
    vpsrldq $4, %xmm23, %xmm25
    vpslldq $8, %xmm20, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 256(%rdi)
    vpsrldq $8, %xmm20, %xmm25
    vpslldq $4, %xmm24, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 272(%rdi)
    vmovdqu64 384(%rsi), %ymm19
    vmovdqu64 416(%rsi), %ymm20
    vpsrld $4, %ymm19, %ymm21
    vpandd %ymm16, %ymm19, %ymm19
    vpandd %ymm17, %ymm21, %ymm21
    vpord %ymm21, %ymm19, %ymm19
    vpshufb %ymm18, %ymm19, %ymm19
    vpsrld $4, %ymm20, %ymm22
    vpandd %ymm16, %ymm20, %ymm20
    vpandd %ymm17, %ymm22, %ymm22
    vpord %ymm22, %ymm20, %ymm20
    vpshufb %ymm18, %ymm20, %ymm20
    vextracti32x4 $1, %ymm19, %xmm23
    vextracti32x4 $1, %ymm20, %xmm24
    vpslldq $12, %xmm23, %xmm25
    vpord %xmm25, %xmm19, %xmm25
    vmovdqu64 %xmm25, 288(%rdi)
    vpsrldq $4, %xmm23, %xmm25
    vpslldq $8, %xmm20, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 304(%rdi)
    vpsrldq $8, %xmm20, %xmm25
    vpslldq $4, %xmm24, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 320(%rdi)
    vmovdqu64 448(%rsi), %ymm19
    vmovdqu64 480(%rsi), %ymm20
    vpsrld $4, %ymm19, %ymm21
    vpandd %ymm16, %ymm19, %ymm19
    vpandd %ymm17, %ymm21, %ymm21
    vpord %ymm21, %ymm19, %ymm19
    vpshufb %ymm18, %ymm19, %ymm19
    vpsrld $4, %ymm20, %ymm22
    vpandd %ymm16, %ymm20, %ymm20
    vpandd %ymm17, %ymm22, %ymm22
    vpord %ymm22, %ymm20, %ymm20
    vpshufb %ymm18, %ymm20, %ymm20
    vextracti32x4 $1, %ymm19, %xmm23
    vextracti32x4 $1, %ymm20, %xmm24
    vpslldq $12, %xmm23, %xmm25
    vpord %xmm25, %xmm19, %xmm25
    vmovdqu64 %xmm25, 336(%rdi)
    vpsrldq $4, %xmm23, %xmm25
    vpslldq $8, %xmm20, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 352(%rdi)
    vpsrldq $8, %xmm20, %xmm25
    vpslldq $4, %xmm24, %xmm26
    vpord %xmm26, %xmm25, %xmm25
    vmovdqu64 %xmm25, 368(%rdi)
    vpxord %ymm16, %ymm16, %ymm16
    vpxord %ymm17, %ymm17, %ymm17
    vpxord %ymm18, %ymm18, %ymm18
    vpxord %ymm19, %ymm19, %ymm19
    vpxord %ymm20, %ymm20, %ymm20
    vpxord %ymm21, %ymm21, %ymm21
    vpxord %ymm22, %ymm22, %ymm22
    vpxord %ymm23, %ymm23, %ymm23
    vpxord %ymm24, %ymm24, %ymm24
    vpxord %ymm25, %ymm25, %ymm25
    vpxord %ymm26, %ymm26, %ymm26
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $24, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_encode12_avx512)

OHQC_OML_FUNC_START(ohqc_oml_encode12_avx2)
#if defined(_WIN64)
    subq $72, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    vmovdqu %xmm6, 16(%rsp)
    vmovdqu %xmm7, 32(%rsp)
    vmovdqu %xmm8, 48(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa 640(%r10), %ymm4
    vmovdqa 704(%r10), %ymm5
    vmovdqa 832(%r10), %ymm6
    vmovdqu 0(%rsi), %ymm0
    vmovdqu 32(%rsi), %ymm1
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm4, %ymm0, %ymm0
    vpand %ymm5, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vpshufb %ymm6, %ymm0, %ymm0
    vpsrld $4, %ymm1, %ymm3
    vpand %ymm4, %ymm1, %ymm1
    vpand %ymm5, %ymm3, %ymm3
    vpor %ymm3, %ymm1, %ymm1
    vpshufb %ymm6, %ymm1, %ymm1
    vextracti128 $1, %ymm0, %xmm2
    vextracti128 $1, %ymm1, %xmm3
    vpslldq $12, %xmm2, %xmm7
    vpor %xmm7, %xmm0, %xmm7
    vmovdqu %xmm7, 0(%rdi)
    vpsrldq $4, %xmm2, %xmm7
    vpslldq $8, %xmm1, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 16(%rdi)
    vpsrldq $8, %xmm1, %xmm7
    vpslldq $4, %xmm3, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 32(%rdi)
    vmovdqu 64(%rsi), %ymm0
    vmovdqu 96(%rsi), %ymm1
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm4, %ymm0, %ymm0
    vpand %ymm5, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vpshufb %ymm6, %ymm0, %ymm0
    vpsrld $4, %ymm1, %ymm3
    vpand %ymm4, %ymm1, %ymm1
    vpand %ymm5, %ymm3, %ymm3
    vpor %ymm3, %ymm1, %ymm1
    vpshufb %ymm6, %ymm1, %ymm1
    vextracti128 $1, %ymm0, %xmm2
    vextracti128 $1, %ymm1, %xmm3
    vpslldq $12, %xmm2, %xmm7
    vpor %xmm7, %xmm0, %xmm7
    vmovdqu %xmm7, 48(%rdi)
    vpsrldq $4, %xmm2, %xmm7
    vpslldq $8, %xmm1, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 64(%rdi)
    vpsrldq $8, %xmm1, %xmm7
    vpslldq $4, %xmm3, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 80(%rdi)
    vmovdqu 128(%rsi), %ymm0
    vmovdqu 160(%rsi), %ymm1
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm4, %ymm0, %ymm0
    vpand %ymm5, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vpshufb %ymm6, %ymm0, %ymm0
    vpsrld $4, %ymm1, %ymm3
    vpand %ymm4, %ymm1, %ymm1
    vpand %ymm5, %ymm3, %ymm3
    vpor %ymm3, %ymm1, %ymm1
    vpshufb %ymm6, %ymm1, %ymm1
    vextracti128 $1, %ymm0, %xmm2
    vextracti128 $1, %ymm1, %xmm3
    vpslldq $12, %xmm2, %xmm7
    vpor %xmm7, %xmm0, %xmm7
    vmovdqu %xmm7, 96(%rdi)
    vpsrldq $4, %xmm2, %xmm7
    vpslldq $8, %xmm1, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 112(%rdi)
    vpsrldq $8, %xmm1, %xmm7
    vpslldq $4, %xmm3, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 128(%rdi)
    vmovdqu 192(%rsi), %ymm0
    vmovdqu 224(%rsi), %ymm1
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm4, %ymm0, %ymm0
    vpand %ymm5, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vpshufb %ymm6, %ymm0, %ymm0
    vpsrld $4, %ymm1, %ymm3
    vpand %ymm4, %ymm1, %ymm1
    vpand %ymm5, %ymm3, %ymm3
    vpor %ymm3, %ymm1, %ymm1
    vpshufb %ymm6, %ymm1, %ymm1
    vextracti128 $1, %ymm0, %xmm2
    vextracti128 $1, %ymm1, %xmm3
    vpslldq $12, %xmm2, %xmm7
    vpor %xmm7, %xmm0, %xmm7
    vmovdqu %xmm7, 144(%rdi)
    vpsrldq $4, %xmm2, %xmm7
    vpslldq $8, %xmm1, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 160(%rdi)
    vpsrldq $8, %xmm1, %xmm7
    vpslldq $4, %xmm3, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 176(%rdi)
    vmovdqu 256(%rsi), %ymm0
    vmovdqu 288(%rsi), %ymm1
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm4, %ymm0, %ymm0
    vpand %ymm5, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vpshufb %ymm6, %ymm0, %ymm0
    vpsrld $4, %ymm1, %ymm3
    vpand %ymm4, %ymm1, %ymm1
    vpand %ymm5, %ymm3, %ymm3
    vpor %ymm3, %ymm1, %ymm1
    vpshufb %ymm6, %ymm1, %ymm1
    vextracti128 $1, %ymm0, %xmm2
    vextracti128 $1, %ymm1, %xmm3
    vpslldq $12, %xmm2, %xmm7
    vpor %xmm7, %xmm0, %xmm7
    vmovdqu %xmm7, 192(%rdi)
    vpsrldq $4, %xmm2, %xmm7
    vpslldq $8, %xmm1, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 208(%rdi)
    vpsrldq $8, %xmm1, %xmm7
    vpslldq $4, %xmm3, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 224(%rdi)
    vmovdqu 320(%rsi), %ymm0
    vmovdqu 352(%rsi), %ymm1
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm4, %ymm0, %ymm0
    vpand %ymm5, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vpshufb %ymm6, %ymm0, %ymm0
    vpsrld $4, %ymm1, %ymm3
    vpand %ymm4, %ymm1, %ymm1
    vpand %ymm5, %ymm3, %ymm3
    vpor %ymm3, %ymm1, %ymm1
    vpshufb %ymm6, %ymm1, %ymm1
    vextracti128 $1, %ymm0, %xmm2
    vextracti128 $1, %ymm1, %xmm3
    vpslldq $12, %xmm2, %xmm7
    vpor %xmm7, %xmm0, %xmm7
    vmovdqu %xmm7, 240(%rdi)
    vpsrldq $4, %xmm2, %xmm7
    vpslldq $8, %xmm1, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 256(%rdi)
    vpsrldq $8, %xmm1, %xmm7
    vpslldq $4, %xmm3, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 272(%rdi)
    vmovdqu 384(%rsi), %ymm0
    vmovdqu 416(%rsi), %ymm1
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm4, %ymm0, %ymm0
    vpand %ymm5, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vpshufb %ymm6, %ymm0, %ymm0
    vpsrld $4, %ymm1, %ymm3
    vpand %ymm4, %ymm1, %ymm1
    vpand %ymm5, %ymm3, %ymm3
    vpor %ymm3, %ymm1, %ymm1
    vpshufb %ymm6, %ymm1, %ymm1
    vextracti128 $1, %ymm0, %xmm2
    vextracti128 $1, %ymm1, %xmm3
    vpslldq $12, %xmm2, %xmm7
    vpor %xmm7, %xmm0, %xmm7
    vmovdqu %xmm7, 288(%rdi)
    vpsrldq $4, %xmm2, %xmm7
    vpslldq $8, %xmm1, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 304(%rdi)
    vpsrldq $8, %xmm1, %xmm7
    vpslldq $4, %xmm3, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 320(%rdi)
    vmovdqu 448(%rsi), %ymm0
    vmovdqu 480(%rsi), %ymm1
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm4, %ymm0, %ymm0
    vpand %ymm5, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vpshufb %ymm6, %ymm0, %ymm0
    vpsrld $4, %ymm1, %ymm3
    vpand %ymm4, %ymm1, %ymm1
    vpand %ymm5, %ymm3, %ymm3
    vpor %ymm3, %ymm1, %ymm1
    vpshufb %ymm6, %ymm1, %ymm1
    vextracti128 $1, %ymm0, %xmm2
    vextracti128 $1, %ymm1, %xmm3
    vpslldq $12, %xmm2, %xmm7
    vpor %xmm7, %xmm0, %xmm7
    vmovdqu %xmm7, 336(%rdi)
    vpsrldq $4, %xmm2, %xmm7
    vpslldq $8, %xmm1, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 352(%rdi)
    vpsrldq $8, %xmm1, %xmm7
    vpslldq $4, %xmm3, %xmm8
    vpor %xmm8, %xmm7, %xmm7
    vmovdqu %xmm7, 368(%rdi)
    vpxor %ymm0, %ymm0, %ymm0
    vpxor %ymm1, %ymm1, %ymm1
    vpxor %ymm2, %ymm2, %ymm2
    vpxor %ymm3, %ymm3, %ymm3
    vpxor %ymm4, %ymm4, %ymm4
    vpxor %ymm5, %ymm5, %ymm5
    vpxor %ymm6, %ymm6, %ymm6
    vpxor %ymm7, %ymm7, %ymm7
    vpxor %ymm8, %ymm8, %ymm8
#if defined(_WIN64)
    vmovdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    vmovdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    vmovdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $72, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_encode12_avx2)

OHQC_OML_FUNC_START(ohqc_oml_encode12_sse41)
#if defined(_WIN64)
    subq $56, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movdqu %xmm6, 16(%rsp)
    movdqu %xmm7, 32(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    movdqa 640(%r10), %xmm5
    movdqa 704(%r10), %xmm6
    movdqa 832(%r10), %xmm7
    movdqu 0(%rsi), %xmm0
    movdqa %xmm0, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm0
    pand %xmm6, %xmm4
    por %xmm4, %xmm0
    pshufb %xmm7, %xmm0
    movdqu 16(%rsi), %xmm1
    movdqa %xmm1, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm1
    pand %xmm6, %xmm4
    por %xmm4, %xmm1
    pshufb %xmm7, %xmm1
    movdqu 32(%rsi), %xmm2
    movdqa %xmm2, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm2
    pand %xmm6, %xmm4
    por %xmm4, %xmm2
    pshufb %xmm7, %xmm2
    movdqu 48(%rsi), %xmm3
    movdqa %xmm3, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm3
    pand %xmm6, %xmm4
    por %xmm4, %xmm3
    pshufb %xmm7, %xmm3
    movdqa %xmm1, %xmm4
    pslldq $12, %xmm4
    por %xmm4, %xmm0
    movdqu %xmm0, 0(%rdi)
    psrldq $4, %xmm1
    movdqa %xmm2, %xmm4
    pslldq $8, %xmm4
    por %xmm4, %xmm1
    movdqu %xmm1, 16(%rdi)
    psrldq $8, %xmm2
    pslldq $4, %xmm3
    por %xmm3, %xmm2
    movdqu %xmm2, 32(%rdi)
    movdqu 64(%rsi), %xmm0
    movdqa %xmm0, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm0
    pand %xmm6, %xmm4
    por %xmm4, %xmm0
    pshufb %xmm7, %xmm0
    movdqu 80(%rsi), %xmm1
    movdqa %xmm1, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm1
    pand %xmm6, %xmm4
    por %xmm4, %xmm1
    pshufb %xmm7, %xmm1
    movdqu 96(%rsi), %xmm2
    movdqa %xmm2, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm2
    pand %xmm6, %xmm4
    por %xmm4, %xmm2
    pshufb %xmm7, %xmm2
    movdqu 112(%rsi), %xmm3
    movdqa %xmm3, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm3
    pand %xmm6, %xmm4
    por %xmm4, %xmm3
    pshufb %xmm7, %xmm3
    movdqa %xmm1, %xmm4
    pslldq $12, %xmm4
    por %xmm4, %xmm0
    movdqu %xmm0, 48(%rdi)
    psrldq $4, %xmm1
    movdqa %xmm2, %xmm4
    pslldq $8, %xmm4
    por %xmm4, %xmm1
    movdqu %xmm1, 64(%rdi)
    psrldq $8, %xmm2
    pslldq $4, %xmm3
    por %xmm3, %xmm2
    movdqu %xmm2, 80(%rdi)
    movdqu 128(%rsi), %xmm0
    movdqa %xmm0, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm0
    pand %xmm6, %xmm4
    por %xmm4, %xmm0
    pshufb %xmm7, %xmm0
    movdqu 144(%rsi), %xmm1
    movdqa %xmm1, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm1
    pand %xmm6, %xmm4
    por %xmm4, %xmm1
    pshufb %xmm7, %xmm1
    movdqu 160(%rsi), %xmm2
    movdqa %xmm2, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm2
    pand %xmm6, %xmm4
    por %xmm4, %xmm2
    pshufb %xmm7, %xmm2
    movdqu 176(%rsi), %xmm3
    movdqa %xmm3, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm3
    pand %xmm6, %xmm4
    por %xmm4, %xmm3
    pshufb %xmm7, %xmm3
    movdqa %xmm1, %xmm4
    pslldq $12, %xmm4
    por %xmm4, %xmm0
    movdqu %xmm0, 96(%rdi)
    psrldq $4, %xmm1
    movdqa %xmm2, %xmm4
    pslldq $8, %xmm4
    por %xmm4, %xmm1
    movdqu %xmm1, 112(%rdi)
    psrldq $8, %xmm2
    pslldq $4, %xmm3
    por %xmm3, %xmm2
    movdqu %xmm2, 128(%rdi)
    movdqu 192(%rsi), %xmm0
    movdqa %xmm0, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm0
    pand %xmm6, %xmm4
    por %xmm4, %xmm0
    pshufb %xmm7, %xmm0
    movdqu 208(%rsi), %xmm1
    movdqa %xmm1, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm1
    pand %xmm6, %xmm4
    por %xmm4, %xmm1
    pshufb %xmm7, %xmm1
    movdqu 224(%rsi), %xmm2
    movdqa %xmm2, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm2
    pand %xmm6, %xmm4
    por %xmm4, %xmm2
    pshufb %xmm7, %xmm2
    movdqu 240(%rsi), %xmm3
    movdqa %xmm3, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm3
    pand %xmm6, %xmm4
    por %xmm4, %xmm3
    pshufb %xmm7, %xmm3
    movdqa %xmm1, %xmm4
    pslldq $12, %xmm4
    por %xmm4, %xmm0
    movdqu %xmm0, 144(%rdi)
    psrldq $4, %xmm1
    movdqa %xmm2, %xmm4
    pslldq $8, %xmm4
    por %xmm4, %xmm1
    movdqu %xmm1, 160(%rdi)
    psrldq $8, %xmm2
    pslldq $4, %xmm3
    por %xmm3, %xmm2
    movdqu %xmm2, 176(%rdi)
    movdqu 256(%rsi), %xmm0
    movdqa %xmm0, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm0
    pand %xmm6, %xmm4
    por %xmm4, %xmm0
    pshufb %xmm7, %xmm0
    movdqu 272(%rsi), %xmm1
    movdqa %xmm1, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm1
    pand %xmm6, %xmm4
    por %xmm4, %xmm1
    pshufb %xmm7, %xmm1
    movdqu 288(%rsi), %xmm2
    movdqa %xmm2, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm2
    pand %xmm6, %xmm4
    por %xmm4, %xmm2
    pshufb %xmm7, %xmm2
    movdqu 304(%rsi), %xmm3
    movdqa %xmm3, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm3
    pand %xmm6, %xmm4
    por %xmm4, %xmm3
    pshufb %xmm7, %xmm3
    movdqa %xmm1, %xmm4
    pslldq $12, %xmm4
    por %xmm4, %xmm0
    movdqu %xmm0, 192(%rdi)
    psrldq $4, %xmm1
    movdqa %xmm2, %xmm4
    pslldq $8, %xmm4
    por %xmm4, %xmm1
    movdqu %xmm1, 208(%rdi)
    psrldq $8, %xmm2
    pslldq $4, %xmm3
    por %xmm3, %xmm2
    movdqu %xmm2, 224(%rdi)
    movdqu 320(%rsi), %xmm0
    movdqa %xmm0, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm0
    pand %xmm6, %xmm4
    por %xmm4, %xmm0
    pshufb %xmm7, %xmm0
    movdqu 336(%rsi), %xmm1
    movdqa %xmm1, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm1
    pand %xmm6, %xmm4
    por %xmm4, %xmm1
    pshufb %xmm7, %xmm1
    movdqu 352(%rsi), %xmm2
    movdqa %xmm2, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm2
    pand %xmm6, %xmm4
    por %xmm4, %xmm2
    pshufb %xmm7, %xmm2
    movdqu 368(%rsi), %xmm3
    movdqa %xmm3, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm3
    pand %xmm6, %xmm4
    por %xmm4, %xmm3
    pshufb %xmm7, %xmm3
    movdqa %xmm1, %xmm4
    pslldq $12, %xmm4
    por %xmm4, %xmm0
    movdqu %xmm0, 240(%rdi)
    psrldq $4, %xmm1
    movdqa %xmm2, %xmm4
    pslldq $8, %xmm4
    por %xmm4, %xmm1
    movdqu %xmm1, 256(%rdi)
    psrldq $8, %xmm2
    pslldq $4, %xmm3
    por %xmm3, %xmm2
    movdqu %xmm2, 272(%rdi)
    movdqu 384(%rsi), %xmm0
    movdqa %xmm0, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm0
    pand %xmm6, %xmm4
    por %xmm4, %xmm0
    pshufb %xmm7, %xmm0
    movdqu 400(%rsi), %xmm1
    movdqa %xmm1, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm1
    pand %xmm6, %xmm4
    por %xmm4, %xmm1
    pshufb %xmm7, %xmm1
    movdqu 416(%rsi), %xmm2
    movdqa %xmm2, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm2
    pand %xmm6, %xmm4
    por %xmm4, %xmm2
    pshufb %xmm7, %xmm2
    movdqu 432(%rsi), %xmm3
    movdqa %xmm3, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm3
    pand %xmm6, %xmm4
    por %xmm4, %xmm3
    pshufb %xmm7, %xmm3
    movdqa %xmm1, %xmm4
    pslldq $12, %xmm4
    por %xmm4, %xmm0
    movdqu %xmm0, 288(%rdi)
    psrldq $4, %xmm1
    movdqa %xmm2, %xmm4
    pslldq $8, %xmm4
    por %xmm4, %xmm1
    movdqu %xmm1, 304(%rdi)
    psrldq $8, %xmm2
    pslldq $4, %xmm3
    por %xmm3, %xmm2
    movdqu %xmm2, 320(%rdi)
    movdqu 448(%rsi), %xmm0
    movdqa %xmm0, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm0
    pand %xmm6, %xmm4
    por %xmm4, %xmm0
    pshufb %xmm7, %xmm0
    movdqu 464(%rsi), %xmm1
    movdqa %xmm1, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm1
    pand %xmm6, %xmm4
    por %xmm4, %xmm1
    pshufb %xmm7, %xmm1
    movdqu 480(%rsi), %xmm2
    movdqa %xmm2, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm2
    pand %xmm6, %xmm4
    por %xmm4, %xmm2
    pshufb %xmm7, %xmm2
    movdqu 496(%rsi), %xmm3
    movdqa %xmm3, %xmm4
    psrld $4, %xmm4
    pand %xmm5, %xmm3
    pand %xmm6, %xmm4
    por %xmm4, %xmm3
    pshufb %xmm7, %xmm3
    movdqa %xmm1, %xmm4
    pslldq $12, %xmm4
    por %xmm4, %xmm0
    movdqu %xmm0, 336(%rdi)
    psrldq $4, %xmm1
    movdqa %xmm2, %xmm4
    pslldq $8, %xmm4
    por %xmm4, %xmm1
    movdqu %xmm1, 352(%rdi)
    psrldq $8, %xmm2
    pslldq $4, %xmm3
    por %xmm3, %xmm2
    movdqu %xmm2, 368(%rdi)
    pxor %xmm0, %xmm0
    pxor %xmm1, %xmm1
    pxor %xmm2, %xmm2
    pxor %xmm3, %xmm3
    pxor %xmm4, %xmm4
    pxor %xmm5, %xmm5
    pxor %xmm6, %xmm6
    pxor %xmm7, %xmm7
#if defined(_WIN64)
    movdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    movdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $56, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
    xorq %rsi, %rsi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_encode12_sse41)

OHQC_OML_FUNC_START(ohqc_oml_decode12_check_avx512)
#if defined(_WIN64)
    subq $24, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa64 896(%r10), %ymm16
    vmovdqa64 640(%r10), %ymm17
    vmovdqa64 768(%r10), %ymm18
    vmovdqa64 384(%r10), %ymm19
    vpxord %ymm20, %ymm20, %ymm20
    vmovdqu64 0(%rsi), %xmm21
    vmovdqu64 12(%rsi), %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 0(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 24(%rsi), %xmm21
    vmovdqu64 32(%rsi), %xmm22
    vpsrldq $4, %xmm22, %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 32(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 48(%rsi), %xmm21
    vmovdqu64 60(%rsi), %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 64(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 72(%rsi), %xmm21
    vmovdqu64 80(%rsi), %xmm22
    vpsrldq $4, %xmm22, %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 96(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 96(%rsi), %xmm21
    vmovdqu64 108(%rsi), %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 128(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 120(%rsi), %xmm21
    vmovdqu64 128(%rsi), %xmm22
    vpsrldq $4, %xmm22, %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 160(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 144(%rsi), %xmm21
    vmovdqu64 156(%rsi), %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 192(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 168(%rsi), %xmm21
    vmovdqu64 176(%rsi), %xmm22
    vpsrldq $4, %xmm22, %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 224(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 192(%rsi), %xmm21
    vmovdqu64 204(%rsi), %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 256(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 216(%rsi), %xmm21
    vmovdqu64 224(%rsi), %xmm22
    vpsrldq $4, %xmm22, %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 288(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 240(%rsi), %xmm21
    vmovdqu64 252(%rsi), %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 320(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 264(%rsi), %xmm21
    vmovdqu64 272(%rsi), %xmm22
    vpsrldq $4, %xmm22, %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 352(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 288(%rsi), %xmm21
    vmovdqu64 300(%rsi), %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 384(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 312(%rsi), %xmm21
    vmovdqu64 320(%rsi), %xmm22
    vpsrldq $4, %xmm22, %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 416(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 336(%rsi), %xmm21
    vmovdqu64 348(%rsi), %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 448(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqu64 360(%rsi), %xmm21
    vmovdqu64 368(%rsi), %xmm22
    vpsrldq $4, %xmm22, %xmm22
    vinserti32x4 $1, %xmm22, %ymm21, %ymm21
    vpshufb %ymm16, %ymm21, %ymm21
    vpsrld $4, %ymm21, %ymm23
    vpandd %ymm17, %ymm21, %ymm21
    vpandd %ymm18, %ymm23, %ymm23
    vpord %ymm23, %ymm21, %ymm21
    vmovdqu64 %ymm21, 480(%rdi)
    vpsubusw %ymm19, %ymm21, %ymm23
    vpord %ymm23, %ymm20, %ymm20
    vmovdqa64 %ymm20, %ymm0
    vptest %ymm0, %ymm0
    sete %al
    movzbl %al, %eax
    vpxord %ymm0, %ymm0, %ymm0
    vpxord %ymm16, %ymm16, %ymm16
    vpxord %ymm17, %ymm17, %ymm17
    vpxord %ymm18, %ymm18, %ymm18
    vpxord %ymm19, %ymm19, %ymm19
    vpxord %ymm20, %ymm20, %ymm20
    vpxord %ymm21, %ymm21, %ymm21
    vpxord %ymm22, %ymm22, %ymm22
    vpxord %ymm23, %ymm23, %ymm23
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $24, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_decode12_check_avx512)

OHQC_OML_FUNC_START(ohqc_oml_decode12_check_avx2)
#if defined(_WIN64)
    subq $72, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    vmovdqu %xmm6, 16(%rsp)
    vmovdqu %xmm7, 32(%rsp)
    vmovdqu %xmm8, 48(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    vmovdqa 896(%r10), %ymm4
    vmovdqa 640(%r10), %ymm5
    vmovdqa 768(%r10), %ymm6
    vmovdqa 384(%r10), %ymm7
    vpxor %ymm8, %ymm8, %ymm8
    vmovdqu 0(%rsi), %xmm0
    vmovdqu 12(%rsi), %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 0(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 24(%rsi), %xmm0
    vmovdqu 32(%rsi), %xmm1
    vpsrldq $4, %xmm1, %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 32(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 48(%rsi), %xmm0
    vmovdqu 60(%rsi), %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 64(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 72(%rsi), %xmm0
    vmovdqu 80(%rsi), %xmm1
    vpsrldq $4, %xmm1, %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 96(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 96(%rsi), %xmm0
    vmovdqu 108(%rsi), %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 128(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 120(%rsi), %xmm0
    vmovdqu 128(%rsi), %xmm1
    vpsrldq $4, %xmm1, %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 160(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 144(%rsi), %xmm0
    vmovdqu 156(%rsi), %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 192(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 168(%rsi), %xmm0
    vmovdqu 176(%rsi), %xmm1
    vpsrldq $4, %xmm1, %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 224(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 192(%rsi), %xmm0
    vmovdqu 204(%rsi), %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 256(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 216(%rsi), %xmm0
    vmovdqu 224(%rsi), %xmm1
    vpsrldq $4, %xmm1, %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 288(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 240(%rsi), %xmm0
    vmovdqu 252(%rsi), %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 320(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 264(%rsi), %xmm0
    vmovdqu 272(%rsi), %xmm1
    vpsrldq $4, %xmm1, %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 352(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 288(%rsi), %xmm0
    vmovdqu 300(%rsi), %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 384(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 312(%rsi), %xmm0
    vmovdqu 320(%rsi), %xmm1
    vpsrldq $4, %xmm1, %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 416(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 336(%rsi), %xmm0
    vmovdqu 348(%rsi), %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 448(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vmovdqu 360(%rsi), %xmm0
    vmovdqu 368(%rsi), %xmm1
    vpsrldq $4, %xmm1, %xmm1
    vinserti128 $1, %xmm1, %ymm0, %ymm0
    vpshufb %ymm4, %ymm0, %ymm0
    vpsrld $4, %ymm0, %ymm2
    vpand %ymm5, %ymm0, %ymm0
    vpand %ymm6, %ymm2, %ymm2
    vpor %ymm2, %ymm0, %ymm0
    vmovdqu %ymm0, 480(%rdi)
    vpsubusw %ymm7, %ymm0, %ymm2
    vpor %ymm2, %ymm8, %ymm8
    vptest %ymm8, %ymm8
    sete %al
    movzbl %al, %eax
    vpxor %ymm0, %ymm0, %ymm0
    vpxor %ymm1, %ymm1, %ymm1
    vpxor %ymm2, %ymm2, %ymm2
    vpxor %ymm4, %ymm4, %ymm4
    vpxor %ymm5, %ymm5, %ymm5
    vpxor %ymm6, %ymm6, %ymm6
    vpxor %ymm7, %ymm7, %ymm7
    vpxor %ymm8, %ymm8, %ymm8
#if defined(_WIN64)
    vmovdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    vmovdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    vmovdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $72, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_decode12_check_avx2)

OHQC_OML_FUNC_START(ohqc_oml_decode12_check_sse41)
#if defined(_WIN64)
    subq $56, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movdqu %xmm6, 16(%rsp)
    movdqu %xmm7, 32(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    movdqa 896(%r10), %xmm3
    movdqa 640(%r10), %xmm4
    movdqa 768(%r10), %xmm5
    movdqa 384(%r10), %xmm6
    pxor %xmm7, %xmm7
    movdqu 0(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 0(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 12(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 16(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 24(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 32(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 32(%rsi), %xmm0
    psrldq $4, %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 48(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 48(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 64(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 60(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 80(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 72(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 96(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 80(%rsi), %xmm0
    psrldq $4, %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 112(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 96(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 128(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 108(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 144(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 120(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 160(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 128(%rsi), %xmm0
    psrldq $4, %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 176(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 144(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 192(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 156(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 208(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 168(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 224(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 176(%rsi), %xmm0
    psrldq $4, %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 240(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 192(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 256(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 204(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 272(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 216(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 288(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 224(%rsi), %xmm0
    psrldq $4, %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 304(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 240(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 320(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 252(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 336(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 264(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 352(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 272(%rsi), %xmm0
    psrldq $4, %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 368(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 288(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 384(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 300(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 400(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 312(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 416(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 320(%rsi), %xmm0
    psrldq $4, %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 432(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 336(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 448(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 348(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 464(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 360(%rsi), %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 480(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    movdqu 368(%rsi), %xmm0
    psrldq $4, %xmm0
    pshufb %xmm3, %xmm0
    movdqa %xmm0, %xmm1
    psrld $4, %xmm1
    pand %xmm4, %xmm0
    pand %xmm5, %xmm1
    por %xmm1, %xmm0
    movdqu %xmm0, 496(%rdi)
    psubusw %xmm6, %xmm0
    por %xmm0, %xmm7
    ptest %xmm7, %xmm7
    sete %al
    movzbl %al, %eax
    pxor %xmm0, %xmm0
    pxor %xmm1, %xmm1
    pxor %xmm3, %xmm3
    pxor %xmm4, %xmm4
    pxor %xmm5, %xmm5
    pxor %xmm6, %xmm6
    pxor %xmm7, %xmm7
#if defined(_WIN64)
    movdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    movdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $56, %rsp
    xorq %r10, %r10
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %rdi, %rdi
    xorq %rsi, %rsi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_decode12_check_sse41)

OHQC_OML_FUNC_START(ohqc_oml_keccak_f1600_x4_avx512)
#if defined(_WIN64)
    subq $184, %rsp
    movq %rdi, 0(%rsp)
    vmovdqu %xmm6, 16(%rsp)
    vmovdqu %xmm7, 32(%rsp)
    vmovdqu %xmm8, 48(%rsp)
    vmovdqu %xmm9, 64(%rsp)
    vmovdqu %xmm10, 80(%rsp)
    vmovdqu %xmm11, 96(%rsp)
    vmovdqu %xmm12, 112(%rsp)
    vmovdqu %xmm13, 128(%rsp)
    vmovdqu %xmm14, 144(%rsp)
    vmovdqu %xmm15, 160(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    leaq 1024(%r10), %r8
    vmovdqu64 0(%rdi), %ymm0
    vmovdqu64 32(%rdi), %ymm1
    vmovdqu64 64(%rdi), %ymm2
    vmovdqu64 96(%rdi), %ymm3
    vmovdqu64 128(%rdi), %ymm4
    vmovdqu64 160(%rdi), %ymm5
    vmovdqu64 192(%rdi), %ymm6
    vmovdqu64 224(%rdi), %ymm7
    vmovdqu64 256(%rdi), %ymm8
    vmovdqu64 288(%rdi), %ymm9
    vmovdqu64 320(%rdi), %ymm10
    vmovdqu64 352(%rdi), %ymm11
    vmovdqu64 384(%rdi), %ymm12
    vmovdqu64 416(%rdi), %ymm13
    vmovdqu64 448(%rdi), %ymm14
    vmovdqu64 480(%rdi), %ymm15
    vmovdqu64 512(%rdi), %ymm16
    vmovdqu64 544(%rdi), %ymm17
    vmovdqu64 576(%rdi), %ymm18
    vmovdqu64 608(%rdi), %ymm19
    vmovdqu64 640(%rdi), %ymm20
    vmovdqu64 672(%rdi), %ymm21
    vmovdqu64 704(%rdi), %ymm22
    vmovdqu64 736(%rdi), %ymm23
    vmovdqu64 768(%rdi), %ymm24
    movq $24, %rax
.Loml_k4_512_loop:
    vpxorq %ymm5, %ymm0, %ymm25
    vpternlogq $0x96, %ymm15, %ymm10, %ymm25
    vpxorq %ymm20, %ymm25, %ymm25
    vpxorq %ymm6, %ymm1, %ymm26
    vpternlogq $0x96, %ymm16, %ymm11, %ymm26
    vpxorq %ymm21, %ymm26, %ymm26
    vpxorq %ymm7, %ymm2, %ymm27
    vpternlogq $0x96, %ymm17, %ymm12, %ymm27
    vpxorq %ymm22, %ymm27, %ymm27
    vpxorq %ymm8, %ymm3, %ymm28
    vpternlogq $0x96, %ymm18, %ymm13, %ymm28
    vpxorq %ymm23, %ymm28, %ymm28
    vpxorq %ymm9, %ymm4, %ymm29
    vpternlogq $0x96, %ymm19, %ymm14, %ymm29
    vpxorq %ymm24, %ymm29, %ymm29
    vprolq $1, %ymm26, %ymm30
    vpxorq %ymm29, %ymm30, %ymm30
    vpxorq %ymm30, %ymm0, %ymm0
    vpxorq %ymm30, %ymm5, %ymm5
    vpxorq %ymm30, %ymm10, %ymm10
    vpxorq %ymm30, %ymm15, %ymm15
    vpxorq %ymm30, %ymm20, %ymm20
    vprolq $1, %ymm27, %ymm30
    vpxorq %ymm25, %ymm30, %ymm30
    vpxorq %ymm30, %ymm1, %ymm1
    vpxorq %ymm30, %ymm6, %ymm6
    vpxorq %ymm30, %ymm11, %ymm11
    vpxorq %ymm30, %ymm16, %ymm16
    vpxorq %ymm30, %ymm21, %ymm21
    vprolq $1, %ymm28, %ymm30
    vpxorq %ymm26, %ymm30, %ymm30
    vpxorq %ymm30, %ymm2, %ymm2
    vpxorq %ymm30, %ymm7, %ymm7
    vpxorq %ymm30, %ymm12, %ymm12
    vpxorq %ymm30, %ymm17, %ymm17
    vpxorq %ymm30, %ymm22, %ymm22
    vprolq $1, %ymm29, %ymm30
    vpxorq %ymm27, %ymm30, %ymm30
    vpxorq %ymm30, %ymm3, %ymm3
    vpxorq %ymm30, %ymm8, %ymm8
    vpxorq %ymm30, %ymm13, %ymm13
    vpxorq %ymm30, %ymm18, %ymm18
    vpxorq %ymm30, %ymm23, %ymm23
    vprolq $1, %ymm25, %ymm30
    vpxorq %ymm28, %ymm30, %ymm30
    vpxorq %ymm30, %ymm4, %ymm4
    vpxorq %ymm30, %ymm9, %ymm9
    vpxorq %ymm30, %ymm14, %ymm14
    vpxorq %ymm30, %ymm19, %ymm19
    vpxorq %ymm30, %ymm24, %ymm24
    vprolq $1, %ymm1, %ymm30
    vprolq $44, %ymm6, %ymm1
    vprolq $20, %ymm9, %ymm6
    vprolq $61, %ymm22, %ymm9
    vprolq $39, %ymm14, %ymm22
    vprolq $18, %ymm20, %ymm14
    vprolq $62, %ymm2, %ymm20
    vprolq $43, %ymm12, %ymm2
    vprolq $25, %ymm13, %ymm12
    vprolq $8, %ymm19, %ymm13
    vprolq $56, %ymm23, %ymm19
    vprolq $41, %ymm15, %ymm23
    vprolq $27, %ymm4, %ymm15
    vprolq $14, %ymm24, %ymm4
    vprolq $2, %ymm21, %ymm24
    vprolq $55, %ymm8, %ymm21
    vprolq $45, %ymm16, %ymm8
    vprolq $36, %ymm5, %ymm16
    vprolq $28, %ymm3, %ymm5
    vprolq $21, %ymm18, %ymm3
    vprolq $15, %ymm17, %ymm18
    vprolq $10, %ymm11, %ymm17
    vprolq $6, %ymm7, %ymm11
    vprolq $3, %ymm10, %ymm7
    vmovdqa64 %ymm30, %ymm10
    vmovdqa64 %ymm0, %ymm25
    vmovdqa64 %ymm1, %ymm26
    vpternlogq $0xD2, %ymm2, %ymm1, %ymm0
    vpternlogq $0xD2, %ymm3, %ymm2, %ymm1
    vpternlogq $0xD2, %ymm4, %ymm3, %ymm2
    vpternlogq $0xD2, %ymm25, %ymm4, %ymm3
    vpternlogq $0xD2, %ymm26, %ymm25, %ymm4
    vmovdqa64 %ymm5, %ymm25
    vmovdqa64 %ymm6, %ymm26
    vpternlogq $0xD2, %ymm7, %ymm6, %ymm5
    vpternlogq $0xD2, %ymm8, %ymm7, %ymm6
    vpternlogq $0xD2, %ymm9, %ymm8, %ymm7
    vpternlogq $0xD2, %ymm25, %ymm9, %ymm8
    vpternlogq $0xD2, %ymm26, %ymm25, %ymm9
    vmovdqa64 %ymm10, %ymm25
    vmovdqa64 %ymm11, %ymm26
    vpternlogq $0xD2, %ymm12, %ymm11, %ymm10
    vpternlogq $0xD2, %ymm13, %ymm12, %ymm11
    vpternlogq $0xD2, %ymm14, %ymm13, %ymm12
    vpternlogq $0xD2, %ymm25, %ymm14, %ymm13
    vpternlogq $0xD2, %ymm26, %ymm25, %ymm14
    vmovdqa64 %ymm15, %ymm25
    vmovdqa64 %ymm16, %ymm26
    vpternlogq $0xD2, %ymm17, %ymm16, %ymm15
    vpternlogq $0xD2, %ymm18, %ymm17, %ymm16
    vpternlogq $0xD2, %ymm19, %ymm18, %ymm17
    vpternlogq $0xD2, %ymm25, %ymm19, %ymm18
    vpternlogq $0xD2, %ymm26, %ymm25, %ymm19
    vmovdqa64 %ymm20, %ymm25
    vmovdqa64 %ymm21, %ymm26
    vpternlogq $0xD2, %ymm22, %ymm21, %ymm20
    vpternlogq $0xD2, %ymm23, %ymm22, %ymm21
    vpternlogq $0xD2, %ymm24, %ymm23, %ymm22
    vpternlogq $0xD2, %ymm25, %ymm24, %ymm23
    vpternlogq $0xD2, %ymm26, %ymm25, %ymm24
    vpbroadcastq 0(%r8), %ymm30
    vpxorq %ymm30, %ymm0, %ymm0
    addq $8, %r8
    decq %rax
    jnz .Loml_k4_512_loop
    vmovdqu64 %ymm0, 0(%rdi)
    vmovdqu64 %ymm1, 32(%rdi)
    vmovdqu64 %ymm2, 64(%rdi)
    vmovdqu64 %ymm3, 96(%rdi)
    vmovdqu64 %ymm4, 128(%rdi)
    vmovdqu64 %ymm5, 160(%rdi)
    vmovdqu64 %ymm6, 192(%rdi)
    vmovdqu64 %ymm7, 224(%rdi)
    vmovdqu64 %ymm8, 256(%rdi)
    vmovdqu64 %ymm9, 288(%rdi)
    vmovdqu64 %ymm10, 320(%rdi)
    vmovdqu64 %ymm11, 352(%rdi)
    vmovdqu64 %ymm12, 384(%rdi)
    vmovdqu64 %ymm13, 416(%rdi)
    vmovdqu64 %ymm14, 448(%rdi)
    vmovdqu64 %ymm15, 480(%rdi)
    vmovdqu64 %ymm16, 512(%rdi)
    vmovdqu64 %ymm17, 544(%rdi)
    vmovdqu64 %ymm18, 576(%rdi)
    vmovdqu64 %ymm19, 608(%rdi)
    vmovdqu64 %ymm20, 640(%rdi)
    vmovdqu64 %ymm21, 672(%rdi)
    vmovdqu64 %ymm22, 704(%rdi)
    vmovdqu64 %ymm23, 736(%rdi)
    vmovdqu64 %ymm24, 768(%rdi)
    vpxord %ymm0, %ymm0, %ymm0
    vpxord %ymm1, %ymm1, %ymm1
    vpxord %ymm2, %ymm2, %ymm2
    vpxord %ymm3, %ymm3, %ymm3
    vpxord %ymm4, %ymm4, %ymm4
    vpxord %ymm5, %ymm5, %ymm5
    vpxord %ymm6, %ymm6, %ymm6
    vpxord %ymm7, %ymm7, %ymm7
    vpxord %ymm8, %ymm8, %ymm8
    vpxord %ymm9, %ymm9, %ymm9
    vpxord %ymm10, %ymm10, %ymm10
    vpxord %ymm11, %ymm11, %ymm11
    vpxord %ymm12, %ymm12, %ymm12
    vpxord %ymm13, %ymm13, %ymm13
    vpxord %ymm14, %ymm14, %ymm14
    vpxord %ymm15, %ymm15, %ymm15
    vpxord %ymm16, %ymm16, %ymm16
    vpxord %ymm17, %ymm17, %ymm17
    vpxord %ymm18, %ymm18, %ymm18
    vpxord %ymm19, %ymm19, %ymm19
    vpxord %ymm20, %ymm20, %ymm20
    vpxord %ymm21, %ymm21, %ymm21
    vpxord %ymm22, %ymm22, %ymm22
    vpxord %ymm23, %ymm23, %ymm23
    vpxord %ymm24, %ymm24, %ymm24
    vpxord %ymm25, %ymm25, %ymm25
    vpxord %ymm26, %ymm26, %ymm26
    vpxord %ymm27, %ymm27, %ymm27
    vpxord %ymm28, %ymm28, %ymm28
    vpxord %ymm29, %ymm29, %ymm29
    vpxord %ymm30, %ymm30, %ymm30
#if defined(_WIN64)
    vmovdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    vmovdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    vmovdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    vmovdqu 64(%rsp), %xmm9
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    vmovdqu 80(%rsp), %xmm10
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    vmovdqu 96(%rsp), %xmm11
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    vmovdqu 112(%rsp), %xmm12
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    vmovdqu 128(%rsp), %xmm13
    movq $0, 128(%rsp)
    movq $0, 136(%rsp)
    vmovdqu 144(%rsp), %xmm14
    movq $0, 144(%rsp)
    movq $0, 152(%rsp)
    vmovdqu 160(%rsp), %xmm15
    movq $0, 160(%rsp)
    movq $0, 168(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $184, %rsp
    xorq %r10, %r10
    xorq %r8, %r8
    xorq %rax, %rax
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %r8, %r8
    xorq %rax, %rax
    xorq %rdi, %rdi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_keccak_f1600_x4_avx512)

OHQC_OML_FUNC_START(ohqc_oml_keccak_f1600_x4_avx2)
#if defined(_WIN64)
    subq $184, %rsp
    movq %rdi, 0(%rsp)
    vmovdqu %xmm6, 16(%rsp)
    vmovdqu %xmm7, 32(%rsp)
    vmovdqu %xmm8, 48(%rsp)
    vmovdqu %xmm9, 64(%rsp)
    vmovdqu %xmm10, 80(%rsp)
    vmovdqu %xmm11, 96(%rsp)
    vmovdqu %xmm12, 112(%rsp)
    vmovdqu %xmm13, 128(%rsp)
    vmovdqu %xmm14, 144(%rsp)
    vmovdqu %xmm15, 160(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    leaq 1024(%r10), %r8
    vmovdqu 0(%rdi), %ymm0
    vmovdqu 32(%rdi), %ymm1
    vmovdqu 64(%rdi), %ymm2
    vmovdqu 96(%rdi), %ymm3
    vmovdqu 128(%rdi), %ymm4
    vmovdqu 160(%rdi), %ymm5
    vmovdqu 192(%rdi), %ymm6
    vmovdqu 224(%rdi), %ymm7
    vmovdqu 256(%rdi), %ymm8
    movq $24, %rax
.Loml_k4_256_loop:
    vpxor %ymm5, %ymm0, %ymm9
    vpxor 320(%rdi), %ymm9, %ymm9
    vpxor 480(%rdi), %ymm9, %ymm9
    vpxor 640(%rdi), %ymm9, %ymm9
    vpxor %ymm6, %ymm1, %ymm10
    vpxor 352(%rdi), %ymm10, %ymm10
    vpxor 512(%rdi), %ymm10, %ymm10
    vpxor 672(%rdi), %ymm10, %ymm10
    vpxor %ymm7, %ymm2, %ymm11
    vpxor 384(%rdi), %ymm11, %ymm11
    vpxor 544(%rdi), %ymm11, %ymm11
    vpxor 704(%rdi), %ymm11, %ymm11
    vpxor %ymm8, %ymm3, %ymm12
    vpxor 416(%rdi), %ymm12, %ymm12
    vpxor 576(%rdi), %ymm12, %ymm12
    vpxor 736(%rdi), %ymm12, %ymm12
    vpxor 288(%rdi), %ymm4, %ymm13
    vpxor 448(%rdi), %ymm13, %ymm13
    vpxor 608(%rdi), %ymm13, %ymm13
    vpxor 768(%rdi), %ymm13, %ymm13
    vpaddq %ymm10, %ymm10, %ymm14
    vpsrlq $63, %ymm10, %ymm15
    vpor %ymm15, %ymm14, %ymm14
    vpxor %ymm13, %ymm14, %ymm14
    vpxor %ymm14, %ymm0, %ymm0
    vpxor %ymm14, %ymm5, %ymm5
    vpxor 320(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 320(%rdi)
    vpxor 480(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 480(%rdi)
    vpxor 640(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 640(%rdi)
    vpaddq %ymm11, %ymm11, %ymm14
    vpsrlq $63, %ymm11, %ymm15
    vpor %ymm15, %ymm14, %ymm14
    vpxor %ymm9, %ymm14, %ymm14
    vpxor %ymm14, %ymm1, %ymm1
    vpxor %ymm14, %ymm6, %ymm6
    vpxor 352(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 352(%rdi)
    vpxor 512(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 512(%rdi)
    vpxor 672(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 672(%rdi)
    vpaddq %ymm12, %ymm12, %ymm14
    vpsrlq $63, %ymm12, %ymm15
    vpor %ymm15, %ymm14, %ymm14
    vpxor %ymm10, %ymm14, %ymm14
    vpxor %ymm14, %ymm2, %ymm2
    vpxor %ymm14, %ymm7, %ymm7
    vpxor 384(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 384(%rdi)
    vpxor 544(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 544(%rdi)
    vpxor 704(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 704(%rdi)
    vpaddq %ymm13, %ymm13, %ymm14
    vpsrlq $63, %ymm13, %ymm15
    vpor %ymm15, %ymm14, %ymm14
    vpxor %ymm11, %ymm14, %ymm14
    vpxor %ymm14, %ymm3, %ymm3
    vpxor %ymm14, %ymm8, %ymm8
    vpxor 416(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 416(%rdi)
    vpxor 576(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 576(%rdi)
    vpxor 736(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 736(%rdi)
    vpaddq %ymm9, %ymm9, %ymm14
    vpsrlq $63, %ymm9, %ymm15
    vpor %ymm15, %ymm14, %ymm14
    vpxor %ymm12, %ymm14, %ymm14
    vpxor %ymm14, %ymm4, %ymm4
    vpxor 288(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 288(%rdi)
    vpxor 448(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 448(%rdi)
    vpxor 608(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 608(%rdi)
    vpxor 768(%rdi), %ymm14, %ymm15
    vmovdqu %ymm15, 768(%rdi)
    vpaddq %ymm1, %ymm1, %ymm13
    vpsrlq $63, %ymm1, %ymm14
    vpor %ymm14, %ymm13, %ymm13
    vpsllq $44, %ymm6, %ymm15
    vpsrlq $20, %ymm6, %ymm1
    vpor %ymm15, %ymm1, %ymm1
    vmovdqu 288(%rdi), %ymm14
    vpsllq $20, %ymm14, %ymm15
    vpsrlq $44, %ymm14, %ymm6
    vpor %ymm15, %ymm6, %ymm6
    vmovdqu 704(%rdi), %ymm14
    vpsllq $61, %ymm14, %ymm15
    vpsrlq $3, %ymm14, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 288(%rdi)
    vmovdqu 448(%rdi), %ymm14
    vpsllq $39, %ymm14, %ymm15
    vpsrlq $25, %ymm14, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 704(%rdi)
    vmovdqu 640(%rdi), %ymm14
    vpsllq $18, %ymm14, %ymm15
    vpsrlq $46, %ymm14, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 448(%rdi)
    vpsllq $62, %ymm2, %ymm15
    vpsrlq $2, %ymm2, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 640(%rdi)
    vmovdqu 384(%rdi), %ymm14
    vpsllq $43, %ymm14, %ymm15
    vpsrlq $21, %ymm14, %ymm2
    vpor %ymm15, %ymm2, %ymm2
    vmovdqu 416(%rdi), %ymm14
    vpsllq $25, %ymm14, %ymm15
    vpsrlq $39, %ymm14, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 384(%rdi)
    vmovdqu 608(%rdi), %ymm14
    vpsllq $8, %ymm14, %ymm15
    vpsrlq $56, %ymm14, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 416(%rdi)
    vmovdqu 736(%rdi), %ymm14
    vpsllq $56, %ymm14, %ymm15
    vpsrlq $8, %ymm14, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 608(%rdi)
    vmovdqu 480(%rdi), %ymm14
    vpsllq $41, %ymm14, %ymm15
    vpsrlq $23, %ymm14, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 736(%rdi)
    vpsllq $27, %ymm4, %ymm15
    vpsrlq $37, %ymm4, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 480(%rdi)
    vmovdqu 768(%rdi), %ymm14
    vpsllq $14, %ymm14, %ymm15
    vpsrlq $50, %ymm14, %ymm4
    vpor %ymm15, %ymm4, %ymm4
    vmovdqu 672(%rdi), %ymm14
    vpsllq $2, %ymm14, %ymm15
    vpsrlq $62, %ymm14, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 768(%rdi)
    vpsllq $55, %ymm8, %ymm15
    vpsrlq $9, %ymm8, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 672(%rdi)
    vmovdqu 512(%rdi), %ymm14
    vpsllq $45, %ymm14, %ymm15
    vpsrlq $19, %ymm14, %ymm8
    vpor %ymm15, %ymm8, %ymm8
    vpsllq $36, %ymm5, %ymm15
    vpsrlq $28, %ymm5, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 512(%rdi)
    vpsllq $28, %ymm3, %ymm15
    vpsrlq $36, %ymm3, %ymm5
    vpor %ymm15, %ymm5, %ymm5
    vmovdqu 576(%rdi), %ymm14
    vpsllq $21, %ymm14, %ymm15
    vpsrlq $43, %ymm14, %ymm3
    vpor %ymm15, %ymm3, %ymm3
    vmovdqu 544(%rdi), %ymm14
    vpsllq $15, %ymm14, %ymm15
    vpsrlq $49, %ymm14, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 576(%rdi)
    vmovdqu 352(%rdi), %ymm14
    vpsllq $10, %ymm14, %ymm15
    vpsrlq $54, %ymm14, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 544(%rdi)
    vpsllq $6, %ymm7, %ymm15
    vpsrlq $58, %ymm7, %ymm14
    vpor %ymm15, %ymm14, %ymm14
    vmovdqu %ymm14, 352(%rdi)
    vmovdqu 320(%rdi), %ymm14
    vpsllq $3, %ymm14, %ymm15
    vpsrlq $61, %ymm14, %ymm7
    vpor %ymm15, %ymm7, %ymm7
    vmovdqu %ymm13, 320(%rdi)
    vpandn %ymm2, %ymm1, %ymm9
    vpandn %ymm3, %ymm2, %ymm10
    vpandn %ymm4, %ymm3, %ymm11
    vpandn %ymm0, %ymm4, %ymm12
    vpandn %ymm1, %ymm0, %ymm13
    vpxor %ymm9, %ymm0, %ymm0
    vpbroadcastq 0(%r8), %ymm14
    vpxor %ymm14, %ymm0, %ymm0
    vpxor %ymm10, %ymm1, %ymm1
    vpxor %ymm11, %ymm2, %ymm2
    vpxor %ymm12, %ymm3, %ymm3
    vpxor %ymm13, %ymm4, %ymm4
    vmovdqu 288(%rdi), %ymm9
    vpandn %ymm7, %ymm6, %ymm10
    vpandn %ymm8, %ymm7, %ymm11
    vpandn %ymm9, %ymm8, %ymm12
    vpandn %ymm5, %ymm9, %ymm13
    vpandn %ymm6, %ymm5, %ymm14
    vpxor %ymm10, %ymm5, %ymm5
    vpxor %ymm11, %ymm6, %ymm6
    vpxor %ymm12, %ymm7, %ymm7
    vpxor %ymm13, %ymm8, %ymm8
    vpxor %ymm14, %ymm9, %ymm9
    vmovdqu %ymm9, 288(%rdi)
    vmovdqu 320(%rdi), %ymm9
    vmovdqu 352(%rdi), %ymm10
    vmovdqu 384(%rdi), %ymm11
    vmovdqu 416(%rdi), %ymm12
    vmovdqu 448(%rdi), %ymm13
    vmovdqa %ymm9, %ymm14
    vmovdqa %ymm10, %ymm15
    vpandn %ymm11, %ymm10, %ymm10
    vpxor %ymm10, %ymm9, %ymm9
    vmovdqu %ymm9, 320(%rdi)
    vpandn %ymm12, %ymm11, %ymm9
    vpxor %ymm9, %ymm15, %ymm10
    vmovdqu %ymm10, 352(%rdi)
    vpandn %ymm13, %ymm12, %ymm9
    vpxor %ymm9, %ymm11, %ymm11
    vmovdqu %ymm11, 384(%rdi)
    vpandn %ymm14, %ymm13, %ymm9
    vpxor %ymm9, %ymm12, %ymm12
    vmovdqu %ymm12, 416(%rdi)
    vpandn %ymm15, %ymm14, %ymm9
    vpxor %ymm9, %ymm13, %ymm13
    vmovdqu %ymm13, 448(%rdi)
    vmovdqu 480(%rdi), %ymm9
    vmovdqu 512(%rdi), %ymm10
    vmovdqu 544(%rdi), %ymm11
    vmovdqu 576(%rdi), %ymm12
    vmovdqu 608(%rdi), %ymm13
    vmovdqa %ymm9, %ymm14
    vmovdqa %ymm10, %ymm15
    vpandn %ymm11, %ymm10, %ymm10
    vpxor %ymm10, %ymm9, %ymm9
    vmovdqu %ymm9, 480(%rdi)
    vpandn %ymm12, %ymm11, %ymm9
    vpxor %ymm9, %ymm15, %ymm10
    vmovdqu %ymm10, 512(%rdi)
    vpandn %ymm13, %ymm12, %ymm9
    vpxor %ymm9, %ymm11, %ymm11
    vmovdqu %ymm11, 544(%rdi)
    vpandn %ymm14, %ymm13, %ymm9
    vpxor %ymm9, %ymm12, %ymm12
    vmovdqu %ymm12, 576(%rdi)
    vpandn %ymm15, %ymm14, %ymm9
    vpxor %ymm9, %ymm13, %ymm13
    vmovdqu %ymm13, 608(%rdi)
    vmovdqu 640(%rdi), %ymm9
    vmovdqu 672(%rdi), %ymm10
    vmovdqu 704(%rdi), %ymm11
    vmovdqu 736(%rdi), %ymm12
    vmovdqu 768(%rdi), %ymm13
    vmovdqa %ymm9, %ymm14
    vmovdqa %ymm10, %ymm15
    vpandn %ymm11, %ymm10, %ymm10
    vpxor %ymm10, %ymm9, %ymm9
    vmovdqu %ymm9, 640(%rdi)
    vpandn %ymm12, %ymm11, %ymm9
    vpxor %ymm9, %ymm15, %ymm10
    vmovdqu %ymm10, 672(%rdi)
    vpandn %ymm13, %ymm12, %ymm9
    vpxor %ymm9, %ymm11, %ymm11
    vmovdqu %ymm11, 704(%rdi)
    vpandn %ymm14, %ymm13, %ymm9
    vpxor %ymm9, %ymm12, %ymm12
    vmovdqu %ymm12, 736(%rdi)
    vpandn %ymm15, %ymm14, %ymm9
    vpxor %ymm9, %ymm13, %ymm13
    vmovdqu %ymm13, 768(%rdi)
    addq $8, %r8
    decq %rax
    jnz .Loml_k4_256_loop
    vmovdqu %ymm0, 0(%rdi)
    vmovdqu %ymm1, 32(%rdi)
    vmovdqu %ymm2, 64(%rdi)
    vmovdqu %ymm3, 96(%rdi)
    vmovdqu %ymm4, 128(%rdi)
    vmovdqu %ymm5, 160(%rdi)
    vmovdqu %ymm6, 192(%rdi)
    vmovdqu %ymm7, 224(%rdi)
    vmovdqu %ymm8, 256(%rdi)
    vpxor %ymm0, %ymm0, %ymm0
    vpxor %ymm1, %ymm1, %ymm1
    vpxor %ymm2, %ymm2, %ymm2
    vpxor %ymm3, %ymm3, %ymm3
    vpxor %ymm4, %ymm4, %ymm4
    vpxor %ymm5, %ymm5, %ymm5
    vpxor %ymm6, %ymm6, %ymm6
    vpxor %ymm7, %ymm7, %ymm7
    vpxor %ymm8, %ymm8, %ymm8
    vpxor %ymm9, %ymm9, %ymm9
    vpxor %ymm10, %ymm10, %ymm10
    vpxor %ymm11, %ymm11, %ymm11
    vpxor %ymm12, %ymm12, %ymm12
    vpxor %ymm13, %ymm13, %ymm13
    vpxor %ymm14, %ymm14, %ymm14
    vpxor %ymm15, %ymm15, %ymm15
#if defined(_WIN64)
    vmovdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    vmovdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    vmovdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    vmovdqu 64(%rsp), %xmm9
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    vmovdqu 80(%rsp), %xmm10
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    vmovdqu 96(%rsp), %xmm11
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    vmovdqu 112(%rsp), %xmm12
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    vmovdqu 128(%rsp), %xmm13
    movq $0, 128(%rsp)
    movq $0, 136(%rsp)
    vmovdqu 144(%rsp), %xmm14
    movq $0, 144(%rsp)
    movq $0, 152(%rsp)
    vmovdqu 160(%rsp), %xmm15
    movq $0, 160(%rsp)
    movq $0, 168(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $184, %rsp
    xorq %r10, %r10
    xorq %r8, %r8
    xorq %rax, %rax
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %r8, %r8
    xorq %rax, %rax
    xorq %rdi, %rdi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_keccak_f1600_x4_avx2)

OHQC_OML_FUNC_START(ohqc_oml_prf_cbd2_x4_avx512)
#if defined(_WIN64)
    subq $184, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    vmovdqu %xmm6, 16(%rsp)
    vmovdqu %xmm7, 32(%rsp)
    vmovdqu %xmm8, 48(%rsp)
    vmovdqu %xmm9, 64(%rsp)
    vmovdqu %xmm10, 80(%rsp)
    vmovdqu %xmm11, 96(%rsp)
    vmovdqu %xmm12, 112(%rsp)
    vmovdqu %xmm13, 128(%rsp)
    vmovdqu %xmm14, 144(%rsp)
    vmovdqu %xmm15, 160(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
    movq %r8, %rdx
#endif
    leaq .Loml_x86_consts(%rip), %r10
    leaq 1024(%r10), %r8
    vpbroadcastq 0(%rsi), %ymm0
    vpbroadcastq 8(%rsi), %ymm1
    vpbroadcastq 16(%rsi), %ymm2
    vpbroadcastq 24(%rsi), %ymm3
    vmovd 0(%rdx), %xmm4
    vpmovzxbq %xmm4, %ymm4
    vpternlogq $0xFF, %ymm25, %ymm25, %ymm25
    vpsllq $63, %ymm25, %ymm16
    vpsrlq $59, %ymm25, %ymm25
    vpsllq $8, %ymm25, %ymm25
    vporq %ymm25, %ymm4, %ymm4
    vpxord %ymm5, %ymm5, %ymm5
    vpxord %ymm6, %ymm6, %ymm6
    vpxord %ymm7, %ymm7, %ymm7
    vpxord %ymm8, %ymm8, %ymm8
    vpxord %ymm9, %ymm9, %ymm9
    vpxord %ymm10, %ymm10, %ymm10
    vpxord %ymm11, %ymm11, %ymm11
    vpxord %ymm12, %ymm12, %ymm12
    vpxord %ymm13, %ymm13, %ymm13
    vpxord %ymm14, %ymm14, %ymm14
    vpxord %ymm15, %ymm15, %ymm15
    vpxord %ymm17, %ymm17, %ymm17
    vpxord %ymm18, %ymm18, %ymm18
    vpxord %ymm19, %ymm19, %ymm19
    vpxord %ymm20, %ymm20, %ymm20
    vpxord %ymm21, %ymm21, %ymm21
    vpxord %ymm22, %ymm22, %ymm22
    vpxord %ymm23, %ymm23, %ymm23
    vpxord %ymm24, %ymm24, %ymm24
    movq $24, %rax
.Loml_prf_k4_512_loop:
    vpxorq %ymm5, %ymm0, %ymm25
    vpternlogq $0x96, %ymm15, %ymm10, %ymm25
    vpxorq %ymm20, %ymm25, %ymm25
    vpxorq %ymm6, %ymm1, %ymm26
    vpternlogq $0x96, %ymm16, %ymm11, %ymm26
    vpxorq %ymm21, %ymm26, %ymm26
    vpxorq %ymm7, %ymm2, %ymm27
    vpternlogq $0x96, %ymm17, %ymm12, %ymm27
    vpxorq %ymm22, %ymm27, %ymm27
    vpxorq %ymm8, %ymm3, %ymm28
    vpternlogq $0x96, %ymm18, %ymm13, %ymm28
    vpxorq %ymm23, %ymm28, %ymm28
    vpxorq %ymm9, %ymm4, %ymm29
    vpternlogq $0x96, %ymm19, %ymm14, %ymm29
    vpxorq %ymm24, %ymm29, %ymm29
    vprolq $1, %ymm26, %ymm30
    vpxorq %ymm29, %ymm30, %ymm30
    vpxorq %ymm30, %ymm0, %ymm0
    vpxorq %ymm30, %ymm5, %ymm5
    vpxorq %ymm30, %ymm10, %ymm10
    vpxorq %ymm30, %ymm15, %ymm15
    vpxorq %ymm30, %ymm20, %ymm20
    vprolq $1, %ymm27, %ymm30
    vpxorq %ymm25, %ymm30, %ymm30
    vpxorq %ymm30, %ymm1, %ymm1
    vpxorq %ymm30, %ymm6, %ymm6
    vpxorq %ymm30, %ymm11, %ymm11
    vpxorq %ymm30, %ymm16, %ymm16
    vpxorq %ymm30, %ymm21, %ymm21
    vprolq $1, %ymm28, %ymm30
    vpxorq %ymm26, %ymm30, %ymm30
    vpxorq %ymm30, %ymm2, %ymm2
    vpxorq %ymm30, %ymm7, %ymm7
    vpxorq %ymm30, %ymm12, %ymm12
    vpxorq %ymm30, %ymm17, %ymm17
    vpxorq %ymm30, %ymm22, %ymm22
    vprolq $1, %ymm29, %ymm30
    vpxorq %ymm27, %ymm30, %ymm30
    vpxorq %ymm30, %ymm3, %ymm3
    vpxorq %ymm30, %ymm8, %ymm8
    vpxorq %ymm30, %ymm13, %ymm13
    vpxorq %ymm30, %ymm18, %ymm18
    vpxorq %ymm30, %ymm23, %ymm23
    vprolq $1, %ymm25, %ymm30
    vpxorq %ymm28, %ymm30, %ymm30
    vpxorq %ymm30, %ymm4, %ymm4
    vpxorq %ymm30, %ymm9, %ymm9
    vpxorq %ymm30, %ymm14, %ymm14
    vpxorq %ymm30, %ymm19, %ymm19
    vpxorq %ymm30, %ymm24, %ymm24
    vprolq $1, %ymm1, %ymm30
    vprolq $44, %ymm6, %ymm1
    vprolq $20, %ymm9, %ymm6
    vprolq $61, %ymm22, %ymm9
    vprolq $39, %ymm14, %ymm22
    vprolq $18, %ymm20, %ymm14
    vprolq $62, %ymm2, %ymm20
    vprolq $43, %ymm12, %ymm2
    vprolq $25, %ymm13, %ymm12
    vprolq $8, %ymm19, %ymm13
    vprolq $56, %ymm23, %ymm19
    vprolq $41, %ymm15, %ymm23
    vprolq $27, %ymm4, %ymm15
    vprolq $14, %ymm24, %ymm4
    vprolq $2, %ymm21, %ymm24
    vprolq $55, %ymm8, %ymm21
    vprolq $45, %ymm16, %ymm8
    vprolq $36, %ymm5, %ymm16
    vprolq $28, %ymm3, %ymm5
    vprolq $21, %ymm18, %ymm3
    vprolq $15, %ymm17, %ymm18
    vprolq $10, %ymm11, %ymm17
    vprolq $6, %ymm7, %ymm11
    vprolq $3, %ymm10, %ymm7
    vmovdqa64 %ymm30, %ymm10
    vmovdqa64 %ymm0, %ymm25
    vmovdqa64 %ymm1, %ymm26
    vpternlogq $0xD2, %ymm2, %ymm1, %ymm0
    vpternlogq $0xD2, %ymm3, %ymm2, %ymm1
    vpternlogq $0xD2, %ymm4, %ymm3, %ymm2
    vpternlogq $0xD2, %ymm25, %ymm4, %ymm3
    vpternlogq $0xD2, %ymm26, %ymm25, %ymm4
    vmovdqa64 %ymm5, %ymm25
    vmovdqa64 %ymm6, %ymm26
    vpternlogq $0xD2, %ymm7, %ymm6, %ymm5
    vpternlogq $0xD2, %ymm8, %ymm7, %ymm6
    vpternlogq $0xD2, %ymm9, %ymm8, %ymm7
    vpternlogq $0xD2, %ymm25, %ymm9, %ymm8
    vpternlogq $0xD2, %ymm26, %ymm25, %ymm9
    vmovdqa64 %ymm10, %ymm25
    vmovdqa64 %ymm11, %ymm26
    vpternlogq $0xD2, %ymm12, %ymm11, %ymm10
    vpternlogq $0xD2, %ymm13, %ymm12, %ymm11
    vpternlogq $0xD2, %ymm14, %ymm13, %ymm12
    vpternlogq $0xD2, %ymm25, %ymm14, %ymm13
    vpternlogq $0xD2, %ymm26, %ymm25, %ymm14
    vmovdqa64 %ymm15, %ymm25
    vmovdqa64 %ymm16, %ymm26
    vpternlogq $0xD2, %ymm17, %ymm16, %ymm15
    vpternlogq $0xD2, %ymm18, %ymm17, %ymm16
    vpternlogq $0xD2, %ymm19, %ymm18, %ymm17
    vpternlogq $0xD2, %ymm25, %ymm19, %ymm18
    vpternlogq $0xD2, %ymm26, %ymm25, %ymm19
    vmovdqa64 %ymm20, %ymm25
    vmovdqa64 %ymm21, %ymm26
    vpternlogq $0xD2, %ymm22, %ymm21, %ymm20
    vpternlogq $0xD2, %ymm23, %ymm22, %ymm21
    vpternlogq $0xD2, %ymm24, %ymm23, %ymm22
    vpternlogq $0xD2, %ymm25, %ymm24, %ymm23
    vpternlogq $0xD2, %ymm26, %ymm25, %ymm24
    vpbroadcastq 0(%r8), %ymm30
    vpxorq %ymm30, %ymm0, %ymm0
    addq $8, %r8
    decq %rax
    jnz .Loml_prf_k4_512_loop
    vmovdqa64 448(%r10), %ymm28
    vmovdqa64 512(%r10), %ymm29
    vmovdqa64 0(%r10), %zmm30
    vpunpcklqdq %ymm1, %ymm0, %ymm16
    vpunpckhqdq %ymm1, %ymm0, %ymm17
    vpsrlw $1, %ymm16, %ymm18
    vpandd %ymm28, %ymm16, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 0(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1024(%rdi)
    vpsrlw $1, %ymm17, %ymm18
    vpandd %ymm28, %ymm17, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 512(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1536(%rdi)
    vpunpcklqdq %ymm3, %ymm2, %ymm16
    vpunpckhqdq %ymm3, %ymm2, %ymm17
    vpsrlw $1, %ymm16, %ymm18
    vpandd %ymm28, %ymm16, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 64(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1088(%rdi)
    vpsrlw $1, %ymm17, %ymm18
    vpandd %ymm28, %ymm17, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 576(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1600(%rdi)
    vpunpcklqdq %ymm5, %ymm4, %ymm16
    vpunpckhqdq %ymm5, %ymm4, %ymm17
    vpsrlw $1, %ymm16, %ymm18
    vpandd %ymm28, %ymm16, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 128(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1152(%rdi)
    vpsrlw $1, %ymm17, %ymm18
    vpandd %ymm28, %ymm17, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 640(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1664(%rdi)
    vpunpcklqdq %ymm7, %ymm6, %ymm16
    vpunpckhqdq %ymm7, %ymm6, %ymm17
    vpsrlw $1, %ymm16, %ymm18
    vpandd %ymm28, %ymm16, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 192(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1216(%rdi)
    vpsrlw $1, %ymm17, %ymm18
    vpandd %ymm28, %ymm17, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 704(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1728(%rdi)
    vpunpcklqdq %ymm9, %ymm8, %ymm16
    vpunpckhqdq %ymm9, %ymm8, %ymm17
    vpsrlw $1, %ymm16, %ymm18
    vpandd %ymm28, %ymm16, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 256(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1280(%rdi)
    vpsrlw $1, %ymm17, %ymm18
    vpandd %ymm28, %ymm17, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 768(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1792(%rdi)
    vpunpcklqdq %ymm11, %ymm10, %ymm16
    vpunpckhqdq %ymm11, %ymm10, %ymm17
    vpsrlw $1, %ymm16, %ymm18
    vpandd %ymm28, %ymm16, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 320(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1344(%rdi)
    vpsrlw $1, %ymm17, %ymm18
    vpandd %ymm28, %ymm17, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 832(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1856(%rdi)
    vpunpcklqdq %ymm13, %ymm12, %ymm16
    vpunpckhqdq %ymm13, %ymm12, %ymm17
    vpsrlw $1, %ymm16, %ymm18
    vpandd %ymm28, %ymm16, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 384(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1408(%rdi)
    vpsrlw $1, %ymm17, %ymm18
    vpandd %ymm28, %ymm17, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 896(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1920(%rdi)
    vpunpcklqdq %ymm15, %ymm14, %ymm16
    vpunpckhqdq %ymm15, %ymm14, %ymm17
    vpsrlw $1, %ymm16, %ymm18
    vpandd %ymm28, %ymm16, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 448(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1472(%rdi)
    vpsrlw $1, %ymm17, %ymm18
    vpandd %ymm28, %ymm17, %ymm19
    vpandd %ymm28, %ymm18, %ymm18
    vpaddb %ymm18, %ymm19, %ymm19
    vpandd %ymm29, %ymm19, %ymm18
    vpsrlw $2, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsubb %ymm20, %ymm18, %ymm18
    vpsrlw $4, %ymm19, %ymm20
    vpandd %ymm29, %ymm20, %ymm20
    vpsrlw $6, %ymm19, %ymm21
    vpandd %ymm29, %ymm21, %ymm21
    vpsubb %ymm21, %ymm20, %ymm20
    vextracti32x4 $1, %ymm18, %xmm21
    vextracti32x4 $1, %ymm20, %xmm22
    vpunpcklbw %xmm20, %xmm18, %xmm19
    vpunpckhbw %xmm20, %xmm18, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 960(%rdi)
    vpunpcklbw %xmm22, %xmm21, %xmm19
    vpunpckhbw %xmm22, %xmm21, %xmm23
    vinserti32x4 $1, %xmm23, %ymm19, %ymm19
    vpmovsxbw %ymm19, %zmm24
    vpsraw $15, %zmm24, %zmm25
    vpandd %zmm30, %zmm25, %zmm25
    vpaddw %zmm25, %zmm24, %zmm24
    vmovdqu64 %zmm24, 1984(%rdi)
    vpxord %zmm0, %zmm0, %zmm0
    vpxord %zmm1, %zmm1, %zmm1
    vpxord %zmm2, %zmm2, %zmm2
    vpxord %zmm3, %zmm3, %zmm3
    vpxord %zmm4, %zmm4, %zmm4
    vpxord %zmm5, %zmm5, %zmm5
    vpxord %zmm6, %zmm6, %zmm6
    vpxord %zmm7, %zmm7, %zmm7
    vpxord %zmm8, %zmm8, %zmm8
    vpxord %zmm9, %zmm9, %zmm9
    vpxord %zmm10, %zmm10, %zmm10
    vpxord %zmm11, %zmm11, %zmm11
    vpxord %zmm12, %zmm12, %zmm12
    vpxord %zmm13, %zmm13, %zmm13
    vpxord %zmm14, %zmm14, %zmm14
    vpxord %zmm15, %zmm15, %zmm15
    vpxord %zmm16, %zmm16, %zmm16
    vpxord %zmm17, %zmm17, %zmm17
    vpxord %zmm18, %zmm18, %zmm18
    vpxord %zmm19, %zmm19, %zmm19
    vpxord %zmm20, %zmm20, %zmm20
    vpxord %zmm21, %zmm21, %zmm21
    vpxord %zmm22, %zmm22, %zmm22
    vpxord %zmm23, %zmm23, %zmm23
    vpxord %zmm24, %zmm24, %zmm24
    vpxord %zmm25, %zmm25, %zmm25
    vpxord %zmm26, %zmm26, %zmm26
    vpxord %zmm27, %zmm27, %zmm27
    vpxord %zmm28, %zmm28, %zmm28
    vpxord %zmm29, %zmm29, %zmm29
    vpxord %zmm30, %zmm30, %zmm30
#if defined(_WIN64)
    vmovdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    vmovdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    vmovdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    vmovdqu 64(%rsp), %xmm9
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    vmovdqu 80(%rsp), %xmm10
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    vmovdqu 96(%rsp), %xmm11
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    vmovdqu 112(%rsp), %xmm12
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    vmovdqu 128(%rsp), %xmm13
    movq $0, 128(%rsp)
    movq $0, 136(%rsp)
    vmovdqu 144(%rsp), %xmm14
    movq $0, 144(%rsp)
    movq $0, 152(%rsp)
    vmovdqu 160(%rsp), %xmm15
    movq $0, 160(%rsp)
    movq $0, 168(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $184, %rsp
    xorq %r10, %r10
    xorq %r8, %r8
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %r8, %r8
    xorq %rax, %rax
    xorq %rdi, %rdi
    xorq %rdx, %rdx
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_prf_cbd2_x4_avx512)

OHQC_OML_FUNC_START(ohqc_oml_keccak_f1600_x2_sse41)
#if defined(_WIN64)
    subq $136, %rsp
    movq %rdi, 0(%rsp)
    movdqu %xmm6, 16(%rsp)
    movdqu %xmm7, 32(%rsp)
    movdqu %xmm8, 48(%rsp)
    movdqu %xmm9, 64(%rsp)
    movdqu %xmm10, 80(%rsp)
    movdqu %xmm11, 96(%rsp)
    movdqu %xmm12, 112(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    leaq 1024(%r10), %r8
    movq $24, %rax
.Loml_k2_128_loop:
    movdqu 0(%rdi), %xmm0
    movdqu 80(%rdi), %xmm10
    pxor %xmm10, %xmm0
    movdqu 160(%rdi), %xmm10
    pxor %xmm10, %xmm0
    movdqu 240(%rdi), %xmm10
    pxor %xmm10, %xmm0
    movdqu 320(%rdi), %xmm10
    pxor %xmm10, %xmm0
    movdqu 16(%rdi), %xmm1
    movdqu 96(%rdi), %xmm10
    pxor %xmm10, %xmm1
    movdqu 176(%rdi), %xmm10
    pxor %xmm10, %xmm1
    movdqu 256(%rdi), %xmm10
    pxor %xmm10, %xmm1
    movdqu 336(%rdi), %xmm10
    pxor %xmm10, %xmm1
    movdqu 32(%rdi), %xmm2
    movdqu 112(%rdi), %xmm10
    pxor %xmm10, %xmm2
    movdqu 192(%rdi), %xmm10
    pxor %xmm10, %xmm2
    movdqu 272(%rdi), %xmm10
    pxor %xmm10, %xmm2
    movdqu 352(%rdi), %xmm10
    pxor %xmm10, %xmm2
    movdqu 48(%rdi), %xmm3
    movdqu 128(%rdi), %xmm10
    pxor %xmm10, %xmm3
    movdqu 208(%rdi), %xmm10
    pxor %xmm10, %xmm3
    movdqu 288(%rdi), %xmm10
    pxor %xmm10, %xmm3
    movdqu 368(%rdi), %xmm10
    pxor %xmm10, %xmm3
    movdqu 64(%rdi), %xmm4
    movdqu 144(%rdi), %xmm10
    pxor %xmm10, %xmm4
    movdqu 224(%rdi), %xmm10
    pxor %xmm10, %xmm4
    movdqu 304(%rdi), %xmm10
    pxor %xmm10, %xmm4
    movdqu 384(%rdi), %xmm10
    pxor %xmm10, %xmm4
    movdqa %xmm1, %xmm10
    movdqa %xmm1, %xmm11
    psllq $1, %xmm10
    psrlq $63, %xmm11
    por %xmm11, %xmm10
    movdqa %xmm4, %xmm5
    pxor %xmm10, %xmm5
    movdqu 0(%rdi), %xmm10
    pxor %xmm5, %xmm10
    movdqu %xmm10, 0(%rdi)
    movdqu 80(%rdi), %xmm10
    pxor %xmm5, %xmm10
    movdqu %xmm10, 80(%rdi)
    movdqu 160(%rdi), %xmm10
    pxor %xmm5, %xmm10
    movdqu %xmm10, 160(%rdi)
    movdqu 240(%rdi), %xmm10
    pxor %xmm5, %xmm10
    movdqu %xmm10, 240(%rdi)
    movdqu 320(%rdi), %xmm10
    pxor %xmm5, %xmm10
    movdqu %xmm10, 320(%rdi)
    movdqa %xmm2, %xmm10
    movdqa %xmm2, %xmm11
    psllq $1, %xmm10
    psrlq $63, %xmm11
    por %xmm11, %xmm10
    movdqa %xmm0, %xmm6
    pxor %xmm10, %xmm6
    movdqu 16(%rdi), %xmm10
    pxor %xmm6, %xmm10
    movdqu %xmm10, 16(%rdi)
    movdqu 96(%rdi), %xmm10
    pxor %xmm6, %xmm10
    movdqu %xmm10, 96(%rdi)
    movdqu 176(%rdi), %xmm10
    pxor %xmm6, %xmm10
    movdqu %xmm10, 176(%rdi)
    movdqu 256(%rdi), %xmm10
    pxor %xmm6, %xmm10
    movdqu %xmm10, 256(%rdi)
    movdqu 336(%rdi), %xmm10
    pxor %xmm6, %xmm10
    movdqu %xmm10, 336(%rdi)
    movdqa %xmm3, %xmm10
    movdqa %xmm3, %xmm11
    psllq $1, %xmm10
    psrlq $63, %xmm11
    por %xmm11, %xmm10
    movdqa %xmm1, %xmm7
    pxor %xmm10, %xmm7
    movdqu 32(%rdi), %xmm10
    pxor %xmm7, %xmm10
    movdqu %xmm10, 32(%rdi)
    movdqu 112(%rdi), %xmm10
    pxor %xmm7, %xmm10
    movdqu %xmm10, 112(%rdi)
    movdqu 192(%rdi), %xmm10
    pxor %xmm7, %xmm10
    movdqu %xmm10, 192(%rdi)
    movdqu 272(%rdi), %xmm10
    pxor %xmm7, %xmm10
    movdqu %xmm10, 272(%rdi)
    movdqu 352(%rdi), %xmm10
    pxor %xmm7, %xmm10
    movdqu %xmm10, 352(%rdi)
    movdqa %xmm4, %xmm10
    movdqa %xmm4, %xmm11
    psllq $1, %xmm10
    psrlq $63, %xmm11
    por %xmm11, %xmm10
    movdqa %xmm2, %xmm8
    pxor %xmm10, %xmm8
    movdqu 48(%rdi), %xmm10
    pxor %xmm8, %xmm10
    movdqu %xmm10, 48(%rdi)
    movdqu 128(%rdi), %xmm10
    pxor %xmm8, %xmm10
    movdqu %xmm10, 128(%rdi)
    movdqu 208(%rdi), %xmm10
    pxor %xmm8, %xmm10
    movdqu %xmm10, 208(%rdi)
    movdqu 288(%rdi), %xmm10
    pxor %xmm8, %xmm10
    movdqu %xmm10, 288(%rdi)
    movdqu 368(%rdi), %xmm10
    pxor %xmm8, %xmm10
    movdqu %xmm10, 368(%rdi)
    movdqa %xmm0, %xmm10
    movdqa %xmm0, %xmm11
    psllq $1, %xmm10
    psrlq $63, %xmm11
    por %xmm11, %xmm10
    movdqa %xmm3, %xmm9
    pxor %xmm10, %xmm9
    movdqu 64(%rdi), %xmm10
    pxor %xmm9, %xmm10
    movdqu %xmm10, 64(%rdi)
    movdqu 144(%rdi), %xmm10
    pxor %xmm9, %xmm10
    movdqu %xmm10, 144(%rdi)
    movdqu 224(%rdi), %xmm10
    pxor %xmm9, %xmm10
    movdqu %xmm10, 224(%rdi)
    movdqu 304(%rdi), %xmm10
    pxor %xmm9, %xmm10
    movdqu %xmm10, 304(%rdi)
    movdqu 384(%rdi), %xmm10
    pxor %xmm9, %xmm10
    movdqu %xmm10, 384(%rdi)
    movdqu 16(%rdi), %xmm0
    movdqa %xmm0, %xmm12
    psllq $1, %xmm12
    psrlq $63, %xmm0
    por %xmm0, %xmm12
    movdqu 96(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $44, %xmm1
    psrlq $20, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 16(%rdi)
    movdqu 144(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $20, %xmm1
    psrlq $44, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 96(%rdi)
    movdqu 352(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $61, %xmm1
    psrlq $3, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 144(%rdi)
    movdqu 224(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $39, %xmm1
    psrlq $25, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 352(%rdi)
    movdqu 320(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $18, %xmm1
    psrlq $46, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 224(%rdi)
    movdqu 32(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $62, %xmm1
    psrlq $2, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 320(%rdi)
    movdqu 192(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $43, %xmm1
    psrlq $21, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 32(%rdi)
    movdqu 208(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $25, %xmm1
    psrlq $39, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 192(%rdi)
    movdqu 304(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $8, %xmm1
    psrlq $56, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 208(%rdi)
    movdqu 368(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $56, %xmm1
    psrlq $8, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 304(%rdi)
    movdqu 240(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $41, %xmm1
    psrlq $23, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 368(%rdi)
    movdqu 64(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $27, %xmm1
    psrlq $37, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 240(%rdi)
    movdqu 384(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $14, %xmm1
    psrlq $50, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 64(%rdi)
    movdqu 336(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $2, %xmm1
    psrlq $62, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 384(%rdi)
    movdqu 128(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $55, %xmm1
    psrlq $9, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 336(%rdi)
    movdqu 256(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $45, %xmm1
    psrlq $19, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 128(%rdi)
    movdqu 80(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $36, %xmm1
    psrlq $28, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 256(%rdi)
    movdqu 48(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $28, %xmm1
    psrlq $36, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 80(%rdi)
    movdqu 288(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $21, %xmm1
    psrlq $43, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 48(%rdi)
    movdqu 272(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $15, %xmm1
    psrlq $49, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 288(%rdi)
    movdqu 176(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $10, %xmm1
    psrlq $54, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 272(%rdi)
    movdqu 112(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $6, %xmm1
    psrlq $58, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 176(%rdi)
    movdqu 160(%rdi), %xmm0
    movdqa %xmm0, %xmm1
    psllq $3, %xmm1
    psrlq $61, %xmm0
    por %xmm0, %xmm1
    movdqu %xmm1, 112(%rdi)
    movdqu %xmm12, 160(%rdi)
    movdqu 0(%rdi), %xmm0
    movdqu 16(%rdi), %xmm1
    movdqu 32(%rdi), %xmm2
    movdqu 48(%rdi), %xmm3
    movdqu 64(%rdi), %xmm4
    movdqa %xmm1, %xmm5
    pandn %xmm2, %xmm5
    pxor %xmm0, %xmm5
    movdqa %xmm5, %xmm6
    movdqa %xmm2, %xmm5
    pandn %xmm3, %xmm5
    pxor %xmm1, %xmm5
    movdqa %xmm5, %xmm7
    movdqa %xmm3, %xmm5
    pandn %xmm4, %xmm5
    pxor %xmm2, %xmm5
    movdqa %xmm5, %xmm8
    movdqa %xmm4, %xmm5
    pandn %xmm0, %xmm5
    pxor %xmm3, %xmm5
    movdqa %xmm5, %xmm9
    movdqa %xmm0, %xmm5
    pandn %xmm1, %xmm5
    pxor %xmm4, %xmm5
    movdqa %xmm5, %xmm10
    movq 0(%r8), %xmm5
    pshufd $0x44, %xmm5, %xmm5
    pxor %xmm5, %xmm6
    movdqu %xmm6, 0(%rdi)
    movdqu %xmm7, 16(%rdi)
    movdqu %xmm8, 32(%rdi)
    movdqu %xmm9, 48(%rdi)
    movdqu %xmm10, 64(%rdi)
    movdqu 80(%rdi), %xmm0
    movdqu 96(%rdi), %xmm1
    movdqu 112(%rdi), %xmm2
    movdqu 128(%rdi), %xmm3
    movdqu 144(%rdi), %xmm4
    movdqa %xmm1, %xmm5
    pandn %xmm2, %xmm5
    pxor %xmm0, %xmm5
    movdqa %xmm5, %xmm6
    movdqa %xmm2, %xmm5
    pandn %xmm3, %xmm5
    pxor %xmm1, %xmm5
    movdqa %xmm5, %xmm7
    movdqa %xmm3, %xmm5
    pandn %xmm4, %xmm5
    pxor %xmm2, %xmm5
    movdqa %xmm5, %xmm8
    movdqa %xmm4, %xmm5
    pandn %xmm0, %xmm5
    pxor %xmm3, %xmm5
    movdqa %xmm5, %xmm9
    movdqa %xmm0, %xmm5
    pandn %xmm1, %xmm5
    pxor %xmm4, %xmm5
    movdqa %xmm5, %xmm10
    movdqu %xmm6, 80(%rdi)
    movdqu %xmm7, 96(%rdi)
    movdqu %xmm8, 112(%rdi)
    movdqu %xmm9, 128(%rdi)
    movdqu %xmm10, 144(%rdi)
    movdqu 160(%rdi), %xmm0
    movdqu 176(%rdi), %xmm1
    movdqu 192(%rdi), %xmm2
    movdqu 208(%rdi), %xmm3
    movdqu 224(%rdi), %xmm4
    movdqa %xmm1, %xmm5
    pandn %xmm2, %xmm5
    pxor %xmm0, %xmm5
    movdqa %xmm5, %xmm6
    movdqa %xmm2, %xmm5
    pandn %xmm3, %xmm5
    pxor %xmm1, %xmm5
    movdqa %xmm5, %xmm7
    movdqa %xmm3, %xmm5
    pandn %xmm4, %xmm5
    pxor %xmm2, %xmm5
    movdqa %xmm5, %xmm8
    movdqa %xmm4, %xmm5
    pandn %xmm0, %xmm5
    pxor %xmm3, %xmm5
    movdqa %xmm5, %xmm9
    movdqa %xmm0, %xmm5
    pandn %xmm1, %xmm5
    pxor %xmm4, %xmm5
    movdqa %xmm5, %xmm10
    movdqu %xmm6, 160(%rdi)
    movdqu %xmm7, 176(%rdi)
    movdqu %xmm8, 192(%rdi)
    movdqu %xmm9, 208(%rdi)
    movdqu %xmm10, 224(%rdi)
    movdqu 240(%rdi), %xmm0
    movdqu 256(%rdi), %xmm1
    movdqu 272(%rdi), %xmm2
    movdqu 288(%rdi), %xmm3
    movdqu 304(%rdi), %xmm4
    movdqa %xmm1, %xmm5
    pandn %xmm2, %xmm5
    pxor %xmm0, %xmm5
    movdqa %xmm5, %xmm6
    movdqa %xmm2, %xmm5
    pandn %xmm3, %xmm5
    pxor %xmm1, %xmm5
    movdqa %xmm5, %xmm7
    movdqa %xmm3, %xmm5
    pandn %xmm4, %xmm5
    pxor %xmm2, %xmm5
    movdqa %xmm5, %xmm8
    movdqa %xmm4, %xmm5
    pandn %xmm0, %xmm5
    pxor %xmm3, %xmm5
    movdqa %xmm5, %xmm9
    movdqa %xmm0, %xmm5
    pandn %xmm1, %xmm5
    pxor %xmm4, %xmm5
    movdqa %xmm5, %xmm10
    movdqu %xmm6, 240(%rdi)
    movdqu %xmm7, 256(%rdi)
    movdqu %xmm8, 272(%rdi)
    movdqu %xmm9, 288(%rdi)
    movdqu %xmm10, 304(%rdi)
    movdqu 320(%rdi), %xmm0
    movdqu 336(%rdi), %xmm1
    movdqu 352(%rdi), %xmm2
    movdqu 368(%rdi), %xmm3
    movdqu 384(%rdi), %xmm4
    movdqa %xmm1, %xmm5
    pandn %xmm2, %xmm5
    pxor %xmm0, %xmm5
    movdqa %xmm5, %xmm6
    movdqa %xmm2, %xmm5
    pandn %xmm3, %xmm5
    pxor %xmm1, %xmm5
    movdqa %xmm5, %xmm7
    movdqa %xmm3, %xmm5
    pandn %xmm4, %xmm5
    pxor %xmm2, %xmm5
    movdqa %xmm5, %xmm8
    movdqa %xmm4, %xmm5
    pandn %xmm0, %xmm5
    pxor %xmm3, %xmm5
    movdqa %xmm5, %xmm9
    movdqa %xmm0, %xmm5
    pandn %xmm1, %xmm5
    pxor %xmm4, %xmm5
    movdqa %xmm5, %xmm10
    movdqu %xmm6, 320(%rdi)
    movdqu %xmm7, 336(%rdi)
    movdqu %xmm8, 352(%rdi)
    movdqu %xmm9, 368(%rdi)
    movdqu %xmm10, 384(%rdi)
    addq $8, %r8
    decq %rax
    jnz .Loml_k2_128_loop
    pxor %xmm0, %xmm0
    pxor %xmm1, %xmm1
    pxor %xmm2, %xmm2
    pxor %xmm3, %xmm3
    pxor %xmm4, %xmm4
    pxor %xmm5, %xmm5
    pxor %xmm6, %xmm6
    pxor %xmm7, %xmm7
    pxor %xmm8, %xmm8
    pxor %xmm9, %xmm9
    pxor %xmm10, %xmm10
    pxor %xmm11, %xmm11
    pxor %xmm12, %xmm12
#if defined(_WIN64)
    movdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    movdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    movdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    movdqu 64(%rsp), %xmm9
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    movdqu 80(%rsp), %xmm10
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    movdqu 96(%rsp), %xmm11
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    movdqu 112(%rsp), %xmm12
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $136, %rsp
    xorq %r10, %r10
    xorq %r8, %r8
    xorq %rax, %rax
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %r8, %r8
    xorq %rax, %rax
    xorq %rdi, %rdi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_keccak_f1600_x2_sse41)

OHQC_OML_FUNC_START(ohqc_oml_keccak_f1600_avx512)
#if defined(_WIN64)
    subq $184, %rsp
    movq %rdi, 0(%rsp)
    vmovdqu %xmm6, 16(%rsp)
    vmovdqu %xmm7, 32(%rsp)
    vmovdqu %xmm8, 48(%rsp)
    vmovdqu %xmm9, 64(%rsp)
    vmovdqu %xmm10, 80(%rsp)
    vmovdqu %xmm11, 96(%rsp)
    vmovdqu %xmm12, 112(%rsp)
    vmovdqu %xmm13, 128(%rsp)
    vmovdqu %xmm14, 144(%rsp)
    vmovdqu %xmm15, 160(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %r10
    leaq 1024(%r10), %r8
    vmovq 0(%rdi), %xmm0
    vmovq 8(%rdi), %xmm1
    vmovq 16(%rdi), %xmm2
    vmovq 24(%rdi), %xmm3
    vmovq 32(%rdi), %xmm4
    vmovq 40(%rdi), %xmm5
    vmovq 48(%rdi), %xmm6
    vmovq 56(%rdi), %xmm7
    vmovq 64(%rdi), %xmm8
    vmovq 72(%rdi), %xmm9
    vmovq 80(%rdi), %xmm10
    vmovq 88(%rdi), %xmm11
    vmovq 96(%rdi), %xmm12
    vmovq 104(%rdi), %xmm13
    vmovq 112(%rdi), %xmm14
    vmovq 120(%rdi), %xmm15
    vmovq 128(%rdi), %xmm16
    vmovq 136(%rdi), %xmm17
    vmovq 144(%rdi), %xmm18
    vmovq 152(%rdi), %xmm19
    vmovq 160(%rdi), %xmm20
    vmovq 168(%rdi), %xmm21
    vmovq 176(%rdi), %xmm22
    vmovq 184(%rdi), %xmm23
    vmovq 192(%rdi), %xmm24
    movq $24, %rax
.Loml_k1_512_loop:
    vpxorq %xmm5, %xmm0, %xmm25
    vpternlogq $0x96, %xmm15, %xmm10, %xmm25
    vpxorq %xmm20, %xmm25, %xmm25
    vpxorq %xmm6, %xmm1, %xmm26
    vpternlogq $0x96, %xmm16, %xmm11, %xmm26
    vpxorq %xmm21, %xmm26, %xmm26
    vpxorq %xmm7, %xmm2, %xmm27
    vpternlogq $0x96, %xmm17, %xmm12, %xmm27
    vpxorq %xmm22, %xmm27, %xmm27
    vpxorq %xmm8, %xmm3, %xmm28
    vpternlogq $0x96, %xmm18, %xmm13, %xmm28
    vpxorq %xmm23, %xmm28, %xmm28
    vpxorq %xmm9, %xmm4, %xmm29
    vpternlogq $0x96, %xmm19, %xmm14, %xmm29
    vpxorq %xmm24, %xmm29, %xmm29
    vprolq $1, %xmm26, %xmm30
    vpxorq %xmm29, %xmm30, %xmm30
    vpxorq %xmm30, %xmm0, %xmm0
    vpxorq %xmm30, %xmm5, %xmm5
    vpxorq %xmm30, %xmm10, %xmm10
    vpxorq %xmm30, %xmm15, %xmm15
    vpxorq %xmm30, %xmm20, %xmm20
    vprolq $1, %xmm27, %xmm30
    vpxorq %xmm25, %xmm30, %xmm30
    vpxorq %xmm30, %xmm1, %xmm1
    vpxorq %xmm30, %xmm6, %xmm6
    vpxorq %xmm30, %xmm11, %xmm11
    vpxorq %xmm30, %xmm16, %xmm16
    vpxorq %xmm30, %xmm21, %xmm21
    vprolq $1, %xmm28, %xmm30
    vpxorq %xmm26, %xmm30, %xmm30
    vpxorq %xmm30, %xmm2, %xmm2
    vpxorq %xmm30, %xmm7, %xmm7
    vpxorq %xmm30, %xmm12, %xmm12
    vpxorq %xmm30, %xmm17, %xmm17
    vpxorq %xmm30, %xmm22, %xmm22
    vprolq $1, %xmm29, %xmm30
    vpxorq %xmm27, %xmm30, %xmm30
    vpxorq %xmm30, %xmm3, %xmm3
    vpxorq %xmm30, %xmm8, %xmm8
    vpxorq %xmm30, %xmm13, %xmm13
    vpxorq %xmm30, %xmm18, %xmm18
    vpxorq %xmm30, %xmm23, %xmm23
    vprolq $1, %xmm25, %xmm30
    vpxorq %xmm28, %xmm30, %xmm30
    vpxorq %xmm30, %xmm4, %xmm4
    vpxorq %xmm30, %xmm9, %xmm9
    vpxorq %xmm30, %xmm14, %xmm14
    vpxorq %xmm30, %xmm19, %xmm19
    vpxorq %xmm30, %xmm24, %xmm24
    vprolq $1, %xmm1, %xmm30
    vprolq $44, %xmm6, %xmm1
    vprolq $20, %xmm9, %xmm6
    vprolq $61, %xmm22, %xmm9
    vprolq $39, %xmm14, %xmm22
    vprolq $18, %xmm20, %xmm14
    vprolq $62, %xmm2, %xmm20
    vprolq $43, %xmm12, %xmm2
    vprolq $25, %xmm13, %xmm12
    vprolq $8, %xmm19, %xmm13
    vprolq $56, %xmm23, %xmm19
    vprolq $41, %xmm15, %xmm23
    vprolq $27, %xmm4, %xmm15
    vprolq $14, %xmm24, %xmm4
    vprolq $2, %xmm21, %xmm24
    vprolq $55, %xmm8, %xmm21
    vprolq $45, %xmm16, %xmm8
    vprolq $36, %xmm5, %xmm16
    vprolq $28, %xmm3, %xmm5
    vprolq $21, %xmm18, %xmm3
    vprolq $15, %xmm17, %xmm18
    vprolq $10, %xmm11, %xmm17
    vprolq $6, %xmm7, %xmm11
    vprolq $3, %xmm10, %xmm7
    vmovdqa64 %xmm30, %xmm10
    vmovdqa64 %xmm0, %xmm25
    vmovdqa64 %xmm1, %xmm26
    vpternlogq $0xD2, %xmm2, %xmm1, %xmm0
    vpternlogq $0xD2, %xmm3, %xmm2, %xmm1
    vpternlogq $0xD2, %xmm4, %xmm3, %xmm2
    vpternlogq $0xD2, %xmm25, %xmm4, %xmm3
    vpternlogq $0xD2, %xmm26, %xmm25, %xmm4
    vmovdqa64 %xmm5, %xmm25
    vmovdqa64 %xmm6, %xmm26
    vpternlogq $0xD2, %xmm7, %xmm6, %xmm5
    vpternlogq $0xD2, %xmm8, %xmm7, %xmm6
    vpternlogq $0xD2, %xmm9, %xmm8, %xmm7
    vpternlogq $0xD2, %xmm25, %xmm9, %xmm8
    vpternlogq $0xD2, %xmm26, %xmm25, %xmm9
    vmovdqa64 %xmm10, %xmm25
    vmovdqa64 %xmm11, %xmm26
    vpternlogq $0xD2, %xmm12, %xmm11, %xmm10
    vpternlogq $0xD2, %xmm13, %xmm12, %xmm11
    vpternlogq $0xD2, %xmm14, %xmm13, %xmm12
    vpternlogq $0xD2, %xmm25, %xmm14, %xmm13
    vpternlogq $0xD2, %xmm26, %xmm25, %xmm14
    vmovdqa64 %xmm15, %xmm25
    vmovdqa64 %xmm16, %xmm26
    vpternlogq $0xD2, %xmm17, %xmm16, %xmm15
    vpternlogq $0xD2, %xmm18, %xmm17, %xmm16
    vpternlogq $0xD2, %xmm19, %xmm18, %xmm17
    vpternlogq $0xD2, %xmm25, %xmm19, %xmm18
    vpternlogq $0xD2, %xmm26, %xmm25, %xmm19
    vmovdqa64 %xmm20, %xmm25
    vmovdqa64 %xmm21, %xmm26
    vpternlogq $0xD2, %xmm22, %xmm21, %xmm20
    vpternlogq $0xD2, %xmm23, %xmm22, %xmm21
    vpternlogq $0xD2, %xmm24, %xmm23, %xmm22
    vpternlogq $0xD2, %xmm25, %xmm24, %xmm23
    vpternlogq $0xD2, %xmm26, %xmm25, %xmm24
    vmovq 0(%r8), %xmm30
    vpxorq %xmm30, %xmm0, %xmm0
    addq $8, %r8
    decq %rax
    jnz .Loml_k1_512_loop
    vmovq %xmm0, 0(%rdi)
    vmovq %xmm1, 8(%rdi)
    vmovq %xmm2, 16(%rdi)
    vmovq %xmm3, 24(%rdi)
    vmovq %xmm4, 32(%rdi)
    vmovq %xmm5, 40(%rdi)
    vmovq %xmm6, 48(%rdi)
    vmovq %xmm7, 56(%rdi)
    vmovq %xmm8, 64(%rdi)
    vmovq %xmm9, 72(%rdi)
    vmovq %xmm10, 80(%rdi)
    vmovq %xmm11, 88(%rdi)
    vmovq %xmm12, 96(%rdi)
    vmovq %xmm13, 104(%rdi)
    vmovq %xmm14, 112(%rdi)
    vmovq %xmm15, 120(%rdi)
    vmovq %xmm16, 128(%rdi)
    vmovq %xmm17, 136(%rdi)
    vmovq %xmm18, 144(%rdi)
    vmovq %xmm19, 152(%rdi)
    vmovq %xmm20, 160(%rdi)
    vmovq %xmm21, 168(%rdi)
    vmovq %xmm22, 176(%rdi)
    vmovq %xmm23, 184(%rdi)
    vmovq %xmm24, 192(%rdi)
    vpxord %xmm0, %xmm0, %xmm0
    vpxord %xmm1, %xmm1, %xmm1
    vpxord %xmm2, %xmm2, %xmm2
    vpxord %xmm3, %xmm3, %xmm3
    vpxord %xmm4, %xmm4, %xmm4
    vpxord %xmm5, %xmm5, %xmm5
    vpxord %xmm6, %xmm6, %xmm6
    vpxord %xmm7, %xmm7, %xmm7
    vpxord %xmm8, %xmm8, %xmm8
    vpxord %xmm9, %xmm9, %xmm9
    vpxord %xmm10, %xmm10, %xmm10
    vpxord %xmm11, %xmm11, %xmm11
    vpxord %xmm12, %xmm12, %xmm12
    vpxord %xmm13, %xmm13, %xmm13
    vpxord %xmm14, %xmm14, %xmm14
    vpxord %xmm15, %xmm15, %xmm15
    vpxord %xmm16, %xmm16, %xmm16
    vpxord %xmm17, %xmm17, %xmm17
    vpxord %xmm18, %xmm18, %xmm18
    vpxord %xmm19, %xmm19, %xmm19
    vpxord %xmm20, %xmm20, %xmm20
    vpxord %xmm21, %xmm21, %xmm21
    vpxord %xmm22, %xmm22, %xmm22
    vpxord %xmm23, %xmm23, %xmm23
    vpxord %xmm24, %xmm24, %xmm24
    vpxord %xmm25, %xmm25, %xmm25
    vpxord %xmm26, %xmm26, %xmm26
    vpxord %xmm27, %xmm27, %xmm27
    vpxord %xmm28, %xmm28, %xmm28
    vpxord %xmm29, %xmm29, %xmm29
    vpxord %xmm30, %xmm30, %xmm30
#if defined(_WIN64)
    vmovdqu 16(%rsp), %xmm6
    movq $0, 16(%rsp)
    movq $0, 24(%rsp)
    vmovdqu 32(%rsp), %xmm7
    movq $0, 32(%rsp)
    movq $0, 40(%rsp)
    vmovdqu 48(%rsp), %xmm8
    movq $0, 48(%rsp)
    movq $0, 56(%rsp)
    vmovdqu 64(%rsp), %xmm9
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    vmovdqu 80(%rsp), %xmm10
    movq $0, 80(%rsp)
    movq $0, 88(%rsp)
    vmovdqu 96(%rsp), %xmm11
    movq $0, 96(%rsp)
    movq $0, 104(%rsp)
    vmovdqu 112(%rsp), %xmm12
    movq $0, 112(%rsp)
    movq $0, 120(%rsp)
    vmovdqu 128(%rsp), %xmm13
    movq $0, 128(%rsp)
    movq $0, 136(%rsp)
    vmovdqu 144(%rsp), %xmm14
    movq $0, 144(%rsp)
    movq $0, 152(%rsp)
    vmovdqu 160(%rsp), %xmm15
    movq $0, 160(%rsp)
    movq $0, 168(%rsp)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    addq $184, %rsp
    xorq %r10, %r10
    xorq %r8, %r8
    xorq %rax, %rax
    xorq %rcx, %rcx
#else
    xorq %r10, %r10
    xorq %r8, %r8
    xorq %rax, %rax
    xorq %rdi, %rdi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_keccak_f1600_avx512)

OHQC_OML_FUNC_START(ohqc_oml_keccak_f1600_avx2)
#if defined(_WIN64)
    subq $24, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %rsi
    addq $1024, %rsi
    movq $24, %r8
.Loml_k1_avx2_loop:
    movq 0(%rdi), %r9
    xorq 40(%rdi), %r9
    xorq 80(%rdi), %r9
    xorq 120(%rdi), %r9
    xorq 160(%rdi), %r9
    movq 8(%rdi), %r10
    xorq 48(%rdi), %r10
    xorq 88(%rdi), %r10
    xorq 128(%rdi), %r10
    xorq 168(%rdi), %r10
    movq 16(%rdi), %r11
    xorq 56(%rdi), %r11
    xorq 96(%rdi), %r11
    xorq 136(%rdi), %r11
    xorq 176(%rdi), %r11
    movq 24(%rdi), %rax
    xorq 64(%rdi), %rax
    xorq 104(%rdi), %rax
    xorq 144(%rdi), %rax
    xorq 184(%rdi), %rax
    movq 32(%rdi), %rcx
    xorq 72(%rdi), %rcx
    xorq 112(%rdi), %rcx
    xorq 152(%rdi), %rcx
    xorq 192(%rdi), %rcx
    movq %r10, %rdx
    rolq $1, %rdx
    xorq %rcx, %rdx
    xorq %rdx, 0(%rdi)
    xorq %rdx, 40(%rdi)
    xorq %rdx, 80(%rdi)
    xorq %rdx, 120(%rdi)
    xorq %rdx, 160(%rdi)
    movq %r11, %rdx
    rolq $1, %rdx
    xorq %r9, %rdx
    xorq %rdx, 8(%rdi)
    xorq %rdx, 48(%rdi)
    xorq %rdx, 88(%rdi)
    xorq %rdx, 128(%rdi)
    xorq %rdx, 168(%rdi)
    movq %rax, %rdx
    rolq $1, %rdx
    xorq %r10, %rdx
    xorq %rdx, 16(%rdi)
    xorq %rdx, 56(%rdi)
    xorq %rdx, 96(%rdi)
    xorq %rdx, 136(%rdi)
    xorq %rdx, 176(%rdi)
    movq %rcx, %rdx
    rolq $1, %rdx
    xorq %r11, %rdx
    xorq %rdx, 24(%rdi)
    xorq %rdx, 64(%rdi)
    xorq %rdx, 104(%rdi)
    xorq %rdx, 144(%rdi)
    xorq %rdx, 184(%rdi)
    movq %r9, %rdx
    rolq $1, %rdx
    xorq %rax, %rdx
    xorq %rdx, 32(%rdi)
    xorq %rdx, 72(%rdi)
    xorq %rdx, 112(%rdi)
    xorq %rdx, 152(%rdi)
    xorq %rdx, 192(%rdi)
    movq 8(%rdi), %r9
    rolq $1, %r9
    movq 48(%rdi), %r10
    rolq $44, %r10
    movq 72(%rdi), %rdx
    rolq $20, %rdx
    movq %rdx, 48(%rdi)
    movq 176(%rdi), %r11
    rolq $61, %r11
    movq %r11, 72(%rdi)
    movq 112(%rdi), %rcx
    rolq $39, %rcx
    movq %rcx, 176(%rdi)
    movq 160(%rdi), %rax
    rolq $18, %rax
    movq %rax, 112(%rdi)
    movq 16(%rdi), %rdx
    rolq $62, %rdx
    movq %rdx, 160(%rdi)
    movq 96(%rdi), %r11
    rolq $43, %r11
    movq 104(%rdi), %rax
    rolq $25, %rax
    movq %rax, 96(%rdi)
    movq 152(%rdi), %rdx
    rolq $8, %rdx
    movq %rdx, 104(%rdi)
    movq 184(%rdi), %rcx
    rolq $56, %rcx
    movq %rcx, 152(%rdi)
    movq 120(%rdi), %rax
    rolq $41, %rax
    movq %rax, 184(%rdi)
    movq 32(%rdi), %rdx
    rolq $27, %rdx
    movq %rdx, 120(%rdi)
    movq 192(%rdi), %rcx
    rolq $14, %rcx
    movq 168(%rdi), %rdx
    rolq $2, %rdx
    movq %rdx, 192(%rdi)
    movq 64(%rdi), %rax
    rolq $55, %rax
    movq %rax, 168(%rdi)
    movq 128(%rdi), %rdx
    rolq $45, %rdx
    movq %rdx, 64(%rdi)
    movq 40(%rdi), %rax
    rolq $36, %rax
    movq %rax, 128(%rdi)
    movq 24(%rdi), %rdx
    rolq $28, %rdx
    movq %rdx, 40(%rdi)
    movq 144(%rdi), %rax
    rolq $21, %rax
    movq 136(%rdi), %rdx
    rolq $15, %rdx
    movq %rdx, 144(%rdi)
    movq 88(%rdi), %rdx
    rolq $10, %rdx
    movq %rdx, 136(%rdi)
    movq 56(%rdi), %rdx
    rolq $6, %rdx
    movq %rdx, 88(%rdi)
    movq 80(%rdi), %rdx
    rolq $3, %rdx
    movq %rdx, 56(%rdi)
    movq %r9, 80(%rdi)
    movq 0(%rdi), %r9
    andnq %r11, %r10, %rdx
    xorq %r9, %rdx
    xorq 0(%rsi), %rdx
    movq %rdx, 0(%rdi)
    andnq %rax, %r11, %rdx
    xorq %r10, %rdx
    movq %rdx, 8(%rdi)
    andnq %rcx, %rax, %rdx
    xorq %r11, %rdx
    movq %rdx, 16(%rdi)
    andnq %r9, %rcx, %rdx
    xorq %rax, %rdx
    movq %rdx, 24(%rdi)
    andnq %r10, %r9, %rdx
    xorq %rcx, %rdx
    movq %rdx, 32(%rdi)
    movq 40(%rdi), %r9
    movq 48(%rdi), %r10
    movq 56(%rdi), %r11
    movq 64(%rdi), %rax
    movq 72(%rdi), %rcx
    andnq %r11, %r10, %rdx
    xorq %r9, %rdx
    movq %rdx, 40(%rdi)
    andnq %rax, %r11, %rdx
    xorq %r10, %rdx
    movq %rdx, 48(%rdi)
    andnq %rcx, %rax, %rdx
    xorq %r11, %rdx
    movq %rdx, 56(%rdi)
    andnq %r9, %rcx, %rdx
    xorq %rax, %rdx
    movq %rdx, 64(%rdi)
    andnq %r10, %r9, %rdx
    xorq %rcx, %rdx
    movq %rdx, 72(%rdi)
    movq 80(%rdi), %r9
    movq 88(%rdi), %r10
    movq 96(%rdi), %r11
    movq 104(%rdi), %rax
    movq 112(%rdi), %rcx
    andnq %r11, %r10, %rdx
    xorq %r9, %rdx
    movq %rdx, 80(%rdi)
    andnq %rax, %r11, %rdx
    xorq %r10, %rdx
    movq %rdx, 88(%rdi)
    andnq %rcx, %rax, %rdx
    xorq %r11, %rdx
    movq %rdx, 96(%rdi)
    andnq %r9, %rcx, %rdx
    xorq %rax, %rdx
    movq %rdx, 104(%rdi)
    andnq %r10, %r9, %rdx
    xorq %rcx, %rdx
    movq %rdx, 112(%rdi)
    movq 120(%rdi), %r9
    movq 128(%rdi), %r10
    movq 136(%rdi), %r11
    movq 144(%rdi), %rax
    movq 152(%rdi), %rcx
    andnq %r11, %r10, %rdx
    xorq %r9, %rdx
    movq %rdx, 120(%rdi)
    andnq %rax, %r11, %rdx
    xorq %r10, %rdx
    movq %rdx, 128(%rdi)
    andnq %rcx, %rax, %rdx
    xorq %r11, %rdx
    movq %rdx, 136(%rdi)
    andnq %r9, %rcx, %rdx
    xorq %rax, %rdx
    movq %rdx, 144(%rdi)
    andnq %r10, %r9, %rdx
    xorq %rcx, %rdx
    movq %rdx, 152(%rdi)
    movq 160(%rdi), %r9
    movq 168(%rdi), %r10
    movq 176(%rdi), %r11
    movq 184(%rdi), %rax
    movq 192(%rdi), %rcx
    andnq %r11, %r10, %rdx
    xorq %r9, %rdx
    movq %rdx, 160(%rdi)
    andnq %rax, %r11, %rdx
    xorq %r10, %rdx
    movq %rdx, 168(%rdi)
    andnq %rcx, %rax, %rdx
    xorq %r11, %rdx
    movq %rdx, 176(%rdi)
    andnq %r9, %rcx, %rdx
    xorq %rax, %rdx
    movq %rdx, 184(%rdi)
    andnq %r10, %r9, %rdx
    xorq %rcx, %rdx
    movq %rdx, 192(%rdi)
    addq $8, %rsi
    decq %r8
    jnz .Loml_k1_avx2_loop
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $24, %rsp
    xorq %r10, %r10
    xorq %r11, %r11
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %r11, %r11
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdi, %rdi
    xorq %rdx, %rdx
    xorq %rsi, %rsi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_keccak_f1600_avx2)

OHQC_OML_FUNC_START(ohqc_oml_keccak_f1600_gpr_amd64)
#if defined(_WIN64)
    subq $24, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movq %rcx, %rdi
#endif
    leaq .Loml_x86_consts(%rip), %rsi
    addq $1024, %rsi
    movq $24, %r8
.Loml_k1_gpr_loop:
    movq 0(%rdi), %r9
    xorq 40(%rdi), %r9
    xorq 80(%rdi), %r9
    xorq 120(%rdi), %r9
    xorq 160(%rdi), %r9
    movq 8(%rdi), %r10
    xorq 48(%rdi), %r10
    xorq 88(%rdi), %r10
    xorq 128(%rdi), %r10
    xorq 168(%rdi), %r10
    movq 16(%rdi), %r11
    xorq 56(%rdi), %r11
    xorq 96(%rdi), %r11
    xorq 136(%rdi), %r11
    xorq 176(%rdi), %r11
    movq 24(%rdi), %rax
    xorq 64(%rdi), %rax
    xorq 104(%rdi), %rax
    xorq 144(%rdi), %rax
    xorq 184(%rdi), %rax
    movq 32(%rdi), %rcx
    xorq 72(%rdi), %rcx
    xorq 112(%rdi), %rcx
    xorq 152(%rdi), %rcx
    xorq 192(%rdi), %rcx
    movq %r10, %rdx
    rolq $1, %rdx
    xorq %rcx, %rdx
    xorq %rdx, 0(%rdi)
    xorq %rdx, 40(%rdi)
    xorq %rdx, 80(%rdi)
    xorq %rdx, 120(%rdi)
    xorq %rdx, 160(%rdi)
    movq %r11, %rdx
    rolq $1, %rdx
    xorq %r9, %rdx
    xorq %rdx, 8(%rdi)
    xorq %rdx, 48(%rdi)
    xorq %rdx, 88(%rdi)
    xorq %rdx, 128(%rdi)
    xorq %rdx, 168(%rdi)
    movq %rax, %rdx
    rolq $1, %rdx
    xorq %r10, %rdx
    xorq %rdx, 16(%rdi)
    xorq %rdx, 56(%rdi)
    xorq %rdx, 96(%rdi)
    xorq %rdx, 136(%rdi)
    xorq %rdx, 176(%rdi)
    movq %rcx, %rdx
    rolq $1, %rdx
    xorq %r11, %rdx
    xorq %rdx, 24(%rdi)
    xorq %rdx, 64(%rdi)
    xorq %rdx, 104(%rdi)
    xorq %rdx, 144(%rdi)
    xorq %rdx, 184(%rdi)
    movq %r9, %rdx
    rolq $1, %rdx
    xorq %rax, %rdx
    xorq %rdx, 32(%rdi)
    xorq %rdx, 72(%rdi)
    xorq %rdx, 112(%rdi)
    xorq %rdx, 152(%rdi)
    xorq %rdx, 192(%rdi)
    movq 8(%rdi), %r9
    rolq $1, %r9
    movq 48(%rdi), %r10
    rolq $44, %r10
    movq 72(%rdi), %rdx
    rolq $20, %rdx
    movq %rdx, 48(%rdi)
    movq 176(%rdi), %r11
    rolq $61, %r11
    movq %r11, 72(%rdi)
    movq 112(%rdi), %rcx
    rolq $39, %rcx
    movq %rcx, 176(%rdi)
    movq 160(%rdi), %rax
    rolq $18, %rax
    movq %rax, 112(%rdi)
    movq 16(%rdi), %rdx
    rolq $62, %rdx
    movq %rdx, 160(%rdi)
    movq 96(%rdi), %r11
    rolq $43, %r11
    movq 104(%rdi), %rax
    rolq $25, %rax
    movq %rax, 96(%rdi)
    movq 152(%rdi), %rdx
    rolq $8, %rdx
    movq %rdx, 104(%rdi)
    movq 184(%rdi), %rcx
    rolq $56, %rcx
    movq %rcx, 152(%rdi)
    movq 120(%rdi), %rax
    rolq $41, %rax
    movq %rax, 184(%rdi)
    movq 32(%rdi), %rdx
    rolq $27, %rdx
    movq %rdx, 120(%rdi)
    movq 192(%rdi), %rcx
    rolq $14, %rcx
    movq 168(%rdi), %rdx
    rolq $2, %rdx
    movq %rdx, 192(%rdi)
    movq 64(%rdi), %rax
    rolq $55, %rax
    movq %rax, 168(%rdi)
    movq 128(%rdi), %rdx
    rolq $45, %rdx
    movq %rdx, 64(%rdi)
    movq 40(%rdi), %rax
    rolq $36, %rax
    movq %rax, 128(%rdi)
    movq 24(%rdi), %rdx
    rolq $28, %rdx
    movq %rdx, 40(%rdi)
    movq 144(%rdi), %rax
    rolq $21, %rax
    movq 136(%rdi), %rdx
    rolq $15, %rdx
    movq %rdx, 144(%rdi)
    movq 88(%rdi), %rdx
    rolq $10, %rdx
    movq %rdx, 136(%rdi)
    movq 56(%rdi), %rdx
    rolq $6, %rdx
    movq %rdx, 88(%rdi)
    movq 80(%rdi), %rdx
    rolq $3, %rdx
    movq %rdx, 56(%rdi)
    movq %r9, 80(%rdi)
    movq 0(%rdi), %r9
    movq %r10, %rdx
    notq %rdx
    andq %r11, %rdx
    xorq %r9, %rdx
    xorq 0(%rsi), %rdx
    movq %rdx, 0(%rdi)
    movq %r11, %rdx
    notq %rdx
    andq %rax, %rdx
    xorq %r10, %rdx
    movq %rdx, 8(%rdi)
    movq %rax, %rdx
    notq %rdx
    andq %rcx, %rdx
    xorq %r11, %rdx
    movq %rdx, 16(%rdi)
    movq %rcx, %rdx
    notq %rdx
    andq %r9, %rdx
    xorq %rax, %rdx
    movq %rdx, 24(%rdi)
    movq %r9, %rdx
    notq %rdx
    andq %r10, %rdx
    xorq %rcx, %rdx
    movq %rdx, 32(%rdi)
    movq 40(%rdi), %r9
    movq 48(%rdi), %r10
    movq 56(%rdi), %r11
    movq 64(%rdi), %rax
    movq 72(%rdi), %rcx
    movq %r10, %rdx
    notq %rdx
    andq %r11, %rdx
    xorq %r9, %rdx
    movq %rdx, 40(%rdi)
    movq %r11, %rdx
    notq %rdx
    andq %rax, %rdx
    xorq %r10, %rdx
    movq %rdx, 48(%rdi)
    movq %rax, %rdx
    notq %rdx
    andq %rcx, %rdx
    xorq %r11, %rdx
    movq %rdx, 56(%rdi)
    movq %rcx, %rdx
    notq %rdx
    andq %r9, %rdx
    xorq %rax, %rdx
    movq %rdx, 64(%rdi)
    movq %r9, %rdx
    notq %rdx
    andq %r10, %rdx
    xorq %rcx, %rdx
    movq %rdx, 72(%rdi)
    movq 80(%rdi), %r9
    movq 88(%rdi), %r10
    movq 96(%rdi), %r11
    movq 104(%rdi), %rax
    movq 112(%rdi), %rcx
    movq %r10, %rdx
    notq %rdx
    andq %r11, %rdx
    xorq %r9, %rdx
    movq %rdx, 80(%rdi)
    movq %r11, %rdx
    notq %rdx
    andq %rax, %rdx
    xorq %r10, %rdx
    movq %rdx, 88(%rdi)
    movq %rax, %rdx
    notq %rdx
    andq %rcx, %rdx
    xorq %r11, %rdx
    movq %rdx, 96(%rdi)
    movq %rcx, %rdx
    notq %rdx
    andq %r9, %rdx
    xorq %rax, %rdx
    movq %rdx, 104(%rdi)
    movq %r9, %rdx
    notq %rdx
    andq %r10, %rdx
    xorq %rcx, %rdx
    movq %rdx, 112(%rdi)
    movq 120(%rdi), %r9
    movq 128(%rdi), %r10
    movq 136(%rdi), %r11
    movq 144(%rdi), %rax
    movq 152(%rdi), %rcx
    movq %r10, %rdx
    notq %rdx
    andq %r11, %rdx
    xorq %r9, %rdx
    movq %rdx, 120(%rdi)
    movq %r11, %rdx
    notq %rdx
    andq %rax, %rdx
    xorq %r10, %rdx
    movq %rdx, 128(%rdi)
    movq %rax, %rdx
    notq %rdx
    andq %rcx, %rdx
    xorq %r11, %rdx
    movq %rdx, 136(%rdi)
    movq %rcx, %rdx
    notq %rdx
    andq %r9, %rdx
    xorq %rax, %rdx
    movq %rdx, 144(%rdi)
    movq %r9, %rdx
    notq %rdx
    andq %r10, %rdx
    xorq %rcx, %rdx
    movq %rdx, 152(%rdi)
    movq 160(%rdi), %r9
    movq 168(%rdi), %r10
    movq 176(%rdi), %r11
    movq 184(%rdi), %rax
    movq 192(%rdi), %rcx
    movq %r10, %rdx
    notq %rdx
    andq %r11, %rdx
    xorq %r9, %rdx
    movq %rdx, 160(%rdi)
    movq %r11, %rdx
    notq %rdx
    andq %rax, %rdx
    xorq %r10, %rdx
    movq %rdx, 168(%rdi)
    movq %rax, %rdx
    notq %rdx
    andq %rcx, %rdx
    xorq %r11, %rdx
    movq %rdx, 176(%rdi)
    movq %rcx, %rdx
    notq %rdx
    andq %r9, %rdx
    xorq %rax, %rdx
    movq %rdx, 184(%rdi)
    movq %r9, %rdx
    notq %rdx
    andq %r10, %rdx
    xorq %rcx, %rdx
    movq %rdx, 192(%rdi)
    addq $8, %rsi
    decq %r8
    jnz .Loml_k1_gpr_loop
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $24, %rsp
    xorq %r10, %r10
    xorq %r11, %r11
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %r10, %r10
    xorq %r11, %r11
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdi, %rdi
    xorq %rdx, %rdx
    xorq %rsi, %rsi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_keccak_f1600_gpr_amd64)

OHQC_OML_FUNC_START(ohqc_oml_xor_bytes_avx512)
#if defined(_WIN64)
    subq $24, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
    movq %r8, %rdx
    movq %r9, %rcx
#endif
    cmpq $64, %rcx
    jb .Lxor512_32
.Lxor512_64_loop:
    vmovdqu64 0(%rsi), %zmm0
    vmovdqu64 0(%rdx), %zmm1
    vpxorq %zmm1, %zmm0, %zmm0
    vmovdqu64 %zmm0, 0(%rdi)
    addq $64, %rsi
    addq $64, %rdx
    addq $64, %rdi
    subq $64, %rcx
    cmpq $64, %rcx
    jae .Lxor512_64_loop
.Lxor512_32:
    cmpq $32, %rcx
    jb .Lxor512_16
    vmovdqu64 0(%rsi), %ymm0
    vmovdqu64 0(%rdx), %ymm1
    vpxorq %ymm1, %ymm0, %ymm0
    vmovdqu64 %ymm0, 0(%rdi)
    addq $32, %rsi
    addq $32, %rdx
    addq $32, %rdi
    subq $32, %rcx
.Lxor512_16:
    cmpq $16, %rcx
    jb .Lxor512_tail
    vmovdqu64 0(%rsi), %xmm0
    vmovdqu64 0(%rdx), %xmm1
    vpxorq %xmm1, %xmm0, %xmm0
    vmovdqu64 %xmm0, 0(%rdi)
    addq $16, %rsi
    addq $16, %rdx
    addq $16, %rdi
    subq $16, %rcx
.Lxor512_tail:
    testq %rcx, %rcx
    jz .Lxor512_done
.Lxor512_byte:
    movzbl 0(%rsi), %eax
    xorb 0(%rdx), %al
    movb %al, 0(%rdi)
    incq %rsi
    incq %rdx
    incq %rdi
    decq %rcx
    jnz .Lxor512_byte
.Lxor512_done:
    vpxord %zmm0, %zmm0, %zmm0
    vpxord %zmm1, %zmm1, %zmm1
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $24, %rsp
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdi, %rdi
    xorq %rdx, %rdx
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_xor_bytes_avx512)

OHQC_OML_FUNC_START(ohqc_oml_xor_bytes_avx2)
#if defined(_WIN64)
    subq $24, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
    movq %r8, %rdx
    movq %r9, %rcx
#endif
    cmpq $32, %rcx
    jb .Lxor256_16
.Lxor256_32_loop:
    vmovdqu 0(%rsi), %ymm0
    vmovdqu 0(%rdx), %ymm1
    vpxor %ymm1, %ymm0, %ymm0
    vmovdqu %ymm0, 0(%rdi)
    addq $32, %rsi
    addq $32, %rdx
    addq $32, %rdi
    subq $32, %rcx
    cmpq $32, %rcx
    jae .Lxor256_32_loop
.Lxor256_16:
    cmpq $16, %rcx
    jb .Lxor256_tail
    vmovdqu 0(%rsi), %xmm0
    vmovdqu 0(%rdx), %xmm1
    vpxor %xmm1, %xmm0, %xmm0
    vmovdqu %xmm0, 0(%rdi)
    addq $16, %rsi
    addq $16, %rdx
    addq $16, %rdi
    subq $16, %rcx
.Lxor256_tail:
    testq %rcx, %rcx
    jz .Lxor256_done
.Lxor256_byte:
    movzbl 0(%rsi), %eax
    xorb 0(%rdx), %al
    movb %al, 0(%rdi)
    incq %rsi
    incq %rdx
    incq %rdi
    decq %rcx
    jnz .Lxor256_byte
.Lxor256_done:
    vpxor %ymm0, %ymm0, %ymm0
    vpxor %ymm1, %ymm1, %ymm1
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $24, %rsp
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdi, %rdi
    xorq %rdx, %rdx
    xorq %rsi, %rsi
#endif
    vzeroupper
    ret
OHQC_OML_FUNC_END(ohqc_oml_xor_bytes_avx2)

OHQC_OML_FUNC_START(ohqc_oml_xor_bytes_sse41)
#if defined(_WIN64)
    subq $24, %rsp
    movq %rdi, 0(%rsp)
    movq %rsi, 8(%rsp)
    movq %rcx, %rdi
    movq %rdx, %rsi
    movq %r8, %rdx
    movq %r9, %rcx
#endif
    cmpq $16, %rcx
    jb .Lxor128_tail
.Lxor128_16_loop:
    movdqu 0(%rsi), %xmm0
    movdqu 0(%rdx), %xmm1
    pxor %xmm1, %xmm0
    movdqu %xmm0, 0(%rdi)
    addq $16, %rsi
    addq $16, %rdx
    addq $16, %rdi
    subq $16, %rcx
    cmpq $16, %rcx
    jae .Lxor128_16_loop
.Lxor128_tail:
    testq %rcx, %rcx
    jz .Lxor128_done
.Lxor128_byte:
    movzbl 0(%rsi), %eax
    xorb 0(%rdx), %al
    movb %al, 0(%rdi)
    incq %rsi
    incq %rdx
    incq %rdi
    decq %rcx
    jnz .Lxor128_byte
.Lxor128_done:
    pxor %xmm0, %xmm0
    pxor %xmm1, %xmm1
#if defined(_WIN64)
    movq 0(%rsp), %rdi
    movq $0, 0(%rsp)
    movq 8(%rsp), %rsi
    movq $0, 8(%rsp)
    addq $24, %rsp
    xorq %r8, %r8
    xorq %r9, %r9
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdx, %rdx
#else
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %rdi, %rdi
    xorq %rdx, %rdx
    xorq %rsi, %rsi
#endif
    ret
OHQC_OML_FUNC_END(ohqc_oml_xor_bytes_sse41)

#endif /* __x86_64__ || _M_X64 */

#if defined(__ELF__)
#if defined(__x86_64__)
.pushsection .note.gnu.property, "a"
.p2align 3
.long 4
.long 16
.long 5
.asciz "GNU"
.long 0xc0000002
.long 4
.long 3
.long 0
.popsection
#endif
.section .note.GNU-stack,"",%progbits
#endif
