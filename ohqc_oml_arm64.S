/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#if !defined(OHQC_OML_PUREC_ONLY) && !defined(OHQC_OML_FORCE_PORTABLE) && \
    (defined(__aarch64__) || defined(__arm64__) || defined(_M_ARM64))
#include "asm_abi.h"

.text

OHQC_OML_FUNC_START(ohqc_oml_ntt_arm64)
    ld1 { v31.16b }, [x1]
    add x2, x1, #128
    ld1 { v30.16b }, [x2]
    add x2, x1, #1216
    ld1 { v24.16b }, [x2]
    add x2, x1, #1232
    ld1 { v25.16b }, [x2]
    mov x3, x0
    add x4, x0, #256
    ld1 { v0.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v0.8h, v27.8h
    add v0.8h, v0.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v1.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v1.8h, v27.8h
    add v1.8h, v1.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v2.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v2.8h, v27.8h
    add v2.8h, v2.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v3.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v3.8h, v27.8h
    add v3.8h, v3.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v4.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v4.8h, v27.8h
    add v4.8h, v4.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v5.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v5.8h, v27.8h
    add v5.8h, v5.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v6.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v6.8h, v27.8h
    add v6.8h, v6.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v7.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v7.8h, v27.8h
    add v7.8h, v7.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v16.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v16.8h, v27.8h
    add v16.8h, v16.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v17.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v17.8h, v27.8h
    add v17.8h, v17.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v18.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v18.8h, v27.8h
    add v18.8h, v18.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v19.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v19.8h, v27.8h
    add v19.8h, v19.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v20.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v20.8h, v27.8h
    add v20.8h, v20.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v21.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v21.8h, v27.8h
    add v21.8h, v21.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v22.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v22.8h, v27.8h
    add v22.8h, v22.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    ld1 { v23.8h }, [x3], #16
    ld1 { v28.8h }, [x4]
    mul v26.8h, v28.8h, v25.8h
    sqdmulh v27.8h, v28.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v28.8h, v23.8h, v27.8h
    add v23.8h, v23.8h, v27.8h
    st1 { v28.8h }, [x4], #16
    add x2, x1, #1248
    ld1 { v24.16b }, [x2]
    add x2, x1, #1264
    ld1 { v25.16b }, [x2]
    mul v26.8h, v16.8h, v25.8h
    sqdmulh v27.8h, v16.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v16.8h, v0.8h, v27.8h
    add v0.8h, v0.8h, v27.8h
    mul v26.8h, v17.8h, v25.8h
    sqdmulh v27.8h, v17.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v17.8h, v1.8h, v27.8h
    add v1.8h, v1.8h, v27.8h
    mul v26.8h, v18.8h, v25.8h
    sqdmulh v27.8h, v18.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v18.8h, v2.8h, v27.8h
    add v2.8h, v2.8h, v27.8h
    mul v26.8h, v19.8h, v25.8h
    sqdmulh v27.8h, v19.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v19.8h, v3.8h, v27.8h
    add v3.8h, v3.8h, v27.8h
    mul v26.8h, v20.8h, v25.8h
    sqdmulh v27.8h, v20.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v20.8h, v4.8h, v27.8h
    add v4.8h, v4.8h, v27.8h
    mul v26.8h, v21.8h, v25.8h
    sqdmulh v27.8h, v21.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v21.8h, v5.8h, v27.8h
    add v5.8h, v5.8h, v27.8h
    mul v26.8h, v22.8h, v25.8h
    sqdmulh v27.8h, v22.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v22.8h, v6.8h, v27.8h
    add v6.8h, v6.8h, v27.8h
    mul v26.8h, v23.8h, v25.8h
    sqdmulh v27.8h, v23.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v23.8h, v7.8h, v27.8h
    add v7.8h, v7.8h, v27.8h
    add x2, x1, #1312
    ld1 { v24.16b }, [x2]
    add x2, x1, #1328
    ld1 { v25.16b }, [x2]
    mul v26.8h, v4.8h, v25.8h
    sqdmulh v27.8h, v4.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v4.8h, v0.8h, v27.8h
    add v0.8h, v0.8h, v27.8h
    mul v26.8h, v5.8h, v25.8h
    sqdmulh v27.8h, v5.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v5.8h, v1.8h, v27.8h
    add v1.8h, v1.8h, v27.8h
    mul v26.8h, v6.8h, v25.8h
    sqdmulh v27.8h, v6.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v6.8h, v2.8h, v27.8h
    add v2.8h, v2.8h, v27.8h
    mul v26.8h, v7.8h, v25.8h
    sqdmulh v27.8h, v7.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v7.8h, v3.8h, v27.8h
    add v3.8h, v3.8h, v27.8h
    add x2, x1, #1344
    ld1 { v24.16b }, [x2]
    add x2, x1, #1360
    ld1 { v25.16b }, [x2]
    mul v26.8h, v20.8h, v25.8h
    sqdmulh v27.8h, v20.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v20.8h, v16.8h, v27.8h
    add v16.8h, v16.8h, v27.8h
    mul v26.8h, v21.8h, v25.8h
    sqdmulh v27.8h, v21.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v21.8h, v17.8h, v27.8h
    add v17.8h, v17.8h, v27.8h
    mul v26.8h, v22.8h, v25.8h
    sqdmulh v27.8h, v22.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v22.8h, v18.8h, v27.8h
    add v18.8h, v18.8h, v27.8h
    mul v26.8h, v23.8h, v25.8h
    sqdmulh v27.8h, v23.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v23.8h, v19.8h, v27.8h
    add v19.8h, v19.8h, v27.8h
    add x2, x1, #1440
    ld1 { v24.16b }, [x2]
    add x2, x1, #1456
    ld1 { v25.16b }, [x2]
    mul v26.8h, v2.8h, v25.8h
    sqdmulh v27.8h, v2.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v2.8h, v0.8h, v27.8h
    add v0.8h, v0.8h, v27.8h
    mul v26.8h, v3.8h, v25.8h
    sqdmulh v27.8h, v3.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v3.8h, v1.8h, v27.8h
    add v1.8h, v1.8h, v27.8h
    add x2, x1, #1472
    ld1 { v24.16b }, [x2]
    add x2, x1, #1488
    ld1 { v25.16b }, [x2]
    mul v26.8h, v6.8h, v25.8h
    sqdmulh v27.8h, v6.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v6.8h, v4.8h, v27.8h
    add v4.8h, v4.8h, v27.8h
    mul v26.8h, v7.8h, v25.8h
    sqdmulh v27.8h, v7.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v7.8h, v5.8h, v27.8h
    add v5.8h, v5.8h, v27.8h
    add x2, x1, #1504
    ld1 { v24.16b }, [x2]
    add x2, x1, #1520
    ld1 { v25.16b }, [x2]
    mul v26.8h, v18.8h, v25.8h
    sqdmulh v27.8h, v18.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v18.8h, v16.8h, v27.8h
    add v16.8h, v16.8h, v27.8h
    mul v26.8h, v19.8h, v25.8h
    sqdmulh v27.8h, v19.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v19.8h, v17.8h, v27.8h
    add v17.8h, v17.8h, v27.8h
    add x2, x1, #1536
    ld1 { v24.16b }, [x2]
    add x2, x1, #1552
    ld1 { v25.16b }, [x2]
    mul v26.8h, v22.8h, v25.8h
    sqdmulh v27.8h, v22.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v22.8h, v20.8h, v27.8h
    add v20.8h, v20.8h, v27.8h
    mul v26.8h, v23.8h, v25.8h
    sqdmulh v27.8h, v23.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v23.8h, v21.8h, v27.8h
    add v21.8h, v21.8h, v27.8h
    add x2, x1, #1696
    ld1 { v24.16b }, [x2]
    add x2, x1, #1712
    ld1 { v25.16b }, [x2]
    mul v26.8h, v1.8h, v25.8h
    sqdmulh v27.8h, v1.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v1.8h, v0.8h, v27.8h
    add v0.8h, v0.8h, v27.8h
    add x2, x1, #1728
    ld1 { v24.16b }, [x2]
    add x2, x1, #1744
    ld1 { v25.16b }, [x2]
    mul v26.8h, v3.8h, v25.8h
    sqdmulh v27.8h, v3.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v3.8h, v2.8h, v27.8h
    add v2.8h, v2.8h, v27.8h
    add x2, x1, #1760
    ld1 { v24.16b }, [x2]
    add x2, x1, #1776
    ld1 { v25.16b }, [x2]
    mul v26.8h, v5.8h, v25.8h
    sqdmulh v27.8h, v5.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v5.8h, v4.8h, v27.8h
    add v4.8h, v4.8h, v27.8h
    add x2, x1, #1792
    ld1 { v24.16b }, [x2]
    add x2, x1, #1808
    ld1 { v25.16b }, [x2]
    mul v26.8h, v7.8h, v25.8h
    sqdmulh v27.8h, v7.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v7.8h, v6.8h, v27.8h
    add v6.8h, v6.8h, v27.8h
    add x2, x1, #1824
    ld1 { v24.16b }, [x2]
    add x2, x1, #1840
    ld1 { v25.16b }, [x2]
    mul v26.8h, v17.8h, v25.8h
    sqdmulh v27.8h, v17.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v17.8h, v16.8h, v27.8h
    add v16.8h, v16.8h, v27.8h
    add x2, x1, #1856
    ld1 { v24.16b }, [x2]
    add x2, x1, #1872
    ld1 { v25.16b }, [x2]
    mul v26.8h, v19.8h, v25.8h
    sqdmulh v27.8h, v19.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v19.8h, v18.8h, v27.8h
    add v18.8h, v18.8h, v27.8h
    add x2, x1, #1888
    ld1 { v24.16b }, [x2]
    add x2, x1, #1904
    ld1 { v25.16b }, [x2]
    mul v26.8h, v21.8h, v25.8h
    sqdmulh v27.8h, v21.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v21.8h, v20.8h, v27.8h
    add v20.8h, v20.8h, v27.8h
    add x2, x1, #1920
    ld1 { v24.16b }, [x2]
    add x2, x1, #1936
    ld1 { v25.16b }, [x2]
    mul v26.8h, v23.8h, v25.8h
    sqdmulh v27.8h, v23.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v23.8h, v22.8h, v27.8h
    add v22.8h, v22.8h, v27.8h
    add x2, x1, #2208
    ld1 { v24.16b }, [x2]
    add x2, x1, #2224
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v0.2d, v1.2d
    trn2 v29.2d, v0.2d, v1.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v0.2d, v28.2d, v29.2d
    trn2 v1.2d, v28.2d, v29.2d
    add x2, x1, #2240
    ld1 { v24.16b }, [x2]
    add x2, x1, #2256
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v2.2d, v3.2d
    trn2 v29.2d, v2.2d, v3.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v2.2d, v28.2d, v29.2d
    trn2 v3.2d, v28.2d, v29.2d
    add x2, x1, #2272
    ld1 { v24.16b }, [x2]
    add x2, x1, #2288
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v4.2d, v5.2d
    trn2 v29.2d, v4.2d, v5.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v4.2d, v28.2d, v29.2d
    trn2 v5.2d, v28.2d, v29.2d
    add x2, x1, #2304
    ld1 { v24.16b }, [x2]
    add x2, x1, #2320
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v6.2d, v7.2d
    trn2 v29.2d, v6.2d, v7.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v6.2d, v28.2d, v29.2d
    trn2 v7.2d, v28.2d, v29.2d
    add x2, x1, #2336
    ld1 { v24.16b }, [x2]
    add x2, x1, #2352
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v16.2d, v17.2d
    trn2 v29.2d, v16.2d, v17.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v16.2d, v28.2d, v29.2d
    trn2 v17.2d, v28.2d, v29.2d
    add x2, x1, #2368
    ld1 { v24.16b }, [x2]
    add x2, x1, #2384
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v18.2d, v19.2d
    trn2 v29.2d, v18.2d, v19.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v18.2d, v28.2d, v29.2d
    trn2 v19.2d, v28.2d, v29.2d
    add x2, x1, #2400
    ld1 { v24.16b }, [x2]
    add x2, x1, #2416
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v20.2d, v21.2d
    trn2 v29.2d, v20.2d, v21.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v20.2d, v28.2d, v29.2d
    trn2 v21.2d, v28.2d, v29.2d
    add x2, x1, #2432
    ld1 { v24.16b }, [x2]
    add x2, x1, #2448
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v22.2d, v23.2d
    trn2 v29.2d, v22.2d, v23.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v22.2d, v28.2d, v29.2d
    trn2 v23.2d, v28.2d, v29.2d
    add x2, x1, #2720
    ld1 { v24.16b }, [x2]
    add x2, x1, #2736
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v0.4s, v1.4s
    trn2 v29.4s, v0.4s, v1.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v0.4s, v28.4s, v29.4s
    trn2 v1.4s, v28.4s, v29.4s
    add x2, x1, #2752
    ld1 { v24.16b }, [x2]
    add x2, x1, #2768
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v2.4s, v3.4s
    trn2 v29.4s, v2.4s, v3.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v2.4s, v28.4s, v29.4s
    trn2 v3.4s, v28.4s, v29.4s
    add x2, x1, #2784
    ld1 { v24.16b }, [x2]
    add x2, x1, #2800
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v4.4s, v5.4s
    trn2 v29.4s, v4.4s, v5.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v4.4s, v28.4s, v29.4s
    trn2 v5.4s, v28.4s, v29.4s
    add x2, x1, #2816
    ld1 { v24.16b }, [x2]
    add x2, x1, #2832
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v6.4s, v7.4s
    trn2 v29.4s, v6.4s, v7.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v6.4s, v28.4s, v29.4s
    trn2 v7.4s, v28.4s, v29.4s
    add x2, x1, #2848
    ld1 { v24.16b }, [x2]
    add x2, x1, #2864
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v16.4s, v17.4s
    trn2 v29.4s, v16.4s, v17.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v16.4s, v28.4s, v29.4s
    trn2 v17.4s, v28.4s, v29.4s
    add x2, x1, #2880
    ld1 { v24.16b }, [x2]
    add x2, x1, #2896
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v18.4s, v19.4s
    trn2 v29.4s, v18.4s, v19.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v18.4s, v28.4s, v29.4s
    trn2 v19.4s, v28.4s, v29.4s
    add x2, x1, #2912
    ld1 { v24.16b }, [x2]
    add x2, x1, #2928
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v20.4s, v21.4s
    trn2 v29.4s, v20.4s, v21.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v20.4s, v28.4s, v29.4s
    trn2 v21.4s, v28.4s, v29.4s
    add x2, x1, #2944
    ld1 { v24.16b }, [x2]
    add x2, x1, #2960
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v22.4s, v23.4s
    trn2 v29.4s, v22.4s, v23.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v22.4s, v28.4s, v29.4s
    trn2 v23.4s, v28.4s, v29.4s
    mov x3, x0
    sqdmulh v26.8h, v0.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v0.8h, v26.8h, v31.8h
    sshr v26.8h, v0.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v0.8h, v0.8h, v26.8h
    st1 { v0.8h }, [x3], #16
    sqdmulh v26.8h, v1.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v1.8h, v26.8h, v31.8h
    sshr v26.8h, v1.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v1.8h, v1.8h, v26.8h
    st1 { v1.8h }, [x3], #16
    sqdmulh v26.8h, v2.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v2.8h, v26.8h, v31.8h
    sshr v26.8h, v2.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v2.8h, v2.8h, v26.8h
    st1 { v2.8h }, [x3], #16
    sqdmulh v26.8h, v3.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v3.8h, v26.8h, v31.8h
    sshr v26.8h, v3.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v3.8h, v3.8h, v26.8h
    st1 { v3.8h }, [x3], #16
    sqdmulh v26.8h, v4.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v4.8h, v26.8h, v31.8h
    sshr v26.8h, v4.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v4.8h, v4.8h, v26.8h
    st1 { v4.8h }, [x3], #16
    sqdmulh v26.8h, v5.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v5.8h, v26.8h, v31.8h
    sshr v26.8h, v5.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v5.8h, v5.8h, v26.8h
    st1 { v5.8h }, [x3], #16
    sqdmulh v26.8h, v6.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v6.8h, v26.8h, v31.8h
    sshr v26.8h, v6.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v6.8h, v6.8h, v26.8h
    st1 { v6.8h }, [x3], #16
    sqdmulh v26.8h, v7.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v7.8h, v26.8h, v31.8h
    sshr v26.8h, v7.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v7.8h, v7.8h, v26.8h
    st1 { v7.8h }, [x3], #16
    sqdmulh v26.8h, v16.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v16.8h, v26.8h, v31.8h
    sshr v26.8h, v16.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v16.8h, v16.8h, v26.8h
    st1 { v16.8h }, [x3], #16
    sqdmulh v26.8h, v17.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v17.8h, v26.8h, v31.8h
    sshr v26.8h, v17.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v17.8h, v17.8h, v26.8h
    st1 { v17.8h }, [x3], #16
    sqdmulh v26.8h, v18.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v18.8h, v26.8h, v31.8h
    sshr v26.8h, v18.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v18.8h, v18.8h, v26.8h
    st1 { v18.8h }, [x3], #16
    sqdmulh v26.8h, v19.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v19.8h, v26.8h, v31.8h
    sshr v26.8h, v19.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v19.8h, v19.8h, v26.8h
    st1 { v19.8h }, [x3], #16
    sqdmulh v26.8h, v20.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v20.8h, v26.8h, v31.8h
    sshr v26.8h, v20.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v20.8h, v20.8h, v26.8h
    st1 { v20.8h }, [x3], #16
    sqdmulh v26.8h, v21.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v21.8h, v26.8h, v31.8h
    sshr v26.8h, v21.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v21.8h, v21.8h, v26.8h
    st1 { v21.8h }, [x3], #16
    sqdmulh v26.8h, v22.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v22.8h, v26.8h, v31.8h
    sshr v26.8h, v22.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v22.8h, v22.8h, v26.8h
    st1 { v22.8h }, [x3], #16
    sqdmulh v26.8h, v23.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v23.8h, v26.8h, v31.8h
    sshr v26.8h, v23.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v23.8h, v23.8h, v26.8h
    st1 { v23.8h }, [x3], #16
    add x3, x0, #256
    ld1 { v0.8h }, [x3], #16
    ld1 { v1.8h }, [x3], #16
    ld1 { v2.8h }, [x3], #16
    ld1 { v3.8h }, [x3], #16
    ld1 { v4.8h }, [x3], #16
    ld1 { v5.8h }, [x3], #16
    ld1 { v6.8h }, [x3], #16
    ld1 { v7.8h }, [x3], #16
    ld1 { v16.8h }, [x3], #16
    ld1 { v17.8h }, [x3], #16
    ld1 { v18.8h }, [x3], #16
    ld1 { v19.8h }, [x3], #16
    ld1 { v20.8h }, [x3], #16
    ld1 { v21.8h }, [x3], #16
    ld1 { v22.8h }, [x3], #16
    ld1 { v23.8h }, [x3], #16
    add x2, x1, #1280
    ld1 { v24.16b }, [x2]
    add x2, x1, #1296
    ld1 { v25.16b }, [x2]
    mul v26.8h, v16.8h, v25.8h
    sqdmulh v27.8h, v16.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v16.8h, v0.8h, v27.8h
    add v0.8h, v0.8h, v27.8h
    mul v26.8h, v17.8h, v25.8h
    sqdmulh v27.8h, v17.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v17.8h, v1.8h, v27.8h
    add v1.8h, v1.8h, v27.8h
    mul v26.8h, v18.8h, v25.8h
    sqdmulh v27.8h, v18.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v18.8h, v2.8h, v27.8h
    add v2.8h, v2.8h, v27.8h
    mul v26.8h, v19.8h, v25.8h
    sqdmulh v27.8h, v19.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v19.8h, v3.8h, v27.8h
    add v3.8h, v3.8h, v27.8h
    mul v26.8h, v20.8h, v25.8h
    sqdmulh v27.8h, v20.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v20.8h, v4.8h, v27.8h
    add v4.8h, v4.8h, v27.8h
    mul v26.8h, v21.8h, v25.8h
    sqdmulh v27.8h, v21.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v21.8h, v5.8h, v27.8h
    add v5.8h, v5.8h, v27.8h
    mul v26.8h, v22.8h, v25.8h
    sqdmulh v27.8h, v22.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v22.8h, v6.8h, v27.8h
    add v6.8h, v6.8h, v27.8h
    mul v26.8h, v23.8h, v25.8h
    sqdmulh v27.8h, v23.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v23.8h, v7.8h, v27.8h
    add v7.8h, v7.8h, v27.8h
    add x2, x1, #1376
    ld1 { v24.16b }, [x2]
    add x2, x1, #1392
    ld1 { v25.16b }, [x2]
    mul v26.8h, v4.8h, v25.8h
    sqdmulh v27.8h, v4.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v4.8h, v0.8h, v27.8h
    add v0.8h, v0.8h, v27.8h
    mul v26.8h, v5.8h, v25.8h
    sqdmulh v27.8h, v5.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v5.8h, v1.8h, v27.8h
    add v1.8h, v1.8h, v27.8h
    mul v26.8h, v6.8h, v25.8h
    sqdmulh v27.8h, v6.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v6.8h, v2.8h, v27.8h
    add v2.8h, v2.8h, v27.8h
    mul v26.8h, v7.8h, v25.8h
    sqdmulh v27.8h, v7.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v7.8h, v3.8h, v27.8h
    add v3.8h, v3.8h, v27.8h
    add x2, x1, #1408
    ld1 { v24.16b }, [x2]
    add x2, x1, #1424
    ld1 { v25.16b }, [x2]
    mul v26.8h, v20.8h, v25.8h
    sqdmulh v27.8h, v20.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v20.8h, v16.8h, v27.8h
    add v16.8h, v16.8h, v27.8h
    mul v26.8h, v21.8h, v25.8h
    sqdmulh v27.8h, v21.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v21.8h, v17.8h, v27.8h
    add v17.8h, v17.8h, v27.8h
    mul v26.8h, v22.8h, v25.8h
    sqdmulh v27.8h, v22.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v22.8h, v18.8h, v27.8h
    add v18.8h, v18.8h, v27.8h
    mul v26.8h, v23.8h, v25.8h
    sqdmulh v27.8h, v23.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v23.8h, v19.8h, v27.8h
    add v19.8h, v19.8h, v27.8h
    add x2, x1, #1568
    ld1 { v24.16b }, [x2]
    add x2, x1, #1584
    ld1 { v25.16b }, [x2]
    mul v26.8h, v2.8h, v25.8h
    sqdmulh v27.8h, v2.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v2.8h, v0.8h, v27.8h
    add v0.8h, v0.8h, v27.8h
    mul v26.8h, v3.8h, v25.8h
    sqdmulh v27.8h, v3.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v3.8h, v1.8h, v27.8h
    add v1.8h, v1.8h, v27.8h
    add x2, x1, #1600
    ld1 { v24.16b }, [x2]
    add x2, x1, #1616
    ld1 { v25.16b }, [x2]
    mul v26.8h, v6.8h, v25.8h
    sqdmulh v27.8h, v6.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v6.8h, v4.8h, v27.8h
    add v4.8h, v4.8h, v27.8h
    mul v26.8h, v7.8h, v25.8h
    sqdmulh v27.8h, v7.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v7.8h, v5.8h, v27.8h
    add v5.8h, v5.8h, v27.8h
    add x2, x1, #1632
    ld1 { v24.16b }, [x2]
    add x2, x1, #1648
    ld1 { v25.16b }, [x2]
    mul v26.8h, v18.8h, v25.8h
    sqdmulh v27.8h, v18.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v18.8h, v16.8h, v27.8h
    add v16.8h, v16.8h, v27.8h
    mul v26.8h, v19.8h, v25.8h
    sqdmulh v27.8h, v19.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v19.8h, v17.8h, v27.8h
    add v17.8h, v17.8h, v27.8h
    add x2, x1, #1664
    ld1 { v24.16b }, [x2]
    add x2, x1, #1680
    ld1 { v25.16b }, [x2]
    mul v26.8h, v22.8h, v25.8h
    sqdmulh v27.8h, v22.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v22.8h, v20.8h, v27.8h
    add v20.8h, v20.8h, v27.8h
    mul v26.8h, v23.8h, v25.8h
    sqdmulh v27.8h, v23.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v23.8h, v21.8h, v27.8h
    add v21.8h, v21.8h, v27.8h
    add x2, x1, #1952
    ld1 { v24.16b }, [x2]
    add x2, x1, #1968
    ld1 { v25.16b }, [x2]
    mul v26.8h, v1.8h, v25.8h
    sqdmulh v27.8h, v1.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v1.8h, v0.8h, v27.8h
    add v0.8h, v0.8h, v27.8h
    add x2, x1, #1984
    ld1 { v24.16b }, [x2]
    add x2, x1, #2000
    ld1 { v25.16b }, [x2]
    mul v26.8h, v3.8h, v25.8h
    sqdmulh v27.8h, v3.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v3.8h, v2.8h, v27.8h
    add v2.8h, v2.8h, v27.8h
    add x2, x1, #2016
    ld1 { v24.16b }, [x2]
    add x2, x1, #2032
    ld1 { v25.16b }, [x2]
    mul v26.8h, v5.8h, v25.8h
    sqdmulh v27.8h, v5.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v5.8h, v4.8h, v27.8h
    add v4.8h, v4.8h, v27.8h
    add x2, x1, #2048
    ld1 { v24.16b }, [x2]
    add x2, x1, #2064
    ld1 { v25.16b }, [x2]
    mul v26.8h, v7.8h, v25.8h
    sqdmulh v27.8h, v7.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v7.8h, v6.8h, v27.8h
    add v6.8h, v6.8h, v27.8h
    add x2, x1, #2080
    ld1 { v24.16b }, [x2]
    add x2, x1, #2096
    ld1 { v25.16b }, [x2]
    mul v26.8h, v17.8h, v25.8h
    sqdmulh v27.8h, v17.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v17.8h, v16.8h, v27.8h
    add v16.8h, v16.8h, v27.8h
    add x2, x1, #2112
    ld1 { v24.16b }, [x2]
    add x2, x1, #2128
    ld1 { v25.16b }, [x2]
    mul v26.8h, v19.8h, v25.8h
    sqdmulh v27.8h, v19.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v19.8h, v18.8h, v27.8h
    add v18.8h, v18.8h, v27.8h
    add x2, x1, #2144
    ld1 { v24.16b }, [x2]
    add x2, x1, #2160
    ld1 { v25.16b }, [x2]
    mul v26.8h, v21.8h, v25.8h
    sqdmulh v27.8h, v21.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v21.8h, v20.8h, v27.8h
    add v20.8h, v20.8h, v27.8h
    add x2, x1, #2176
    ld1 { v24.16b }, [x2]
    add x2, x1, #2192
    ld1 { v25.16b }, [x2]
    mul v26.8h, v23.8h, v25.8h
    sqdmulh v27.8h, v23.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v23.8h, v22.8h, v27.8h
    add v22.8h, v22.8h, v27.8h
    add x2, x1, #2464
    ld1 { v24.16b }, [x2]
    add x2, x1, #2480
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v0.2d, v1.2d
    trn2 v29.2d, v0.2d, v1.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v0.2d, v28.2d, v29.2d
    trn2 v1.2d, v28.2d, v29.2d
    add x2, x1, #2496
    ld1 { v24.16b }, [x2]
    add x2, x1, #2512
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v2.2d, v3.2d
    trn2 v29.2d, v2.2d, v3.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v2.2d, v28.2d, v29.2d
    trn2 v3.2d, v28.2d, v29.2d
    add x2, x1, #2528
    ld1 { v24.16b }, [x2]
    add x2, x1, #2544
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v4.2d, v5.2d
    trn2 v29.2d, v4.2d, v5.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v4.2d, v28.2d, v29.2d
    trn2 v5.2d, v28.2d, v29.2d
    add x2, x1, #2560
    ld1 { v24.16b }, [x2]
    add x2, x1, #2576
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v6.2d, v7.2d
    trn2 v29.2d, v6.2d, v7.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v6.2d, v28.2d, v29.2d
    trn2 v7.2d, v28.2d, v29.2d
    add x2, x1, #2592
    ld1 { v24.16b }, [x2]
    add x2, x1, #2608
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v16.2d, v17.2d
    trn2 v29.2d, v16.2d, v17.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v16.2d, v28.2d, v29.2d
    trn2 v17.2d, v28.2d, v29.2d
    add x2, x1, #2624
    ld1 { v24.16b }, [x2]
    add x2, x1, #2640
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v18.2d, v19.2d
    trn2 v29.2d, v18.2d, v19.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v18.2d, v28.2d, v29.2d
    trn2 v19.2d, v28.2d, v29.2d
    add x2, x1, #2656
    ld1 { v24.16b }, [x2]
    add x2, x1, #2672
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v20.2d, v21.2d
    trn2 v29.2d, v20.2d, v21.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v20.2d, v28.2d, v29.2d
    trn2 v21.2d, v28.2d, v29.2d
    add x2, x1, #2688
    ld1 { v24.16b }, [x2]
    add x2, x1, #2704
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v22.2d, v23.2d
    trn2 v29.2d, v22.2d, v23.2d
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v22.2d, v28.2d, v29.2d
    trn2 v23.2d, v28.2d, v29.2d
    add x2, x1, #2976
    ld1 { v24.16b }, [x2]
    add x2, x1, #2992
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v0.4s, v1.4s
    trn2 v29.4s, v0.4s, v1.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v0.4s, v28.4s, v29.4s
    trn2 v1.4s, v28.4s, v29.4s
    add x2, x1, #3008
    ld1 { v24.16b }, [x2]
    add x2, x1, #3024
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v2.4s, v3.4s
    trn2 v29.4s, v2.4s, v3.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v2.4s, v28.4s, v29.4s
    trn2 v3.4s, v28.4s, v29.4s
    add x2, x1, #3040
    ld1 { v24.16b }, [x2]
    add x2, x1, #3056
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v4.4s, v5.4s
    trn2 v29.4s, v4.4s, v5.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v4.4s, v28.4s, v29.4s
    trn2 v5.4s, v28.4s, v29.4s
    add x2, x1, #3072
    ld1 { v24.16b }, [x2]
    add x2, x1, #3088
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v6.4s, v7.4s
    trn2 v29.4s, v6.4s, v7.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v6.4s, v28.4s, v29.4s
    trn2 v7.4s, v28.4s, v29.4s
    add x2, x1, #3104
    ld1 { v24.16b }, [x2]
    add x2, x1, #3120
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v16.4s, v17.4s
    trn2 v29.4s, v16.4s, v17.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v16.4s, v28.4s, v29.4s
    trn2 v17.4s, v28.4s, v29.4s
    add x2, x1, #3136
    ld1 { v24.16b }, [x2]
    add x2, x1, #3152
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v18.4s, v19.4s
    trn2 v29.4s, v18.4s, v19.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v18.4s, v28.4s, v29.4s
    trn2 v19.4s, v28.4s, v29.4s
    add x2, x1, #3168
    ld1 { v24.16b }, [x2]
    add x2, x1, #3184
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v20.4s, v21.4s
    trn2 v29.4s, v20.4s, v21.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v20.4s, v28.4s, v29.4s
    trn2 v21.4s, v28.4s, v29.4s
    add x2, x1, #3200
    ld1 { v24.16b }, [x2]
    add x2, x1, #3216
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v22.4s, v23.4s
    trn2 v29.4s, v22.4s, v23.4s
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v27.8h, v27.8h, v26.8h
    sub v29.8h, v28.8h, v27.8h
    add v28.8h, v28.8h, v27.8h
    trn1 v22.4s, v28.4s, v29.4s
    trn2 v23.4s, v28.4s, v29.4s
    add x3, x0, #256
    sqdmulh v26.8h, v0.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v0.8h, v26.8h, v31.8h
    sshr v26.8h, v0.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v0.8h, v0.8h, v26.8h
    st1 { v0.8h }, [x3], #16
    sqdmulh v26.8h, v1.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v1.8h, v26.8h, v31.8h
    sshr v26.8h, v1.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v1.8h, v1.8h, v26.8h
    st1 { v1.8h }, [x3], #16
    sqdmulh v26.8h, v2.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v2.8h, v26.8h, v31.8h
    sshr v26.8h, v2.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v2.8h, v2.8h, v26.8h
    st1 { v2.8h }, [x3], #16
    sqdmulh v26.8h, v3.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v3.8h, v26.8h, v31.8h
    sshr v26.8h, v3.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v3.8h, v3.8h, v26.8h
    st1 { v3.8h }, [x3], #16
    sqdmulh v26.8h, v4.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v4.8h, v26.8h, v31.8h
    sshr v26.8h, v4.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v4.8h, v4.8h, v26.8h
    st1 { v4.8h }, [x3], #16
    sqdmulh v26.8h, v5.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v5.8h, v26.8h, v31.8h
    sshr v26.8h, v5.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v5.8h, v5.8h, v26.8h
    st1 { v5.8h }, [x3], #16
    sqdmulh v26.8h, v6.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v6.8h, v26.8h, v31.8h
    sshr v26.8h, v6.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v6.8h, v6.8h, v26.8h
    st1 { v6.8h }, [x3], #16
    sqdmulh v26.8h, v7.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v7.8h, v26.8h, v31.8h
    sshr v26.8h, v7.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v7.8h, v7.8h, v26.8h
    st1 { v7.8h }, [x3], #16
    sqdmulh v26.8h, v16.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v16.8h, v26.8h, v31.8h
    sshr v26.8h, v16.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v16.8h, v16.8h, v26.8h
    st1 { v16.8h }, [x3], #16
    sqdmulh v26.8h, v17.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v17.8h, v26.8h, v31.8h
    sshr v26.8h, v17.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v17.8h, v17.8h, v26.8h
    st1 { v17.8h }, [x3], #16
    sqdmulh v26.8h, v18.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v18.8h, v26.8h, v31.8h
    sshr v26.8h, v18.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v18.8h, v18.8h, v26.8h
    st1 { v18.8h }, [x3], #16
    sqdmulh v26.8h, v19.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v19.8h, v26.8h, v31.8h
    sshr v26.8h, v19.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v19.8h, v19.8h, v26.8h
    st1 { v19.8h }, [x3], #16
    sqdmulh v26.8h, v20.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v20.8h, v26.8h, v31.8h
    sshr v26.8h, v20.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v20.8h, v20.8h, v26.8h
    st1 { v20.8h }, [x3], #16
    sqdmulh v26.8h, v21.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v21.8h, v26.8h, v31.8h
    sshr v26.8h, v21.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v21.8h, v21.8h, v26.8h
    st1 { v21.8h }, [x3], #16
    sqdmulh v26.8h, v22.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v22.8h, v26.8h, v31.8h
    sshr v26.8h, v22.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v22.8h, v22.8h, v26.8h
    st1 { v22.8h }, [x3], #16
    sqdmulh v26.8h, v23.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v23.8h, v26.8h, v31.8h
    sshr v26.8h, v23.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v23.8h, v23.8h, v26.8h
    st1 { v23.8h }, [x3], #16
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v3.16b, v3.16b, v3.16b
    eor v4.16b, v4.16b, v4.16b
    eor v5.16b, v5.16b, v5.16b
    eor v6.16b, v6.16b, v6.16b
    eor v7.16b, v7.16b, v7.16b
    eor v16.16b, v16.16b, v16.16b
    eor v17.16b, v17.16b, v17.16b
    eor v18.16b, v18.16b, v18.16b
    eor v19.16b, v19.16b, v19.16b
    eor v20.16b, v20.16b, v20.16b
    eor v21.16b, v21.16b, v21.16b
    eor v22.16b, v22.16b, v22.16b
    eor v23.16b, v23.16b, v23.16b
    eor v24.16b, v24.16b, v24.16b
    eor v25.16b, v25.16b, v25.16b
    eor v26.16b, v26.16b, v26.16b
    eor v27.16b, v27.16b, v27.16b
    eor v28.16b, v28.16b, v28.16b
    eor v29.16b, v29.16b, v29.16b
    eor v30.16b, v30.16b, v30.16b
    eor v31.16b, v31.16b, v31.16b
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    mov x4, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_ntt_arm64)

