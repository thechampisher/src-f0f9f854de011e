.class synthetic Lorg/conscrypt/OpenSslMlKemPrivateKey$1;
.super Ljava/lang/Object;
.source "OpenSslMlKemPrivateKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/OpenSslMlKemPrivateKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$conscrypt$MlKemAlgorithm:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 57
    invoke-static {}, Lorg/conscrypt/MlKemAlgorithm;->values()[Lorg/conscrypt/MlKemAlgorithm;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/conscrypt/OpenSslMlKemPrivateKey$1;->$SwitchMap$org$conscrypt$MlKemAlgorithm:[I

    :try_start_0
    sget-object v1, Lorg/conscrypt/MlKemAlgorithm;->ML_KEM_768:Lorg/conscrypt/MlKemAlgorithm;

    invoke-virtual {v1}, Lorg/conscrypt/MlKemAlgorithm;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lorg/conscrypt/OpenSslMlKemPrivateKey$1;->$SwitchMap$org$conscrypt$MlKemAlgorithm:[I

    sget-object v1, Lorg/conscrypt/MlKemAlgorithm;->ML_KEM_1024:Lorg/conscrypt/MlKemAlgorithm;

    invoke-virtual {v1}, Lorg/conscrypt/MlKemAlgorithm;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
