.class public final Lorg/conscrypt/OpenSslSlhDsaKeyPairGenerator;
.super Ljava/security/KeyPairGenerator;
.source "OpenSslSlhDsaKeyPairGenerator.java"


# static fields
.field private static final ALGORITHM:Ljava/lang/String; = "SLH-DSA-SHA2-128S"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    const-string v0, "SLH-DSA-SHA2-128S"

    invoke-direct {p0, v0}, Ljava/security/KeyPairGenerator;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public generateKeyPair()Ljava/security/KeyPair;
    .locals 4

    const/16 v0, 0x40

    .line 44
    new-array v0, v0, [B

    const/16 v1, 0x20

    .line 45
    new-array v1, v1, [B

    .line 46
    invoke-static {v1, v0}, Lorg/conscrypt/NativeCrypto;->SLHDSA_SHA2_128S_generate_key([B[B)V

    .line 48
    new-instance v2, Ljava/security/KeyPair;

    new-instance v3, Lorg/conscrypt/OpenSslSlhDsaPublicKey;

    invoke-direct {v3, v1}, Lorg/conscrypt/OpenSslSlhDsaPublicKey;-><init>([B)V

    new-instance v1, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;

    invoke-direct {v1, v0}, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;-><init>([B)V

    invoke-direct {v2, v3, v1}, Ljava/security/KeyPair;-><init>(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V

    return-object v2
.end method

.method public initialize(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidParameterException;
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    .line 38
    :cond_0
    new-instance p1, Ljava/security/InvalidParameterException;

    const-string v0, "SLH-DSA only supports -1 for bits"

    invoke-direct {p1, v0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
