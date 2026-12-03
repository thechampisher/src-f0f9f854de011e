.class public Lorg/conscrypt/HpkeImpl$MlKem1024HkdfSha256Aes128Gcm;
.super Lorg/conscrypt/HpkeImpl$HpkeMlKemImpl;
.source "HpkeImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/HpkeImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MlKem1024HkdfSha256Aes128Gcm"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 321
    new-instance v0, Lorg/conscrypt/HpkeSuite;

    const/16 v1, 0x42

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/HpkeSuite;-><init>(III)V

    invoke-direct {p0, v0}, Lorg/conscrypt/HpkeImpl$HpkeMlKemImpl;-><init>(Lorg/conscrypt/HpkeSuite;)V

    return-void
.end method
