.class public Lorg/conscrypt/ScryptSecretKeyFactory;
.super Ljavax/crypto/SecretKeyFactorySpi;
.source "ScryptSecretKeyFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/conscrypt/ScryptSecretKeyFactory$ScryptKey;,
        Lorg/conscrypt/ScryptSecretKeyFactory$NotImplementedException;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljavax/crypto/SecretKeyFactorySpi;-><init>()V

    return-void
.end method

.method private getValue(Ljava/security/spec/KeySpec;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 71
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, [Ljava/lang/Class;

    invoke-virtual {v0, p2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 72
    invoke-virtual {p2, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method protected engineGenerateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 37
    instance-of v0, p1, Lorg/conscrypt/ScryptKeySpec;

    if-eqz v0, :cond_0

    .line 38
    check-cast p1, Lorg/conscrypt/ScryptKeySpec;

    .line 39
    invoke-virtual {p1}, Lorg/conscrypt/ScryptKeySpec;->getPassword()[C

    move-result-object v0

    .line 40
    invoke-virtual {p1}, Lorg/conscrypt/ScryptKeySpec;->getSalt()[B

    move-result-object v1

    .line 41
    invoke-virtual {p1}, Lorg/conscrypt/ScryptKeySpec;->getCostParameter()I

    move-result v2

    .line 42
    invoke-virtual {p1}, Lorg/conscrypt/ScryptKeySpec;->getBlockSize()I

    move-result v3

    .line 43
    invoke-virtual {p1}, Lorg/conscrypt/ScryptKeySpec;->getParallelizationParameter()I

    move-result v4

    .line 44
    invoke-virtual {p1}, Lorg/conscrypt/ScryptKeySpec;->getKeyLength()I

    move-result p1

    :goto_0
    move v5, v4

    move v4, v3

    move v3, v2

    move-object v2, v1

    goto :goto_1

    .line 49
    :cond_0
    :try_start_0
    const-string v0, "getPassword"

    invoke-direct {p0, p1, v0}, Lorg/conscrypt/ScryptSecretKeyFactory;->getValue(Ljava/security/spec/KeySpec;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    .line 50
    const-string v1, "getSalt"

    invoke-direct {p0, p1, v1}, Lorg/conscrypt/ScryptSecretKeyFactory;->getValue(Ljava/security/spec/KeySpec;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 51
    const-string v2, "getCostParameter"

    invoke-direct {p0, p1, v2}, Lorg/conscrypt/ScryptSecretKeyFactory;->getValue(Ljava/security/spec/KeySpec;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 52
    const-string v3, "getBlockSize"

    invoke-direct {p0, p1, v3}, Lorg/conscrypt/ScryptSecretKeyFactory;->getValue(Ljava/security/spec/KeySpec;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 53
    const-string v4, "getParallelizationParameter"

    invoke-direct {p0, p1, v4}, Lorg/conscrypt/ScryptSecretKeyFactory;->getValue(Ljava/security/spec/KeySpec;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 54
    const-string v5, "getKeyLength"

    invoke-direct {p0, p1, v5}, Lorg/conscrypt/ScryptSecretKeyFactory;->getValue(Ljava/security/spec/KeySpec;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 60
    :goto_1
    rem-int/lit8 v1, p1, 0x8

    if-nez v1, :cond_1

    .line 64
    new-instance v7, Lorg/conscrypt/ScryptSecretKeyFactory$ScryptKey;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 65
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    div-int/lit8 v6, p1, 0x8

    .line 64
    invoke-static/range {v1 .. v6}, Lorg/conscrypt/NativeCrypto;->Scrypt_generate_key([B[BIIII)[B

    move-result-object p1

    invoke-direct {v7, p1}, Lorg/conscrypt/ScryptSecretKeyFactory$ScryptKey;-><init>([B)V

    return-object v7

    .line 61
    :cond_1
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v0, "Cannot produce fractional-byte outputs"

    invoke-direct {p1, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 56
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    const-string v1, "Not a valid scrypt KeySpec"

    invoke-direct {v0, v1, p1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method protected engineGetKeySpec(Ljavax/crypto/SecretKey;Ljava/lang/Class;)Ljava/security/spec/KeySpec;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 80
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string p2, "Null KeySpec"

    invoke-direct {p1, p2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 82
    :cond_0
    new-instance p1, Lorg/conscrypt/ScryptSecretKeyFactory$NotImplementedException;

    invoke-direct {p1}, Lorg/conscrypt/ScryptSecretKeyFactory$NotImplementedException;-><init>()V

    throw p1
.end method

.method protected engineTranslateKey(Ljavax/crypto/SecretKey;)Ljavax/crypto/SecretKey;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 88
    new-instance p1, Ljava/security/InvalidKeyException;

    const-string v0, "Null SecretKey"

    invoke-direct {p1, v0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 90
    :cond_0
    new-instance p1, Lorg/conscrypt/ScryptSecretKeyFactory$NotImplementedException;

    invoke-direct {p1}, Lorg/conscrypt/ScryptSecretKeyFactory$NotImplementedException;-><init>()V

    throw p1
.end method
