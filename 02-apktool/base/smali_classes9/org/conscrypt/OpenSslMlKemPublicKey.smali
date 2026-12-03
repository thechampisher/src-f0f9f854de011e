.class public Lorg/conscrypt/OpenSslMlKemPublicKey;
.super Ljava/lang/Object;
.source "OpenSslMlKemPublicKey.java"

# interfaces
.implements Ljava/security/PublicKey;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final algorithm:Lorg/conscrypt/MlKemAlgorithm;

.field private final raw:[B


# direct methods
.method public constructor <init>([BLorg/conscrypt/MlKemAlgorithm;)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    sget-object v0, Lorg/conscrypt/MlKemAlgorithm;->ML_KEM_768:Lorg/conscrypt/MlKemAlgorithm;

    invoke-virtual {p2, v0}, Lorg/conscrypt/MlKemAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lorg/conscrypt/MlKemAlgorithm;->ML_KEM_1024:Lorg/conscrypt/MlKemAlgorithm;

    .line 33
    invoke-virtual {p2, v0}, Lorg/conscrypt/MlKemAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 34
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Unsupported algorithm"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 36
    :cond_1
    :goto_0
    array-length v0, p1

    invoke-virtual {p2}, Lorg/conscrypt/MlKemAlgorithm;->publicKeySize()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 39
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lorg/conscrypt/OpenSslMlKemPublicKey;->raw:[B

    .line 40
    iput-object p2, p0, Lorg/conscrypt/OpenSslMlKemPublicKey;->algorithm:Lorg/conscrypt/MlKemAlgorithm;

    return-void

    .line 37
    :cond_2
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid raw key of length "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static getX509Preamble(Lorg/conscrypt/MlKemAlgorithm;)[B
    .locals 3

    .line 58
    sget-object v0, Lorg/conscrypt/OpenSslMlKemPublicKey$1;->$SwitchMap$org$conscrypt$MlKemAlgorithm:[I

    invoke-virtual {p0}, Lorg/conscrypt/MlKemAlgorithm;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 62
    sget-object p0, Lorg/conscrypt/OpenSslMlKemKeyFactory;->x509PreambleMlKem1024:[B

    return-object p0

    .line 64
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

    .line 60
    :cond_1
    sget-object p0, Lorg/conscrypt/OpenSslMlKemKeyFactory;->x509PreambleMlKem768:[B

    return-object p0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 1

    .line 105
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string/jumbo v0, "serialization not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 1

    .line 109
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string/jumbo v0, "serialization not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 82
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPublicKey;->raw:[B

    if-eqz v0, :cond_2

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 89
    :cond_0
    instance-of v1, p1, Lorg/conscrypt/OpenSslMlKemPublicKey;

    if-nez v1, :cond_1

    const/4 p1, 0x0

    return p1

    .line 92
    :cond_1
    check-cast p1, Lorg/conscrypt/OpenSslMlKemPublicKey;

    .line 93
    iget-object p1, p1, Lorg/conscrypt/OpenSslMlKemPublicKey;->raw:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1

    .line 83
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "key is destroyed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 45
    const-string v0, "ML-KEM"

    return-object v0
.end method

.method public getEncoded()[B
    .locals 2

    .line 70
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPublicKey;->algorithm:Lorg/conscrypt/MlKemAlgorithm;

    invoke-static {v0}, Lorg/conscrypt/OpenSslMlKemPublicKey;->getX509Preamble(Lorg/conscrypt/MlKemAlgorithm;)[B

    move-result-object v0

    iget-object v1, p0, Lorg/conscrypt/OpenSslMlKemPublicKey;->raw:[B

    invoke-static {v0, v1}, Lorg/conscrypt/ArrayUtils;->concat([B[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 54
    const-string v0, "X.509"

    return-object v0
.end method

.method public getMlKemAlgorithm()Lorg/conscrypt/MlKemAlgorithm;
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPublicKey;->algorithm:Lorg/conscrypt/MlKemAlgorithm;

    return-object v0
.end method

.method public getRaw()[B
    .locals 2

    .line 74
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPublicKey;->raw:[B

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 75
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 2

    .line 98
    iget-object v0, p0, Lorg/conscrypt/OpenSslMlKemPublicKey;->raw:[B

    if-eqz v0, :cond_0

    .line 101
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    iget-object v1, p0, Lorg/conscrypt/OpenSslMlKemPublicKey;->algorithm:Lorg/conscrypt/MlKemAlgorithm;

    invoke-virtual {v1}, Lorg/conscrypt/MlKemAlgorithm;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0

    .line 99
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
