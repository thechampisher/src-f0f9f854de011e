.class public Lorg/conscrypt/OpenSslSlhDsaPublicKey;
.super Ljava/lang/Object;
.source "OpenSslSlhDsaPublicKey.java"

# interfaces
.implements Ljava/security/PublicKey;


# static fields
.field static final PUBLIC_KEY_SIZE_BYTES:I = 0x20

.field private static final serialVersionUID:J = 0x4589aa00e279d127L


# instance fields
.field private final raw:[B


# direct methods
.method public constructor <init>([B)V
    .locals 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    array-length v0, p1

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    .line 37
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lorg/conscrypt/OpenSslSlhDsaPublicKey;->raw:[B

    return-void

    .line 35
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

    .line 87
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 88
    iget-object p1, p0, Lorg/conscrypt/OpenSslSlhDsaPublicKey;->raw:[B

    array-length p1, p1

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    return-void

    .line 89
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

    .line 94
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 64
    iget-object v0, p0, Lorg/conscrypt/OpenSslSlhDsaPublicKey;->raw:[B

    if-eqz v0, :cond_2

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 71
    :cond_0
    instance-of v1, p1, Lorg/conscrypt/OpenSslSlhDsaPublicKey;

    if-nez v1, :cond_1

    const/4 p1, 0x0

    return p1

    .line 74
    :cond_1
    check-cast p1, Lorg/conscrypt/OpenSslSlhDsaPublicKey;

    .line 75
    iget-object p1, p1, Lorg/conscrypt/OpenSslSlhDsaPublicKey;->raw:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1

    .line 65
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "key is destroyed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 42
    const-string v0, "SLH-DSA-SHA2-128S"

    return-object v0
.end method

.method public getEncoded()[B
    .locals 2

    .line 52
    sget-object v0, Lorg/conscrypt/OpenSslSlhDsaKeyFactory;->x509Preamble:[B

    iget-object v1, p0, Lorg/conscrypt/OpenSslSlhDsaPublicKey;->raw:[B

    invoke-static {v0, v1}, Lorg/conscrypt/ArrayUtils;->concat([B[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 47
    const-string v0, "X.509"

    return-object v0
.end method

.method public getRaw()[B
    .locals 2

    .line 56
    iget-object v0, p0, Lorg/conscrypt/OpenSslSlhDsaPublicKey;->raw:[B

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 57
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 2

    .line 80
    iget-object v0, p0, Lorg/conscrypt/OpenSslSlhDsaPublicKey;->raw:[B

    if-eqz v0, :cond_0

    .line 83
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0

    .line 81
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
