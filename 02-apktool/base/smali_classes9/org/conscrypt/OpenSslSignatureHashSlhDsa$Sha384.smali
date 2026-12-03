.class public final Lorg/conscrypt/OpenSslSignatureHashSlhDsa$Sha384;
.super Lorg/conscrypt/OpenSslSignatureHashSlhDsa;
.source "OpenSslSignatureHashSlhDsa.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/OpenSslSignatureHashSlhDsa;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Sha384"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x2a1

    .line 46
    invoke-direct {p0, v0}, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;-><init>(I)V

    return-void
.end method
