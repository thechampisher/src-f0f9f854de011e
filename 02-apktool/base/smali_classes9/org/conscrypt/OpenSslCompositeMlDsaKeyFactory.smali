.class public abstract Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;
.super Ljava/security/KeyFactorySpi;
.source "OpenSslCompositeMlDsaKeyFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa87EcdsaP521Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa87Rsa4096PssSha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa87Rsa3072PssSha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa87EcdsaP384Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa65Ed25519Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa65EcdsaP384Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa65EcdsaP256Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa65Rsa4096Pkcs15Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa65Rsa4096PssSha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa65Rsa3072Pkcs15Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa65Rsa3072PssSha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa44EcdsaP256Sha256;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa44Ed25519Sha512;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa44Rsa2048Pkcs15Sha256;,
        Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa44Rsa2048PssSha256;
    }
.end annotation


# instance fields
.field private final algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;


# direct methods
.method private constructor <init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/security/KeyFactorySpi;-><init>()V

    .line 37
    iput-object p1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    return-void
.end method

.method synthetic constructor <init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$1;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;-><init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;)V

    return-void
.end method

.method private parsePkcs8([B)[B
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    const-string v0, "Invalid PKCS#8 version: "

    const-wide/16 v1, 0x0

    .line 246
    :try_start_0
    invoke-static {p1}, Lorg/conscrypt/NativeCrypto;->asn1_read_init([B)J

    move-result-wide v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 247
    :try_start_1
    invoke-static {v3, v4}, Lorg/conscrypt/NativeCrypto;->asn1_read_sequence(J)J

    move-result-wide v5
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 249
    :try_start_2
    invoke-static {v5, v6}, Lorg/conscrypt/NativeCrypto;->asn1_read_uint64(J)J

    move-result-wide v7

    cmp-long p1, v7, v1

    if-nez p1, :cond_2

    .line 254
    invoke-static {v5, v6}, Lorg/conscrypt/NativeCrypto;->asn1_read_sequence(J)J

    move-result-wide v1

    .line 255
    invoke-static {v1, v2}, Lorg/conscrypt/NativeCrypto;->asn1_read_oid_raw(J)Ljava/lang/String;

    move-result-object p1

    .line 256
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getOid()Ljava/lang/String;

    move-result-object v0

    .line 257
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 261
    invoke-static {v5, v6}, Lorg/conscrypt/NativeCrypto;->asn1_read_octetstring(J)[B

    move-result-object p1

    if-eqz p1, :cond_0

    .line 262
    array-length v0, p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/16 v7, 0x20

    if-le v0, v7, :cond_0

    .line 269
    invoke-static {v3, v4}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    .line 270
    invoke-static {v5, v6}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    .line 271
    invoke-static {v1, v2}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    return-object p1

    .line 263
    :cond_0
    :try_start_3
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v0, "Invalid PKCS#8 encoding: key too short"

    invoke-direct {p1, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 258
    :cond_1
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v0, "Incorrect Algorithm OID"

    invoke-direct {p1, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 251
    :cond_2
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p1

    move-wide v10, v3

    move-wide v3, v1

    move-wide v1, v10

    goto :goto_1

    :catch_0
    move-exception p1

    move-wide v10, v3

    move-wide v3, v1

    move-wide v1, v10

    goto :goto_0

    :catchall_1
    move-exception p1

    move-wide v5, v1

    move-wide v1, v3

    move-wide v3, v5

    goto :goto_1

    :catch_1
    move-exception p1

    move-wide v5, v1

    move-wide v1, v3

    move-wide v3, v5

    goto :goto_0

    :catchall_2
    move-exception p1

    move-wide v3, v1

    move-wide v5, v3

    goto :goto_1

    :catch_2
    move-exception p1

    move-wide v3, v1

    move-wide v5, v3

    .line 267
    :goto_0
    :try_start_4
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    const-string v7, "Failed to decode PKCS8 structure"

    invoke-direct {v0, v7, p1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    move-exception p1

    .line 269
    :goto_1
    invoke-static {v1, v2}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    .line 270
    invoke-static {v5, v6}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    .line 271
    invoke-static {v3, v4}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    .line 272
    throw p1
.end method

.method private parseSubjectPublicKeyInfo([B)[B
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 285
    :try_start_0
    invoke-static {p1}, Lorg/conscrypt/NativeCrypto;->asn1_read_init([B)J

    move-result-wide v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 286
    :try_start_1
    invoke-static {v2, v3}, Lorg/conscrypt/NativeCrypto;->asn1_read_sequence(J)J

    move-result-wide v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 288
    :try_start_2
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_read_sequence(J)J

    move-result-wide v0

    .line 289
    invoke-static {v0, v1}, Lorg/conscrypt/NativeCrypto;->asn1_read_oid_raw(J)Ljava/lang/String;

    move-result-object p1

    .line 290
    iget-object v6, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v6}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getOid()Ljava/lang/String;

    move-result-object v6

    .line 291
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 296
    invoke-static {v4, v5, p1}, Lorg/conscrypt/NativeCrypto;->asn1_read_bitstring_payload(JI)[B

    move-result-object p1

    if-eqz p1, :cond_0

    .line 297
    array-length v6, p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/16 v7, 0x520

    if-le v6, v7, :cond_0

    .line 304
    invoke-static {v2, v3}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    .line 305
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    .line 306
    invoke-static {v0, v1}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    return-object p1

    .line 298
    :cond_0
    :try_start_3
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v6, "Invalid X.509 SPKI encoding: key too short"

    invoke-direct {p1, v6}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 292
    :cond_1
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v6, "Incorrect Algorithm OID"

    invoke-direct {p1, v6}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p1

    move-wide v8, v2

    move-wide v2, v0

    move-wide v0, v8

    goto :goto_1

    :catch_0
    move-exception p1

    move-wide v8, v2

    move-wide v2, v0

    move-wide v0, v8

    goto :goto_0

    :catchall_1
    move-exception p1

    move-wide v4, v0

    move-wide v0, v2

    move-wide v2, v4

    goto :goto_1

    :catch_1
    move-exception p1

    move-wide v4, v0

    move-wide v0, v2

    move-wide v2, v4

    goto :goto_0

    :catchall_2
    move-exception p1

    move-wide v2, v0

    move-wide v4, v2

    goto :goto_1

    :catch_2
    move-exception p1

    move-wide v2, v0

    move-wide v4, v2

    .line 302
    :goto_0
    :try_start_4
    new-instance v6, Ljava/security/spec/InvalidKeySpecException;

    const-string v7, "Failed to decode X.509 structure"

    invoke-direct {v6, v7, p1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    move-exception p1

    .line 304
    :goto_1
    invoke-static {v0, v1}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    .line 305
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    .line 306
    invoke-static {v2, v3}, Lorg/conscrypt/NativeCrypto;->asn1_read_free(J)V

    .line 307
    throw p1
.end method


# virtual methods
.method protected engineGeneratePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 171
    instance-of v0, p1, Ljava/security/spec/EncodedKeySpec;

    if-eqz v0, :cond_2

    .line 174
    check-cast p1, Ljava/security/spec/EncodedKeySpec;

    .line 175
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "raw"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    new-instance v0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object p1

    iget-object v1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-direct {v0, p1, v1}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;-><init>([BLorg/conscrypt/CompositeMlDsaAlgorithm;)V

    return-object v0

    .line 178
    :cond_0
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PKCS#8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 183
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;->parsePkcs8([B)[B

    move-result-object p1

    .line 184
    new-instance v0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    iget-object v1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-direct {v0, p1, v1}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;-><init>([BLorg/conscrypt/CompositeMlDsaAlgorithm;)V

    return-object v0

    .line 179
    :cond_1
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported key format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 180
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Only raw and PKCS#8 keys are supported."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 172
    :cond_2
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v0, "Unsupported KeySpec"

    invoke-direct {p1, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 169
    :cond_3
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v0, "keySpec == null"

    invoke-direct {p1, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected engineGeneratePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 150
    instance-of v0, p1, Ljava/security/spec/EncodedKeySpec;

    if-eqz v0, :cond_2

    .line 153
    check-cast p1, Ljava/security/spec/EncodedKeySpec;

    .line 154
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "raw"

    invoke-static {v0, v1}, Lorg/conscrypt/AddressUtils;->asciiEqualsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 155
    new-instance v0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object p1

    iget-object v1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-direct {v0, p1, v1}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;-><init>([BLorg/conscrypt/CompositeMlDsaAlgorithm;)V

    return-object v0

    .line 157
    :cond_0
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v0

    const-string v1, "X.509"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 162
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;->parseSubjectPublicKeyInfo([B)[B

    move-result-object p1

    .line 163
    new-instance v0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    iget-object v1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-direct {v0, p1, v1}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;-><init>([BLorg/conscrypt/CompositeMlDsaAlgorithm;)V

    return-object v0

    .line 158
    :cond_1
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported key format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 159
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Only raw and X.509 keys are supported."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 151
    :cond_2
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v0, "Unsupported KeySpec"

    invoke-direct {p1, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 148
    :cond_3
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v0, "keySpec == null"

    invoke-direct {p1, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected engineGetKeySpec(Ljava/security/Key;Ljava/lang/Class;)Ljava/security/spec/KeySpec;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/security/spec/KeySpec;",
            ">(",
            "Ljava/security/Key;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    if-eqz p1, :cond_5

    if-eqz p2, :cond_4

    .line 197
    instance-of v0, p1, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    if-eqz v0, :cond_1

    .line 198
    check-cast p1, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    .line 199
    const-class v0, Ljava/security/spec/X509EncodedKeySpec;

    invoke-virtual {v0, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 202
    new-instance p2, Ljava/security/spec/X509EncodedKeySpec;

    invoke-virtual {p1}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getEncoded()[B

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    return-object p2

    .line 204
    :cond_0
    const-class v0, Ljava/security/spec/EncodedKeySpec;

    invoke-virtual {v0, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 205
    invoke-virtual {p1}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getRaw()[B

    move-result-object p1

    invoke-static {p1, p2}, Lorg/conscrypt/KeySpecUtil;->makeRawKeySpec([BLjava/lang/Class;)Ljava/security/spec/KeySpec;

    move-result-object p1

    return-object p1

    .line 207
    :cond_1
    instance-of v0, p1, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    if-eqz v0, :cond_3

    .line 208
    move-object v0, p1

    check-cast v0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    .line 209
    const-class v1, Ljava/security/spec/PKCS8EncodedKeySpec;

    invoke-virtual {v1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 212
    new-instance p2, Ljava/security/spec/PKCS8EncodedKeySpec;

    invoke-interface {p1}, Ljava/security/Key;->getEncoded()[B

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    return-object p2

    .line 214
    :cond_2
    const-class p1, Ljava/security/spec/EncodedKeySpec;

    invoke-virtual {p1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 215
    invoke-virtual {v0}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getRaw()[B

    move-result-object p1

    invoke-static {p1, p2}, Lorg/conscrypt/KeySpecUtil;->makeRawKeySpec([BLjava/lang/Class;)Ljava/security/spec/KeySpec;

    move-result-object p1

    return-object p1

    .line 218
    :cond_3
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported keySpec: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 194
    :cond_4
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string p2, "keySpec null"

    invoke-direct {p1, p2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 191
    :cond_5
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string p2, "Key null"

    invoke-direct {p1, p2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected engineTranslateKey(Ljava/security/Key;)Ljava/security/Key;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 224
    instance-of v0, p1, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    if-nez v0, :cond_1

    instance-of v0, p1, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 228
    :cond_0
    new-instance p1, Ljava/security/InvalidKeyException;

    const-string v0, "Unsupported key"

    invoke-direct {p1, v0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-object p1
.end method

.method public getAlgorithm()Lorg/conscrypt/CompositeMlDsaAlgorithm;
    .locals 1

    .line 232
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    return-object v0
.end method
