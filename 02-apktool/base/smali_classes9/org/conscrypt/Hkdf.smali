.class public final Lorg/conscrypt/Hkdf;
.super Ljava/lang/Object;
.source "Hkdf.java"


# instance fields
.field private final hmacName:Ljava/lang/String;

.field private final macLength:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    iput-object p1, p0, Lorg/conscrypt/Hkdf;->hmacName:Ljava/lang/String;

    .line 51
    invoke-static {p1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object p1

    invoke-virtual {p1}, Ljavax/crypto/Mac;->getMacLength()I

    move-result p1

    iput p1, p0, Lorg/conscrypt/Hkdf;->macLength:I

    return-void
.end method

.method private getMac([B)Ljavax/crypto/Mac;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lorg/conscrypt/Hkdf;->hmacName:Ljava/lang/String;

    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v0

    .line 121
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    const-string v2, "RAW"

    invoke-direct {v1, p1, v2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v0, v1}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    return-object v0
.end method


# virtual methods
.method public expand([B[BI)[B
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 94
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p3, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 96
    :goto_0
    const-string v3, "Negative length"

    invoke-static {v2, v3}, Lorg/conscrypt/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 97
    invoke-virtual {p0}, Lorg/conscrypt/Hkdf;->getMacLength()I

    move-result v2

    mul-int/lit16 v2, v2, 0xff

    if-gt p3, v2, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    const-string v3, "Length too long"

    invoke-static {v2, v3}, Lorg/conscrypt/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 98
    invoke-direct {p0, p1}, Lorg/conscrypt/Hkdf;->getMac([B)Ljavax/crypto/Mac;

    move-result-object p1

    .line 99
    invoke-virtual {p0}, Lorg/conscrypt/Hkdf;->getMacLength()I

    move-result v2

    .line 101
    new-array v3, v1, [B

    .line 102
    new-array v4, p3, [B

    .line 104
    new-array v5, v0, [B

    aput-byte v1, v5, v1

    move v6, v1

    :goto_2
    if-ge v6, p3, :cond_2

    .line 106
    aget-byte v7, v5, v1

    add-int/2addr v7, v0

    int-to-byte v7, v7

    aput-byte v7, v5, v1

    .line 107
    invoke-virtual {p1, v3}, Ljavax/crypto/Mac;->update([B)V

    .line 108
    invoke-virtual {p1, p2}, Ljavax/crypto/Mac;->update([B)V

    .line 109
    invoke-virtual {p1, v5}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object v3

    sub-int v7, p3, v6

    .line 110
    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 111
    invoke-static {v3, v1, v4, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v6, v7

    goto :goto_2

    :cond_2
    return-object v4
.end method

.method public extract([B[B)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 71
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    array-length v0, p2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Empty keying material"

    invoke-static {v0, v1}, Lorg/conscrypt/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 74
    array-length v0, p1

    if-nez v0, :cond_1

    .line 75
    invoke-virtual {p0}, Lorg/conscrypt/Hkdf;->getMacLength()I

    move-result p1

    new-array p1, p1, [B

    .line 77
    :cond_1
    invoke-direct {p0, p1}, Lorg/conscrypt/Hkdf;->getMac([B)Ljavax/crypto/Mac;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p1

    return-object p1
.end method

.method public getMacLength()I
    .locals 1

    .line 56
    iget v0, p0, Lorg/conscrypt/Hkdf;->macLength:I

    return v0
.end method
