.class Lorg/mozilla/geckoview/PanZoomController$MotionEventData;
.super Ljava/lang/Object;
.source "PanZoomController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MotionEventData"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final action:I

.field public final actionIndex:I

.field public final historicalOrientation:[F

.field public final historicalPressure:[F

.field public final historicalTime:[J

.field public final historicalToolMajor:[F

.field public final historicalToolMinor:[F

.field public final historicalX:[F

.field public final historicalY:[F

.field public final historySize:I

.field public final metaState:I

.field public final orientation:[F

.field public final pointerId:[I

.field public final pressure:[F

.field public final time:J

.field public final toolMajor:[F

.field public final toolMinor:[F

.field public final x:[F

.field public final y:[F


# direct methods
.method public constructor <init>(Landroid/view/MotionEvent;)V
    .locals 8

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 223
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 224
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->action:I

    .line 225
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->actionIndex:I

    .line 226
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->time:J

    .line 227
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->metaState:I

    .line 228
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    .line 229
    new-array v2, v1, [J

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalTime:[J

    mul-int v2, v1, v0

    .line 230
    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalX:[F

    mul-int v2, v1, v0

    .line 231
    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalY:[F

    mul-int v2, v1, v0

    .line 232
    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalOrientation:[F

    mul-int v2, v1, v0

    .line 233
    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalPressure:[F

    mul-int v2, v1, v0

    .line 234
    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMajor:[F

    mul-int/2addr v1, v0

    .line 235
    new-array v1, v1, [F

    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMinor:[F

    .line 236
    new-array v1, v0, [I

    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pointerId:[I

    .line 237
    new-array v1, v0, [F

    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->x:[F

    .line 238
    new-array v1, v0, [F

    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->y:[F

    .line 239
    new-array v1, v0, [F

    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->orientation:[F

    .line 240
    new-array v1, v0, [F

    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pressure:[F

    .line 241
    new-array v1, v0, [F

    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMajor:[F

    .line 242
    new-array v1, v0, [F

    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMinor:[F

    const/4 v1, 0x0

    move v2, v1

    .line 244
    :goto_0
    iget v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    if-ge v2, v3, :cond_0

    .line 245
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalTime:[J

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getHistoricalEventTime(I)J

    move-result-wide v4

    aput-wide v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 248
    :cond_0
    new-instance v2, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v2}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_2

    .line 250
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pointerId:[I

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v5

    aput v5, v4, v3

    move v4, v1

    .line 252
    :goto_2
    iget v5, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    if-ge v4, v5, :cond_1

    .line 253
    invoke-virtual {p1, v3, v4, v2}, Landroid/view/MotionEvent;->getHistoricalPointerCoords(IILandroid/view/MotionEvent$PointerCoords;)V

    mul-int v5, v4, v0

    add-int/2addr v5, v3

    .line 256
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalX:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->x:F

    aput v7, v6, v5

    .line 257
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalY:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->y:F

    aput v7, v6, v5

    .line 259
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalOrientation:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    aput v7, v6, v5

    .line 260
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalPressure:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    aput v7, v6, v5

    .line 263
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMajor:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    aput v7, v6, v5

    .line 264
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMinor:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    aput v7, v6, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 267
    :cond_1
    invoke-virtual {p1, v3, v2}, Landroid/view/MotionEvent;->getPointerCoords(ILandroid/view/MotionEvent$PointerCoords;)V

    .line 269
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->x:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->x:F

    aput v5, v4, v3

    .line 270
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->y:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->y:F

    aput v5, v4, v3

    .line 272
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->orientation:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    aput v5, v4, v3

    .line 273
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pressure:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    aput v5, v4, v3

    .line 276
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMajor:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    aput v5, v4, v3

    .line 277
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMinor:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method
