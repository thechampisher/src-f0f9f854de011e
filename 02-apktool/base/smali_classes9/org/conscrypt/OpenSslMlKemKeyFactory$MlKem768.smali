.class public Lorg/conscrypt/OpenSslMlKemKeyFactory$MlKem768;
.super Lorg/conscrypt/OpenSslMlKemKeyFactory;
.source "OpenSslMlKemKeyFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/OpenSslMlKemKeyFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MlKem768"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 86
    sget-object v0, Lorg/conscrypt/MlKemAlgorithm;->ML_KEM_768:Lorg/conscrypt/MlKemAlgorithm;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/conscrypt/OpenSslMlKemKeyFactory;-><init>(Lorg/conscrypt/MlKemAlgorithm;Lorg/conscrypt/OpenSslMlKemKeyFactory$1;)V

    return-void
.end method


# virtual methods
.method supportsAlgorithm(Lorg/conscrypt/MlKemAlgorithm;)Z
    .locals 1

    .line 91
    sget-object v0, Lorg/conscrypt/MlKemAlgorithm;->ML_KEM_768:Lorg/conscrypt/MlKemAlgorithm;

    invoke-virtual {p1, v0}, Lorg/conscrypt/MlKemAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
