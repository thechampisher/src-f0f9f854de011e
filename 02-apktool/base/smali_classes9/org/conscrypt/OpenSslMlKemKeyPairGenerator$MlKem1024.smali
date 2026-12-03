.class public final Lorg/conscrypt/OpenSslMlKemKeyPairGenerator$MlKem1024;
.super Lorg/conscrypt/OpenSslMlKemKeyPairGenerator;
.source "OpenSslMlKemKeyPairGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/OpenSslMlKemKeyPairGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MlKem1024"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 65
    const-string v0, "ML-KEM-1024"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/conscrypt/OpenSslMlKemKeyPairGenerator;-><init>(Ljava/lang/String;Lorg/conscrypt/OpenSslMlKemKeyPairGenerator$1;)V

    return-void
.end method


# virtual methods
.method public generateKeyPair()Ljava/security/KeyPair;
    .locals 5

    const/16 v0, 0x40

    .line 70
    new-array v0, v0, [B

    .line 71
    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->RAND_bytes([B)V

    .line 72
    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->MLKEM1024_public_key_from_seed([B)[B

    move-result-object v1

    .line 73
    new-instance v2, Ljava/security/KeyPair;

    new-instance v3, Lorg/conscrypt/OpenSslMlKemPublicKey;

    sget-object v4, Lorg/conscrypt/MlKemAlgorithm;->ML_KEM_1024:Lorg/conscrypt/MlKemAlgorithm;

    invoke-direct {v3, v1, v4}, Lorg/conscrypt/OpenSslMlKemPublicKey;-><init>([BLorg/conscrypt/MlKemAlgorithm;)V

    new-instance v1, Lorg/conscrypt/OpenSslMlKemPrivateKey;

    sget-object v4, Lorg/conscrypt/MlKemAlgorithm;->ML_KEM_1024:Lorg/conscrypt/MlKemAlgorithm;

    invoke-direct {v1, v0, v4}, Lorg/conscrypt/OpenSslMlKemPrivateKey;-><init>([BLorg/conscrypt/MlKemAlgorithm;)V

    invoke-direct {v2, v3, v1}, Ljava/security/KeyPair;-><init>(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V

    return-object v2
.end method
