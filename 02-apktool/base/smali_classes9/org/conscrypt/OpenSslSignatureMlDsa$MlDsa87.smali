.class public Lorg/conscrypt/OpenSslSignatureMlDsa$MlDsa87;
.super Lorg/conscrypt/OpenSslSignatureMlDsa;
.source "OpenSslSignatureMlDsa.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/OpenSslSignatureMlDsa;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MlDsa87"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 84
    invoke-direct {p0}, Lorg/conscrypt/OpenSslSignatureMlDsa;-><init>()V

    return-void
.end method


# virtual methods
.method supportsAlgorithm(Lorg/conscrypt/MlDsaAlgorithm;)Z
    .locals 1

    .line 88
    sget-object v0, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lorg/conscrypt/MlDsaAlgorithm;

    invoke-virtual {p1, v0}, Lorg/conscrypt/MlDsaAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
