.class final Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;
.super Ljava/lang/Object;
.source "GunesVisionProEngine.kt"

# interfaces
.implements Landroidx/media3/effect/GlMatrixTransformation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesVisionProEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MaxResolutionCapEffect"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0018\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\u0003H\u0016J\u0018\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\u0003H\u0016J\u0010\u0010\u000f\u001a\u00020\u00082\u0006\u0010\u0010\u001a\u00020\u0011H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;",
        "Landroidx/media3/effect/GlMatrixTransformation;",
        "maxLongSide",
        "",
        "maxShortSide",
        "<init>",
        "(II)V",
        "identityMatrix",
        "",
        "isNoOp",
        "",
        "inputWidth",
        "inputHeight",
        "configure",
        "Landroidx/media3/common/util/Size;",
        "getGlMatrixArray",
        "presentationTimeUs",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final identityMatrix:[F

.field private final maxLongSide:I

.field private final maxShortSide:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 1019
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1020
    iput p1, p0, Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;->maxLongSide:I

    .line 1021
    iput p2, p0, Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;->maxShortSide:I

    .line 1023
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->create4x4IdentityMatrix()[F

    move-result-object p1

    const-string p2, "create4x4IdentityMatrix(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;->identityMatrix:[F

    return-void
.end method


# virtual methods
.method public configure(II)Landroidx/media3/common/util/Size;
    .locals 4

    const/4 v0, 0x2

    .line 1033
    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 1034
    invoke-static {p2, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p2

    .line 1035
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    .line 1036
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    .line 1037
    iget v3, p0, Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;->maxLongSide:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget v1, p0, Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;->maxShortSide:I

    int-to-float v1, v1

    div-float/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3f7ae148    # 0.98f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_0

    .line 1039
    new-instance v0, Landroidx/media3/common/util/Size;

    invoke-direct {v0, p1, p2}, Landroidx/media3/common/util/Size;-><init>(II)V

    return-object v0

    :cond_0
    int-to-float p1, p1

    mul-float/2addr p1, v1

    .line 1041
    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p1

    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    and-int/lit8 p1, p1, -0x2

    int-to-float p2, p2

    mul-float/2addr p2, v1

    .line 1042
    invoke-static {p2}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p2

    invoke-static {p2, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    and-int/lit8 p2, p2, -0x2

    .line 1043
    new-instance v0, Landroidx/media3/common/util/Size;

    invoke-direct {v0, p1, p2}, Landroidx/media3/common/util/Size;-><init>(II)V

    return-object v0
.end method

.method public getGlMatrixArray(J)[F
    .locals 0

    .line 1046
    iget-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;->identityMatrix:[F

    return-object p1
.end method

.method public isNoOp(II)Z
    .locals 2

    const/4 v0, 0x0

    if-lez p1, :cond_1

    if-gtz p2, :cond_0

    goto :goto_0

    .line 1027
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1028
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1029
    iget p2, p0, Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;->maxLongSide:I

    if-gt v1, p2, :cond_1

    iget p2, p0, Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;->maxShortSide:I

    if-gt p1, p2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v0
.end method
