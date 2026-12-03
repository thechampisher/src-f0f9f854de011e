.class public Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;
.super Ljava/lang/Object;
.source "OpenSslCompositeMlDsaPrivateKey.java"

# interfaces
.implements Ljava/security/PrivateKey;


# static fields
.field private static final ML_DSA_SEED_LENGTH:I = 0x20


# instance fields
.field private final algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field private final classicPrivateKey:Ljava/security/PrivateKey;

.field private final classicRawKey:[B

.field private final mlDsaPrivateKey:Lorg/conscrypt/OpenSslMlDsaPrivateKey;


# direct methods
.method public constructor <init>([BLorg/conscrypt/CompositeMlDsaAlgorithm;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    const/16 v0, 0x20

    .line 45
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    .line 46
    array-length v2, p1

    invoke-static {p1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 47
    new-instance v0, Lorg/conscrypt/OpenSslMlDsaPrivateKey;

    invoke-virtual {p2}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/OpenSslMlDsaPrivateKey;-><init>([BLorg/conscrypt/MlDsaAlgorithm;)V

    iput-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->mlDsaPrivateKey:Lorg/conscrypt/OpenSslMlDsaPrivateKey;

    .line 48
    invoke-static {p2, p1}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->createClassicPrivateKey(Lorg/conscrypt/CompositeMlDsaAlgorithm;[B)Ljava/security/PrivateKey;

    move-result-object p2

    iput-object p2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->classicPrivateKey:Ljava/security/PrivateKey;

    .line 49
    iput-object p1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->classicRawKey:[B

    return-void
.end method

.method private static createClassicPrivateKey(Lorg/conscrypt/CompositeMlDsaAlgorithm;[B)Ljava/security/PrivateKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 55
    invoke-virtual {p0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Ed25519"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 56
    array-length p0, p1

    const/16 v0, 0x20

    if-ne p0, v0, :cond_0

    .line 60
    new-instance p0, Lorg/conscrypt/OpenSslEdDsaPrivateKey;

    invoke-direct {p0, p1}, Lorg/conscrypt/OpenSslEdDsaPrivateKey;-><init>([B)V

    return-object p0

    .line 57
    :cond_0
    new-instance p0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid Ed25519 private key length: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 62
    :cond_1
    invoke-virtual {p0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RSA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 63
    new-instance p0, Ljava/security/spec/PKCS8EncodedKeySpec;

    .line 64
    invoke-static {p1}, Lorg/conscrypt/NativeCrypto;->wrap_RSA_private_key_pkcs8([B)[B

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    const/4 p1, 0x6

    .line 63
    invoke-static {p0, p1}, Lorg/conscrypt/OpenSSLKey;->getPrivateKey(Ljava/security/spec/PKCS8EncodedKeySpec;I)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0

    .line 67
    :cond_2
    invoke-virtual {p0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EC"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 68
    new-instance p0, Ljava/security/spec/PKCS8EncodedKeySpec;

    .line 69
    invoke-static {p1}, Lorg/conscrypt/NativeCrypto;->wrap_EC_private_key_pkcs8([B)[B

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    const/16 p1, 0x198

    .line 68
    invoke-static {p0, p1}, Lorg/conscrypt/OpenSSLKey;->getPrivateKey(Ljava/security/spec/PKCS8EncodedKeySpec;I)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0

    .line 72
    :cond_3
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported classic algorithm: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-virtual {p0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 1

    .line 148
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string/jumbo v0, "serialization not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 1

    .line 152
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string/jumbo v0, "serialization not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 135
    :cond_0
    instance-of v1, p1, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 138
    :cond_1
    check-cast p1, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    .line 139
    iget-object v1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    iget-object v3, p1, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getRaw()[B

    move-result-object v1

    invoke-virtual {p1}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getRaw()[B

    move-result-object p1

    invoke-static {v1, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 98
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getClassicPrivateKey()Ljava/security/PrivateKey;
    .locals 1

    .line 85
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->classicPrivateKey:Ljava/security/PrivateKey;

    return-object v0
.end method

.method public getCompositeMlDsaAlgorithm()Lorg/conscrypt/CompositeMlDsaAlgorithm;
    .locals 1

    .line 77
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    return-object v0
.end method

.method public getEncoded()[B
    .locals 11

    const-wide/16 v0, 0x0

    .line 112
    :try_start_0
    invoke-static {}, Lorg/conscrypt/NativeCrypto;->asn1_write_init()J

    move-result-wide v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 113
    :try_start_1
    invoke-static {v2, v3}, Lorg/conscrypt/NativeCrypto;->asn1_write_sequence(J)J

    move-result-wide v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 114
    :try_start_2
    invoke-static {v4, v5, v0, v1}, Lorg/conscrypt/NativeCrypto;->asn1_write_uint64(JJ)V

    .line 115
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_write_sequence(J)J

    move-result-wide v0

    .line 116
    iget-object v6, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v6}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getOid()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v1, v6}, Lorg/conscrypt/NativeCrypto;->asn1_write_oid_raw(JLjava/lang/String;)V

    .line 117
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_write_flush(J)V

    .line 118
    invoke-virtual {p0}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getRaw()[B

    move-result-object v6

    invoke-static {v4, v5, v6}, Lorg/conscrypt/NativeCrypto;->asn1_write_octetstring(J[B)V

    .line 119
    invoke-static {v2, v3}, Lorg/conscrypt/NativeCrypto;->asn1_write_finish(J)[B

    move-result-object v6
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 124
    invoke-static {v0, v1}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    .line 125
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    .line 126
    invoke-static {v2, v3}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    return-object v6

    :catchall_0
    move-exception v6

    goto :goto_1

    :catch_0
    move-exception v6

    move-wide v9, v2

    move-wide v2, v0

    move-wide v0, v9

    goto :goto_0

    :catchall_1
    move-exception v6

    move-wide v4, v0

    goto :goto_1

    :catch_1
    move-exception v6

    move-wide v4, v0

    move-wide v0, v2

    move-wide v2, v4

    goto :goto_0

    :catchall_2
    move-exception v6

    move-wide v2, v0

    move-wide v4, v2

    goto :goto_1

    :catch_2
    move-exception v6

    move-wide v2, v0

    move-wide v4, v2

    .line 121
    :goto_0
    :try_start_3
    invoke-static {v0, v1}, Lorg/conscrypt/NativeCrypto;->asn1_write_cleanup(J)V

    .line 122
    new-instance v7, Ljava/lang/IllegalStateException;

    const-string v8, "Failed to encode composite ML-DSA private key"

    invoke-direct {v7, v8, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    move-exception v6

    move-wide v9, v2

    move-wide v2, v0

    move-wide v0, v9

    .line 124
    :goto_1
    invoke-static {v0, v1}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    .line 125
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    .line 126
    invoke-static {v2, v3}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    .line 127
    throw v6
.end method

.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 103
    const-string v0, "PKCS#8"

    return-object v0
.end method

.method public getMlDsaPrivateKey()Lorg/conscrypt/OpenSslMlDsaPrivateKey;
    .locals 1

    .line 81
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->mlDsaPrivateKey:Lorg/conscrypt/OpenSslMlDsaPrivateKey;

    return-object v0
.end method

.method public getRaw()[B
    .locals 5

    .line 89
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->mlDsaPrivateKey:Lorg/conscrypt/OpenSslMlDsaPrivateKey;

    invoke-virtual {v0}, Lorg/conscrypt/OpenSslMlDsaPrivateKey;->getSeed()[B

    move-result-object v0

    .line 90
    array-length v1, v0

    iget-object v2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->classicRawKey:[B

    array-length v2, v2

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 91
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 92
    iget-object v2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->classicRawKey:[B

    array-length v0, v0

    array-length v4, v2

    invoke-static {v2, v3, v1, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public hashCode()I
    .locals 1

    .line 144
    invoke-virtual {p0}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getRaw()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method
