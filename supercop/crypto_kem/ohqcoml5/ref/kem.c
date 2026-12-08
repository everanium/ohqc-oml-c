/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#include <stddef.h>
#include "api.h"
#include "../../../../ohqc_oml.h"

#if defined(SUPERCOP_HAS_RANDOMBYTES)
extern void randombytes(unsigned char *x, unsigned long long xlen);
#endif

int crypto_kem_keypair(unsigned char *pk, unsigned char *sk) {
#if defined(SUPERCOP_HAS_RANDOMBYTES)
    unsigned char seed[OHQC_OML5_SECRET_KEY_SEED_SIZE];
    int rc;
    randombytes(seed, (unsigned long long)sizeof(seed));
    rc = ohqc_oml5_keygen_derand(pk, sk, seed);
    ohqc_oml_zeroize(seed, sizeof(seed));
    return rc;
#else
    return ohqc_oml5_keygen(pk, sk);
#endif
}

int crypto_kem_enc(
    unsigned char *c,
    unsigned char *k,
    const unsigned char *pk) {
#if defined(SUPERCOP_HAS_RANDOMBYTES)
    unsigned char coins[OHQC_OML5_COINS_SIZE];
    int rc;
    randombytes(coins, (unsigned long long)sizeof(coins));
    rc = ohqc_oml5_encaps_derand(c, k, pk, coins);
    ohqc_oml_zeroize(coins, sizeof(coins));
    return rc;
#else
    return ohqc_oml5_encaps(c, k, pk);
#endif
}

int crypto_kem_dec(
    unsigned char *k,
    const unsigned char *c,
    const unsigned char *sk) {
    return ohqc_oml5_decaps_seed(k, c, sk);
}
