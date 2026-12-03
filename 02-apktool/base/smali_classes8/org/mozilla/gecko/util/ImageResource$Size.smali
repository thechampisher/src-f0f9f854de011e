.class public Lorg/mozilla/gecko/util/ImageResource$Size;
.super Ljava/lang/Object;
.source "ImageResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/ImageResource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Size"
.end annotation


# instance fields
.field public final height:I

.field public final width:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput p1, p0, Lorg/mozilla/gecko/util/ImageResource$Size;->width:I

    .line 46
    iput p2, p0, Lorg/mozilla/gecko/util/ImageResource$Size;->height:I

    return-void
.end method
