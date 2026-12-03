.class public Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$Mldsa44EcdsaP256Sha256;
.super Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;
.source "OpenSslCompositeMlDsaKeyFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Mldsa44EcdsaP256Sha256"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 64
    sget-object v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA44_ECDSA_P256_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory;-><init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;Lorg/conscrypt/OpenSslCompositeMlDsaKeyFactory$1;)V

    return-void
.end method