OHQC_OML_FUNC_START(ohqc_oml_invntt_arm64)
    ld1 { v31.16b }, [x1]
    add x2, x1, #128
    ld1 { v30.16b }, [x2]
    mov x3, x0
    ld1 { v0.8h }, [x3], #16
    ld1 { v1.8h }, [x3], #16
    ld1 { v2.8h }, [x3], #16
    ld1 { v3.8h }, [x3], #16
    ld1 { v4.8h }, [x3], #16
    ld1 { v5.8h }, [x3], #16
    ld1 { v6.8h }, [x3], #16
    ld1 { v7.8h }, [x3], #16
    ld1 { v16.8h }, [x3], #16
    ld1 { v17.8h }, [x3], #16
    ld1 { v18.8h }, [x3], #16
    ld1 { v19.8h }, [x3], #16
    ld1 { v20.8h }, [x3], #16
    ld1 { v21.8h }, [x3], #16
    ld1 { v22.8h }, [x3], #16
    ld1 { v23.8h }, [x3], #16
    add x2, x1, #3232
    ld1 { v24.16b }, [x2]
    add x2, x1, #3248
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v0.4s, v1.4s
    trn2 v29.4s, v0.4s, v1.4s
    sub v0.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v0.8h, v25.8h
    sqdmulh v27.8h, v0.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v0.4s, v28.4s, v29.4s
    trn2 v1.4s, v28.4s, v29.4s
    add x2, x1, #3264
    ld1 { v24.16b }, [x2]
    add x2, x1, #3280
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v2.4s, v3.4s
    trn2 v29.4s, v2.4s, v3.4s
    sub v2.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v2.8h, v25.8h
    sqdmulh v27.8h, v2.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v2.4s, v28.4s, v29.4s
    trn2 v3.4s, v28.4s, v29.4s
    add x2, x1, #3296
    ld1 { v24.16b }, [x2]
    add x2, x1, #3312
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v4.4s, v5.4s
    trn2 v29.4s, v4.4s, v5.4s
    sub v4.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v4.8h, v25.8h
    sqdmulh v27.8h, v4.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v4.4s, v28.4s, v29.4s
    trn2 v5.4s, v28.4s, v29.4s
    add x2, x1, #3328
    ld1 { v24.16b }, [x2]
    add x2, x1, #3344
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v6.4s, v7.4s
    trn2 v29.4s, v6.4s, v7.4s
    sub v6.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v6.8h, v25.8h
    sqdmulh v27.8h, v6.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v6.4s, v28.4s, v29.4s
    trn2 v7.4s, v28.4s, v29.4s
    add x2, x1, #3360
    ld1 { v24.16b }, [x2]
    add x2, x1, #3376
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v16.4s, v17.4s
    trn2 v29.4s, v16.4s, v17.4s
    sub v16.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v16.8h, v25.8h
    sqdmulh v27.8h, v16.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v16.4s, v28.4s, v29.4s
    trn2 v17.4s, v28.4s, v29.4s
    add x2, x1, #3392
    ld1 { v24.16b }, [x2]
    add x2, x1, #3408
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v18.4s, v19.4s
    trn2 v29.4s, v18.4s, v19.4s
    sub v18.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v18.8h, v25.8h
    sqdmulh v27.8h, v18.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v18.4s, v28.4s, v29.4s
    trn2 v19.4s, v28.4s, v29.4s
    add x2, x1, #3424
    ld1 { v24.16b }, [x2]
    add x2, x1, #3440
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v20.4s, v21.4s
    trn2 v29.4s, v20.4s, v21.4s
    sub v20.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v20.8h, v25.8h
    sqdmulh v27.8h, v20.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v20.4s, v28.4s, v29.4s
    trn2 v21.4s, v28.4s, v29.4s
    add x2, x1, #3456
    ld1 { v24.16b }, [x2]
    add x2, x1, #3472
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v22.4s, v23.4s
    trn2 v29.4s, v22.4s, v23.4s
    sub v22.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v22.8h, v25.8h
    sqdmulh v27.8h, v22.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v22.4s, v28.4s, v29.4s
    trn2 v23.4s, v28.4s, v29.4s
    add x2, x1, #3744
    ld1 { v24.16b }, [x2]
    add x2, x1, #3760
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v0.2d, v1.2d
    trn2 v29.2d, v0.2d, v1.2d
    sub v0.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v0.8h, v25.8h
    sqdmulh v27.8h, v0.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v0.2d, v28.2d, v29.2d
    trn2 v1.2d, v28.2d, v29.2d
    add x2, x1, #3776
    ld1 { v24.16b }, [x2]
    add x2, x1, #3792
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v2.2d, v3.2d
    trn2 v29.2d, v2.2d, v3.2d
    sub v2.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v2.8h, v25.8h
    sqdmulh v27.8h, v2.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v2.2d, v28.2d, v29.2d
    trn2 v3.2d, v28.2d, v29.2d
    add x2, x1, #3808
    ld1 { v24.16b }, [x2]
    add x2, x1, #3824
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v4.2d, v5.2d
    trn2 v29.2d, v4.2d, v5.2d
    sub v4.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v4.8h, v25.8h
    sqdmulh v27.8h, v4.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v4.2d, v28.2d, v29.2d
    trn2 v5.2d, v28.2d, v29.2d
    add x2, x1, #3840
    ld1 { v24.16b }, [x2]
    add x2, x1, #3856
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v6.2d, v7.2d
    trn2 v29.2d, v6.2d, v7.2d
    sub v6.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v6.8h, v25.8h
    sqdmulh v27.8h, v6.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v6.2d, v28.2d, v29.2d
    trn2 v7.2d, v28.2d, v29.2d
    add x2, x1, #3872
    ld1 { v24.16b }, [x2]
    add x2, x1, #3888
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v16.2d, v17.2d
    trn2 v29.2d, v16.2d, v17.2d
    sub v16.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v16.8h, v25.8h
    sqdmulh v27.8h, v16.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v16.2d, v28.2d, v29.2d
    trn2 v17.2d, v28.2d, v29.2d
    add x2, x1, #3904
    ld1 { v24.16b }, [x2]
    add x2, x1, #3920
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v18.2d, v19.2d
    trn2 v29.2d, v18.2d, v19.2d
    sub v18.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v18.8h, v25.8h
    sqdmulh v27.8h, v18.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v18.2d, v28.2d, v29.2d
    trn2 v19.2d, v28.2d, v29.2d
    add x2, x1, #3936
    ld1 { v24.16b }, [x2]
    add x2, x1, #3952
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v20.2d, v21.2d
    trn2 v29.2d, v20.2d, v21.2d
    sub v20.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v20.8h, v25.8h
    sqdmulh v27.8h, v20.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v20.2d, v28.2d, v29.2d
    trn2 v21.2d, v28.2d, v29.2d
    add x2, x1, #3968
    ld1 { v24.16b }, [x2]
    add x2, x1, #3984
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v22.2d, v23.2d
    trn2 v29.2d, v22.2d, v23.2d
    sub v22.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v22.8h, v25.8h
    sqdmulh v27.8h, v22.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v22.2d, v28.2d, v29.2d
    trn2 v23.2d, v28.2d, v29.2d
    sqdmulh v26.8h, v0.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v0.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v1.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v1.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v2.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v2.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v3.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v3.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v4.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v4.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v5.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v5.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v6.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v6.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v7.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v7.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v16.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v16.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v17.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v17.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v18.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v18.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v19.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v19.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v20.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v20.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v21.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v21.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v22.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v22.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v23.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v23.8h, v26.8h, v31.8h
    add x2, x1, #2176
    ld1 { v24.16b }, [x2]
    add x2, x1, #2192
    ld1 { v25.16b }, [x2]
    sub v29.8h, v1.8h, v0.8h
    add v0.8h, v0.8h, v1.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v1.8h, v27.8h, v26.8h
    add x2, x1, #2144
    ld1 { v24.16b }, [x2]
    add x2, x1, #2160
    ld1 { v25.16b }, [x2]
    sub v29.8h, v3.8h, v2.8h
    add v2.8h, v2.8h, v3.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v3.8h, v27.8h, v26.8h
    add x2, x1, #2112
    ld1 { v24.16b }, [x2]
    add x2, x1, #2128
    ld1 { v25.16b }, [x2]
    sub v29.8h, v5.8h, v4.8h
    add v4.8h, v4.8h, v5.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v5.8h, v27.8h, v26.8h
    add x2, x1, #2080
    ld1 { v24.16b }, [x2]
    add x2, x1, #2096
    ld1 { v25.16b }, [x2]
    sub v29.8h, v7.8h, v6.8h
    add v6.8h, v6.8h, v7.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v7.8h, v27.8h, v26.8h
    add x2, x1, #2048
    ld1 { v24.16b }, [x2]
    add x2, x1, #2064
    ld1 { v25.16b }, [x2]
    sub v29.8h, v17.8h, v16.8h
    add v16.8h, v16.8h, v17.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v17.8h, v27.8h, v26.8h
    add x2, x1, #2016
    ld1 { v24.16b }, [x2]
    add x2, x1, #2032
    ld1 { v25.16b }, [x2]
    sub v29.8h, v19.8h, v18.8h
    add v18.8h, v18.8h, v19.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v19.8h, v27.8h, v26.8h
    add x2, x1, #1984
    ld1 { v24.16b }, [x2]
    add x2, x1, #2000
    ld1 { v25.16b }, [x2]
    sub v29.8h, v21.8h, v20.8h
    add v20.8h, v20.8h, v21.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v21.8h, v27.8h, v26.8h
    add x2, x1, #1952
    ld1 { v24.16b }, [x2]
    add x2, x1, #1968
    ld1 { v25.16b }, [x2]
    sub v29.8h, v23.8h, v22.8h
    add v22.8h, v22.8h, v23.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v23.8h, v27.8h, v26.8h
    add x2, x1, #1664
    ld1 { v24.16b }, [x2]
    add x2, x1, #1680
    ld1 { v25.16b }, [x2]
    sub v29.8h, v2.8h, v0.8h
    add v0.8h, v0.8h, v2.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v2.8h, v27.8h, v26.8h
    sub v29.8h, v3.8h, v1.8h
    add v1.8h, v1.8h, v3.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v3.8h, v27.8h, v26.8h
    add x2, x1, #1632
    ld1 { v24.16b }, [x2]
    add x2, x1, #1648
    ld1 { v25.16b }, [x2]
    sub v29.8h, v6.8h, v4.8h
    add v4.8h, v4.8h, v6.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v6.8h, v27.8h, v26.8h
    sub v29.8h, v7.8h, v5.8h
    add v5.8h, v5.8h, v7.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v7.8h, v27.8h, v26.8h
    add x2, x1, #1600
    ld1 { v24.16b }, [x2]
    add x2, x1, #1616
    ld1 { v25.16b }, [x2]
    sub v29.8h, v18.8h, v16.8h
    add v16.8h, v16.8h, v18.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v18.8h, v27.8h, v26.8h
    sub v29.8h, v19.8h, v17.8h
    add v17.8h, v17.8h, v19.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v19.8h, v27.8h, v26.8h
    add x2, x1, #1568
    ld1 { v24.16b }, [x2]
    add x2, x1, #1584
    ld1 { v25.16b }, [x2]
    sub v29.8h, v22.8h, v20.8h
    add v20.8h, v20.8h, v22.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v22.8h, v27.8h, v26.8h
    sub v29.8h, v23.8h, v21.8h
    add v21.8h, v21.8h, v23.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v23.8h, v27.8h, v26.8h
    add x2, x1, #1408
    ld1 { v24.16b }, [x2]
    add x2, x1, #1424
    ld1 { v25.16b }, [x2]
    sub v29.8h, v4.8h, v0.8h
    add v0.8h, v0.8h, v4.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v4.8h, v27.8h, v26.8h
    sub v29.8h, v5.8h, v1.8h
    add v1.8h, v1.8h, v5.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v5.8h, v27.8h, v26.8h
    sub v29.8h, v6.8h, v2.8h
    add v2.8h, v2.8h, v6.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v6.8h, v27.8h, v26.8h
    sub v29.8h, v7.8h, v3.8h
    add v3.8h, v3.8h, v7.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v7.8h, v27.8h, v26.8h
    add x2, x1, #1376
    ld1 { v24.16b }, [x2]
    add x2, x1, #1392
    ld1 { v25.16b }, [x2]
    sub v29.8h, v20.8h, v16.8h
    add v16.8h, v16.8h, v20.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v20.8h, v27.8h, v26.8h
    sub v29.8h, v21.8h, v17.8h
    add v17.8h, v17.8h, v21.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v21.8h, v27.8h, v26.8h
    sub v29.8h, v22.8h, v18.8h
    add v18.8h, v18.8h, v22.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v22.8h, v27.8h, v26.8h
    sub v29.8h, v23.8h, v19.8h
    add v19.8h, v19.8h, v23.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v23.8h, v27.8h, v26.8h
    sqdmulh v26.8h, v0.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v0.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v1.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v1.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v2.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v2.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v3.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v3.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v4.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v4.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v5.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v5.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v6.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v6.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v7.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v7.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v16.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v16.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v17.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v17.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v18.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v18.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v19.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v19.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v20.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v20.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v21.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v21.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v22.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v22.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v23.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v23.8h, v26.8h, v31.8h
    add x2, x1, #1280
    ld1 { v24.16b }, [x2]
    add x2, x1, #1296
    ld1 { v25.16b }, [x2]
    sub v29.8h, v16.8h, v0.8h
    add v0.8h, v0.8h, v16.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v16.8h, v27.8h, v26.8h
    sub v29.8h, v17.8h, v1.8h
    add v1.8h, v1.8h, v17.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v17.8h, v27.8h, v26.8h
    sub v29.8h, v18.8h, v2.8h
    add v2.8h, v2.8h, v18.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v18.8h, v27.8h, v26.8h
    sub v29.8h, v19.8h, v3.8h
    add v3.8h, v3.8h, v19.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v19.8h, v27.8h, v26.8h
    sub v29.8h, v20.8h, v4.8h
    add v4.8h, v4.8h, v20.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v20.8h, v27.8h, v26.8h
    sub v29.8h, v21.8h, v5.8h
    add v5.8h, v5.8h, v21.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v21.8h, v27.8h, v26.8h
    sub v29.8h, v22.8h, v6.8h
    add v6.8h, v6.8h, v22.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v22.8h, v27.8h, v26.8h
    sub v29.8h, v23.8h, v7.8h
    add v7.8h, v7.8h, v23.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v23.8h, v27.8h, v26.8h
    mov x3, x0
    st1 { v0.8h }, [x3], #16
    st1 { v1.8h }, [x3], #16
    st1 { v2.8h }, [x3], #16
    st1 { v3.8h }, [x3], #16
    st1 { v4.8h }, [x3], #16
    st1 { v5.8h }, [x3], #16
    st1 { v6.8h }, [x3], #16
    st1 { v7.8h }, [x3], #16
    st1 { v16.8h }, [x3], #16
    st1 { v17.8h }, [x3], #16
    st1 { v18.8h }, [x3], #16
    st1 { v19.8h }, [x3], #16
    st1 { v20.8h }, [x3], #16
    st1 { v21.8h }, [x3], #16
    st1 { v22.8h }, [x3], #16
    st1 { v23.8h }, [x3], #16
    add x3, x0, #256
    ld1 { v0.8h }, [x3], #16
    ld1 { v1.8h }, [x3], #16
    ld1 { v2.8h }, [x3], #16
    ld1 { v3.8h }, [x3], #16
    ld1 { v4.8h }, [x3], #16
    ld1 { v5.8h }, [x3], #16
    ld1 { v6.8h }, [x3], #16
    ld1 { v7.8h }, [x3], #16
    ld1 { v16.8h }, [x3], #16
    ld1 { v17.8h }, [x3], #16
    ld1 { v18.8h }, [x3], #16
    ld1 { v19.8h }, [x3], #16
    ld1 { v20.8h }, [x3], #16
    ld1 { v21.8h }, [x3], #16
    ld1 { v22.8h }, [x3], #16
    ld1 { v23.8h }, [x3], #16
    add x2, x1, #3488
    ld1 { v24.16b }, [x2]
    add x2, x1, #3504
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v0.4s, v1.4s
    trn2 v29.4s, v0.4s, v1.4s
    sub v0.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v0.8h, v25.8h
    sqdmulh v27.8h, v0.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v0.4s, v28.4s, v29.4s
    trn2 v1.4s, v28.4s, v29.4s
    add x2, x1, #3520
    ld1 { v24.16b }, [x2]
    add x2, x1, #3536
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v2.4s, v3.4s
    trn2 v29.4s, v2.4s, v3.4s
    sub v2.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v2.8h, v25.8h
    sqdmulh v27.8h, v2.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v2.4s, v28.4s, v29.4s
    trn2 v3.4s, v28.4s, v29.4s
    add x2, x1, #3552
    ld1 { v24.16b }, [x2]
    add x2, x1, #3568
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v4.4s, v5.4s
    trn2 v29.4s, v4.4s, v5.4s
    sub v4.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v4.8h, v25.8h
    sqdmulh v27.8h, v4.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v4.4s, v28.4s, v29.4s
    trn2 v5.4s, v28.4s, v29.4s
    add x2, x1, #3584
    ld1 { v24.16b }, [x2]
    add x2, x1, #3600
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v6.4s, v7.4s
    trn2 v29.4s, v6.4s, v7.4s
    sub v6.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v6.8h, v25.8h
    sqdmulh v27.8h, v6.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v6.4s, v28.4s, v29.4s
    trn2 v7.4s, v28.4s, v29.4s
    add x2, x1, #3616
    ld1 { v24.16b }, [x2]
    add x2, x1, #3632
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v16.4s, v17.4s
    trn2 v29.4s, v16.4s, v17.4s
    sub v16.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v16.8h, v25.8h
    sqdmulh v27.8h, v16.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v16.4s, v28.4s, v29.4s
    trn2 v17.4s, v28.4s, v29.4s
    add x2, x1, #3648
    ld1 { v24.16b }, [x2]
    add x2, x1, #3664
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v18.4s, v19.4s
    trn2 v29.4s, v18.4s, v19.4s
    sub v18.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v18.8h, v25.8h
    sqdmulh v27.8h, v18.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v18.4s, v28.4s, v29.4s
    trn2 v19.4s, v28.4s, v29.4s
    add x2, x1, #3680
    ld1 { v24.16b }, [x2]
    add x2, x1, #3696
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v20.4s, v21.4s
    trn2 v29.4s, v20.4s, v21.4s
    sub v20.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v20.8h, v25.8h
    sqdmulh v27.8h, v20.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v20.4s, v28.4s, v29.4s
    trn2 v21.4s, v28.4s, v29.4s
    add x2, x1, #3712
    ld1 { v24.16b }, [x2]
    add x2, x1, #3728
    ld1 { v25.16b }, [x2]
    trn1 v28.4s, v22.4s, v23.4s
    trn2 v29.4s, v22.4s, v23.4s
    sub v22.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v22.8h, v25.8h
    sqdmulh v27.8h, v22.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v22.4s, v28.4s, v29.4s
    trn2 v23.4s, v28.4s, v29.4s
    add x2, x1, #4000
    ld1 { v24.16b }, [x2]
    add x2, x1, #4016
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v0.2d, v1.2d
    trn2 v29.2d, v0.2d, v1.2d
    sub v0.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v0.8h, v25.8h
    sqdmulh v27.8h, v0.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v0.2d, v28.2d, v29.2d
    trn2 v1.2d, v28.2d, v29.2d
    add x2, x1, #4032
    ld1 { v24.16b }, [x2]
    add x2, x1, #4048
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v2.2d, v3.2d
    trn2 v29.2d, v2.2d, v3.2d
    sub v2.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v2.8h, v25.8h
    sqdmulh v27.8h, v2.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v2.2d, v28.2d, v29.2d
    trn2 v3.2d, v28.2d, v29.2d
    add x2, x1, #4064
    ld1 { v24.16b }, [x2]
    add x2, x1, #4080
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v4.2d, v5.2d
    trn2 v29.2d, v4.2d, v5.2d
    sub v4.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v4.8h, v25.8h
    sqdmulh v27.8h, v4.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v4.2d, v28.2d, v29.2d
    trn2 v5.2d, v28.2d, v29.2d
    add x2, x1, #4096
    ld1 { v24.16b }, [x2]
    add x2, x1, #4096
    add x2, x2, #16
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v6.2d, v7.2d
    trn2 v29.2d, v6.2d, v7.2d
    sub v6.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v6.8h, v25.8h
    sqdmulh v27.8h, v6.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v6.2d, v28.2d, v29.2d
    trn2 v7.2d, v28.2d, v29.2d
    add x2, x1, #4096
    add x2, x2, #32
    ld1 { v24.16b }, [x2]
    add x2, x1, #4096
    add x2, x2, #48
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v16.2d, v17.2d
    trn2 v29.2d, v16.2d, v17.2d
    sub v16.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v16.8h, v25.8h
    sqdmulh v27.8h, v16.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v16.2d, v28.2d, v29.2d
    trn2 v17.2d, v28.2d, v29.2d
    add x2, x1, #4096
    add x2, x2, #64
    ld1 { v24.16b }, [x2]
    add x2, x1, #4096
    add x2, x2, #80
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v18.2d, v19.2d
    trn2 v29.2d, v18.2d, v19.2d
    sub v18.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v18.8h, v25.8h
    sqdmulh v27.8h, v18.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v18.2d, v28.2d, v29.2d
    trn2 v19.2d, v28.2d, v29.2d
    add x2, x1, #4096
    add x2, x2, #96
    ld1 { v24.16b }, [x2]
    add x2, x1, #4096
    add x2, x2, #112
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v20.2d, v21.2d
    trn2 v29.2d, v20.2d, v21.2d
    sub v20.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v20.8h, v25.8h
    sqdmulh v27.8h, v20.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v20.2d, v28.2d, v29.2d
    trn2 v21.2d, v28.2d, v29.2d
    add x2, x1, #4096
    add x2, x2, #128
    ld1 { v24.16b }, [x2]
    add x2, x1, #4096
    add x2, x2, #144
    ld1 { v25.16b }, [x2]
    trn1 v28.2d, v22.2d, v23.2d
    trn2 v29.2d, v22.2d, v23.2d
    sub v22.8h, v29.8h, v28.8h
    add v28.8h, v28.8h, v29.8h
    mul v26.8h, v22.8h, v25.8h
    sqdmulh v27.8h, v22.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v29.8h, v27.8h, v26.8h
    trn1 v22.2d, v28.2d, v29.2d
    trn2 v23.2d, v28.2d, v29.2d
    sqdmulh v26.8h, v0.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v0.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v1.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v1.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v2.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v2.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v3.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v3.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v4.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v4.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v5.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v5.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v6.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v6.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v7.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v7.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v16.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v16.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v17.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v17.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v18.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v18.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v19.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v19.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v20.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v20.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v21.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v21.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v22.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v22.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v23.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v23.8h, v26.8h, v31.8h
    add x2, x1, #1920
    ld1 { v24.16b }, [x2]
    add x2, x1, #1936
    ld1 { v25.16b }, [x2]
    sub v29.8h, v1.8h, v0.8h
    add v0.8h, v0.8h, v1.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v1.8h, v27.8h, v26.8h
    add x2, x1, #1888
    ld1 { v24.16b }, [x2]
    add x2, x1, #1904
    ld1 { v25.16b }, [x2]
    sub v29.8h, v3.8h, v2.8h
    add v2.8h, v2.8h, v3.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v3.8h, v27.8h, v26.8h
    add x2, x1, #1856
    ld1 { v24.16b }, [x2]
    add x2, x1, #1872
    ld1 { v25.16b }, [x2]
    sub v29.8h, v5.8h, v4.8h
    add v4.8h, v4.8h, v5.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v5.8h, v27.8h, v26.8h
    add x2, x1, #1824
    ld1 { v24.16b }, [x2]
    add x2, x1, #1840
    ld1 { v25.16b }, [x2]
    sub v29.8h, v7.8h, v6.8h
    add v6.8h, v6.8h, v7.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v7.8h, v27.8h, v26.8h
    add x2, x1, #1792
    ld1 { v24.16b }, [x2]
    add x2, x1, #1808
    ld1 { v25.16b }, [x2]
    sub v29.8h, v17.8h, v16.8h
    add v16.8h, v16.8h, v17.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v17.8h, v27.8h, v26.8h
    add x2, x1, #1760
    ld1 { v24.16b }, [x2]
    add x2, x1, #1776
    ld1 { v25.16b }, [x2]
    sub v29.8h, v19.8h, v18.8h
    add v18.8h, v18.8h, v19.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v19.8h, v27.8h, v26.8h
    add x2, x1, #1728
    ld1 { v24.16b }, [x2]
    add x2, x1, #1744
    ld1 { v25.16b }, [x2]
    sub v29.8h, v21.8h, v20.8h
    add v20.8h, v20.8h, v21.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v21.8h, v27.8h, v26.8h
    add x2, x1, #1696
    ld1 { v24.16b }, [x2]
    add x2, x1, #1712
    ld1 { v25.16b }, [x2]
    sub v29.8h, v23.8h, v22.8h
    add v22.8h, v22.8h, v23.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v23.8h, v27.8h, v26.8h
    add x2, x1, #1536
    ld1 { v24.16b }, [x2]
    add x2, x1, #1552
    ld1 { v25.16b }, [x2]
    sub v29.8h, v2.8h, v0.8h
    add v0.8h, v0.8h, v2.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v2.8h, v27.8h, v26.8h
    sub v29.8h, v3.8h, v1.8h
    add v1.8h, v1.8h, v3.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v3.8h, v27.8h, v26.8h
    add x2, x1, #1504
    ld1 { v24.16b }, [x2]
    add x2, x1, #1520
    ld1 { v25.16b }, [x2]
    sub v29.8h, v6.8h, v4.8h
    add v4.8h, v4.8h, v6.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v6.8h, v27.8h, v26.8h
    sub v29.8h, v7.8h, v5.8h
    add v5.8h, v5.8h, v7.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v7.8h, v27.8h, v26.8h
    add x2, x1, #1472
    ld1 { v24.16b }, [x2]
    add x2, x1, #1488
    ld1 { v25.16b }, [x2]
    sub v29.8h, v18.8h, v16.8h
    add v16.8h, v16.8h, v18.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v18.8h, v27.8h, v26.8h
    sub v29.8h, v19.8h, v17.8h
    add v17.8h, v17.8h, v19.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v19.8h, v27.8h, v26.8h
    add x2, x1, #1440
    ld1 { v24.16b }, [x2]
    add x2, x1, #1456
    ld1 { v25.16b }, [x2]
    sub v29.8h, v22.8h, v20.8h
    add v20.8h, v20.8h, v22.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v22.8h, v27.8h, v26.8h
    sub v29.8h, v23.8h, v21.8h
    add v21.8h, v21.8h, v23.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v23.8h, v27.8h, v26.8h
    add x2, x1, #1344
    ld1 { v24.16b }, [x2]
    add x2, x1, #1360
    ld1 { v25.16b }, [x2]
    sub v29.8h, v4.8h, v0.8h
    add v0.8h, v0.8h, v4.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v4.8h, v27.8h, v26.8h
    sub v29.8h, v5.8h, v1.8h
    add v1.8h, v1.8h, v5.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v5.8h, v27.8h, v26.8h
    sub v29.8h, v6.8h, v2.8h
    add v2.8h, v2.8h, v6.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v6.8h, v27.8h, v26.8h
    sub v29.8h, v7.8h, v3.8h
    add v3.8h, v3.8h, v7.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v7.8h, v27.8h, v26.8h
    add x2, x1, #1312
    ld1 { v24.16b }, [x2]
    add x2, x1, #1328
    ld1 { v25.16b }, [x2]
    sub v29.8h, v20.8h, v16.8h
    add v16.8h, v16.8h, v20.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v20.8h, v27.8h, v26.8h
    sub v29.8h, v21.8h, v17.8h
    add v17.8h, v17.8h, v21.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v21.8h, v27.8h, v26.8h
    sub v29.8h, v22.8h, v18.8h
    add v18.8h, v18.8h, v22.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v22.8h, v27.8h, v26.8h
    sub v29.8h, v23.8h, v19.8h
    add v19.8h, v19.8h, v23.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v23.8h, v27.8h, v26.8h
    sqdmulh v26.8h, v0.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v0.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v1.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v1.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v2.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v2.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v3.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v3.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v4.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v4.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v5.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v5.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v6.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v6.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v7.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v7.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v16.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v16.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v17.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v17.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v18.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v18.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v19.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v19.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v20.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v20.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v21.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v21.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v22.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v22.8h, v26.8h, v31.8h
    sqdmulh v26.8h, v23.8h, v30.8h
    srshr v26.8h, v26.8h, #11
    mls v23.8h, v26.8h, v31.8h
    add x2, x1, #1248
    ld1 { v24.16b }, [x2]
    add x2, x1, #1264
    ld1 { v25.16b }, [x2]
    sub v29.8h, v16.8h, v0.8h
    add v0.8h, v0.8h, v16.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v16.8h, v27.8h, v26.8h
    sub v29.8h, v17.8h, v1.8h
    add v1.8h, v1.8h, v17.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v17.8h, v27.8h, v26.8h
    sub v29.8h, v18.8h, v2.8h
    add v2.8h, v2.8h, v18.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v18.8h, v27.8h, v26.8h
    sub v29.8h, v19.8h, v3.8h
    add v3.8h, v3.8h, v19.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v19.8h, v27.8h, v26.8h
    sub v29.8h, v20.8h, v4.8h
    add v4.8h, v4.8h, v20.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v20.8h, v27.8h, v26.8h
    sub v29.8h, v21.8h, v5.8h
    add v5.8h, v5.8h, v21.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v21.8h, v27.8h, v26.8h
    sub v29.8h, v22.8h, v6.8h
    add v6.8h, v6.8h, v22.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v22.8h, v27.8h, v26.8h
    sub v29.8h, v23.8h, v7.8h
    add v7.8h, v7.8h, v23.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v23.8h, v27.8h, v26.8h
    add x2, x1, #1216
    ld1 { v24.16b }, [x2]
    add x2, x1, #1232
    ld1 { v25.16b }, [x2]
    add x2, x1, #192
    ld1 { v30.16b }, [x2]
    mov x3, x0
    add x4, x0, #256
    ld1 { v28.8h }, [x3]
    sub v29.8h, v0.8h, v28.8h
    add v28.8h, v28.8h, v0.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v0.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v0.8h, v30.8h
    sqdmulh v27.8h, v0.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v0.8h, v27.8h, v26.8h
    sshr v26.8h, v0.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v0.8h, v0.8h, v26.8h
    st1 { v0.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v1.8h, v28.8h
    add v28.8h, v28.8h, v1.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v1.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v1.8h, v30.8h
    sqdmulh v27.8h, v1.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v1.8h, v27.8h, v26.8h
    sshr v26.8h, v1.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v1.8h, v1.8h, v26.8h
    st1 { v1.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v2.8h, v28.8h
    add v28.8h, v28.8h, v2.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v2.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v2.8h, v30.8h
    sqdmulh v27.8h, v2.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v2.8h, v27.8h, v26.8h
    sshr v26.8h, v2.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v2.8h, v2.8h, v26.8h
    st1 { v2.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v3.8h, v28.8h
    add v28.8h, v28.8h, v3.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v3.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v3.8h, v30.8h
    sqdmulh v27.8h, v3.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v3.8h, v27.8h, v26.8h
    sshr v26.8h, v3.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v3.8h, v3.8h, v26.8h
    st1 { v3.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v4.8h, v28.8h
    add v28.8h, v28.8h, v4.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v4.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v4.8h, v30.8h
    sqdmulh v27.8h, v4.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v4.8h, v27.8h, v26.8h
    sshr v26.8h, v4.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v4.8h, v4.8h, v26.8h
    st1 { v4.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v5.8h, v28.8h
    add v28.8h, v28.8h, v5.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v5.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v5.8h, v30.8h
    sqdmulh v27.8h, v5.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v5.8h, v27.8h, v26.8h
    sshr v26.8h, v5.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v5.8h, v5.8h, v26.8h
    st1 { v5.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v6.8h, v28.8h
    add v28.8h, v28.8h, v6.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v6.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v6.8h, v30.8h
    sqdmulh v27.8h, v6.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v6.8h, v27.8h, v26.8h
    sshr v26.8h, v6.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v6.8h, v6.8h, v26.8h
    st1 { v6.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v7.8h, v28.8h
    add v28.8h, v28.8h, v7.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v7.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v7.8h, v30.8h
    sqdmulh v27.8h, v7.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v7.8h, v27.8h, v26.8h
    sshr v26.8h, v7.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v7.8h, v7.8h, v26.8h
    st1 { v7.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v16.8h, v28.8h
    add v28.8h, v28.8h, v16.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v16.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v16.8h, v30.8h
    sqdmulh v27.8h, v16.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v16.8h, v27.8h, v26.8h
    sshr v26.8h, v16.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v16.8h, v16.8h, v26.8h
    st1 { v16.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v17.8h, v28.8h
    add v28.8h, v28.8h, v17.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v17.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v17.8h, v30.8h
    sqdmulh v27.8h, v17.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v17.8h, v27.8h, v26.8h
    sshr v26.8h, v17.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v17.8h, v17.8h, v26.8h
    st1 { v17.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v18.8h, v28.8h
    add v28.8h, v28.8h, v18.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v18.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v18.8h, v30.8h
    sqdmulh v27.8h, v18.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v18.8h, v27.8h, v26.8h
    sshr v26.8h, v18.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v18.8h, v18.8h, v26.8h
    st1 { v18.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v19.8h, v28.8h
    add v28.8h, v28.8h, v19.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v19.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v19.8h, v30.8h
    sqdmulh v27.8h, v19.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v19.8h, v27.8h, v26.8h
    sshr v26.8h, v19.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v19.8h, v19.8h, v26.8h
    st1 { v19.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v20.8h, v28.8h
    add v28.8h, v28.8h, v20.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v20.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v20.8h, v30.8h
    sqdmulh v27.8h, v20.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v20.8h, v27.8h, v26.8h
    sshr v26.8h, v20.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v20.8h, v20.8h, v26.8h
    st1 { v20.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v21.8h, v28.8h
    add v28.8h, v28.8h, v21.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v21.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v21.8h, v30.8h
    sqdmulh v27.8h, v21.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v21.8h, v27.8h, v26.8h
    sshr v26.8h, v21.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v21.8h, v21.8h, v26.8h
    st1 { v21.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v22.8h, v28.8h
    add v28.8h, v28.8h, v22.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v22.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v22.8h, v30.8h
    sqdmulh v27.8h, v22.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v22.8h, v27.8h, v26.8h
    sshr v26.8h, v22.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v22.8h, v22.8h, v26.8h
    st1 { v22.8h }, [x4], #16
    ld1 { v28.8h }, [x3]
    sub v29.8h, v23.8h, v28.8h
    add v28.8h, v28.8h, v23.8h
    mul v26.8h, v29.8h, v25.8h
    sqdmulh v27.8h, v29.8h, v24.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v23.8h, v27.8h, v26.8h
    mul v26.8h, v28.8h, v30.8h
    sqdmulh v27.8h, v28.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v28.8h, v27.8h, v26.8h
    sshr v26.8h, v28.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v28.8h, v28.8h, v26.8h
    st1 { v28.8h }, [x3], #16
    mul v26.8h, v23.8h, v30.8h
    sqdmulh v27.8h, v23.8h, v30.8h
    sqdmulh v26.8h, v26.8h, v31.8h
    shsub v23.8h, v27.8h, v26.8h
    sshr v26.8h, v23.8h, #15
    and v26.16b, v26.16b, v31.16b
    add v23.8h, v23.8h, v26.8h
    st1 { v23.8h }, [x4], #16
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v3.16b, v3.16b, v3.16b
    eor v4.16b, v4.16b, v4.16b
    eor v5.16b, v5.16b, v5.16b
    eor v6.16b, v6.16b, v6.16b
    eor v7.16b, v7.16b, v7.16b
    eor v16.16b, v16.16b, v16.16b
    eor v17.16b, v17.16b, v17.16b
    eor v18.16b, v18.16b, v18.16b
    eor v19.16b, v19.16b, v19.16b
    eor v20.16b, v20.16b, v20.16b
    eor v21.16b, v21.16b, v21.16b
    eor v22.16b, v22.16b, v22.16b
    eor v23.16b, v23.16b, v23.16b
    eor v24.16b, v24.16b, v24.16b
    eor v25.16b, v25.16b, v25.16b
    eor v26.16b, v26.16b, v26.16b
    eor v27.16b, v27.16b, v27.16b
    eor v28.16b, v28.16b, v28.16b
    eor v29.16b, v29.16b, v29.16b
    eor v30.16b, v30.16b, v30.16b
    eor v31.16b, v31.16b, v31.16b
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    mov x4, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_invntt_arm64)

OHQC_OML_FUNC_START(ohqc_oml_polyvec_basemul_acc_arm64)
    ld1 { v31.16b }, [x4]
    add x5, x4, #64
    ld1 { v30.16b }, [x5]
    add x5, x4, #256
    ld1 { v29.16b }, [x5]
    add x5, x4, #320
    ld1 { v28.16b }, [x5]
    add x6, x4, #4096
    add x6, x6, #160
    mov x7, #16
.Lbm_arm_blk:
    ld1 { v26.8h, v27.8h }, [x6], #32
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v3.16b, v3.16b, v3.16b
    cbz x3, .Lbm_arm_store
    mov x8, x1
    mov x9, x2
    mov x10, x3
.Lbm_arm_k:
    ld1 { v16.8h, v17.8h }, [x8]
    add x8, x8, #512
    uzp1 v23.8h, v16.8h, v17.8h
    uzp2 v22.8h, v16.8h, v17.8h
    ld1 { v16.8h, v17.8h }, [x9]
    add x9, x9, #512
    uzp1 v21.8h, v16.8h, v17.8h
    uzp2 v20.8h, v16.8h, v17.8h
    mul v16.8h, v20.8h, v27.8h
    sqdmulh v17.8h, v20.8h, v26.8h
    sqdmulh v16.8h, v16.8h, v31.8h
    shsub v18.8h, v17.8h, v16.8h
    smlal v0.4s, v23.4h, v21.4h
    smlal2 v1.4s, v23.8h, v21.8h
    smlal v0.4s, v22.4h, v18.4h
    smlal2 v1.4s, v22.8h, v18.8h
    smlal v2.4s, v23.4h, v20.4h
    smlal2 v3.4s, v23.8h, v20.8h
    smlal v2.4s, v22.4h, v21.4h
    smlal2 v3.4s, v22.8h, v21.8h
    subs x10, x10, #1
    b.ne .Lbm_arm_k
.Lbm_arm_store:
    uzp1 v16.8h, v0.8h, v1.8h
    mul v16.8h, v16.8h, v30.8h
    smlsl v0.4s, v16.4h, v31.4h
    smlsl2 v1.4s, v16.8h, v31.8h
    uzp2 v25.8h, v0.8h, v1.8h
    mul v16.8h, v25.8h, v28.8h
    sqdmulh v17.8h, v25.8h, v29.8h
    sqdmulh v16.8h, v16.8h, v31.8h
    shsub v25.8h, v17.8h, v16.8h
    sshr v16.8h, v25.8h, #15
    and v16.16b, v16.16b, v31.16b
    add v25.8h, v25.8h, v16.8h
    uzp1 v16.8h, v2.8h, v3.8h
    mul v16.8h, v16.8h, v30.8h
    smlsl v2.4s, v16.4h, v31.4h
    smlsl2 v3.4s, v16.8h, v31.8h
    uzp2 v24.8h, v2.8h, v3.8h
    mul v16.8h, v24.8h, v28.8h
    sqdmulh v17.8h, v24.8h, v29.8h
    sqdmulh v16.8h, v16.8h, v31.8h
    shsub v24.8h, v17.8h, v16.8h
    sshr v16.8h, v24.8h, #15
    and v16.16b, v16.16b, v31.16b
    add v24.8h, v24.8h, v16.8h
    zip1 v18.8h, v25.8h, v24.8h
    zip2 v19.8h, v25.8h, v24.8h
    st1 { v18.8h, v19.8h }, [x0], #32
    add x1, x1, #32
    add x2, x2, #32
    subs x7, x7, #1
    b.ne .Lbm_arm_blk
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v3.16b, v3.16b, v3.16b
    eor v16.16b, v16.16b, v16.16b
    eor v17.16b, v17.16b, v17.16b
    eor v18.16b, v18.16b, v18.16b
    eor v19.16b, v19.16b, v19.16b
    eor v20.16b, v20.16b, v20.16b
    eor v21.16b, v21.16b, v21.16b
    eor v22.16b, v22.16b, v22.16b
    eor v23.16b, v23.16b, v23.16b
    eor v24.16b, v24.16b, v24.16b
    eor v25.16b, v25.16b, v25.16b
    eor v26.16b, v26.16b, v26.16b
    eor v27.16b, v27.16b, v27.16b
    eor v28.16b, v28.16b, v28.16b
    eor v29.16b, v29.16b, v29.16b
    eor v30.16b, v30.16b, v30.16b
    eor v31.16b, v31.16b, v31.16b
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    mov x4, xzr
    mov x5, xzr
    mov x6, xzr
    mov x7, xzr
    mov x8, xzr
    mov x9, xzr
    mov x10, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_polyvec_basemul_acc_arm64)

OHQC_OML_FUNC_START(ohqc_oml_poly_normalize_arm64)
    ld1 { v31.16b }, [x1]
    add x2, x1, #128
    ld1 { v30.16b }, [x2]
    mov x3, #8
.Lnorm_arm_loop:
    ld1 { v0.8h, v1.8h, v2.8h, v3.8h }, [x0]
    sqdmulh v4.8h, v0.8h, v30.8h
    srshr v4.8h, v4.8h, #11
    mls v0.8h, v4.8h, v31.8h
    sshr v4.8h, v0.8h, #15
    and v4.16b, v4.16b, v31.16b
    add v0.8h, v0.8h, v4.8h
    sqdmulh v4.8h, v1.8h, v30.8h
    srshr v4.8h, v4.8h, #11
    mls v1.8h, v4.8h, v31.8h
    sshr v4.8h, v1.8h, #15
    and v4.16b, v4.16b, v31.16b
    add v1.8h, v1.8h, v4.8h
    sqdmulh v4.8h, v2.8h, v30.8h
    srshr v4.8h, v4.8h, #11
    mls v2.8h, v4.8h, v31.8h
    sshr v4.8h, v2.8h, #15
    and v4.16b, v4.16b, v31.16b
    add v2.8h, v2.8h, v4.8h
    sqdmulh v4.8h, v3.8h, v30.8h
    srshr v4.8h, v4.8h, #11
    mls v3.8h, v4.8h, v31.8h
    sshr v4.8h, v3.8h, #15
    and v4.16b, v4.16b, v31.16b
    add v3.8h, v3.8h, v4.8h
    st1 { v0.8h, v1.8h, v2.8h, v3.8h }, [x0], #64
    subs x3, x3, #1
    b.ne .Lnorm_arm_loop
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v3.16b, v3.16b, v3.16b
    eor v4.16b, v4.16b, v4.16b
    eor v30.16b, v30.16b, v30.16b
    eor v31.16b, v31.16b, v31.16b
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_poly_normalize_arm64)

OHQC_OML_FUNC_START(ohqc_oml_cbd2_arm64)
    ld1 { v31.16b }, [x2]
    add x3, x2, #448
    ld1 { v30.16b }, [x3]
    add x3, x2, #512
    ld1 { v29.16b }, [x3]
    mov x4, #8
.Lcbd2_arm_loop:
    ld1 { v0.16b }, [x1], #16
    ushr v1.16b, v0.16b, #1
    and v0.16b, v0.16b, v30.16b
    and v1.16b, v1.16b, v30.16b
    add v0.16b, v0.16b, v1.16b
    and v1.16b, v0.16b, v29.16b
    ushr v2.16b, v0.16b, #2
    and v2.16b, v2.16b, v29.16b
    sub v1.16b, v1.16b, v2.16b
    ushr v2.16b, v0.16b, #4
    and v2.16b, v2.16b, v29.16b
    ushr v3.16b, v0.16b, #6
    and v3.16b, v3.16b, v29.16b
    sub v2.16b, v2.16b, v3.16b
    zip1 v3.16b, v1.16b, v2.16b
    zip2 v4.16b, v1.16b, v2.16b
    sshll v16.8h, v3.8b, #0
    sshll2 v17.8h, v3.16b, #0
    sshll v18.8h, v4.8b, #0
    sshll2 v19.8h, v4.16b, #0
    sshr v5.8h, v16.8h, #15
    and v5.16b, v5.16b, v31.16b
    add v16.8h, v16.8h, v5.8h
    sshr v5.8h, v17.8h, #15
    and v5.16b, v5.16b, v31.16b
    add v17.8h, v17.8h, v5.8h
    sshr v5.8h, v18.8h, #15
    and v5.16b, v5.16b, v31.16b
    add v18.8h, v18.8h, v5.8h
    sshr v5.8h, v19.8h, #15
    and v5.16b, v5.16b, v31.16b
    add v19.8h, v19.8h, v5.8h
    st1 { v16.8h, v17.8h, v18.8h, v19.8h }, [x0], #64
    subs x4, x4, #1
    b.ne .Lcbd2_arm_loop
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v3.16b, v3.16b, v3.16b
    eor v4.16b, v4.16b, v4.16b
    eor v5.16b, v5.16b, v5.16b
    eor v16.16b, v16.16b, v16.16b
    eor v17.16b, v17.16b, v17.16b
    eor v18.16b, v18.16b, v18.16b
    eor v19.16b, v19.16b, v19.16b
    eor v29.16b, v29.16b, v29.16b
    eor v30.16b, v30.16b, v30.16b
    eor v31.16b, v31.16b, v31.16b
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    mov x4, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_cbd2_arm64)

OHQC_OML_FUNC_START(ohqc_oml_encode12_arm64)
    add x3, x2, #640
    ld1 { v31.16b }, [x3]
    add x3, x2, #704
    ld1 { v30.16b }, [x3]
    add x3, x2, #832
    ld1 { v29.16b }, [x3]
    eor v28.16b, v28.16b, v28.16b
    mov x4, #8
.Lenc12_arm_loop:
    ld1 { v0.16b, v1.16b, v2.16b, v3.16b }, [x1], #64
    ushr v4.4s, v0.4s, #4
    and v0.16b, v0.16b, v31.16b
    and v4.16b, v4.16b, v30.16b
    orr v0.16b, v0.16b, v4.16b
    tbl v0.16b, { v0.16b }, v29.16b
    ushr v4.4s, v1.4s, #4
    and v1.16b, v1.16b, v31.16b
    and v4.16b, v4.16b, v30.16b
    orr v1.16b, v1.16b, v4.16b
    tbl v1.16b, { v1.16b }, v29.16b
    ushr v4.4s, v2.4s, #4
    and v2.16b, v2.16b, v31.16b
    and v4.16b, v4.16b, v30.16b
    orr v2.16b, v2.16b, v4.16b
    tbl v2.16b, { v2.16b }, v29.16b
    ushr v4.4s, v3.4s, #4
    and v3.16b, v3.16b, v31.16b
    and v4.16b, v4.16b, v30.16b
    orr v3.16b, v3.16b, v4.16b
    tbl v3.16b, { v3.16b }, v29.16b
    ext v16.16b, v28.16b, v1.16b, #4
    orr v16.16b, v0.16b, v16.16b
    ext v17.16b, v1.16b, v28.16b, #4
    ext v18.16b, v28.16b, v2.16b, #8
    orr v17.16b, v17.16b, v18.16b
    ext v18.16b, v2.16b, v28.16b, #8
    ext v19.16b, v28.16b, v3.16b, #12
    orr v18.16b, v18.16b, v19.16b
    st1 { v16.16b, v17.16b, v18.16b }, [x0], #48
    subs x4, x4, #1
    b.ne .Lenc12_arm_loop
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v3.16b, v3.16b, v3.16b
    eor v4.16b, v4.16b, v4.16b
    eor v16.16b, v16.16b, v16.16b
    eor v17.16b, v17.16b, v17.16b
    eor v18.16b, v18.16b, v18.16b
    eor v19.16b, v19.16b, v19.16b
    eor v28.16b, v28.16b, v28.16b
    eor v29.16b, v29.16b, v29.16b
    eor v30.16b, v30.16b, v30.16b
    eor v31.16b, v31.16b, v31.16b
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    mov x4, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_encode12_arm64)

OHQC_OML_FUNC_START(ohqc_oml_decode12_check_arm64)
    add x3, x2, #896
    ld1 { v31.16b }, [x3]
    add x3, x2, #640
    ld1 { v30.16b }, [x3]
    add x3, x2, #768
    ld1 { v29.16b }, [x3]
    add x3, x2, #384
    ld1 { v28.16b }, [x3]
    eor v27.16b, v27.16b, v27.16b
    mov x4, #8
.Ldec12_arm_loop:
    ld1 { v0.16b, v1.16b, v2.16b }, [x1], #48
    mov v16.16b, v0.16b
    ext v17.16b, v0.16b, v1.16b, #12
    ext v18.16b, v1.16b, v2.16b, #8
    ext v19.16b, v2.16b, v2.16b, #4
    tbl v16.16b, { v16.16b }, v31.16b
    ushr v20.4s, v16.4s, #4
    and v16.16b, v16.16b, v30.16b
    and v20.16b, v20.16b, v29.16b
    orr v16.16b, v16.16b, v20.16b
    uqsub v20.8h, v16.8h, v28.8h
    orr v27.16b, v27.16b, v20.16b
    tbl v17.16b, { v17.16b }, v31.16b
    ushr v20.4s, v17.4s, #4
    and v17.16b, v17.16b, v30.16b
    and v20.16b, v20.16b, v29.16b
    orr v17.16b, v17.16b, v20.16b
    uqsub v20.8h, v17.8h, v28.8h
    orr v27.16b, v27.16b, v20.16b
    tbl v18.16b, { v18.16b }, v31.16b
    ushr v20.4s, v18.4s, #4
    and v18.16b, v18.16b, v30.16b
    and v20.16b, v20.16b, v29.16b
    orr v18.16b, v18.16b, v20.16b
    uqsub v20.8h, v18.8h, v28.8h
    orr v27.16b, v27.16b, v20.16b
    tbl v19.16b, { v19.16b }, v31.16b
    ushr v20.4s, v19.4s, #4
    and v19.16b, v19.16b, v30.16b
    and v20.16b, v20.16b, v29.16b
    orr v19.16b, v19.16b, v20.16b
    uqsub v20.8h, v19.8h, v28.8h
    orr v27.16b, v27.16b, v20.16b
    st1 { v16.8h, v17.8h, v18.8h, v19.8h }, [x0], #64
    subs x4, x4, #1
    b.ne .Ldec12_arm_loop
    umaxv h26, v27.8h
    umov w0, v26.h[0]
    cmp w0, #0
    cset w0, eq
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v16.16b, v16.16b, v16.16b
    eor v17.16b, v17.16b, v17.16b
    eor v18.16b, v18.16b, v18.16b
    eor v19.16b, v19.16b, v19.16b
    eor v20.16b, v20.16b, v20.16b
    eor v26.16b, v26.16b, v26.16b
    eor v27.16b, v27.16b, v27.16b
    eor v28.16b, v28.16b, v28.16b
    eor v29.16b, v29.16b, v29.16b
    eor v30.16b, v30.16b, v30.16b
    eor v31.16b, v31.16b, v31.16b
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    mov x4, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_decode12_check_arm64)

OHQC_OML_FUNC_START(ohqc_oml_keccak_f1600_x2_arm64)
    sub sp, sp, #64
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x3, x0
    ld1 { v0.2d, v1.2d, v2.2d, v3.2d }, [x3], #64
    ld1 { v4.2d, v5.2d, v6.2d, v7.2d }, [x3], #64
    ld1 { v8.2d, v9.2d, v10.2d, v11.2d }, [x3], #64
    ld1 { v12.2d, v13.2d, v14.2d, v15.2d }, [x3], #64
    ld1 { v16.2d, v17.2d, v18.2d, v19.2d }, [x3], #64
    ld1 { v20.2d, v21.2d, v22.2d, v23.2d }, [x3], #64
    ld1 { v24.2d }, [x3]
    mov x2, #24
.Loml_k2_arm_loop:
    eor v25.16b, v0.16b, v5.16b
    eor v30.16b, v10.16b, v15.16b
    eor v25.16b, v25.16b, v20.16b
    eor v25.16b, v25.16b, v30.16b
    eor v26.16b, v1.16b, v6.16b
    eor v30.16b, v11.16b, v16.16b
    eor v26.16b, v26.16b, v21.16b
    eor v26.16b, v26.16b, v30.16b
    eor v27.16b, v2.16b, v7.16b
    eor v30.16b, v12.16b, v17.16b
    eor v27.16b, v27.16b, v22.16b
    eor v27.16b, v27.16b, v30.16b
    eor v28.16b, v3.16b, v8.16b
    eor v30.16b, v13.16b, v18.16b
    eor v28.16b, v28.16b, v23.16b
    eor v28.16b, v28.16b, v30.16b
    eor v29.16b, v4.16b, v9.16b
    eor v30.16b, v14.16b, v19.16b
    eor v29.16b, v29.16b, v24.16b
    eor v29.16b, v29.16b, v30.16b
    shl v30.2d, v26.2d, #1
    usra v30.2d, v26.2d, #63
    eor v30.16b, v30.16b, v29.16b
    eor v0.16b, v0.16b, v30.16b
    eor v5.16b, v5.16b, v30.16b
    eor v10.16b, v10.16b, v30.16b
    eor v15.16b, v15.16b, v30.16b
    eor v20.16b, v20.16b, v30.16b
    shl v30.2d, v27.2d, #1
    usra v30.2d, v27.2d, #63
    eor v30.16b, v30.16b, v25.16b
    eor v1.16b, v1.16b, v30.16b
    eor v6.16b, v6.16b, v30.16b
    eor v11.16b, v11.16b, v30.16b
    eor v16.16b, v16.16b, v30.16b
    eor v21.16b, v21.16b, v30.16b
    shl v30.2d, v28.2d, #1
    usra v30.2d, v28.2d, #63
    eor v30.16b, v30.16b, v26.16b
    eor v2.16b, v2.16b, v30.16b
    eor v7.16b, v7.16b, v30.16b
    eor v12.16b, v12.16b, v30.16b
    eor v17.16b, v17.16b, v30.16b
    eor v22.16b, v22.16b, v30.16b
    shl v30.2d, v29.2d, #1
    usra v30.2d, v29.2d, #63
    eor v30.16b, v30.16b, v27.16b
    eor v3.16b, v3.16b, v30.16b
    eor v8.16b, v8.16b, v30.16b
    eor v13.16b, v13.16b, v30.16b
    eor v18.16b, v18.16b, v30.16b
    eor v23.16b, v23.16b, v30.16b
    shl v30.2d, v25.2d, #1
    usra v30.2d, v25.2d, #63
    eor v30.16b, v30.16b, v28.16b
    eor v4.16b, v4.16b, v30.16b
    eor v9.16b, v9.16b, v30.16b
    eor v14.16b, v14.16b, v30.16b
    eor v19.16b, v19.16b, v30.16b
    eor v24.16b, v24.16b, v30.16b
    shl v30.2d, v1.2d, #1
    usra v30.2d, v1.2d, #63
    shl v1.2d, v6.2d, #44
    usra v1.2d, v6.2d, #20
    shl v6.2d, v9.2d, #20
    usra v6.2d, v9.2d, #44
    shl v9.2d, v22.2d, #61
    usra v9.2d, v22.2d, #3
    shl v22.2d, v14.2d, #39
    usra v22.2d, v14.2d, #25
    shl v14.2d, v20.2d, #18
    usra v14.2d, v20.2d, #46
    shl v20.2d, v2.2d, #62
    usra v20.2d, v2.2d, #2
    shl v2.2d, v12.2d, #43
    usra v2.2d, v12.2d, #21
    shl v12.2d, v13.2d, #25
    usra v12.2d, v13.2d, #39
    shl v13.2d, v19.2d, #8
    usra v13.2d, v19.2d, #56
    shl v19.2d, v23.2d, #56
    usra v19.2d, v23.2d, #8
    shl v23.2d, v15.2d, #41
    usra v23.2d, v15.2d, #23
    shl v15.2d, v4.2d, #27
    usra v15.2d, v4.2d, #37
    shl v4.2d, v24.2d, #14
    usra v4.2d, v24.2d, #50
    shl v24.2d, v21.2d, #2
    usra v24.2d, v21.2d, #62
    shl v21.2d, v8.2d, #55
    usra v21.2d, v8.2d, #9
    shl v8.2d, v16.2d, #45
    usra v8.2d, v16.2d, #19
    shl v16.2d, v5.2d, #36
    usra v16.2d, v5.2d, #28
    shl v5.2d, v3.2d, #28
    usra v5.2d, v3.2d, #36
    shl v3.2d, v18.2d, #21
    usra v3.2d, v18.2d, #43
    shl v18.2d, v17.2d, #15
    usra v18.2d, v17.2d, #49
    shl v17.2d, v11.2d, #10
    usra v17.2d, v11.2d, #54
    shl v11.2d, v7.2d, #6
    usra v11.2d, v7.2d, #58
    shl v7.2d, v10.2d, #3
    usra v7.2d, v10.2d, #61
    mov v10.16b, v30.16b
    bic v25.16b, v2.16b, v1.16b
    bic v26.16b, v3.16b, v2.16b
    bic v27.16b, v4.16b, v3.16b
    bic v28.16b, v0.16b, v4.16b
    bic v29.16b, v1.16b, v0.16b
    eor v0.16b, v0.16b, v25.16b
    eor v1.16b, v1.16b, v26.16b
    eor v2.16b, v2.16b, v27.16b
    eor v3.16b, v3.16b, v28.16b
    eor v4.16b, v4.16b, v29.16b
    bic v25.16b, v7.16b, v6.16b
    bic v26.16b, v8.16b, v7.16b
    bic v27.16b, v9.16b, v8.16b
    bic v28.16b, v5.16b, v9.16b
    bic v29.16b, v6.16b, v5.16b
    eor v5.16b, v5.16b, v25.16b
    eor v6.16b, v6.16b, v26.16b
    eor v7.16b, v7.16b, v27.16b
    eor v8.16b, v8.16b, v28.16b
    eor v9.16b, v9.16b, v29.16b
    bic v25.16b, v12.16b, v11.16b
    bic v26.16b, v13.16b, v12.16b
    bic v27.16b, v14.16b, v13.16b
    bic v28.16b, v10.16b, v14.16b
    bic v29.16b, v11.16b, v10.16b
    eor v10.16b, v10.16b, v25.16b
    eor v11.16b, v11.16b, v26.16b
    eor v12.16b, v12.16b, v27.16b
    eor v13.16b, v13.16b, v28.16b
    eor v14.16b, v14.16b, v29.16b
    bic v25.16b, v17.16b, v16.16b
    bic v26.16b, v18.16b, v17.16b
    bic v27.16b, v19.16b, v18.16b
    bic v28.16b, v15.16b, v19.16b
    bic v29.16b, v16.16b, v15.16b
    eor v15.16b, v15.16b, v25.16b
    eor v16.16b, v16.16b, v26.16b
    eor v17.16b, v17.16b, v27.16b
    eor v18.16b, v18.16b, v28.16b
    eor v19.16b, v19.16b, v29.16b
    bic v25.16b, v22.16b, v21.16b
    bic v26.16b, v23.16b, v22.16b
    bic v27.16b, v24.16b, v23.16b
    bic v28.16b, v20.16b, v24.16b
    bic v29.16b, v21.16b, v20.16b
    eor v20.16b, v20.16b, v25.16b
    eor v21.16b, v21.16b, v26.16b
    eor v22.16b, v22.16b, v27.16b
    eor v23.16b, v23.16b, v28.16b
    eor v24.16b, v24.16b, v29.16b
    ld1r { v31.2d }, [x1], #8
    eor v0.16b, v0.16b, v31.16b
    subs x2, x2, #1
    b.ne .Loml_k2_arm_loop
    st1 { v0.2d, v1.2d, v2.2d, v3.2d }, [x0], #64
    st1 { v4.2d, v5.2d, v6.2d, v7.2d }, [x0], #64
    st1 { v8.2d, v9.2d, v10.2d, v11.2d }, [x0], #64
    st1 { v12.2d, v13.2d, v14.2d, v15.2d }, [x0], #64
    st1 { v16.2d, v17.2d, v18.2d, v19.2d }, [x0], #64
    st1 { v20.2d, v21.2d, v22.2d, v23.2d }, [x0], #64
    st1 { v24.2d }, [x0]
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v3.16b, v3.16b, v3.16b
    eor v4.16b, v4.16b, v4.16b
    eor v5.16b, v5.16b, v5.16b
    eor v6.16b, v6.16b, v6.16b
    eor v7.16b, v7.16b, v7.16b
    eor v8.16b, v8.16b, v8.16b
    eor v9.16b, v9.16b, v9.16b
    eor v10.16b, v10.16b, v10.16b
    eor v11.16b, v11.16b, v11.16b
    eor v12.16b, v12.16b, v12.16b
    eor v13.16b, v13.16b, v13.16b
    eor v14.16b, v14.16b, v14.16b
    eor v15.16b, v15.16b, v15.16b
    eor v16.16b, v16.16b, v16.16b
    eor v17.16b, v17.16b, v17.16b
    eor v18.16b, v18.16b, v18.16b
    eor v19.16b, v19.16b, v19.16b
    eor v20.16b, v20.16b, v20.16b
    eor v21.16b, v21.16b, v21.16b
    eor v22.16b, v22.16b, v22.16b
    eor v23.16b, v23.16b, v23.16b
    eor v24.16b, v24.16b, v24.16b
    eor v25.16b, v25.16b, v25.16b
    eor v26.16b, v26.16b, v26.16b
    eor v27.16b, v27.16b, v27.16b
    eor v28.16b, v28.16b, v28.16b
    eor v29.16b, v29.16b, v29.16b
    eor v30.16b, v30.16b, v30.16b
    eor v31.16b, v31.16b, v31.16b
    ldp d8, d9, [sp, #0]
    stp xzr, xzr, [sp, #0]
    ldp d10, d11, [sp, #16]
    stp xzr, xzr, [sp, #16]
    ldp d12, d13, [sp, #32]
    stp xzr, xzr, [sp, #32]
    ldp d14, d15, [sp, #48]
    stp xzr, xzr, [sp, #48]
    add sp, sp, #64
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_keccak_f1600_x2_arm64)

OHQC_OML_FUNC_START(ohqc_oml_keccak_f1600_arm64)
    sub sp, sp, #128
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    mov x2, #24
    stp x0, x1, [sp, #80]
    str x2, [sp, #96]
    ldp x3, x4, [x0, #0]
    ldp x5, x6, [x0, #16]
    ldp x7, x8, [x0, #32]
    ldp x9, x10, [x0, #48]
    ldp x11, x12, [x0, #64]
    ldp x13, x14, [x0, #80]
    ldp x15, x16, [x0, #96]
    ldp x17, x19, [x0, #112]
    ldp x20, x21, [x0, #128]
    ldp x22, x23, [x0, #144]
    ldp x24, x25, [x0, #160]
    ldp x26, x27, [x0, #176]
    ldr x28, [x0, #192]
.Loml_k1_arm_loop:
    eor x0, x3, x8
    eor x0, x0, x13
    eor x0, x0, x19
    eor x0, x0, x24
    eor x1, x4, x9
    eor x1, x1, x14
    eor x1, x1, x20
    eor x1, x1, x25
    eor x2, x5, x10
    eor x2, x2, x15
    eor x2, x2, x21
    eor x2, x2, x26
    stp x0, x1, [sp, #104]
    str x2, [sp, #120]
    eor x0, x6, x11
    eor x0, x0, x16
    eor x0, x0, x22
    eor x0, x0, x27
    eor x1, x7, x12
    eor x1, x1, x17
    eor x1, x1, x23
    eor x1, x1, x28
    ldr x2, [sp, #112]
    eor x2, x1, x2, ror #63
    eor x3, x3, x2
    eor x8, x8, x2
    eor x13, x13, x2
    eor x19, x19, x2
    eor x24, x24, x2
    ldr x2, [sp, #120]
    eor x1, x2, x1, ror #63
    eor x6, x6, x1
    eor x11, x11, x1
    eor x16, x16, x1
    eor x22, x22, x1
    eor x27, x27, x1
    ldr x1, [sp, #104]
    eor x2, x1, x2, ror #63
    eor x4, x4, x2
    eor x9, x9, x2
    eor x14, x14, x2
    eor x20, x20, x2
    eor x25, x25, x2
    eor x1, x0, x1, ror #63
    eor x7, x7, x1
    eor x12, x12, x1
    eor x17, x17, x1
    eor x23, x23, x1
    eor x28, x28, x1
    ldr x1, [sp, #112]
    eor x0, x1, x0, ror #63
    eor x5, x5, x0
    eor x10, x10, x0
    eor x15, x15, x0
    eor x21, x21, x0
    eor x26, x26, x0
    ror x0, x4, #63
    ror x4, x9, #20
    ror x9, x12, #44
    ror x12, x26, #3
    ror x26, x17, #25
    ror x17, x24, #46
    ror x24, x5, #2
    ror x5, x15, #21
    ror x15, x16, #39
    ror x16, x23, #56
    ror x23, x27, #8
    ror x27, x19, #23
    ror x19, x7, #37
    ror x7, x28, #50
    ror x28, x25, #62
    ror x25, x11, #9
    ror x11, x20, #19
    ror x20, x8, #28
    ror x8, x6, #36
    ror x6, x22, #43
    ror x22, x21, #49
    ror x21, x14, #54
    ror x14, x10, #58
    ror x10, x13, #61
    mov x13, x0
    mov x0, x3
    mov x1, x4
    bic x2, x5, x4
    eor x3, x3, x2
    bic x2, x6, x5
    eor x4, x4, x2
    bic x2, x7, x6
    eor x5, x5, x2
    bic x2, x0, x7
    eor x6, x6, x2
    bic x2, x1, x0
    eor x7, x7, x2
    mov x0, x8
    mov x1, x9
    bic x2, x10, x9
    eor x8, x8, x2
    bic x2, x11, x10
    eor x9, x9, x2
    bic x2, x12, x11
    eor x10, x10, x2
    bic x2, x0, x12
    eor x11, x11, x2
    bic x2, x1, x0
    eor x12, x12, x2
    mov x0, x13
    mov x1, x14
    bic x2, x15, x14
    eor x13, x13, x2
    bic x2, x16, x15
    eor x14, x14, x2
    bic x2, x17, x16
    eor x15, x15, x2
    bic x2, x0, x17
    eor x16, x16, x2
    bic x2, x1, x0
    eor x17, x17, x2
    mov x0, x19
    mov x1, x20
    bic x2, x21, x20
    eor x19, x19, x2
    bic x2, x22, x21
    eor x20, x20, x2
    bic x2, x23, x22
    eor x21, x21, x2
    bic x2, x0, x23
    eor x22, x22, x2
    bic x2, x1, x0
    eor x23, x23, x2
    mov x0, x24
    mov x1, x25
    bic x2, x26, x25
    eor x24, x24, x2
    bic x2, x27, x26
    eor x25, x25, x2
    bic x2, x28, x27
    eor x26, x26, x2
    bic x2, x0, x28
    eor x27, x27, x2
    bic x2, x1, x0
    eor x28, x28, x2
    ldp x1, x2, [sp, #88]
    ldr x0, [x1], #8
    eor x3, x3, x0
    subs x2, x2, #1
    stp x1, x2, [sp, #88]
    b.ne .Loml_k1_arm_loop
    ldr x0, [sp, #80]
    stp x3, x4, [x0, #0]
    stp x5, x6, [x0, #16]
    stp x7, x8, [x0, #32]
    stp x9, x10, [x0, #48]
    stp x11, x12, [x0, #64]
    stp x13, x14, [x0, #80]
    stp x15, x16, [x0, #96]
    stp x17, x19, [x0, #112]
    stp x20, x21, [x0, #128]
    stp x22, x23, [x0, #144]
    stp x24, x25, [x0, #160]
    stp x26, x27, [x0, #176]
    str x28, [x0, #192]
    ldp x19, x20, [sp, #0]
    stp xzr, xzr, [sp, #0]
    ldp x21, x22, [sp, #16]
    stp xzr, xzr, [sp, #16]
    ldp x23, x24, [sp, #32]
    stp xzr, xzr, [sp, #32]
    ldp x25, x26, [sp, #48]
    stp xzr, xzr, [sp, #48]
    ldp x27, x28, [sp, #64]
    stp xzr, xzr, [sp, #64]
    stp xzr, xzr, [sp, #80]
    stp xzr, xzr, [sp, #96]
    stp xzr, xzr, [sp, #112]
    add sp, sp, #128
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    mov x4, xzr
    mov x5, xzr
    mov x6, xzr
    mov x7, xzr
    mov x8, xzr
    mov x9, xzr
    mov x10, xzr
    mov x11, xzr
    mov x12, xzr
    mov x13, xzr
    mov x14, xzr
    mov x15, xzr
    mov x16, xzr
    mov x17, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_keccak_f1600_arm64)

OHQC_OML_FUNC_START(ohqc_oml_prf_cbd2_x2_arm64)
    sub sp, sp, #64
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    ld1r { v0.2d }, [x1], #8
    ld1r { v1.2d }, [x1], #8
    ld1r { v2.2d }, [x1], #8
    ld1r { v3.2d }, [x1]
    ldr h4, [x2]
    ushll v4.8h, v4.8b, #0
    ushll v4.4s, v4.4h, #0
    ushll v4.2d, v4.2s, #0
    cmeq v25.16b, v25.16b, v25.16b
    shl v16.2d, v25.2d, #63
    ushr v25.2d, v25.2d, #59
    shl v25.2d, v25.2d, #8
    orr v4.16b, v4.16b, v25.16b
    eor v5.16b, v5.16b, v5.16b
    eor v6.16b, v6.16b, v6.16b
    eor v7.16b, v7.16b, v7.16b
    eor v8.16b, v8.16b, v8.16b
    eor v9.16b, v9.16b, v9.16b
    eor v10.16b, v10.16b, v10.16b
    eor v11.16b, v11.16b, v11.16b
    eor v12.16b, v12.16b, v12.16b
    eor v13.16b, v13.16b, v13.16b
    eor v14.16b, v14.16b, v14.16b
    eor v15.16b, v15.16b, v15.16b
    eor v17.16b, v17.16b, v17.16b
    eor v18.16b, v18.16b, v18.16b
    eor v19.16b, v19.16b, v19.16b
    eor v20.16b, v20.16b, v20.16b
    eor v21.16b, v21.16b, v21.16b
    eor v22.16b, v22.16b, v22.16b
    eor v23.16b, v23.16b, v23.16b
    eor v24.16b, v24.16b, v24.16b
    add x4, x3, #1024
    mov x5, #24
.Loml_prf_k2_arm_loop:
    eor v25.16b, v0.16b, v5.16b
    eor v30.16b, v10.16b, v15.16b
    eor v25.16b, v25.16b, v20.16b
    eor v25.16b, v25.16b, v30.16b
    eor v26.16b, v1.16b, v6.16b
    eor v30.16b, v11.16b, v16.16b
    eor v26.16b, v26.16b, v21.16b
    eor v26.16b, v26.16b, v30.16b
    eor v27.16b, v2.16b, v7.16b
    eor v30.16b, v12.16b, v17.16b
    eor v27.16b, v27.16b, v22.16b
    eor v27.16b, v27.16b, v30.16b
    eor v28.16b, v3.16b, v8.16b
    eor v30.16b, v13.16b, v18.16b
    eor v28.16b, v28.16b, v23.16b
    eor v28.16b, v28.16b, v30.16b
    eor v29.16b, v4.16b, v9.16b
    eor v30.16b, v14.16b, v19.16b
    eor v29.16b, v29.16b, v24.16b
    eor v29.16b, v29.16b, v30.16b
    shl v30.2d, v26.2d, #1
    usra v30.2d, v26.2d, #63
    eor v30.16b, v30.16b, v29.16b
    eor v0.16b, v0.16b, v30.16b
    eor v5.16b, v5.16b, v30.16b
    eor v10.16b, v10.16b, v30.16b
    eor v15.16b, v15.16b, v30.16b
    eor v20.16b, v20.16b, v30.16b
    shl v30.2d, v27.2d, #1
    usra v30.2d, v27.2d, #63
    eor v30.16b, v30.16b, v25.16b
    eor v1.16b, v1.16b, v30.16b
    eor v6.16b, v6.16b, v30.16b
    eor v11.16b, v11.16b, v30.16b
    eor v16.16b, v16.16b, v30.16b
    eor v21.16b, v21.16b, v30.16b
    shl v30.2d, v28.2d, #1
    usra v30.2d, v28.2d, #63
    eor v30.16b, v30.16b, v26.16b
    eor v2.16b, v2.16b, v30.16b
    eor v7.16b, v7.16b, v30.16b
    eor v12.16b, v12.16b, v30.16b
    eor v17.16b, v17.16b, v30.16b
    eor v22.16b, v22.16b, v30.16b
    shl v30.2d, v29.2d, #1
    usra v30.2d, v29.2d, #63
    eor v30.16b, v30.16b, v27.16b
    eor v3.16b, v3.16b, v30.16b
    eor v8.16b, v8.16b, v30.16b
    eor v13.16b, v13.16b, v30.16b
    eor v18.16b, v18.16b, v30.16b
    eor v23.16b, v23.16b, v30.16b
    shl v30.2d, v25.2d, #1
    usra v30.2d, v25.2d, #63
    eor v30.16b, v30.16b, v28.16b
    eor v4.16b, v4.16b, v30.16b
    eor v9.16b, v9.16b, v30.16b
    eor v14.16b, v14.16b, v30.16b
    eor v19.16b, v19.16b, v30.16b
    eor v24.16b, v24.16b, v30.16b
    shl v30.2d, v1.2d, #1
    usra v30.2d, v1.2d, #63
    shl v1.2d, v6.2d, #44
    usra v1.2d, v6.2d, #20
    shl v6.2d, v9.2d, #20
    usra v6.2d, v9.2d, #44
    shl v9.2d, v22.2d, #61
    usra v9.2d, v22.2d, #3
    shl v22.2d, v14.2d, #39
    usra v22.2d, v14.2d, #25
    shl v14.2d, v20.2d, #18
    usra v14.2d, v20.2d, #46
    shl v20.2d, v2.2d, #62
    usra v20.2d, v2.2d, #2
    shl v2.2d, v12.2d, #43
    usra v2.2d, v12.2d, #21
    shl v12.2d, v13.2d, #25
    usra v12.2d, v13.2d, #39
    shl v13.2d, v19.2d, #8
    usra v13.2d, v19.2d, #56
    shl v19.2d, v23.2d, #56
    usra v19.2d, v23.2d, #8
    shl v23.2d, v15.2d, #41
    usra v23.2d, v15.2d, #23
    shl v15.2d, v4.2d, #27
    usra v15.2d, v4.2d, #37
    shl v4.2d, v24.2d, #14
    usra v4.2d, v24.2d, #50
    shl v24.2d, v21.2d, #2
    usra v24.2d, v21.2d, #62
    shl v21.2d, v8.2d, #55
    usra v21.2d, v8.2d, #9
    shl v8.2d, v16.2d, #45
    usra v8.2d, v16.2d, #19
    shl v16.2d, v5.2d, #36
    usra v16.2d, v5.2d, #28
    shl v5.2d, v3.2d, #28
    usra v5.2d, v3.2d, #36
    shl v3.2d, v18.2d, #21
    usra v3.2d, v18.2d, #43
    shl v18.2d, v17.2d, #15
    usra v18.2d, v17.2d, #49
    shl v17.2d, v11.2d, #10
    usra v17.2d, v11.2d, #54
    shl v11.2d, v7.2d, #6
    usra v11.2d, v7.2d, #58
    shl v7.2d, v10.2d, #3
    usra v7.2d, v10.2d, #61
    mov v10.16b, v30.16b
    bic v25.16b, v2.16b, v1.16b
    bic v26.16b, v3.16b, v2.16b
    bic v27.16b, v4.16b, v3.16b
    bic v28.16b, v0.16b, v4.16b
    bic v29.16b, v1.16b, v0.16b
    eor v0.16b, v0.16b, v25.16b
    eor v1.16b, v1.16b, v26.16b
    eor v2.16b, v2.16b, v27.16b
    eor v3.16b, v3.16b, v28.16b
    eor v4.16b, v4.16b, v29.16b
    bic v25.16b, v7.16b, v6.16b
    bic v26.16b, v8.16b, v7.16b
    bic v27.16b, v9.16b, v8.16b
    bic v28.16b, v5.16b, v9.16b
    bic v29.16b, v6.16b, v5.16b
    eor v5.16b, v5.16b, v25.16b
    eor v6.16b, v6.16b, v26.16b
    eor v7.16b, v7.16b, v27.16b
    eor v8.16b, v8.16b, v28.16b
    eor v9.16b, v9.16b, v29.16b
    bic v25.16b, v12.16b, v11.16b
    bic v26.16b, v13.16b, v12.16b
    bic v27.16b, v14.16b, v13.16b
    bic v28.16b, v10.16b, v14.16b
    bic v29.16b, v11.16b, v10.16b
    eor v10.16b, v10.16b, v25.16b
    eor v11.16b, v11.16b, v26.16b
    eor v12.16b, v12.16b, v27.16b
    eor v13.16b, v13.16b, v28.16b
    eor v14.16b, v14.16b, v29.16b
    bic v25.16b, v17.16b, v16.16b
    bic v26.16b, v18.16b, v17.16b
    bic v27.16b, v19.16b, v18.16b
    bic v28.16b, v15.16b, v19.16b
    bic v29.16b, v16.16b, v15.16b
    eor v15.16b, v15.16b, v25.16b
    eor v16.16b, v16.16b, v26.16b
    eor v17.16b, v17.16b, v27.16b
    eor v18.16b, v18.16b, v28.16b
    eor v19.16b, v19.16b, v29.16b
    bic v25.16b, v22.16b, v21.16b
    bic v26.16b, v23.16b, v22.16b
    bic v27.16b, v24.16b, v23.16b
    bic v28.16b, v20.16b, v24.16b
    bic v29.16b, v21.16b, v20.16b
    eor v20.16b, v20.16b, v25.16b
    eor v21.16b, v21.16b, v26.16b
    eor v22.16b, v22.16b, v27.16b
    eor v23.16b, v23.16b, v28.16b
    eor v24.16b, v24.16b, v29.16b
    ld1r { v31.2d }, [x4], #8
    eor v0.16b, v0.16b, v31.16b
    subs x5, x5, #1
    b.ne .Loml_prf_k2_arm_loop
    ld1 { v31.16b }, [x3]
    add x4, x3, #448
    ld1 { v30.16b }, [x4]
    add x4, x3, #512
    ld1 { v29.16b }, [x4]
    add x4, x0, #512
    trn1 v19.2d, v0.2d, v1.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x0], #64
    trn2 v19.2d, v0.2d, v1.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x4], #64
    trn1 v19.2d, v2.2d, v3.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x0], #64
    trn2 v19.2d, v2.2d, v3.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x4], #64
    trn1 v19.2d, v4.2d, v5.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x0], #64
    trn2 v19.2d, v4.2d, v5.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x4], #64
    trn1 v19.2d, v6.2d, v7.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x0], #64
    trn2 v19.2d, v6.2d, v7.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x4], #64
    trn1 v19.2d, v8.2d, v9.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x0], #64
    trn2 v19.2d, v8.2d, v9.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x4], #64
    trn1 v19.2d, v10.2d, v11.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x0], #64
    trn2 v19.2d, v10.2d, v11.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x4], #64
    trn1 v19.2d, v12.2d, v13.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x0], #64
    trn2 v19.2d, v12.2d, v13.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x4], #64
    trn1 v19.2d, v14.2d, v15.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x0], #64
    trn2 v19.2d, v14.2d, v15.2d
    ushr v21.16b, v19.16b, #1
    and v20.16b, v19.16b, v30.16b
    and v21.16b, v21.16b, v30.16b
    add v20.16b, v20.16b, v21.16b
    and v21.16b, v20.16b, v29.16b
    ushr v22.16b, v20.16b, #2
    and v22.16b, v22.16b, v29.16b
    sub v21.16b, v21.16b, v22.16b
    ushr v22.16b, v20.16b, #4
    and v22.16b, v22.16b, v29.16b
    ushr v23.16b, v20.16b, #6
    and v23.16b, v23.16b, v29.16b
    sub v22.16b, v22.16b, v23.16b
    zip1 v23.16b, v21.16b, v22.16b
    zip2 v24.16b, v21.16b, v22.16b
    sshll v25.8h, v23.8b, #0
    sshll2 v26.8h, v23.16b, #0
    sshll v27.8h, v24.8b, #0
    sshll2 v28.8h, v24.16b, #0
    sshr v21.8h, v25.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v25.8h, v25.8h, v21.8h
    sshr v21.8h, v26.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v26.8h, v26.8h, v21.8h
    sshr v21.8h, v27.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v27.8h, v27.8h, v21.8h
    sshr v21.8h, v28.8h, #15
    and v21.16b, v21.16b, v31.16b
    add v28.8h, v28.8h, v21.8h
    st1 { v25.8h, v26.8h, v27.8h, v28.8h }, [x4], #64
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v3.16b, v3.16b, v3.16b
    eor v4.16b, v4.16b, v4.16b
    eor v5.16b, v5.16b, v5.16b
    eor v6.16b, v6.16b, v6.16b
    eor v7.16b, v7.16b, v7.16b
    eor v8.16b, v8.16b, v8.16b
    eor v9.16b, v9.16b, v9.16b
    eor v10.16b, v10.16b, v10.16b
    eor v11.16b, v11.16b, v11.16b
    eor v12.16b, v12.16b, v12.16b
    eor v13.16b, v13.16b, v13.16b
    eor v14.16b, v14.16b, v14.16b
    eor v15.16b, v15.16b, v15.16b
    eor v16.16b, v16.16b, v16.16b
    eor v17.16b, v17.16b, v17.16b
    eor v18.16b, v18.16b, v18.16b
    eor v19.16b, v19.16b, v19.16b
    eor v20.16b, v20.16b, v20.16b
    eor v21.16b, v21.16b, v21.16b
    eor v22.16b, v22.16b, v22.16b
    eor v23.16b, v23.16b, v23.16b
    eor v24.16b, v24.16b, v24.16b
    eor v25.16b, v25.16b, v25.16b
    eor v26.16b, v26.16b, v26.16b
    eor v27.16b, v27.16b, v27.16b
    eor v28.16b, v28.16b, v28.16b
    eor v29.16b, v29.16b, v29.16b
    eor v30.16b, v30.16b, v30.16b
    eor v31.16b, v31.16b, v31.16b
    ldp d8, d9, [sp, #0]
    stp xzr, xzr, [sp, #0]
    ldp d10, d11, [sp, #16]
    stp xzr, xzr, [sp, #16]
    ldp d12, d13, [sp, #32]
    stp xzr, xzr, [sp, #32]
    ldp d14, d15, [sp, #48]
    stp xzr, xzr, [sp, #48]
    add sp, sp, #64
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    mov x4, xzr
    mov x5, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_prf_cbd2_x2_arm64)

OHQC_OML_FUNC_START(ohqc_oml_xor_bytes_arm64)
    cmp x3, #64
    b.lo .Lxor_arm_16
.Lxor_arm_64:
    ld1 { v0.16b, v1.16b, v2.16b, v3.16b }, [x1], #64
    ld1 { v4.16b, v5.16b, v6.16b, v7.16b }, [x2], #64
    eor v0.16b, v0.16b, v4.16b
    eor v1.16b, v1.16b, v5.16b
    eor v2.16b, v2.16b, v6.16b
    eor v3.16b, v3.16b, v7.16b
    st1 { v0.16b, v1.16b, v2.16b, v3.16b }, [x0], #64
    sub x3, x3, #64
    cmp x3, #64
    b.hs .Lxor_arm_64
.Lxor_arm_16:
    cmp x3, #16
    b.lo .Lxor_arm_tail
.Lxor_arm_16_loop:
    ld1 { v0.16b }, [x1], #16
    ld1 { v4.16b }, [x2], #16
    eor v0.16b, v0.16b, v4.16b
    st1 { v0.16b }, [x0], #16
    sub x3, x3, #16
    cmp x3, #16
    b.hs .Lxor_arm_16_loop
.Lxor_arm_tail:
    cbz x3, .Lxor_arm_done
.Lxor_arm_byte:
    ldrb w4, [x1], #1
    ldrb w5, [x2], #1
    eor w4, w4, w5
    strb w4, [x0], #1
    subs x3, x3, #1
    b.ne .Lxor_arm_byte
.Lxor_arm_done:
    eor v0.16b, v0.16b, v0.16b
    eor v1.16b, v1.16b, v1.16b
    eor v2.16b, v2.16b, v2.16b
    eor v3.16b, v3.16b, v3.16b
    eor v4.16b, v4.16b, v4.16b
    eor v5.16b, v5.16b, v5.16b
    eor v6.16b, v6.16b, v6.16b
    eor v7.16b, v7.16b, v7.16b
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    mov x3, xzr
    mov x4, xzr
    mov x5, xzr
    ret
OHQC_OML_FUNC_END(ohqc_oml_xor_bytes_arm64)

#endif /* __aarch64__ || __arm64__ || _M_ARM64 */

#if defined(__ELF__)
#if defined(__aarch64__)
.pushsection .note.gnu.property, "a"
.p2align 3
.long 4
.long 16
.long 5
.asciz "GNU"
.long 0xc0000000
.long 4
.long 3
.long 0
.popsection
#endif
.section .note.GNU-stack,"",%progbits
#endif
