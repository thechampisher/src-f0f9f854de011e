.class public Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;
.super Ljava/lang/Object;
.source "OpenSslCompositeMlDsaPublicKey.java"

# interfaces
.implements Ljava/security/PublicKey;


# instance fields
.field private final algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field private final classicPublicKey:Ljava/security/PublicKey;

.field private final classicRawKey:[B

.field private final mlDsaPublicKey:Lorg/conscrypt/OpenSslMlDsaPublicKey;


# direct methods
.method public constructor <init>([BLorg/conscrypt/CompositeMlDsaAlgorithm;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 43
    invoke-virtual {p2}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v0

    invoke-virtual {v0}, Lorg/conscrypt/MlDsaAlgorithm;->publicKeySize()I

    move-result v0

    .line 44
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    .line 45
    array-length v2, p1

    invoke-static {p1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 46
    new-instance v0, Lorg/conscrypt/OpenSslMlDsaPublicKey;

    invoke-virtual {p2}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/OpenSslMlDsaPublicKey;-><init>([BLorg/conscrypt/MlDsaAlgorithm;)V

    iput-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->mlDsaPublicKey:Lorg/conscrypt/OpenSslMlDsaPublicKey;

    .line 47
    invoke-static {p2, p1}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->createClassicPublicKey(Lorg/conscrypt/CompositeMlDsaAlgorithm;[B)Ljava/security/PublicKey;

    move-result-object p2

    iput-object p2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->classicPublicKey:Ljava/security/PublicKey;

    .line 48
    iput-object p1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->classicRawKey:[B

    return-void
.end method

.method private static createClassicPublicKey(Lorg/conscrypt/CompositeMlDsaAlgorithm;[B)Ljava/security/PublicKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Ed25519"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 55
    array-length p0, p1

    const/16 v0, 0x20

    if-ne p0, v0, :cond_0

    .line 59
    new-instance p0, Lorg/conscrypt/OpenSslEdDsaPublicKey;

    invoke-direct {p0, p1}, Lorg/conscrypt/OpenSslEdDsaPublicKey;-><init>([B)V

    return-object p0

    .line 56
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid Ed25519 public key length: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 60
    :cond_1
    invoke-virtual {p0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RSA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 62
    :try_start_0
    new-instance p0, Ljava/security/spec/X509EncodedKeySpec;

    .line 64
    invoke-static {p1}, Lorg/conscrypt/NativeCrypto;->wrap_RSA_public_key_x509([B)[B

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    const/4 p1, 0x6

    .line 62
    invoke-static {p0, p1}, Lorg/conscrypt/OpenSSLKey;->getPublicKey(Ljava/security/spec/X509EncodedKeySpec;I)Ljava/security/PublicKey;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 67
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 69
    :cond_2
    invoke-virtual {p0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EC"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 70
    new-instance v0, Ljava/security/spec/X509EncodedKeySpec;

    .line 72
    invoke-virtual {p0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getEcCurve()Ljava/lang/String;

    move-result-object p0

    .line 71
    invoke-static {p1, p0}, Lorg/conscrypt/NativeCrypto;->wrap_EC_public_key_x509([BLjava/lang/String;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    const/16 p0, 0x198

    .line 70
    invoke-static {v0, p0}, Lorg/conscrypt/OpenSSLKey;->getPublicKey(Ljava/security/spec/X509EncodedKeySpec;I)Ljava/security/PublicKey;

    move-result-object p0

    return-object p0

    .line 75
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported classic algorithm: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 76
    invoke-virtual {p0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 1

    .line 151
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string/jumbo v0, "serialization not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 1

    .line 155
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

    .line 138
    :cond_0
    instance-of v1, p1, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 141
    :cond_1
    check-cast p1, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    .line 142
    iget-object v1, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    iget-object v3, p1, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getRaw()[B

    move-result-object v1

    invoke-virtual {p1}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getRaw()[B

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

    .line 102
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getClassicPublicKey()Ljava/security/PublicKey;
    .locals 1

    .line 89
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->classicPublicKey:Ljava/security/PublicKey;

    return-object v0
.end method

.method public getCompositeMlDsaAlgorithm()Lorg/conscrypt/CompositeMlDsaAlgorithm;
    .locals 1

    .line 81
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    return-object v0
.end method

.method public getEncoded()[B
    .locals 11

    const-wide/16 v0, 0x0

    .line 116
    :try_start_0
    invoke-static {}, Lorg/conscrypt/NativeCrypto;->asn1_write_init()J

    move-result-wide v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 117
    :try_start_1
    invoke-static {v2, v3}, Lorg/conscrypt/NativeCrypto;->asn1_write_sequence(J)J

    move-result-wide v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 118
    :try_start_2
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_write_sequence(J)J

    move-result-wide v0

    .line 119
    iget-object v6, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v6}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getOid()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v1, v6}, Lorg/conscrypt/NativeCrypto;->asn1_write_oid_raw(JLjava/lang/String;)V

    .line 120
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_write_flush(J)V

    .line 121
    invoke-virtual {p0}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getRaw()[B

    move-result-object v6

    invoke-static {v4, v5, v6}, Lorg/conscrypt/NativeCrypto;->asn1_write_bitstring(J[B)V

    .line 122
    invoke-static {v2, v3}, Lorg/conscrypt/NativeCrypto;->asn1_write_finish(J)[B

    move-result-object v6
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 127
    invoke-static {v0, v1}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    .line 128
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    .line 129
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

    .line 124
    :goto_0
    :try_start_3
    invoke-static {v0, v1}, Lorg/conscrypt/NativeCrypto;->asn1_write_cleanup(J)V

    .line 125
    new-instance v7, Ljava/lang/IllegalStateException;

    const-string v8, "Failed to encode public key"

    invoke-direct {v7, v8, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    move-exception v6

    move-wide v9, v2

    move-wide v2, v0

    move-wide v0, v9

    .line 127
    :goto_1
    invoke-static {v0, v1}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    .line 128
    invoke-static {v4, v5}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    .line 129
    invoke-static {v2, v3}, Lorg/conscrypt/NativeCrypto;->asn1_write_free(J)V

    .line 130
    throw v6
.end method

.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 107
    const-string v0, "X.509"

    return-object v0
.end method

.method public getMlDsaPublicKey()Lorg/conscrypt/OpenSslMlDsaPublicKey;
    .locals 1

    .line 85
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->mlDsaPublicKey:Lorg/conscrypt/OpenSslMlDsaPublicKey;

    return-object v0
.end method

.method public getRaw()[B
    .locals 5

    .line 93
    iget-object v0, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->mlDsaPublicKey:Lorg/conscrypt/OpenSslMlDsaPublicKey;

    invoke-virtual {v0}, Lorg/conscrypt/OpenSslMlDsaPublicKey;->getRaw()[B

    move-result-object v0

    .line 94
    array-length v1, v0

    iget-object v2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->classicRawKey:[B

    array-length v2, v2

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 95
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 96
    iget-object v2, p0, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->classicRawKey:[B

    array-length v0, v0

    array-length v4, v2

    invoke-static {v2, v3, v1, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public hashCode()I
    .locals 1

    .line 147
    invoke-virtual {p0}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getRaw()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method
