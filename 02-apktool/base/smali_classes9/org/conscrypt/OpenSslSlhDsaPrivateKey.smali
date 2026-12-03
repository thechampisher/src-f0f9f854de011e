.class public Lorg/conscrypt/OpenSslSlhDsaPrivateKey;
.super Ljava/lang/Object;
.source "OpenSslSlhDsaPrivateKey.java"

# interfaces
.implements Ljava/security/PrivateKey;


# static fields
.field static final PRIVATE_KEY_SIZE_BYTES:I = 0x40

.field private static final serialVersionUID:J = -0x78178895bb6e0135L


# instance fields
.field private raw:[B


# direct methods
.method public constructor <init>([B)V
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

    iput-object p1, p0, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    return-void

    .line 36
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid key size"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 94
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 95
    iget-object p1, p0, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    array-length p1, p1

    const/16 v0, 0x40

    if-ne p1, v0, :cond_0

    return-void

    .line 96
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid key size"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    .line 65
    iget-object v0, p0, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 66
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 81
    :cond_0
    instance-of v0, p1, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return p1

    .line 84
    :cond_1
    check-cast p1, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;

    .line 85
    iget-object v0, p0, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    iget-object p1, p1, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    invoke-static {v0, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p1

    return p1
.end method

.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 43
    const-string v0, "SLH-DSA-SHA2-128S"

    return-object v0
.end method

.method public getEncoded()[B
    .locals 2

    .line 53
    sget-object v0, Lorg/conscrypt/OpenSslSlhDsaKeyFactory;->pkcs8Preamble:[B

    iget-object v1, p0, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    invoke-static {v0, v1}, Lorg/conscrypt/ArrayUtils;->concat([B[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 48
    const-string v0, "PKCS#8"

    return-object v0
.end method

.method public getRaw()[B
    .locals 2

    .line 57
    iget-object v0, p0, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    if-eqz v0, :cond_0

    .line 60
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 58
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 1

    .line 90
    iget-object v0, p0, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method

.method public isDestroyed()Z
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
