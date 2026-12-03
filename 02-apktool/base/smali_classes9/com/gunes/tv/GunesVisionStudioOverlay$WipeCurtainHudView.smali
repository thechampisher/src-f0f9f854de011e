.class final Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;
.super Landroid/view/View;
.source "GunesVisionStudioOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesVisionStudioOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "WipeCurtainHudView"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0015\u001a\u00020\u000fH\u0002J\u0010\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H\u0014J0\u0010\u001a\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001c2\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u0014H\u0002J\u0010\u0010!\u001a\u00020\u00142\u0006\u0010\"\u001a\u00020#H\u0017J\u0018\u0010$\u001a\u00020\u00172\u0006\u0010%\u001a\u00020\u001c2\u0006\u0010&\u001a\u00020\u000fH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\'"
    }
    d2 = {
        "Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/content/Context;)V",
        "lineShadowPaint",
        "Landroid/graphics/Paint;",
        "lineCorePaint",
        "pillPaint",
        "borderPaint",
        "knobPaint",
        "textPaint",
        "goldTextPaint",
        "rectBuf",
        "Landroid/graphics/RectF;",
        "tmpLocSelf",
        "",
        "tmpLocVideo",
        "isDraggingWipe",
        "",
        "computeVideoBoundsInSelf",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
        "drawLabelBadge",
        "cx",
        "",
        "cy",
        "text",
        "",
        "isGold",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "updateWipeFromTouch",
        "touchX",
        "vBounds",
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
.field private final borderPaint:Landroid/graphics/Paint;

.field private final goldTextPaint:Landroid/graphics/Paint;

.field private isDraggingWipe:Z

.field private final knobPaint:Landroid/graphics/Paint;

.field private final lineCorePaint:Landroid/graphics/Paint;

.field private final lineShadowPaint:Landroid/graphics/Paint;

.field private final pillPaint:Landroid/graphics/Paint;

.field private final rectBuf:Landroid/graphics/RectF;

.field private final textPaint:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

.field private final tmpLocSelf:[I

.field private final tmpLocVideo:[I


# direct methods
.method public constructor <init>(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1253
    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1255
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 1256
    const-string v1, "#99000000"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1257
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, 0x4

    .line 1258
    invoke-static {p1, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v1

    const/4 v2, 0x5

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1255
    iput-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->lineShadowPaint:Landroid/graphics/Paint;

    .line 1260
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 1261
    const-string v1, "#FBBF24"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1262
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, 0x2

    .line 1263
    invoke-static {p1, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v2

    const/4 v3, 0x3

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1260
    iput-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->lineCorePaint:Landroid/graphics/Paint;

    .line 1265
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 1266
    const-string v2, "#DD0F172A"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1267
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1265
    iput-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->pillPaint:Landroid/graphics/Paint;

    .line 1269
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 1270
    const-string v2, "#F59E0B"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1271
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1272
    invoke-static {p1, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result p1

    invoke-static {p1, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1269
    iput-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->borderPaint:Landroid/graphics/Paint;

    .line 1274
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 1275
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1276
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1274
    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->knobPaint:Landroid/graphics/Paint;

    .line 1278
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    const/4 p2, -0x1

    .line 1279
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1280
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {v1, v2, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1281
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p2, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1282
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1278
    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->textPaint:Landroid/graphics/Paint;

    .line 1284
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 1285
    const-string p2, "#FDE68A"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1286
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    invoke-static {v1, v2, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1287
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p2, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1288
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1284
    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->goldTextPaint:Landroid/graphics/Paint;

    .line 1290
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->rectBuf:Landroid/graphics/RectF;

    .line 1291
    new-array p1, v1, [I

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->tmpLocSelf:[I

    .line 1292
    new-array p1, v1, [I

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->tmpLocVideo:[I

    return-void
.end method

.method private final computeVideoBoundsInSelf()Landroid/graphics/RectF;
    .locals 5

    .line 1296
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$getPlayerView$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroidx/media3/ui/PlayerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->getVideoSurfaceView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1297
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    const/16 v2, 0x8

    if-le v1, v2, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-le v1, v2, :cond_0

    .line 1298
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->tmpLocSelf:[I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->getLocationOnScreen([I)V

    .line 1299
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->tmpLocVideo:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1300
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->tmpLocVideo:[I

    const/4 v2, 0x0

    aget v3, v1, v2

    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->tmpLocSelf:[I

    aget v2, v4, v2

    sub-int/2addr v3, v2

    int-to-float v2, v3

    const/4 v3, 0x1

    .line 1301
    aget v1, v1, v3

    aget v3, v4, v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    .line 1302
    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v1

    invoke-direct {v3, v2, v1, v4, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v3

    .line 1304
    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method private final drawLabelBadge(Landroid/graphics/Canvas;FFLjava/lang/String;Z)V
    .locals 8

    if-eqz p5, :cond_0

    .line 1350
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->goldTextPaint:Landroid/graphics/Paint;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->textPaint:Landroid/graphics/Paint;

    .line 1351
    :goto_0
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v1

    int-to-float v1, v1

    .line 1352
    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/4 v3, 0x6

    invoke-static {v2, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v2

    int-to-float v2, v2

    .line 1353
    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 1354
    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->rectBuf:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    sub-float v6, p2, v3

    sub-float/2addr v6, v1

    mul-float v7, v2, v5

    sub-float v7, p3, v7

    add-float/2addr v3, p2

    add-float/2addr v3, v1

    add-float/2addr p3, v2

    invoke-virtual {v4, v6, v7, v3, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1355
    iget-object p3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->rectBuf:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {v3, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->pillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz p5, :cond_1

    .line 1357
    iget-object p3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->rectBuf:Landroid/graphics/RectF;

    iget-object p5, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {p5, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result p5

    int-to-float p5, p5

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {v1, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p5, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1359
    :cond_1
    iget-object p3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->rectBuf:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    invoke-virtual {v0}, Landroid/graphics/Paint;->descent()F

    move-result p5

    invoke-virtual {v0}, Landroid/graphics/Paint;->ascent()F

    move-result v1

    add-float/2addr p5, v1

    div-float/2addr p5, v5

    sub-float/2addr p3, p5

    .line 1360
    invoke-virtual {p1, p4, p2, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private final updateWipeFromTouch(FLandroid/graphics/RectF;)V
    .locals 2

    .line 1405
    iget v0, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    div-float/2addr p1, p2

    const p2, 0x3d23d70a    # 0.04f

    const v0, 0x3f75c28f    # 0.96f

    invoke-static {p1, p2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    .line 1406
    sget-object p2, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {p2, p1}, Lcom/gunes/tv/GunesVisionProEngine;->setInteractiveWipePosition(F)V

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float/2addr p1, p2

    .line 1407
    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p1

    const/4 p2, 0x4

    const/16 v0, 0x60

    invoke-static {p1, p2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    .line 1408
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {p2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$getWipeSliderRow$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p2

    if-nez p2, :cond_0

    .line 1409
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {p2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$getSeekWipePos$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/widget/SeekBar;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1410
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {p2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$getTvWipePct$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1412
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->invalidate()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    const-string v2, "canvas"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1308
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1309
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->computeVideoBoundsInSelf()Landroid/graphics/RectF;

    move-result-object v6

    .line 1310
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    cmpg-float v2, v2, v3

    if-lez v2, :cond_5

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v2

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_0

    goto/16 :goto_1

    .line 1312
    :cond_0
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine;->getZoomLoupeEnabled()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1313
    iget v2, v6, Landroid/graphics/RectF;->top:F

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v3

    const v4, 0x3e570a3d    # 0.21f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 1314
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v4, 0xc

    invoke-static {v3, v4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v4, 0x18

    invoke-static {v3, v4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v3

    .line 1315
    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v7, 0x4e

    invoke-static {v4, v7}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    const-string/jumbo v4, "\ud83d\udd0d 2.5\u00d7 OR\u0130J\u0130NAL"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->drawLabelBadge(Landroid/graphics/Canvas;FFLjava/lang/String;Z)V

    .line 1316
    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {v2, v7}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v1

    const-string/jumbo v4, "\u2728 2.5\u00d7 VISION PRO"

    const/4 v5, 0x1

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->drawLabelBadge(Landroid/graphics/Canvas;FFLjava/lang/String;Z)V

    return-void

    .line 1320
    :cond_1
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipeEnabled()Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_1

    .line 1322
    :cond_2
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipePosition()F

    move-result v0

    const v1, 0x3cf5c28f    # 0.03f

    const v2, 0x3f7851ec    # 0.97f

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 1323
    iget v1, v6, Landroid/graphics/RectF;->left:F

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 1324
    iget v0, v6, Landroid/graphics/RectF;->top:F

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v2

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v3, 0x1e

    invoke-static {v2, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v8

    .line 1325
    iget v0, v6, Landroid/graphics/RectF;->top:F

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v2

    const v3, 0x3ee147ae    # 0.44f

    mul-float/2addr v2, v3

    add-float v9, v0, v2

    .line 1328
    iget v2, v6, Landroid/graphics/RectF;->top:F

    iget v4, v6, Landroid/graphics/RectF;->bottom:F

    iget-object v5, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->lineShadowPaint:Landroid/graphics/Paint;

    move v3, v1

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1329
    iget v2, v6, Landroid/graphics/RectF;->top:F

    iget v4, v6, Landroid/graphics/RectF;->bottom:F

    iget-object v5, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->lineCorePaint:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v10, v1

    .line 1332
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v1, 0x42

    invoke-static {v0, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v0

    int-to-float v0, v0

    sub-float v1, v10, v0

    iget v0, v6, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v3, 0x38

    invoke-static {v2, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v0, v2

    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v2

    .line 1333
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v1, 0x48

    invoke-static {v0, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v0

    int-to-float v0, v0

    add-float v1, v10, v0

    iget v0, v6, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v4, 0x3c

    invoke-static {v3, v4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v0, v3

    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v11

    .line 1334
    iget v0, v6, Landroid/graphics/RectF;->left:F

    sub-float v1, v10, v0

    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v3, 0x4b

    invoke-static {v0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v1, v0

    if-lez v0, :cond_3

    .line 1335
    const-string/jumbo v4, "\u25c0 OR\u0130J\u0130NAL"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v3, v8

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->drawLabelBadge(Landroid/graphics/Canvas;FFLjava/lang/String;Z)V

    goto :goto_0

    :cond_3
    move v3, v8

    .line 1337
    :goto_0
    iget v1, v6, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v10

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v4, 0x55

    invoke-static {v2, v4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_4

    .line 1338
    const-string/jumbo v4, "\u2728 VISION PRO \u25b6"

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, v11

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->drawLabelBadge(Landroid/graphics/Canvas;FFLjava/lang/String;Z)V

    .line 1342
    :cond_4
    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v3, 0x12

    invoke-static {v2, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v2

    int-to-float v2, v2

    .line 1343
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->pillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v9, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1344
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v9, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1345
    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->goldTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v2

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->goldTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->ascent()F

    move-result v3

    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v9, v2

    .line 1346
    const-string/jumbo v2, "\u25c0\u2502\u25b6"

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->goldTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v10, v9, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_5
    :goto_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1365
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipeEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1366
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->computeVideoBoundsInSelf()Landroid/graphics/RectF;

    move-result-object v0

    .line 1367
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_1

    return v1

    .line 1369
    :cond_1
    iget v2, v0, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    sget-object v4, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v4}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipePosition()F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 1370
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    const/16 v4, 0x30

    invoke-static {v3, v4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I

    move-result v3

    int-to-float v3, v3

    .line 1372
    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {v4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$isDrawerOpen$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget-object v5, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$getDrawerContainer$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getTop()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_2

    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {v4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$getDrawerContainer$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v4

    if-nez v4, :cond_2

    return v1

    .line 1376
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_7

    if-eq v4, v5, :cond_4

    const/4 v2, 0x2

    if-eq v4, v2, :cond_3

    const/4 p1, 0x3

    if-eq v4, p1, :cond_4

    goto :goto_0

    .line 1388
    :cond_3
    iget-boolean v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->isDraggingWipe:Z

    if-eqz v2, :cond_6

    .line 1389
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->updateWipeFromTouch(FLandroid/graphics/RectF;)V

    return v5

    .line 1394
    :cond_4
    iget-boolean p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->isDraggingWipe:Z

    if-eqz p1, :cond_6

    .line 1395
    iput-boolean v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->isDraggingWipe:Z

    .line 1396
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_5
    return v5

    :cond_6
    :goto_0
    return v1

    .line 1379
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    sub-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v3

    if-lez v2, :cond_9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_1

    :cond_8
    return v1

    .line 1380
    :cond_9
    :goto_1
    iput-boolean v5, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->isDraggingWipe:Z

    .line 1381
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->updateWipeFromTouch(FLandroid/graphics/RectF;)V

    .line 1382
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-interface {p1, v5}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_a
    return v5
.end method
