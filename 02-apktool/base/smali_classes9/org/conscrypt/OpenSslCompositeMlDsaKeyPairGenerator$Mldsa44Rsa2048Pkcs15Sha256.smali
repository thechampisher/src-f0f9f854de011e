.class public Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$Mldsa44Rsa2048Pkcs15Sha256;
.super Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;
.source "OpenSslCompositeMlDsaKeyPairGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Mldsa44Rsa2048Pkcs15Sha256"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 44
    sget-object v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA44_RSA2048_PKCS15_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator;-><init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;Lorg/conscrypt/OpenSslCompositeMlDsaKeyPairGenerator$1;)V

    return-void
.end method
