.class public final Lorg/conscrypt/OpenSslXwingKeyPairGenerator;
.super Ljava/security/KeyPairGenerator;
.source "OpenSslXwingKeyPairGenerator.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    const-string v0, "XWING"

    invoke-direct {p0, v0}, Ljava/security/KeyPairGenerator;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public generateKeyPair()Ljava/security/KeyPair;
    .locals 4

    const/16 v0, 0x20

    .line 42
    new-array v0, v0, [B

    .line 43
    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->RAND_bytes([B)V

    .line 44
    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->XWING_public_key_from_seed([B)[B

    move-result-object v1

    .line 45
    new-instance v2, Ljava/security/KeyPair;

    new-instance v3, Lorg/conscrypt/OpenSslXwingPublicKey;

    invoke-direct {v3, v1}, Lorg/conscrypt/OpenSslXwingPublicKey;-><init>([B)V

    new-instance v1, Lorg/conscrypt/OpenSslXwingPrivateKey;

    invoke-direct {v1, v0}, Lorg/conscrypt/OpenSslXwingPrivateKey;-><init>([B)V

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

    .line 36
    :cond_0
    new-instance p1, Ljava/security/InvalidParameterException;

    const-string v0, "XWING only supports -1 for bits"

    invoke-direct {p1, v0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
