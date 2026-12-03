.class public final Lcom/gunes/tv/UiColorDrawables;
.super Ljava/lang/Object;
.source "UiColorDrawables.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J@\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0001\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0001\u0010\n\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\r\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\tJ6\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0001\u0010\n\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\r\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\tJ\"\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0001\u0010\u0012\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000cJ\u001a\u0010\u0013\u001a\u00020\t2\u0008\u0008\u0001\u0010\u0012\u001a\u00020\t2\u0006\u0010\u0014\u001a\u00020\u000cH\u0003J\u0014\u0010\u0015\u001a\u00020\u000c*\u00020\u00072\u0006\u0010\u0016\u001a\u00020\u000cH\u0002J\u0014\u0010\u0017\u001a\u00020\t*\u00020\u00072\u0006\u0010\u0016\u001a\u00020\u000cH\u0002\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/gunes/tv/UiColorDrawables;",
        "",
        "<init>",
        "()V",
        "buildCardBackgroundSelector",
        "Landroid/graphics/drawable/StateListDrawable;",
        "context",
        "Landroid/content/Context;",
        "backgroundColor",
        "",
        "borderColor",
        "cornerRadiusDp",
        "",
        "normalStrokeDp",
        "focusedStrokeDp",
        "buildCardOverlaySelector",
        "buildRoundedRect",
        "Landroid/graphics/drawable/GradientDrawable;",
        "color",
        "withAlpha",
        "alphaFraction",
        "dp",
        "value",
        "dpInt",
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
.field public static final $stable:I

.field public static final INSTANCE:Lcom/gunes/tv/UiColorDrawables;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/UiColorDrawables;

    invoke-direct {v0}, Lcom/gunes/tv/UiColorDrawables;-><init>()V

    sput-object v0, Lcom/gunes/tv/UiColorDrawables;->INSTANCE:Lcom/gunes/tv/UiColorDrawables;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic buildCardBackgroundSelector$default(Lcom/gunes/tv/UiColorDrawables;Landroid/content/Context;IIFIIILjava/lang/Object;)Landroid/graphics/drawable/StateListDrawable;
    .locals 7

    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_0

    const/high16 p4, 0x41000000    # 8.0f

    :cond_0
    move v4, p4

    and-int/lit8 p4, p7, 0x10

    if-eqz p4, :cond_1

    const/4 p5, 0x1

    :cond_1
    move v5, p5

    and-int/lit8 p4, p7, 0x20

    if-eqz p4, :cond_2

    const/4 p6, 0x3

    :cond_2
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v6, p6

    .line 11
    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/UiColorDrawables;->buildCardBackgroundSelector(Landroid/content/Context;IIFII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic buildCardOverlaySelector$default(Lcom/gunes/tv/UiColorDrawables;Landroid/content/Context;IFIIILjava/lang/Object;)Landroid/graphics/drawable/StateListDrawable;
    .locals 6

    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_0

    const/high16 p3, 0x41000000    # 8.0f

    :cond_0
    move v3, p3

    and-int/lit8 p3, p6, 0x8

    if-eqz p3, :cond_1

    const/4 p4, 0x1

    :cond_1
    move v4, p4

    and-int/lit8 p3, p6, 0x10

    if-eqz p3, :cond_2

    const/4 p5, 0x4

    :cond_2
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v5, p5

    .line 42
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/UiColorDrawables;->buildCardOverlaySelector(Landroid/content/Context;IFII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic buildRoundedRect$default(Lcom/gunes/tv/UiColorDrawables;Landroid/content/Context;IFILjava/lang/Object;)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/high16 p3, 0x40c00000    # 6.0f

    .line 73
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/UiColorDrawables;->buildRoundedRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private final dp(Landroid/content/Context;F)F
    .locals 0

    .line 91
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p2, p1

    return p2
.end method

.method private final dpInt(Landroid/content/Context;F)I
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/UiColorDrawables;->dp(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    return p1
.end method

.method private final withAlpha(IF)I
    .locals 2

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 87
    invoke-static {p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p2

    const/16 v0, 0xff

    int-to-float v0, v0

    mul-float/2addr p2, v0

    float-to-int p2, p2

    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method public final buildCardBackgroundSelector(Landroid/content/Context;IIFII)Landroid/graphics/drawable/StateListDrawable;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0, p1, p4}, Lcom/gunes/tv/UiColorDrawables;->dp(Landroid/content/Context;F)F

    move-result p4

    .line 21
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 22
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 23
    invoke-virtual {v0, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 24
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 25
    sget-object v2, Lcom/gunes/tv/UiColorDrawables;->INSTANCE:Lcom/gunes/tv/UiColorDrawables;

    int-to-float p5, p5

    invoke-direct {v2, p1, p5}, Lcom/gunes/tv/UiColorDrawables;->dpInt(Landroid/content/Context;F)I

    move-result p5

    invoke-virtual {v0, p5, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 28
    new-instance p5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 29
    invoke-virtual {p5, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 30
    invoke-virtual {p5, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const p4, 0x3f733333    # 0.95f

    .line 31
    invoke-direct {v2, p2, p4}, Lcom/gunes/tv/UiColorDrawables;->withAlpha(IF)I

    move-result p2

    invoke-virtual {p5, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p2, p6

    .line 32
    invoke-direct {v2, p1, p2}, Lcom/gunes/tv/UiColorDrawables;->dpInt(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p5, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 35
    new-instance p1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const p2, 0x101009c

    .line 36
    filled-new-array {p2}, [I

    move-result-object p2

    check-cast p5, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2, p5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const p2, 0x10100a7

    .line 37
    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2, p5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 38
    new-array p2, v1, [I

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method public final buildCardOverlaySelector(Landroid/content/Context;IFII)Landroid/graphics/drawable/StateListDrawable;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    invoke-direct {p0, p1, p3}, Lcom/gunes/tv/UiColorDrawables;->dp(Landroid/content/Context;F)F

    move-result p3

    .line 51
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 52
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 53
    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 54
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 55
    sget-object v2, Lcom/gunes/tv/UiColorDrawables;->INSTANCE:Lcom/gunes/tv/UiColorDrawables;

    int-to-float p4, p4

    invoke-direct {v2, p1, p4}, Lcom/gunes/tv/UiColorDrawables;->dpInt(Landroid/content/Context;F)I

    move-result p4

    invoke-virtual {v0, p4, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 58
    new-instance p4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 59
    invoke-virtual {p4, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 60
    invoke-virtual {p4, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const p3, 0x3dcccccd    # 0.1f

    .line 62
    invoke-direct {v2, p2, p3}, Lcom/gunes/tv/UiColorDrawables;->withAlpha(IF)I

    move-result p3

    invoke-virtual {p4, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p3, p5

    .line 63
    invoke-direct {v2, p1, p3}, Lcom/gunes/tv/UiColorDrawables;->dpInt(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p4, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 66
    new-instance p1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const p2, 0x101009c

    .line 67
    filled-new-array {p2}, [I

    move-result-object p2

    check-cast p4, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2, p4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const p2, 0x10100a7

    .line 68
    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2, p4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 69
    new-array p2, v1, [I

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method public final buildRoundedRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 79
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 80
    sget-object v1, Lcom/gunes/tv/UiColorDrawables;->INSTANCE:Lcom/gunes/tv/UiColorDrawables;

    invoke-direct {v1, p1, p3}, Lcom/gunes/tv/UiColorDrawables;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 81
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object v0
.end method
