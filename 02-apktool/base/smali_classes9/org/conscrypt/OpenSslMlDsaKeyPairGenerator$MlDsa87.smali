.class public final Lorg/conscrypt/OpenSslMlDsaKeyPairGenerator$MlDsa87;
.super Lorg/conscrypt/OpenSslMlDsaKeyPairGenerator;
.source "OpenSslMlDsaKeyPairGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/OpenSslMlDsaKeyPairGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MlDsa87"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 82
    const-string v0, "ML-DSA-87"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/conscrypt/OpenSslMlDsaKeyPairGenerator;-><init>(Ljava/lang/String;Lorg/conscrypt/OpenSslMlDsaKeyPairGenerator$1;)V

    return-void
.end method


# virtual methods
.method public generateKeyPair()Ljava/security/KeyPair;
    .locals 5

    const/16 v0, 0x20

    .line 87
    new-array v0, v0, [B

    .line 88
    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->RAND_bytes([B)V

    .line 89
    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->MLDSA87_public_key_from_seed([B)[B

    move-result-object v1

    .line 90
    new-instance v2, Ljava/security/KeyPair;

    new-instance v3, Lorg/conscrypt/OpenSslMlDsaPublicKey;

    sget-object v4, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lorg/conscrypt/MlDsaAlgorithm;

    invoke-direct {v3, v1, v4}, Lorg/conscrypt/OpenSslMlDsaPublicKey;-><init>([BLorg/conscrypt/MlDsaAlgorithm;)V

    new-instance v1, Lorg/conscrypt/OpenSslMlDsaPrivateKey;

    sget-object v4, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lorg/conscrypt/MlDsaAlgorithm;

    invoke-direct {v1, v0, v4}, Lorg/conscrypt/OpenSslMlDsaPrivateKey;-><init>([BLorg/conscrypt/MlDsaAlgorithm;)V

    invoke-direct {v2, v3, v1}, Ljava/security/KeyPair;-><init>(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V

    return-object v2
.end method
