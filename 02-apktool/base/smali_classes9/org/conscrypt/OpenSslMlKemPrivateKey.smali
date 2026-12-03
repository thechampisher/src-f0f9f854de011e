.class public Lorg/conscrypt/OpenSslMlKemPrivateKey;
.super Ljava/lang/Object;
.source "OpenSslMlKemPrivateKey.java"

# interfaces
.implements Ljava/security/PrivateKey;


# static fields
.field static final PRIVATE_KEY_SIZE_BYTES:I = 0x40

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final algorithm:Lorg/conscrypt/MlKemAlgorithm;

.field private seed:[B


# direct methods
.method public constructor <init>([BLorg/conscrypt/MlKemAlgorithm;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    array-length v0, p1

    const/16 v1, 0x40

    if-ne v0, v1, :cond_0

    .line 38
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->seed:[B

    .line 39
    iput-object p2, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->algorithm:Lorg/conscrypt/MlKemAlgorithm;

    return-void

    .line 36
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid key size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static getPkcs8Preamble(Lorg/conscrypt/MlKemAlgorithm;)[B
    .locals 3

    .line 57
    sget-object v0, Lorg/conscrypt/OpenSslMlKemPrivateKey$1;->$SwitchMap$org$conscrypt$MlKemAlgorithm:[I

    invoke-virtual {p0}, Lorg/conscrypt/MlKemAlgorithm;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 61
    sget-object p0, Lorg/conscrypt/OpenSslMlKemKeyFactory;->pkcs8PreambleMlKem1024:[B

    return-object p0

    .line 63
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported algorithm: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 59
    :cond_1
    sget-object p0, Lorg/conscrypt/OpenSslMlKemKeyFactory;->pkcs8PreambleMlKem768:[B

    return-object p0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 1

    .line 110
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string/jumbo v0, "serialization not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 1

    .line 114
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string/jumbo v0, "serialization not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public destroy()V
    .locals 2

    .line 81
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->seed:[B

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 82
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    const/4 v0, 0x0

    .line 83
    iput-object v0, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->seed:[B

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 97
    :cond_0
    instance-of v0, p1, Lorg/conscrypt/OpenSslMlKemPrivateKey;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return p1

    .line 100
    :cond_1
    check-cast p1, Lorg/conscrypt/OpenSslMlKemPrivateKey;

    .line 101
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->seed:[B

    iget-object p1, p1, Lorg/conscrypt/OpenSslMlKemPrivateKey;->seed:[B

    invoke-static {v0, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p1

    return p1
.end method

.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 44
    const-string v0, "ML-KEM"

    return-object v0
.end method

.method public getEncoded()[B
    .locals 2

    .line 69
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->algorithm:Lorg/conscrypt/MlKemAlgorithm;

    invoke-static {v0}, Lorg/conscrypt/OpenSslMlKemPrivateKey;->getPkcs8Preamble(Lorg/conscrypt/MlKemAlgorithm;)[B

    move-result-object v0

    iget-object v1, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->seed:[B

    invoke-static {v0, v1}, Lorg/conscrypt/ArrayUtils;->concat([B[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 53
    const-string v0, "PKCS#8"

    return-object v0
.end method

.method public getMlKemAlgorithm()Lorg/conscrypt/MlKemAlgorithm;
    .locals 1

    .line 48
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->algorithm:Lorg/conscrypt/MlKemAlgorithm;

    return-object v0
.end method

.method public getSeed()[B
    .locals 2

    .line 73
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->seed:[B

    if-eqz v0, :cond_0

    .line 76
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 74
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 2

    .line 106
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->seed:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    iget-object v1, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->algorithm:Lorg/conscrypt/MlKemAlgorithm;

    invoke-virtual {v1}, Lorg/conscrypt/MlKemAlgorithm;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public isDestroyed()Z
    .locals 1

    .line 89
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPrivateKey;->seed:[B

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
