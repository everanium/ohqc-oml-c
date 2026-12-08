/*
 * Copyright (c) 2026 Andrey Kuvshinov
 *
 * Dual-licensed under Apache-2.0 OR MIT.
 * See LICENSE-APACHE and LICENSE-MIT for details.
 */

#ifndef PQCLEAN_OHQCOML3_CLEAN_API_H
#define PQCLEAN_OHQCOML3_CLEAN_API_H

#include <stddef.h>
#include <stdint.h>

#define PQCLEAN_OHQCOML3_CLEAN_CRYPTO_SECRETKEYBYTES  96
#define PQCLEAN_OHQCOML3_CLEAN_CRYPTO_PUBLICKEYBYTES  6082
#define PQCLEAN_OHQCOML3_CLEAN_CRYPTO_CIPHERTEXTBYTES 10546
#define PQCLEAN_OHQCOML3_CLEAN_CRYPTO_BYTES           32
#define PQCLEAN_OHQCOML3_CLEAN_CRYPTO_ALGNAME         "OHQC-OML-3"
#define PQCLEAN_OHQCOML3_CLEAN_CRYPTO_VERSION         "0.1.0"

#define PQCLEAN_OHQC_OML_3_CLEAN_CRYPTO_SECRETKEYBYTES  PQCLEAN_OHQCOML3_CLEAN_CRYPTO_SECRETKEYBYTES
#define PQCLEAN_OHQC_OML_3_CLEAN_CRYPTO_PUBLICKEYBYTES  PQCLEAN_OHQCOML3_CLEAN_CRYPTO_PUBLICKEYBYTES
#define PQCLEAN_OHQC_OML_3_CLEAN_CRYPTO_CIPHERTEXTBYTES PQCLEAN_OHQCOML3_CLEAN_CRYPTO_CIPHERTEXTBYTES
#define PQCLEAN_OHQC_OML_3_CLEAN_CRYPTO_BYTES           PQCLEAN_OHQCOML3_CLEAN_CRYPTO_BYTES
#define PQCLEAN_OHQC_OML_3_CLEAN_CRYPTO_ALGNAME         PQCLEAN_OHQCOML3_CLEAN_CRYPTO_ALGNAME
#define PQCLEAN_OHQC_OML_3_CLEAN_CRYPTO_VERSION         PQCLEAN_OHQCOML3_CLEAN_CRYPTO_VERSION

int PQCLEAN_OHQCOML3_CLEAN_crypto_kem_keypair_derand(
    uint8_t *pk, uint8_t *sk, const uint8_t *coins);

int PQCLEAN_OHQCOML3_CLEAN_crypto_kem_keypair(
    uint8_t *pk, uint8_t *sk);

int PQCLEAN_OHQCOML3_CLEAN_crypto_kem_enc_derand(
    uint8_t *ct, uint8_t *ss, const uint8_t *pk, const uint8_t *coins);

int PQCLEAN_OHQCOML3_CLEAN_crypto_kem_enc(
    uint8_t *ct, uint8_t *ss, const uint8_t *pk);

int PQCLEAN_OHQCOML3_CLEAN_crypto_kem_dec(
    uint8_t *ss, const uint8_t *ct, const uint8_t *sk);

#define PQCLEAN_OHQC_OML_3_CLEAN_crypto_kem_keypair_derand PQCLEAN_OHQCOML3_CLEAN_crypto_kem_keypair_derand
#define PQCLEAN_OHQC_OML_3_CLEAN_crypto_kem_keypair        PQCLEAN_OHQCOML3_CLEAN_crypto_kem_keypair
#define PQCLEAN_OHQC_OML_3_CLEAN_crypto_kem_enc_derand     PQCLEAN_OHQCOML3_CLEAN_crypto_kem_enc_derand
#define PQCLEAN_OHQC_OML_3_CLEAN_crypto_kem_enc            PQCLEAN_OHQCOML3_CLEAN_crypto_kem_enc
#define PQCLEAN_OHQC_OML_3_CLEAN_crypto_kem_dec            PQCLEAN_OHQCOML3_CLEAN_crypto_kem_dec

#endif /* PQCLEAN_OHQCOML3_CLEAN_API_H */
