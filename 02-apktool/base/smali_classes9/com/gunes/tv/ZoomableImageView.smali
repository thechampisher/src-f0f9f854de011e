.class public final Lcom/gunes/tv/ZoomableImageView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "ZoomableImageView.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0007\u0018\u00002\u00020\u0001B\'\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0012\u0010*\u001a\u00020!2\u0008\u0010+\u001a\u0004\u0018\u00010,H\u0016J(\u0010-\u001a\u00020!2\u0006\u0010.\u001a\u00020\u00072\u0006\u0010/\u001a\u00020\u00072\u0006\u00100\u001a\u00020\u00072\u0006\u00101\u001a\u00020\u0007H\u0014J\u0006\u00102\u001a\u00020!J\u0010\u00103\u001a\u00020\u001b2\u0006\u00104\u001a\u000205H\u0016J\u0008\u00106\u001a\u00020!H\u0002J \u00107\u001a\u00020!2\u0006\u00108\u001a\u00020\u000f2\u0006\u00109\u001a\u00020\u000f2\u0006\u0010:\u001a\u00020\u000fH\u0002J\u0010\u0010;\u001a\u00020!2\u0008\u0008\u0002\u0010<\u001a\u00020\u001bR\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0014\u0010\u0014\u001a\u00020\u000fX\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0013R\u0014\u0010\u0016\u001a\u00020\u000fX\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0013R\u000e\u0010\u0018\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\u001f\u001a\n\u0012\u0004\u0012\u00020!\u0018\u00010 X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\"\u0010#\"\u0004\u0008$\u0010%R\u000e\u0010&\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020)X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006="
    }
    d2 = {
        "Lcom/gunes/tv/ZoomableImageView;",
        "Landroidx/appcompat/widget/AppCompatImageView;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "defStyleAttr",
        "",
        "<init>",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "currentMatrix",
        "Landroid/graphics/Matrix;",
        "matrixValues",
        "",
        "baseScale",
        "",
        "value",
        "currentScale",
        "getCurrentScale",
        "()F",
        "minScale",
        "getMinScale",
        "maxScale",
        "getMaxScale",
        "lastTouchX",
        "lastTouchY",
        "isDragging",
        "",
        "activePointerId",
        "zoomAnimator",
        "Landroid/animation/ValueAnimator;",
        "onSingleTapListener",
        "Lkotlin/Function0;",
        "",
        "getOnSingleTapListener",
        "()Lkotlin/jvm/functions/Function0;",
        "setOnSingleTapListener",
        "(Lkotlin/jvm/functions/Function0;)V",
        "scaleGestureDetector",
        "Landroid/view/ScaleGestureDetector;",
        "gestureDetector",
        "Landroid/view/GestureDetector;",
        "setImageDrawable",
        "drawable",
        "Landroid/graphics/drawable/Drawable;",
        "onSizeChanged",
        "w",
        "h",
        "oldw",
        "oldh",
        "initBaseMatrix",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "checkAndApplyMatrix",
        "animateZoom",
        "targetScale",
        "focusX",
        "focusY",
        "resetZoom",
        "animate",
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


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private activePointerId:I

.field private baseScale:F

.field private final currentMatrix:Landroid/graphics/Matrix;

.field private currentScale:F

.field private final gestureDetector:Landroid/view/GestureDetector;

.field private isDragging:Z

.field private lastTouchX:F

.field private lastTouchY:F

.field private final matrixValues:[F

.field private final maxScale:F

.field private final minScale:F

.field private onSingleTapListener:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final scaleGestureDetector:Landroid/view/ScaleGestureDetector;

.field private zoomAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public static synthetic $r8$lambda$ehLKEI2CUJ6l-pOep906i5M4FwM(Lcom/gunes/tv/ZoomableImageView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ZoomableImageView;->setImageDrawable$lambda$0(Lcom/gunes/tv/ZoomableImageView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wYUPdNw7szg18jj2_vNigkgzeAA(Lcom/gunes/tv/ZoomableImageView;FFLandroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ZoomableImageView;->animateZoom$lambda$0$0(Lcom/gunes/tv/ZoomableImageView;FFLandroid/animation/ValueAnimator;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/ZoomableImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/ZoomableImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 20
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    iput-object p2, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    const/16 p2, 0x9

    .line 21
    new-array p2, p2, [F

    iput-object p2, p0, Lcom/gunes/tv/ZoomableImageView;->matrixValues:[F

    const/high16 p2, 0x3f800000    # 1.0f

    .line 23
    iput p2, p0, Lcom/gunes/tv/ZoomableImageView;->baseScale:F

    .line 24
    iput p2, p0, Lcom/gunes/tv/ZoomableImageView;->currentScale:F

    .line 27
    iput p2, p0, Lcom/gunes/tv/ZoomableImageView;->minScale:F

    const/high16 p2, 0x40c00000    # 6.0f

    .line 28
    iput p2, p0, Lcom/gunes/tv/ZoomableImageView;->maxScale:F

    const/4 p2, -0x1

    .line 33
    iput p2, p0, Lcom/gunes/tv/ZoomableImageView;->activePointerId:I

    .line 39
    new-instance p2, Landroid/view/ScaleGestureDetector;

    .line 41
    new-instance p3, Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;

    invoke-direct {p3, p0}, Lcom/gunes/tv/ZoomableImageView$scaleGestureDetector$1;-><init>(Lcom/gunes/tv/ZoomableImageView;)V

    check-cast p3, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    .line 39
    invoke-direct {p2, p1, p3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lcom/gunes/tv/ZoomableImageView;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    .line 57
    new-instance p2, Landroid/view/GestureDetector;

    .line 59
    new-instance p3, Lcom/gunes/tv/ZoomableImageView$gestureDetector$1;

    invoke-direct {p3, p0}, Lcom/gunes/tv/ZoomableImageView$gestureDetector$1;-><init>(Lcom/gunes/tv/ZoomableImageView;)V

    check-cast p3, Landroid/view/GestureDetector$OnGestureListener;

    .line 57
    invoke-direct {p2, p1, p3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p2, p0, Lcom/gunes/tv/ZoomableImageView;->gestureDetector:Landroid/view/GestureDetector;

    .line 74
    sget-object p1, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/ZoomableImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 14
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/ZoomableImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static final synthetic access$animateZoom(Lcom/gunes/tv/ZoomableImageView;FFF)V
    .locals 0

    .line 14
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/ZoomableImageView;->animateZoom(FFF)V

    return-void
.end method

.method public static final synthetic access$checkAndApplyMatrix(Lcom/gunes/tv/ZoomableImageView;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/gunes/tv/ZoomableImageView;->checkAndApplyMatrix()V

    return-void
.end method

.method public static final synthetic access$getCurrentMatrix$p(Lcom/gunes/tv/ZoomableImageView;)Landroid/graphics/Matrix;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method public static final synthetic access$setCurrentScale$p(Lcom/gunes/tv/ZoomableImageView;F)V
    .locals 0

    .line 14
    iput p1, p0, Lcom/gunes/tv/ZoomableImageView;->currentScale:F

    return-void
.end method

.method private final animateZoom(FFF)V
    .locals 3

    .line 221
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->zoomAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 223
    :cond_0
    iget v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentScale:F

    const/4 v1, 0x2

    .line 224
    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0xfa

    .line 225
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 226
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    check-cast v0, Landroid/animation/TimeInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 227
    new-instance v0, Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2, p3}, Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/ZoomableImageView;FF)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 234
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 224
    iput-object p1, p0, Lcom/gunes/tv/ZoomableImageView;->zoomAnimator:Landroid/animation/ValueAnimator;

    return-void
.end method

.method private static final animateZoom$lambda$0$0(Lcom/gunes/tv/ZoomableImageView;FFLandroid/animation/ValueAnimator;)V
    .locals 2

    const-string v0, "animator"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    .line 229
    iget v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentScale:F

    div-float v0, p3, v0

    .line 230
    iget-object v1, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0, v0, p1, p2}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 231
    iput p3, p0, Lcom/gunes/tv/ZoomableImageView;->currentScale:F

    .line 232
    invoke-direct {p0}, Lcom/gunes/tv/ZoomableImageView;->checkAndApplyMatrix()V

    return-void
.end method

.method private final checkAndApplyMatrix()V
    .locals 11

    .line 178
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 179
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    .line 180
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    .line 181
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 182
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    cmpg-float v5, v1, v4

    if-lez v5, :cond_4

    cmpg-float v5, v0, v4

    if-lez v5, :cond_4

    cmpg-float v5, v2, v4

    if-lez v5, :cond_4

    cmpg-float v5, v3, v4

    if-gtz v5, :cond_1

    goto :goto_2

    .line 186
    :cond_1
    iget-object v5, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    iget-object v6, p0, Lcom/gunes/tv/ZoomableImageView;->matrixValues:[F

    invoke-virtual {v5, v6}, Landroid/graphics/Matrix;->getValues([F)V

    .line 187
    iget-object v5, p0, Lcom/gunes/tv/ZoomableImageView;->matrixValues:[F

    const/4 v6, 0x0

    aget v6, v5, v6

    const/4 v7, 0x4

    .line 188
    aget v7, v5, v7

    const/4 v8, 0x2

    .line 189
    aget v9, v5, v8

    const/4 v10, 0x5

    .line 190
    aget v5, v5, v10

    mul-float/2addr v1, v6

    mul-float/2addr v0, v7

    cmpg-float v6, v1, v2

    const/high16 v7, 0x40000000    # 2.0f

    if-gtz v6, :cond_2

    sub-float/2addr v2, v1

    div-float/2addr v2, v7

    goto :goto_0

    :cond_2
    sub-float/2addr v2, v1

    .line 201
    invoke-static {v9, v2, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    :goto_0
    cmpg-float v1, v0, v3

    if-gtz v1, :cond_3

    sub-float/2addr v3, v0

    div-float/2addr v3, v7

    goto :goto_1

    :cond_3
    sub-float/2addr v3, v0

    .line 210
    invoke-static {v5, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    .line 213
    :goto_1
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->matrixValues:[F

    aput v2, v0, v8

    .line 214
    aput v3, v0, v10

    .line 215
    iget-object v1, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->setValues([F)V

    .line 217
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, v0}, Lcom/gunes/tv/ZoomableImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    :cond_4
    :goto_2
    return-void
.end method

.method public static synthetic resetZoom$default(Lcom/gunes/tv/ZoomableImageView;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    .line 238
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ZoomableImageView;->resetZoom(Z)V

    return-void
.end method

.method private static final setImageDrawable$lambda$0(Lcom/gunes/tv/ZoomableImageView;)V
    .locals 0

    .line 80
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->initBaseMatrix()V

    return-void
.end method


# virtual methods
.method public final getCurrentScale()F
    .locals 1

    .line 24
    iget v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentScale:F

    return v0
.end method

.method public final getMaxScale()F
    .locals 1

    .line 28
    iget v0, p0, Lcom/gunes/tv/ZoomableImageView;->maxScale:F

    return v0
.end method

.method public final getMinScale()F
    .locals 1

    .line 27
    iget v0, p0, Lcom/gunes/tv/ZoomableImageView;->minScale:F

    return v0
.end method

.method public final getOnSingleTapListener()Lkotlin/jvm/functions/Function0;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->onSingleTapListener:Lkotlin/jvm/functions/Function0;

    return-object v0
.end method

.method public final initBaseMatrix()V
    .locals 6

    .line 90
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    .line 92
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    .line 93
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 94
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    cmpg-float v5, v1, v4

    if-lez v5, :cond_3

    cmpg-float v5, v0, v4

    if-lez v5, :cond_3

    cmpg-float v5, v2, v4

    if-lez v5, :cond_3

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_1

    goto :goto_0

    .line 98
    :cond_1
    iget-object v4, p0, Lcom/gunes/tv/ZoomableImageView;->zoomAnimator:Landroid/animation/ValueAnimator;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_2
    div-float v4, v2, v1

    div-float v5, v3, v0

    .line 100
    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v4

    iput v4, p0, Lcom/gunes/tv/ZoomableImageView;->baseScale:F

    const/high16 v5, 0x3f800000    # 1.0f

    .line 101
    iput v5, p0, Lcom/gunes/tv/ZoomableImageView;->currentScale:F

    mul-float/2addr v1, v4

    mul-float/2addr v0, v4

    sub-float/2addr v2, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v2, v1

    sub-float/2addr v3, v0

    div-float/2addr v3, v1

    .line 108
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 109
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/gunes/tv/ZoomableImageView;->baseScale:F

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 110
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 112
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, v0}, Lcom/gunes/tv/ZoomableImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    :cond_3
    :goto_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 85
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/appcompat/widget/AppCompatImageView;->onSizeChanged(IIII)V

    .line 86
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->initBaseMatrix()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 117
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 119
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    const/4 v3, -0x1

    if-eq v0, v2, :cond_5

    const/4 v4, 0x2

    if-eq v0, v4, :cond_2

    const/4 v4, 0x3

    if-eq v0, v4, :cond_5

    const/4 v3, 0x6

    if-eq v0, v3, :cond_0

    goto/16 :goto_0

    .line 155
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 156
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    .line 157
    iget v4, p0, Lcom/gunes/tv/ZoomableImageView;->activePointerId:I

    if-ne v3, v4, :cond_8

    if-nez v0, :cond_1

    move v1, v2

    .line 159
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ge v1, v0, :cond_8

    .line 160
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/gunes/tv/ZoomableImageView;->lastTouchX:F

    .line 161
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iput v0, p0, Lcom/gunes/tv/ZoomableImageView;->lastTouchY:F

    .line 162
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/gunes/tv/ZoomableImageView;->activePointerId:I

    goto/16 :goto_0

    .line 129
    :cond_2
    iget v0, p0, Lcom/gunes/tv/ZoomableImageView;->activePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-eq v0, v3, :cond_8

    .line 131
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    .line 132
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    .line 134
    iget v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentScale:F

    const v3, 0x3f8147ae    # 1.01f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v0

    if-nez v0, :cond_4

    .line 135
    iget v0, p0, Lcom/gunes/tv/ZoomableImageView;->lastTouchX:F

    sub-float v0, v1, v0

    .line 136
    iget v3, p0, Lcom/gunes/tv/ZoomableImageView;->lastTouchY:F

    sub-float v3, p1, v3

    .line 138
    iget-boolean v4, p0, Lcom/gunes/tv/ZoomableImageView;->isDragging:Z

    if-nez v4, :cond_3

    float-to-double v4, v0

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    cmpl-double v4, v4, v6

    if-lez v4, :cond_3

    .line 139
    iput-boolean v2, p0, Lcom/gunes/tv/ZoomableImageView;->isDragging:Z

    .line 142
    :cond_3
    iget-boolean v4, p0, Lcom/gunes/tv/ZoomableImageView;->isDragging:Z

    if-eqz v4, :cond_4

    .line 143
    iget-object v4, p0, Lcom/gunes/tv/ZoomableImageView;->currentMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v0, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 144
    invoke-direct {p0}, Lcom/gunes/tv/ZoomableImageView;->checkAndApplyMatrix()V

    .line 145
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 149
    :cond_4
    iput v1, p0, Lcom/gunes/tv/ZoomableImageView;->lastTouchX:F

    .line 150
    iput p1, p0, Lcom/gunes/tv/ZoomableImageView;->lastTouchY:F

    goto :goto_0

    .line 168
    :cond_5
    iput v3, p0, Lcom/gunes/tv/ZoomableImageView;->activePointerId:I

    .line 169
    iput-boolean v1, p0, Lcom/gunes/tv/ZoomableImageView;->isDragging:Z

    .line 170
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    .line 121
    :cond_6
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/gunes/tv/ZoomableImageView;->activePointerId:I

    .line 122
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/gunes/tv/ZoomableImageView;->lastTouchX:F

    .line 123
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/gunes/tv/ZoomableImageView;->lastTouchY:F

    .line 124
    iput-boolean v1, p0, Lcom/gunes/tv/ZoomableImageView;->isDragging:Z

    .line 125
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_8

    iget v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentScale:F

    const v3, 0x3f866666    # 1.05f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_7

    move v1, v2

    :cond_7
    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_8
    :goto_0
    return v2
.end method

.method public final resetZoom(Z)V
    .locals 3

    .line 239
    iget v0, p0, Lcom/gunes/tv/ZoomableImageView;->currentScale:F

    iget v1, p0, Lcom/gunes/tv/ZoomableImageView;->minScale:F

    cmpg-float v0, v0, v1

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 241
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v0

    invoke-direct {p0, v1, p1, v2}, Lcom/gunes/tv/ZoomableImageView;->animateZoom(FFF)V

    return-void

    .line 243
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->initBaseMatrix()V

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 78
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 79
    new-instance p1, Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ZoomableImageView;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/ZoomableImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setOnSingleTapListener(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/gunes/tv/ZoomableImageView;->onSingleTapListener:Lkotlin/jvm/functions/Function0;

    return-void
.end method
