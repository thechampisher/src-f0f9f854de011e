.class public final Lcom/gunes/tv/AmbilightCinemaController;
.super Ljava/lang/Object;
.source "AmbilightCinemaController.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;,
        Lcom/gunes/tv/AmbilightCinemaController$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAmbilightCinemaController.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AmbilightCinemaController.kt\ncom/gunes/tv/AmbilightCinemaController\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,399:1\n1#2:400\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000r\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0014\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0008\u0003\n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0012*\u0002,/\u0008\u0007\u0018\u0000 H2\u00020\u0001:\u0002HIB\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0006\u0010!\u001a\u00020\u0014J\u000e\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020\u0014J\u0006\u0010%\u001a\u00020#J\u0006\u0010&\u001a\u00020#J\u0006\u0010\'\u001a\u00020#J\u0008\u0010(\u001a\u00020#H\u0002J\u0008\u0010)\u001a\u00020#H\u0002J\u0008\u0010*\u001a\u00020#H\u0002J\u0008\u00101\u001a\u00020#H\u0002J \u00102\u001a\u00020#2\u0006\u00103\u001a\u00020\u00112\u0006\u00104\u001a\u0002052\u0006\u00106\u001a\u000205H\u0002J \u00107\u001a\u0002082\u0006\u00103\u001a\u00020\u00112\u0006\u00104\u001a\u0002052\u0006\u00109\u001a\u000205H\u0002J@\u0010:\u001a\u00020#2\u0006\u00103\u001a\u00020\u00112\u0006\u0010;\u001a\u0002052\u0006\u0010<\u001a\u0002052\u0006\u0010=\u001a\u0002052\u0006\u0010>\u001a\u0002052\u0006\u0010?\u001a\u0002052\u0006\u0010@\u001a\u000205H\u0002J\u001a\u0010A\u001a\u0002052\u0006\u0010B\u001a\u0002052\u0008\u0008\u0002\u0010C\u001a\u000208H\u0002J\u0018\u0010D\u001a\u0002052\u0006\u0010E\u001a\u0002052\u0006\u0010F\u001a\u000205H\u0002J\u0008\u0010G\u001a\u00020#H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u001f\u001a\u00060 R\u00020\u0000X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u00020,X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010-R\u0010\u0010.\u001a\u00020/X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u00100\u00a8\u0006J"
    }
    d2 = {
        "Lcom/gunes/tv/AmbilightCinemaController;",
        "",
        "rootLayout",
        "Landroid/view/ViewGroup;",
        "playerView",
        "Landroidx/media3/ui/PlayerView;",
        "<init>",
        "(Landroid/view/ViewGroup;Landroidx/media3/ui/PlayerView;)V",
        "mainHandler",
        "Landroid/os/Handler;",
        "sampleThread",
        "Landroid/os/HandlerThread;",
        "sampleHandler",
        "sampleBitmap",
        "Landroid/graphics/Bitmap;",
        "glowBitmap",
        "samplePixels",
        "",
        "gridPixels",
        "isEnabled",
        "",
        "isResumed",
        "isCopyInFlight",
        "hasRenderedInitialGlow",
        "currentR",
        "",
        "currentG",
        "currentB",
        "targetR",
        "targetG",
        "targetB",
        "glowView",
        "Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;",
        "isActive",
        "setEnabled",
        "",
        "enabled",
        "onResume",
        "onPause",
        "release",
        "applyTransparentPlayerBackgroundOnce",
        "startLoopIfReady",
        "stopLoop",
        "sampleTickRunnable",
        "com/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1",
        "Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;",
        "animTickRunnable",
        "com/gunes/tv/AmbilightCinemaController$animTickRunnable$1",
        "Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;",
        "captureTinyEdgeSample",
        "extractEightZoneColorsFromPixels",
        "pixels",
        "w",
        "",
        "h",
        "rowAverageLuma",
        "",
        "y",
        "sampleRegionBoosted",
        "stride",
        "x0",
        "x1",
        "y0",
        "y1",
        "zoneIdx",
        "packZoneRgb",
        "idx",
        "scale",
        "blendRgb",
        "c1",
        "c2",
        "updateTiny4x4GlowGrid",
        "Companion",
        "AmbilightGlowView",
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

.field public static final Companion:Lcom/gunes/tv/AmbilightCinemaController$Companion;

.field private static final GRID_H:I = 0x4

.field private static final GRID_W:I = 0x4

.field private static final SAMPLE_H:I = 0xa

.field private static final SAMPLE_W:I = 0x10


# instance fields
.field private final animTickRunnable:Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;

.field private final currentB:[F

.field private final currentG:[F

.field private final currentR:[F

.field private glowBitmap:Landroid/graphics/Bitmap;

.field private final glowView:Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;

.field private final gridPixels:[I

.field private hasRenderedInitialGlow:Z

.field private isCopyInFlight:Z

.field private isEnabled:Z

.field private isResumed:Z

.field private final mainHandler:Landroid/os/Handler;

.field private final playerView:Landroidx/media3/ui/PlayerView;

.field private final rootLayout:Landroid/view/ViewGroup;

.field private sampleBitmap:Landroid/graphics/Bitmap;

.field private sampleHandler:Landroid/os/Handler;

.field private final samplePixels:[I

.field private sampleThread:Landroid/os/HandlerThread;

.field private final sampleTickRunnable:Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;

.field private final targetB:[F

.field private final targetG:[F

.field private final targetR:[F


# direct methods
.method public static synthetic $r8$lambda$mVPu38yUFBPi3B6LrItAPuXvSMo(Landroid/graphics/Bitmap;Lcom/gunes/tv/AmbilightCinemaController;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/AmbilightCinemaController;->captureTinyEdgeSample$lambda$2(Landroid/graphics/Bitmap;Lcom/gunes/tv/AmbilightCinemaController;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/AmbilightCinemaController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/AmbilightCinemaController$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/AmbilightCinemaController;->Companion:Lcom/gunes/tv/AmbilightCinemaController$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/AmbilightCinemaController;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup;Landroidx/media3/ui/PlayerView;)V
    .locals 5

    const-string/jumbo v0, "rootLayout"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "playerView"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->rootLayout:Landroid/view/ViewGroup;

    .line 36
    iput-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->playerView:Landroidx/media3/ui/PlayerView;

    .line 46
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->mainHandler:Landroid/os/Handler;

    const/16 p1, 0xa0

    .line 51
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->samplePixels:[I

    const/16 p1, 0x10

    .line 52
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->gridPixels:[I

    const/4 p1, 0x1

    .line 55
    iput-boolean p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->isResumed:Z

    const/16 p1, 0x8

    .line 60
    new-array p2, p1, [F

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/high16 v2, 0x41600000    # 14.0f

    if-ge v1, p1, :cond_0

    aput v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iput-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->currentR:[F

    .line 61
    new-array p2, p1, [F

    move v1, v0

    :goto_1
    const/high16 v3, 0x41900000    # 18.0f

    if-ge v1, p1, :cond_1

    aput v3, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    iput-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->currentG:[F

    .line 62
    new-array p2, p1, [F

    move v1, v0

    :goto_2
    const/high16 v4, 0x41e00000    # 28.0f

    if-ge v1, p1, :cond_2

    aput v4, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    iput-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->currentB:[F

    .line 63
    new-array p2, p1, [F

    move v1, v0

    :goto_3
    if-ge v1, p1, :cond_3

    aput v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_3
    iput-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->targetR:[F

    .line 64
    new-array p2, p1, [F

    move v1, v0

    :goto_4
    if-ge v1, p1, :cond_4

    aput v3, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_4
    iput-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->targetG:[F

    .line 65
    new-array p2, p1, [F

    move v1, v0

    :goto_5
    if-ge v1, p1, :cond_5

    aput v4, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_5
    iput-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->targetB:[F

    .line 67
    new-instance p2, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p0, v1}, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;-><init>(Lcom/gunes/tv/AmbilightCinemaController;Landroid/content/Context;)V

    .line 68
    invoke-virtual {p2, p1}, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->setVisibility(I)V

    .line 69
    invoke-virtual {p2, v0}, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->setClickable(Z)V

    .line 70
    invoke-virtual {p2, v0}, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->setFocusable(Z)V

    .line 67
    iput-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->glowView:Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;

    .line 74
    iget-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->rootLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->playerView:Landroidx/media3/ui/PlayerView;

    check-cast v1, Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p1

    .line 75
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    if-ltz p1, :cond_6

    .line 80
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->rootLayout:Landroid/view/ViewGroup;

    check-cast p2, Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, p2, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    .line 82
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->rootLayout:Landroid/view/ViewGroup;

    check-cast p2, Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 157
    :goto_6
    new-instance p1, Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;-><init>(Lcom/gunes/tv/AmbilightCinemaController;)V

    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleTickRunnable:Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;

    .line 166
    new-instance p1, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;-><init>(Lcom/gunes/tv/AmbilightCinemaController;)V

    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->animTickRunnable:Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;

    return-void
.end method

.method public static final synthetic access$captureTinyEdgeSample(Lcom/gunes/tv/AmbilightCinemaController;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/gunes/tv/AmbilightCinemaController;->captureTinyEdgeSample()V

    return-void
.end method

.method public static final synthetic access$getCurrentB$p(Lcom/gunes/tv/AmbilightCinemaController;)[F
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->currentB:[F

    return-object p0
.end method

.method public static final synthetic access$getCurrentG$p(Lcom/gunes/tv/AmbilightCinemaController;)[F
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->currentG:[F

    return-object p0
.end method

.method public static final synthetic access$getCurrentR$p(Lcom/gunes/tv/AmbilightCinemaController;)[F
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->currentR:[F

    return-object p0
.end method

.method public static final synthetic access$getGlowBitmap$p(Lcom/gunes/tv/AmbilightCinemaController;)Landroid/graphics/Bitmap;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->glowBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public static final synthetic access$getGlowView$p(Lcom/gunes/tv/AmbilightCinemaController;)Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->glowView:Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;

    return-object p0
.end method

.method public static final synthetic access$getHasRenderedInitialGlow$p(Lcom/gunes/tv/AmbilightCinemaController;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->hasRenderedInitialGlow:Z

    return p0
.end method

.method public static final synthetic access$getMainHandler$p(Lcom/gunes/tv/AmbilightCinemaController;)Landroid/os/Handler;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getTargetB$p(Lcom/gunes/tv/AmbilightCinemaController;)[F
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->targetB:[F

    return-object p0
.end method

.method public static final synthetic access$getTargetG$p(Lcom/gunes/tv/AmbilightCinemaController;)[F
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->targetG:[F

    return-object p0
.end method

.method public static final synthetic access$getTargetR$p(Lcom/gunes/tv/AmbilightCinemaController;)[F
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->targetR:[F

    return-object p0
.end method

.method public static final synthetic access$isEnabled$p(Lcom/gunes/tv/AmbilightCinemaController;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isEnabled:Z

    return p0
.end method

.method public static final synthetic access$isResumed$p(Lcom/gunes/tv/AmbilightCinemaController;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isResumed:Z

    return p0
.end method

.method public static final synthetic access$setHasRenderedInitialGlow$p(Lcom/gunes/tv/AmbilightCinemaController;Z)V
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->hasRenderedInitialGlow:Z

    return-void
.end method

.method public static final synthetic access$updateTiny4x4GlowGrid(Lcom/gunes/tv/AmbilightCinemaController;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/gunes/tv/AmbilightCinemaController;->updateTiny4x4GlowGrid()V

    return-void
.end method

.method private final applyTransparentPlayerBackgroundOnce()V
    .locals 3

    .line 129
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->playerView:Landroidx/media3/ui/PlayerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerView;->setBackgroundColor(I)V

    .line 130
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->playerView:Landroidx/media3/ui/PlayerView;

    sget v2, Landroidx/media3/ui/R$id;->exo_content_frame:I

    invoke-virtual {v0, v2}, Landroidx/media3/ui/PlayerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 131
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method private final blendRgb(II)I
    .locals 3

    ushr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    ushr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v0, v1

    ushr-int/lit8 v0, v0, 0x1

    ushr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    ushr-int/lit8 v2, p2, 0x8

    and-int/lit16 v2, v2, 0xff

    add-int/2addr v1, v2

    ushr-int/lit8 v1, v1, 0x1

    and-int/lit16 p1, p1, 0xff

    and-int/lit16 p2, p2, 0xff

    add-int/2addr p1, p2

    ushr-int/lit8 p1, p1, 0x1

    const/high16 p2, -0x1000000

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p2, v0

    shl-int/lit8 v0, v1, 0x8

    or-int/2addr p2, v0

    or-int/2addr p1, p2

    return p1
.end method

.method private final captureTinyEdgeSample()V
    .locals 13

    .line 194
    iget-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isCopyInFlight:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 195
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->getVideoSurfaceView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 196
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    const/16 v2, 0x10

    if-lt v1, v2, :cond_9

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-ge v1, v2, :cond_2

    goto/16 :goto_0

    .line 199
    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    if-lez v1, :cond_3

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    if-lez v1, :cond_3

    .line 200
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v3, p0, Lcom/gunes/tv/AmbilightCinemaController;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    add-int/lit8 v3, v3, -0x8

    if-lt v1, v3, :cond_3

    .line 201
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    iget-object v3, p0, Lcom/gunes/tv/AmbilightCinemaController;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v3

    add-int/lit8 v3, v3, -0x8

    if-lt v1, v3, :cond_3

    goto/16 :goto_0

    .line 206
    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleBitmap:Landroid/graphics/Bitmap;

    const/16 v3, 0xa

    if-nez v1, :cond_4

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 207
    iput-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleBitmap:Landroid/graphics/Bitmap;

    .line 206
    const-string v4, "also(...)"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_4
    move-object v5, v1

    .line 210
    instance-of v1, v0, Landroid/view/TextureView;

    if-eqz v1, :cond_5

    .line 211
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/AmbilightCinemaController;

    .line 212
    check-cast v0, Landroid/view/TextureView;

    invoke-virtual {v0, v5}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 213
    iget-object v6, p0, Lcom/gunes/tv/AmbilightCinemaController;->samplePixels:[I

    const/16 v11, 0x10

    const/16 v12, 0xa

    const/4 v7, 0x0

    const/16 v8, 0x10

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 214
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->samplePixels:[I

    invoke-direct {p0, v0, v2, v3}, Lcom/gunes/tv/AmbilightCinemaController;->extractEightZoneColorsFromPixels([III)V

    .line 215
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 211
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 219
    :cond_5
    instance-of v1, v0, Landroid/view/SurfaceView;

    if-eqz v1, :cond_9

    .line 220
    move-object v1, v0

    check-cast v1, Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-interface {v1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v1

    if-nez v1, :cond_6

    goto :goto_0

    .line 221
    :cond_6
    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-nez v1, :cond_7

    goto :goto_0

    .line 222
    :cond_7
    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleHandler:Landroid/os/Handler;

    if-nez v1, :cond_8

    goto :goto_0

    :cond_8
    const/4 v2, 0x1

    .line 223
    iput-boolean v2, p0, Lcom/gunes/tv/AmbilightCinemaController;->isCopyInFlight:Z

    .line 225
    :try_start_1
    check-cast v0, Landroid/view/SurfaceView;

    new-instance v2, Lcom/gunes/tv/AmbilightCinemaController$$ExternalSyntheticLambda0;

    invoke-direct {v2, v5, p0}, Lcom/gunes/tv/AmbilightCinemaController$$ExternalSyntheticLambda0;-><init>(Landroid/graphics/Bitmap;Lcom/gunes/tv/AmbilightCinemaController;)V

    invoke-static {v0, v5, v2, v1}, Landroid/view/PixelCopy;->request(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_1
    const/4 v0, 0x0

    .line 236
    iput-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isCopyInFlight:Z

    :cond_9
    :goto_0
    return-void
.end method

.method private static final captureTinyEdgeSample$lambda$2(Landroid/graphics/Bitmap;Lcom/gunes/tv/AmbilightCinemaController;I)V
    .locals 10

    const/4 v1, 0x0

    if-nez p2, :cond_0

    .line 228
    :try_start_0
    iget-object v3, p1, Lcom/gunes/tv/AmbilightCinemaController;->samplePixels:[I

    const/16 v8, 0x10

    const/16 v9, 0xa

    const/4 v4, 0x0

    const/16 v5, 0x10

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 229
    iget-object p0, p1, Lcom/gunes/tv/AmbilightCinemaController;->samplePixels:[I

    const/16 p2, 0x10

    const/16 v0, 0xa

    invoke-direct {p1, p0, p2, v0}, Lcom/gunes/tv/AmbilightCinemaController;->extractEightZoneColorsFromPixels([III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 232
    iput-boolean v1, p1, Lcom/gunes/tv/AmbilightCinemaController;->isCopyInFlight:Z

    throw p0

    :cond_0
    :goto_0
    iput-boolean v1, p1, Lcom/gunes/tv/AmbilightCinemaController;->isCopyInFlight:Z

    return-void
.end method

.method private final extractEightZoneColorsFromPixels([III)V
    .locals 14

    move/from16 v2, p2

    move/from16 v8, p3

    const/4 v0, 0x6

    if-lt v2, v0, :cond_3

    if-lt v8, v0, :cond_3

    .line 242
    array-length v0, p1

    mul-int v1, v2, v8

    if-ge v0, v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v9, 0x1

    move v5, v9

    .line 245
    :goto_0
    div-int/lit8 v0, v8, 0x2

    add-int/lit8 v1, v0, -0x1

    const/high16 v3, 0x41700000    # 15.0f

    if-ge v5, v1, :cond_1

    invoke-direct {p0, p1, v2, v5}, Lcom/gunes/tv/AmbilightCinemaController;->rowAverageLuma([III)F

    move-result v1

    cmpg-float v1, v1, v3

    if-gez v1, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v1, v8, -0x2

    move v10, v1

    :goto_1
    add-int/lit8 v1, v0, 0x1

    if-le v10, v1, :cond_2

    .line 249
    invoke-direct {p0, p1, v2, v10}, Lcom/gunes/tv/AmbilightCinemaController;->rowAverageLuma([III)F

    move-result v1

    cmpg-float v1, v1, v3

    if-gez v1, :cond_2

    add-int/lit8 v10, v10, -0x1

    goto :goto_1

    .line 253
    :cond_2
    div-int/lit8 v3, v2, 0x3

    add-int/lit8 v11, v5, 0x2

    invoke-static {v11, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x0

    move v4, v3

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/AmbilightCinemaController;->sampleRegionBoosted([IIIIIII)V

    mul-int/lit8 v0, p2, 0x2

    .line 254
    div-int/lit8 v3, v0, 0x3

    invoke-static {v11, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x1

    move v0, v4

    move v4, v3

    move v3, v0

    move-object v0, p0

    move/from16 v2, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/AmbilightCinemaController;->sampleRegionBoosted([IIIIIII)V

    move v12, v3

    move v3, v4

    .line 255
    invoke-static {v11, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x2

    move/from16 v4, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/AmbilightCinemaController;->sampleRegionBoosted([IIIIIII)V

    move v11, v3

    .line 257
    div-int/lit8 v0, v8, 0x3

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v13, v10, 0x1

    mul-int/lit8 v0, v8, 0x2

    .line 258
    div-int/lit8 v0, v0, 0x3

    add-int/2addr v0, v9

    invoke-static {v13, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    add-int/lit8 v1, v5, 0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    .line 259
    div-int/lit8 v0, p2, 0x4

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v7, 0x3

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/AmbilightCinemaController;->sampleRegionBoosted([IIIIIII)V

    add-int/lit8 v0, p2, -0x2

    mul-int/lit8 v1, p2, 0x3

    .line 260
    div-int/lit8 v1, v1, 0x4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v7, 0x4

    move/from16 v4, p2

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/AmbilightCinemaController;->sampleRegionBoosted([IIIIIII)V

    sub-int/2addr v10, v9

    const/4 v9, 0x0

    .line 262
    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v13, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x5

    const/4 v3, 0x0

    move v4, v12

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/AmbilightCinemaController;->sampleRegionBoosted([IIIIIII)V

    .line 263
    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v13, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x6

    move v3, v4

    move v4, v11

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/AmbilightCinemaController;->sampleRegionBoosted([IIIIIII)V

    move v3, v4

    .line 264
    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v13, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x7

    move/from16 v4, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/AmbilightCinemaController;->sampleRegionBoosted([IIIIIII)V

    :cond_3
    :goto_2
    return-void
.end method

.method private final packZoneRgb(IF)I
    .locals 4

    .line 321
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->currentR:[F

    aget v0, v0, p1

    mul-float/2addr v0, p2

    float-to-int v0, v0

    const/4 v1, 0x4

    const/16 v2, 0xf5

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 322
    iget-object v3, p0, Lcom/gunes/tv/AmbilightCinemaController;->currentG:[F

    aget v3, v3, p1

    mul-float/2addr v3, p2

    float-to-int v3, v3

    invoke-static {v3, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    .line 323
    iget-object v3, p0, Lcom/gunes/tv/AmbilightCinemaController;->currentB:[F

    aget p1, v3, p1

    mul-float/2addr p1, p2

    float-to-int p1, p1

    const/4 p2, 0x6

    invoke-static {p1, p2, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    shl-int/lit8 p2, v0, 0x10

    const/high16 v0, -0x1000000

    or-int/2addr p2, v0

    shl-int/lit8 v0, v1, 0x8

    or-int/2addr p2, v0

    or-int/2addr p1, p2

    return p1
.end method

.method static synthetic packZoneRgb$default(Lcom/gunes/tv/AmbilightCinemaController;IFILjava/lang/Object;)I
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const p2, 0x3f570a3d    # 0.84f

    .line 320
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/AmbilightCinemaController;->packZoneRgb(IF)I

    move-result p0

    return p0
.end method

.method private final rowAverageLuma([III)F
    .locals 10

    mul-int/2addr p3, p2

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    .line 271
    invoke-static {v0, p2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object p2

    check-cast p2, Lkotlin/ranges/IntProgression;

    const/4 v1, 0x2

    invoke-static {p2, v1}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object p2

    invoke-virtual {p2}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v1

    invoke-virtual {p2}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v2

    invoke-virtual {p2}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result p2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-lez p2, :cond_0

    if-le v1, v2, :cond_1

    :cond_0
    if-gez p2, :cond_2

    if-gt v2, v1, :cond_2

    :cond_1
    move v5, v3

    :goto_0
    add-int v6, p3, v1

    .line 272
    aget v6, p1, v6

    ushr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    ushr-int/lit8 v8, v6, 0x8

    and-int/lit16 v8, v8, 0xff

    and-int/lit16 v6, v6, 0xff

    const v9, 0x3e991687    # 0.299f

    int-to-float v7, v7

    mul-float/2addr v7, v9

    const v9, 0x3f1645a2    # 0.587f

    int-to-float v8, v8

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    const v8, 0x3de978d5    # 0.114f

    int-to-float v6, v6

    mul-float/2addr v6, v8

    add-float/2addr v7, v6

    add-float/2addr v5, v7

    add-int/2addr v4, v0

    if-eq v1, v2, :cond_3

    add-int/2addr v1, p2

    goto :goto_0

    :cond_2
    move v5, v3

    :cond_3
    if-lez v4, :cond_4

    int-to-float p1, v4

    div-float/2addr v5, p1

    return v5

    :cond_4
    return v3
.end method

.method private final sampleRegionBoosted([IIIIIII)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    move v3, v1

    move v1, v2

    :goto_0
    if-ge p5, p6, :cond_1

    mul-int v4, p5, p2

    move v5, p3

    :goto_1
    if-ge v5, p4, :cond_0

    add-int v6, v4, v5

    .line 298
    aget v6, p1, v6

    ushr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    int-to-float v7, v7

    add-float/2addr v0, v7

    ushr-int/lit8 v7, v6, 0x8

    and-int/lit16 v7, v7, 0xff

    int-to-float v7, v7

    add-float/2addr v1, v7

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    add-float/2addr v2, v6

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_1
    if-nez v3, :cond_2

    return-void

    :cond_2
    int-to-float p1, v3

    div-float/2addr v0, p1

    div-float/2addr v1, p1

    div-float/2addr v2, p1

    add-float p1, v0, v1

    add-float/2addr p1, v2

    const/high16 p2, 0x40400000    # 3.0f

    div-float/2addr p1, p2

    sub-float/2addr v0, p1

    const p2, 0x3fc66666    # 1.55f

    mul-float/2addr v0, p2

    add-float/2addr v0, p1

    const/high16 p3, 0x41200000    # 10.0f

    const/high16 p4, 0x43700000    # 240.0f

    .line 311
    invoke-static {v0, p3, p4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p5

    sub-float/2addr v1, p1

    mul-float/2addr v1, p2

    add-float/2addr v1, p1

    .line 312
    invoke-static {v1, p3, p4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p6

    sub-float/2addr v2, p1

    mul-float/2addr v2, p2

    add-float/2addr p1, v2

    .line 313
    invoke-static {p1, p3, p4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    .line 315
    iget-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->targetR:[F

    aput p5, p2, p7

    .line 316
    iget-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->targetG:[F

    aput p6, p2, p7

    .line 317
    iget-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController;->targetB:[F

    aput p1, p2, p7

    return-void
.end method

.method private final startLoopIfReady()V
    .locals 3

    .line 135
    iget-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isEnabled:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isResumed:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_1

    .line 137
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "GunesAmbilightSampler"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 138
    iput-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleThread:Landroid/os/HandlerThread;

    .line 139
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleHandler:Landroid/os/Handler;

    .line 141
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleTickRunnable:Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 142
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->animTickRunnable:Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 143
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleTickRunnable:Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 144
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->animTickRunnable:Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private final stopLoop()V
    .locals 2

    .line 148
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleTickRunnable:Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 149
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->animTickRunnable:Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 150
    iput-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isCopyInFlight:Z

    .line 151
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    :cond_0
    const/4 v0, 0x0

    .line 152
    iput-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleThread:Landroid/os/HandlerThread;

    .line 153
    iput-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleHandler:Landroid/os/Handler;

    return-void
.end method

.method private final updateTiny4x4GlowGrid()V
    .locals 23

    move-object/from16 v0, p0

    .line 339
    iget-object v1, v0, Lcom/gunes/tv/AmbilightCinemaController;->glowBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x4

    if-nez v1, :cond_0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 340
    iput-object v1, v0, Lcom/gunes/tv/AmbilightCinemaController;->glowBitmap:Landroid/graphics/Bitmap;

    .line 339
    const-string v3, "also(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    move-object v4, v1

    const/4 v1, 0x0

    const v3, 0x3f47ae14    # 0.78f

    .line 342
    invoke-direct {v0, v1, v3}, Lcom/gunes/tv/AmbilightCinemaController;->packZoneRgb(IF)I

    move-result v5

    const/4 v6, 0x1

    const v7, 0x3f5c28f6    # 0.86f

    .line 343
    invoke-direct {v0, v6, v7}, Lcom/gunes/tv/AmbilightCinemaController;->packZoneRgb(IF)I

    move-result v8

    const/4 v9, 0x2

    .line 344
    invoke-direct {v0, v9, v3}, Lcom/gunes/tv/AmbilightCinemaController;->packZoneRgb(IF)I

    move-result v10

    const/4 v11, 0x3

    .line 345
    invoke-direct {v0, v11, v7}, Lcom/gunes/tv/AmbilightCinemaController;->packZoneRgb(IF)I

    move-result v12

    .line 346
    invoke-direct {v0, v2, v7}, Lcom/gunes/tv/AmbilightCinemaController;->packZoneRgb(IF)I

    move-result v13

    const/4 v14, 0x5

    .line 347
    invoke-direct {v0, v14, v3}, Lcom/gunes/tv/AmbilightCinemaController;->packZoneRgb(IF)I

    move-result v15

    move/from16 v16, v1

    const/4 v1, 0x6

    .line 348
    invoke-direct {v0, v1, v7}, Lcom/gunes/tv/AmbilightCinemaController;->packZoneRgb(IF)I

    move-result v7

    move/from16 v17, v1

    const/4 v1, 0x7

    .line 349
    invoke-direct {v0, v1, v3}, Lcom/gunes/tv/AmbilightCinemaController;->packZoneRgb(IF)I

    move-result v3

    .line 351
    invoke-direct {v0, v8, v12}, Lcom/gunes/tv/AmbilightCinemaController;->blendRgb(II)I

    move-result v18

    .line 352
    invoke-direct {v0, v8, v13}, Lcom/gunes/tv/AmbilightCinemaController;->blendRgb(II)I

    move-result v19

    .line 353
    invoke-direct {v0, v7, v12}, Lcom/gunes/tv/AmbilightCinemaController;->blendRgb(II)I

    move-result v20

    .line 354
    invoke-direct {v0, v7, v13}, Lcom/gunes/tv/AmbilightCinemaController;->blendRgb(II)I

    move-result v21

    move/from16 v22, v5

    .line 357
    iget-object v5, v0, Lcom/gunes/tv/AmbilightCinemaController;->gridPixels:[I

    aput v22, v5, v16

    .line 358
    aput v8, v5, v6

    .line 359
    aput v8, v5, v9

    .line 360
    aput v10, v5, v11

    .line 362
    aput v12, v5, v2

    .line 363
    aput v18, v5, v14

    .line 364
    aput v19, v5, v17

    .line 365
    aput v13, v5, v1

    const/16 v1, 0x8

    .line 367
    aput v12, v5, v1

    const/16 v1, 0x9

    .line 368
    aput v20, v5, v1

    const/16 v1, 0xa

    .line 369
    aput v21, v5, v1

    const/16 v1, 0xb

    .line 370
    aput v13, v5, v1

    const/16 v1, 0xc

    .line 372
    aput v15, v5, v1

    const/16 v1, 0xd

    .line 373
    aput v7, v5, v1

    const/16 v1, 0xe

    .line 374
    aput v7, v5, v1

    const/16 v1, 0xf

    .line 375
    aput v3, v5, v1

    const/4 v10, 0x4

    const/4 v11, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 377
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-void
.end method


# virtual methods
.method public final isActive()Z
    .locals 1

    .line 86
    iget-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isEnabled:Z

    return v0
.end method

.method public final onPause()V
    .locals 1

    const/4 v0, 0x0

    .line 114
    iput-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isResumed:Z

    .line 115
    invoke-direct {p0}, Lcom/gunes/tv/AmbilightCinemaController;->stopLoop()V

    return-void
.end method

.method public final onResume()V
    .locals 1

    const/4 v0, 0x1

    .line 106
    iput-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isResumed:Z

    .line 107
    iget-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isEnabled:Z

    if-eqz v0, :cond_0

    .line 108
    invoke-direct {p0}, Lcom/gunes/tv/AmbilightCinemaController;->applyTransparentPlayerBackgroundOnce()V

    .line 109
    invoke-direct {p0}, Lcom/gunes/tv/AmbilightCinemaController;->startLoopIfReady()V

    :cond_0
    return-void
.end method

.method public final release()V
    .locals 2

    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isEnabled:Z

    .line 120
    invoke-direct {p0}, Lcom/gunes/tv/AmbilightCinemaController;->stopLoop()V

    .line 121
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    const/4 v0, 0x0

    .line 122
    iput-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->sampleBitmap:Landroid/graphics/Bitmap;

    .line 123
    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController;->glowBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 124
    :cond_1
    iput-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->glowBitmap:Landroid/graphics/Bitmap;

    .line 125
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/AmbilightCinemaController;

    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->playerView:Landroidx/media3/ui/PlayerView;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerView;->setBackgroundColor(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final setEnabled(Z)V
    .locals 1

    .line 89
    iget-boolean v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->isEnabled:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 90
    :cond_0
    iput-boolean p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->isEnabled:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 92
    iput-boolean p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->hasRenderedInitialGlow:Z

    .line 93
    invoke-direct {p0}, Lcom/gunes/tv/AmbilightCinemaController;->applyTransparentPlayerBackgroundOnce()V

    .line 94
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController;->glowView:Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->setVisibility(I)V

    .line 95
    invoke-direct {p0}, Lcom/gunes/tv/AmbilightCinemaController;->updateTiny4x4GlowGrid()V

    .line 96
    iget-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->glowView:Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;

    invoke-virtual {p1}, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->invalidate()V

    .line 97
    invoke-direct {p0}, Lcom/gunes/tv/AmbilightCinemaController;->startLoopIfReady()V

    return-void

    .line 99
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/AmbilightCinemaController;->stopLoop()V

    .line 100
    iget-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->glowView:Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->setVisibility(I)V

    .line 101
    iget-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController;->playerView:Landroidx/media3/ui/PlayerView;

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroidx/media3/ui/PlayerView;->setBackgroundColor(I)V

    return-void
.end method
