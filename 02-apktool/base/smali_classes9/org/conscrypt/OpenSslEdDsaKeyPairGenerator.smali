.class public final Lorg/conscrypt/OpenSslEdDsaKeyPairGenerator;
.super Ljava/security/KeyPairGenerator;
.source "OpenSslEdDsaKeyPairGenerator.java"


# static fields
.field private static final ALGORITHM:Ljava/lang/String; = "EdDSA"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    const-string v0, "EdDSA"

    invoke-direct {p0, v0}, Ljava/security/KeyPairGenerator;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public generateKeyPair()Ljava/security/KeyPair;
    .locals 4

    const/16 v0, 0x20

    .line 40
    new-array v1, v0, [B

    const/16 v2, 0x40

    .line 41
    new-array v2, v2, [B

    .line 43
    invoke-static {v1, v2}, Lorg/conscrypt/NativeCrypto;->ED25519_keypair([B[B)V

    .line 46
    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    .line 48
    new-instance v2, Ljava/security/KeyPair;

    new-instance v3, Lorg/conscrypt/OpenSslEdDsaPublicKey;

    invoke-direct {v3, v1}, Lorg/conscrypt/OpenSslEdDsaPublicKey;-><init>([B)V

    new-instance v1, Lorg/conscrypt/OpenSslEdDsaPrivateKey;

    invoke-direct {v1, v0}, Lorg/conscrypt/OpenSslEdDsaPrivateKey;-><init>([B)V

    invoke-direct {v2, v3, v1}, Ljava/security/KeyPair;-><init>(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V

    return-object v2
.end method

.method public initialize(ILjava/security/SecureRandom;)V
    .locals 0

    const/16 p2, 0xff

    if-ne p1, p2, :cond_0

    return-void

    .line 55
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "EdDSA only supports key size 255"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public initialize(Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidAlgorithmParameterException;
        }
    .end annotation

    .line 62
    new-instance p1, Ljava/security/InvalidAlgorithmParameterException;

    const-string p2, "No AlgorithmParameterSpec classes are supported"

    invoke-direct {p1, p2}, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
