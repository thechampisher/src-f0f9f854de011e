.class public abstract Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;
.super Ljava/security/KeyPairGenerator;
.source "OpenSslCompositeMlDsaKeyPairGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa87EcdsaP521Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa87EcdsaP384Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa87Rsa4096PssSha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa87Rsa3072PssSha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa65EcdsaP384Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa65EcdsaP256Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa65Ed25519Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa65Rsa4096Pkcs15Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa65Rsa4096PssSha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa65Rsa3072Pkcs15Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa65Rsa3072PssSha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa44EcdsaP256Sha256;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa44Ed25519Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa44Rsa2048Pkcs15Sha256;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa44Rsa2048PssSha256;
    }
.end annotation


# instance fields
.field private final fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;


# direct methods
.method private constructor <init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;)V
    .locals 1

    .line 30
    invoke-virtual {p1}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/security/KeyPairGenerator;-><init>(Ljava/lang/String;)V

    .line 31
    iput-object p1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    return-void
.end method

.method synthetic constructor <init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$1;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;-><init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;)V

    return-void
.end method


# virtual methods
.method public generateKeyPair()Ljava/security/KeyPair;
    .locals 9

    .line 154
    const-string v0, "Ed25519"

    .line 0
    const-string v1, "Unsupported ML-DSA algorithm: "

    const/16 v2, 0x20

    .line 154
    :try_start_0
    new-array v2, v2, [B

    .line 155
    invoke-static {v2}, Lorg/conscrypt/NativeCrypto;->RAND_bytes([B)V

    .line 157
    iget-object v3, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v3}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v3

    sget-object v4, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_44:Lorg/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v3, v4}, Lorg/conscrypt/MlDsaAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 158
    invoke-static {v2}, Lorg/conscrypt/NativeCrypto;->MLDSA44_public_key_from_seed([B)[B

    move-result-object v1

    goto :goto_0

    .line 159
    :cond_0
    iget-object v3, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v3}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v3

    sget-object v4, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lorg/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v3, v4}, Lorg/conscrypt/MlDsaAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 160
    invoke-static {v2}, Lorg/conscrypt/NativeCrypto;->MLDSA65_public_key_from_seed([B)[B

    move-result-object v1

    goto :goto_0

    .line 161
    :cond_1
    iget-object v3, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v3}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v3

    sget-object v4, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lorg/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v3, v4}, Lorg/conscrypt/MlDsaAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 162
    invoke-static {v2}, Lorg/conscrypt/NativeCrypto;->MLDSA87_public_key_from_seed([B)[B

    move-result-object v1

    .line 171
    :goto_0
    iget-object v3, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v3}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "EC"

    const-string v5, "RSA"

    const-string v6, "Unsupported classic algorithm: "

    if-eqz v3, :cond_2

    .line 172
    :try_start_1
    new-instance v3, Lorg/conscrypt/OpenSslEdDsaKeyPairGenerator;

    invoke-direct {v3}, Lorg/conscrypt/OpenSslEdDsaKeyPairGenerator;-><init>()V

    goto :goto_1

    .line 173
    :cond_2
    iget-object v3, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v3}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 174
    new-instance v3, Lorg/conscrypt/OpenSSLRSAKeyPairGenerator;

    invoke-direct {v3}, Lorg/conscrypt/OpenSSLRSAKeyPairGenerator;-><init>()V

    goto :goto_1

    .line 175
    :cond_3
    iget-object v3, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v3}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 176
    new-instance v3, Lorg/conscrypt/OpenSSLECKeyPairGenerator;

    invoke-direct {v3}, Lorg/conscrypt/OpenSSLECKeyPairGenerator;-><init>()V

    .line 182
    :goto_1
    iget-object v7, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v7}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicKeySize()Ljava/lang/Integer;

    move-result-object v7

    if-eqz v7, :cond_4

    iget-object v7, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 183
    invoke-virtual {v7}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicKeySize()Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-lez v7, :cond_4

    .line 184
    iget-object v7, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v7}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicKeySize()Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v3, v7, v8}, Ljava/security/KeyPairGeneratorSpi;->initialize(ILjava/security/SecureRandom;)V

    .line 186
    :cond_4
    invoke-virtual {v3}, Ljava/security/KeyPairGeneratorSpi;->generateKeyPair()Ljava/security/KeyPair;

    move-result-object v3

    .line 190
    invoke-virtual {v3}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v7

    check-cast v7, Lorg/conscrypt/OpenSSLKeyHolder;

    invoke-interface {v7}, Lorg/conscrypt/OpenSSLKeyHolder;->getOpenSSLKey()Lorg/conscrypt/OpenSSLKey;

    move-result-object v7

    .line 192
    iget-object v8, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v8}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 194
    invoke-virtual {v7}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v7

    invoke-static {v7}, Lorg/conscrypt/NativeCrypto;->EVP_PKEY_get_raw_public_key(Lorg/conscrypt/NativeRef$EVP_PKEY;)[B

    move-result-object v7

    goto :goto_2

    .line 195
    :cond_5
    iget-object v8, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v8}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 197
    invoke-virtual {v7}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v7

    invoke-static {v7}, Lorg/conscrypt/NativeCrypto;->EVP_marshal_public_key(Lorg/conscrypt/NativeRef$EVP_PKEY;)[B

    move-result-object v7

    .line 196
    invoke-static {v7}, Lorg/conscrypt/NativeCrypto;->unwrap_RSA_public_key_x509([B)[B

    move-result-object v7

    goto :goto_2

    .line 198
    :cond_6
    iget-object v8, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v8}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 200
    invoke-virtual {v7}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v7

    invoke-static {v7}, Lorg/conscrypt/NativeCrypto;->EVP_marshal_public_key(Lorg/conscrypt/NativeRef$EVP_PKEY;)[B

    move-result-object v7

    .line 199
    invoke-static {v7}, Lorg/conscrypt/NativeCrypto;->unwrap_EC_public_key_x509([B)[B

    move-result-object v7

    .line 208
    :goto_2
    invoke-static {v1, v7}, Lorg/conscrypt/ArrayUtils;->concat([B[B)[B

    move-result-object v1

    .line 212
    invoke-virtual {v3}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object v3

    check-cast v3, Lorg/conscrypt/OpenSSLKeyHolder;

    invoke-interface {v3}, Lorg/conscrypt/OpenSSLKeyHolder;->getOpenSSLKey()Lorg/conscrypt/OpenSSLKey;

    move-result-object v3

    .line 214
    iget-object v7, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v7}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 216
    invoke-virtual {v3}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v0

    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->EVP_PKEY_get_raw_private_key(Lorg/conscrypt/NativeRef$EVP_PKEY;)[B

    move-result-object v0

    goto :goto_3

    .line 217
    :cond_7
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 219
    invoke-virtual {v3}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v0

    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->EVP_marshal_private_key(Lorg/conscrypt/NativeRef$EVP_PKEY;)[B

    move-result-object v0

    .line 218
    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->unwrap_RSA_private_key_pkcs8([B)[B

    move-result-object v0

    goto :goto_3

    .line 220
    :cond_8
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 222
    invoke-virtual {v3}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v0

    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->EVP_marshal_private_key(Lorg/conscrypt/NativeRef$EVP_PKEY;)[B

    move-result-object v0

    .line 221
    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->unwrap_EC_private_key_pkcs8([B)[B

    move-result-object v0

    .line 229
    :goto_3
    invoke-static {v2, v0}, Lorg/conscrypt/ArrayUtils;->concat([B[B)[B

    move-result-object v0

    .line 232
    new-instance v2, Ljava/security/KeyPair;

    new-instance v3, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    iget-object v4, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-direct {v3, v1, v4}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;-><init>([BLorg/conscrypt/CompositeMlDsaAlgorithm;)V

    new-instance v1, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    iget-object v4, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-direct {v1, v0, v4}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;-><init>([BLorg/conscrypt/CompositeMlDsaAlgorithm;)V

    invoke-direct {v2, v3, v1}, Ljava/security/KeyPair;-><init>(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V

    return-object v2

    .line 224
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 225
    invoke-virtual {v2}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 202
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 203
    invoke-virtual {v2}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 178
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 179
    invoke-virtual {v2}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 165
    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;->fullAlgorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 166
    invoke-virtual {v1}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception v0

    .line 236
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public initialize(I)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    .line 142
    :cond_0
    new-instance p1, Ljava/security/InvalidParameterException;

    const-string v0, "Composite ML-DSA only supports -1 for bits"

    invoke-direct {p1, v0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
