.class public Lorg/mozilla/geckoview/PanZoomController;
.super Ljava/lang/Object;
.source "PanZoomController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;,
        Lorg/mozilla/geckoview/PanZoomController$MotionEventData;,
        Lorg/mozilla/geckoview/PanZoomController$NativeProvider;,
        Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;,
        Lorg/mozilla/geckoview/PanZoomController$PointerInfo;,
        Lorg/mozilla/geckoview/PanZoomController$OverscrollDirections;,
        Lorg/mozilla/geckoview/PanZoomController$ScrollableDirections;,
        Lorg/mozilla/geckoview/PanZoomController$InputResult;,
        Lorg/mozilla/geckoview/PanZoomController$ScrollBehaviorType;
    }
.end annotation


# static fields
.field private static final EVENT_SOURCE_MOTION:I = 0x1

.field private static final EVENT_SOURCE_MOUSE:I = 0x2

.field private static final EVENT_SOURCE_SCROLL:I = 0x0

.field public static final INPUT_RESULT_HANDLED:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final INPUT_RESULT_HANDLED_CONTENT:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final INPUT_RESULT_IGNORED:I = 0x3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final INPUT_RESULT_UNHANDLED:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoNPZC"

.field public static final OVERSCROLL_FLAG_HORIZONTAL:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final OVERSCROLL_FLAG_NONE:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final OVERSCROLL_FLAG_VERTICAL:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_BOTTOM:I = 0x4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_LEFT:I = 0x8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_NONE:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_RIGHT:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_TOP:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLL_BEHAVIOR_AUTO:I = 0x1

.field public static final SCROLL_BEHAVIOR_SMOOTH:I

.field private static sTreatMouseAsTouch:Ljava/lang/Boolean;


# instance fields
.field private mAttached:Z

.field private mLastDownTime:J

.field final mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

.field private mPointerScrollFactor:F

.field private mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

.field private mQueuedEvents:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/view/MotionEvent;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mSynthesizedEvent:Z

.field private final mTempRect:Landroid/graphics/Rect;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAttached(Lorg/mozilla/geckoview/PanZoomController;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmAttached(Lorg/mozilla/geckoview/PanZoomController;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$menableEventQueue(Lorg/mozilla/geckoview/PanZoomController;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->enableEventQueue()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mflushEventQueue(Lorg/mozilla/geckoview/PanZoomController;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->flushEventQueue()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msynthesizeNativePointer(Lorg/mozilla/geckoview/PanZoomController;IIIIIDII)V
    .locals 0

    invoke-direct/range {p0 .. p9}, Lorg/mozilla/geckoview/PanZoomController;->synthesizeNativePointer(IIIIIDII)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 460
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    const/high16 v0, 0x42800000    # 64.0f

    .line 44
    iput v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    const/4 v0, 0x0

    .line 198
    iput-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    .line 359
    new-instance v0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;-><init>(Lorg/mozilla/geckoview/PanZoomController;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 461
    iput-object p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 462
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->enableEventQueue()V

    return-void
.end method

.method private buildScrollMessage(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 4

    .line 974
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 975
    const-string/jumbo v1, "widthValue"

    invoke-virtual {p1}, Lorg/mozilla/geckoview/ScreenLength;->getValue()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putDouble(Ljava/lang/String;D)V

    .line 976
    const-string/jumbo v1, "widthType"

    invoke-virtual {p1}, Lorg/mozilla/geckoview/ScreenLength;->getType()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 977
    const-string p1, "heightValue"

    invoke-virtual {p2}, Lorg/mozilla/geckoview/ScreenLength;->getValue()D

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putDouble(Ljava/lang/String;D)V

    .line 978
    const-string p1, "heightType"

    invoke-virtual {p2}, Lorg/mozilla/geckoview/ScreenLength;->getType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 979
    const-string p1, "behavior"

    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method private enableEventQueue()V
    .locals 2

    .line 634
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 637
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    return-void

    .line 635
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already have an event queue"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private flushEventQueue()V
    .locals 4

    .line 641
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 646
    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 647
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 648
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_3

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 656
    :cond_1
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/view/MotionEvent;

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    goto :goto_0

    .line 650
    :cond_2
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/view/MotionEvent;

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 653
    :cond_3
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/view/MotionEvent;

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/PanZoomController;->handleScrollEvent(Landroid/view/MotionEvent;)I

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method

.method private handleMotionEvent(Landroid/view/MotionEvent;)V
    .locals 1

    const/4 v0, 0x0

    .line 362
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method private handleMotionEvent(Landroid/view/MotionEvent;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;)V"
        }
    .end annotation

    .line 367
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 368
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    new-instance v2, Landroid/util/Pair;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v4, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_2

    .line 370
    new-instance p1, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    invoke-direct {p1, v3, v1, v1}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void

    .line 377
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1

    .line 380
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    goto :goto_0

    .line 381
    :cond_1
    iget-wide v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-eqz v0, :cond_3

    if-eqz p2, :cond_2

    .line 383
    new-instance p1, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    invoke-direct {p1, v1, v1, v1}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    :cond_2
    return-void

    .line 390
    :cond_3
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    .line 391
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    .line 396
    iget-boolean v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    if-nez v2, :cond_4

    .line 397
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    float-to-int v3, v0

    float-to-int v4, v1

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/geckoview/GeckoSession;->onScreenOriginChanged(II)V

    .line 400
    :cond_4
    new-instance v2, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;

    invoke-direct {v2, p1}, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;-><init>(Landroid/view/MotionEvent;)V

    .line 401
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    invoke-static {p1, v2, v0, v1, p2}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$mhandleMotionEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Lorg/mozilla/geckoview/PanZoomController$MotionEventData;FFLorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method private handleMouseEvent(Landroid/view/MotionEvent;)I
    .locals 11

    .line 432
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 433
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    new-instance v2, Landroid/util/Pair;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return v1

    .line 437
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-gtz v0, :cond_1

    return v1

    .line 443
    :cond_1
    new-instance v0, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v0}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 444
    invoke-virtual {p1, v1, v0}, Landroid/view/MotionEvent;->getPointerCoords(ILandroid/view/MotionEvent$PointerCoords;)V

    .line 447
    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 448
    iget v1, v0, Landroid/view/MotionEvent$PointerCoords;->x:F

    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    sub-float v8, v1, v2

    .line 449
    iget v0, v0, Landroid/view/MotionEvent$PointerCoords;->y:F

    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    sub-float v9, v0, v1

    .line 451
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 452
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    .line 453
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    .line 454
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v7

    .line 457
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v10

    .line 451
    invoke-static/range {v3 .. v10}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$mhandleMouseEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;IJIFFI)I

    move-result p1

    return p1
.end method

.method private handleScrollEvent(Landroid/view/MotionEvent;)I
    .locals 11

    .line 405
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 406
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    new-instance v2, Landroid/util/Pair;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v2, v1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    return p1

    .line 410
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-gtz v0, :cond_1

    return v1

    .line 416
    :cond_1
    new-instance v0, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v0}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 417
    invoke-virtual {p1, v1, v0}, Landroid/view/MotionEvent;->getPointerCoords(ILandroid/view/MotionEvent$PointerCoords;)V

    .line 420
    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 421
    iget v1, v0, Landroid/view/MotionEvent$PointerCoords;->x:F

    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    sub-float v7, v1, v2

    .line 422
    iget v0, v0, Landroid/view/MotionEvent$PointerCoords;->y:F

    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    sub-float v8, v0, v1

    const/16 v0, 0xa

    .line 424
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    mul-float v9, v0, v1

    const/16 v0, 0x9

    .line 425
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    mul-float v10, v0, v1

    .line 427
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 428
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v6

    .line 427
    invoke-static/range {v3 .. v10}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$mhandleScrollEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;JIFFFF)I

    move-result p1

    return p1
.end method

.method private mayTouchpadScroll(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 506
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 507
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-wide v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    .line 509
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v4

    cmp-long p1, v2, v4

    if-nez p1, :cond_1

    const/4 p1, 0x2

    if-eq v0, p1, :cond_0

    if-eq v0, v1, :cond_0

    const/4 p1, 0x3

    if-ne v0, p1, :cond_1

    :cond_0
    return v1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private synthesizeNativePointer(IIIIIDII)V
    .locals 27

    move-object/from16 v0, p0

    move/from16 v15, p1

    move/from16 v1, p2

    move/from16 v2, p3

    .line 788
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    if-nez v3, :cond_0

    .line 789
    new-instance v3, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    invoke-direct {v3}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;-><init>()V

    iput-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 793
    :cond_0
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    invoke-virtual {v3, v1}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerIndex(I)I

    move-result v3

    .line 797
    const-string v4, "GeckoNPZC"

    const/4 v5, 0x7

    const/4 v6, 0x5

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x6

    const/4 v11, 0x1

    if-eq v2, v7, :cond_6

    if-eq v2, v6, :cond_4

    if-eq v2, v10, :cond_2

    if-eq v2, v5, :cond_1

    goto :goto_0

    :cond_1
    if-gez v3, :cond_5

    .line 834
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    invoke-virtual {v3, v1, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->addPointer(II)I

    move-result v3

    goto :goto_0

    :cond_2
    if-gez v3, :cond_3

    .line 800
    const-string v1, "Pointer-up for invalid pointer"

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 803
    :cond_3
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    iget-object v1, v1, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v11, :cond_7

    move v2, v3

    move v1, v11

    goto :goto_1

    :cond_4
    if-gez v3, :cond_5

    .line 817
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    invoke-virtual {v3, v1, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->addPointer(II)I

    move-result v3

    if-nez v3, :cond_7

    .line 821
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    iput-wide v12, v1, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->downTime:J

    move v2, v3

    move v1, v9

    goto :goto_1

    :cond_5
    move v2, v3

    move v1, v8

    goto :goto_1

    :cond_6
    if-gez v3, :cond_7

    .line 810
    const-string v1, "Pointer-cancel for invalid pointer"

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_7
    :goto_0
    move v1, v2

    move v2, v3

    .line 843
    :goto_1
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v4, v0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v3, v4}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 844
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int v3, p4, v3

    .line 845
    iget-object v4, v0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    add-int v4, p5, v4

    .line 848
    iget-object v12, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    iget-object v12, v12, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 849
    iput v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->surfaceX:I

    .line 850
    iput v4, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->surfaceY:I

    move-wide/from16 v3, p6

    .line 851
    iput-wide v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pressure:D

    move/from16 v3, p8

    .line 852
    iput v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->orientation:I

    const/16 v3, 0x2002

    if-ne v15, v3, :cond_a

    if-eqz v1, :cond_9

    if-ne v1, v8, :cond_8

    goto :goto_2

    :cond_8
    if-ne v1, v11, :cond_a

    .line 857
    iget v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    and-int v3, v3, p9

    iput v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    goto :goto_3

    .line 855
    :cond_9
    :goto_2
    iget v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    or-int v3, v3, p9

    iput v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    :cond_a
    :goto_3
    if-eq v1, v6, :cond_c

    if-ne v1, v10, :cond_b

    goto :goto_4

    :cond_b
    move v3, v9

    goto :goto_5

    :cond_c
    :goto_4
    shl-int/lit8 v3, v2, 0x8

    const v4, 0xff00

    and-int/2addr v3, v4

    :goto_5
    and-int/lit16 v4, v1, 0xff

    or-int/2addr v3, v4

    .line 871
    iget-object v4, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    iget-wide v12, v4, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->downTime:J

    move v6, v5

    move v5, v3

    .line 874
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-object v8, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 876
    invoke-virtual {v8, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerCount(I)I

    move-result v8

    iget-object v14, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 877
    invoke-virtual {v14, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerProperties(I)[Landroid/view/MotionEvent$PointerProperties;

    move-result-object v14

    iget-object v6, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 878
    invoke-virtual {v6, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerCoords(I)[Landroid/view/MotionEvent$PointerCoords;

    move-result-object v6

    iget-object v7, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 880
    invoke-virtual {v7, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerButtonState(I)I

    move-result v7

    move/from16 v17, v10

    move v10, v7

    move-object v7, v14

    const/4 v14, 0x0

    const/16 v18, 0x3

    const/16 v16, 0x0

    move/from16 v19, v9

    const/4 v9, 0x0

    move/from16 v20, v11

    const/4 v11, 0x0

    move/from16 v21, v1

    move-wide/from16 v25, v12

    move v13, v2

    move-wide/from16 v1, v25

    const/4 v12, 0x0

    move/from16 v22, v13

    const/4 v13, 0x0

    move/from16 v23, v8

    move-object v8, v6

    move/from16 v6, v23

    move/from16 v24, v21

    move/from16 v23, v22

    .line 872
    invoke-static/range {v1 .. v16}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    move-result-object v1

    const/4 v2, 0x1

    .line 888
    iput-boolean v2, v0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    .line 889
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;->onTouchEvent(Landroid/view/MotionEvent;)V

    const/4 v1, 0x0

    .line 890
    iput-boolean v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    move/from16 v8, v24

    const/4 v1, 0x6

    if-eq v8, v1, :cond_e

    if-eq v8, v2, :cond_e

    const/4 v1, 0x3

    if-eq v8, v1, :cond_e

    const/4 v6, 0x7

    if-ne v8, v6, :cond_d

    goto :goto_6

    :cond_d
    return-void

    .line 897
    :cond_e
    :goto_6
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    iget-object v1, v1, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    move/from16 v13, v23

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method private treatMouseAsTouch()Z
    .locals 3

    .line 466
    sget-object v0, Lorg/mozilla/geckoview/PanZoomController;->sTreatMouseAsTouch:Ljava/lang/Boolean;

    if-nez v0, :cond_2

    .line 467
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 472
    :cond_0
    const-string v2, "uimode"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/UiModeManager;

    .line 474
    invoke-virtual {v0}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/PanZoomController;->sTreatMouseAsTouch:Ljava/lang/Boolean;

    .line 477
    :cond_2
    sget-object v0, Lorg/mozilla/geckoview/PanZoomController;->sTreatMouseAsTouch:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected finalize()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 578
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$msetAttached(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Z)V

    return-void
.end method

.method public getScrollFactor()F
    .locals 1

    .line 497
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 498
    iget v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    return v0
.end method

.method public onDragEvent(Landroid/view/DragEvent;)Z
    .locals 7

    .line 614
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 620
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoDragAndDrop;->onDragEvent(Landroid/view/DragEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 624
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 625
    invoke-virtual {p1}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    .line 626
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 627
    invoke-static {}, Lorg/mozilla/gecko/GeckoDragAndDrop;->getLocationX()F

    move-result v4

    .line 628
    invoke-static {}, Lorg/mozilla/gecko/GeckoDragAndDrop;->getLocationY()F

    move-result v5

    .line 629
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoDragAndDrop;->createDropData(Landroid/view/DragEvent;)Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;

    move-result-object v6

    .line 624
    invoke-static/range {v0 .. v6}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$mhandleDragEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;IJFFLorg/mozilla/gecko/GeckoDragAndDrop$DropData;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onMotionEvent(Landroid/view/MotionEvent;)V
    .locals 4

    .line 588
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 590
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2

    .line 592
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    .line 593
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    goto :goto_0

    .line 594
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v0

    invoke-static {v0}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 595
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v0

    invoke-static {v0}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/InputDevice;->getSources()I

    move-result v0

    const v1, 0x100008

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_1

    goto :goto_1

    .line 599
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleScrollEvent(Landroid/view/MotionEvent;)I

    return-void

    :cond_2
    const/4 v1, 0x7

    if-eq v0, v1, :cond_4

    const/16 v1, 0x9

    if-eq v0, v1, :cond_4

    const/16 v1, 0xa

    if-ne v0, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    return-void

    .line 603
    :cond_4
    :goto_2
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    return-void
.end method

.method public onMouseEvent(Landroid/view/MotionEvent;)V
    .locals 2

    .line 568
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    const/4 v0, 0x0

    .line 570
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    return-void

    .line 573
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)V
    .locals 2

    .line 522
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 524
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->treatMouseAsTouch()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 525
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 526
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->mayTouchpadScroll(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 527
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    return-void

    .line 530
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public onTouchEventForDetailResult(Landroid/view/MotionEvent;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;"
        }
    .end annotation

    .line 546
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 548
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->treatMouseAsTouch()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 549
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 550
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->mayTouchpadScroll(Landroid/view/MotionEvent;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 551
    new-instance v1, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    .line 553
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    move-result p1

    invoke-direct {v1, p1, v0, v0}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    .line 551
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 556
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 557
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;Lorg/mozilla/geckoview/GeckoResult;)V

    return-object v0
.end method

.method public scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;)V
    .locals 1

    const/4 v0, 0x0

    .line 910
    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    return-void
.end method

.method public scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V
    .locals 0

    .line 926
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PanZoomController;->buildScrollMessage(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 927
    iget-object p2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p2

    const-string p3, "GeckoView:ScrollBy"

    invoke-virtual {p2, p3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;)V
    .locals 1

    const/4 v0, 0x0

    .line 938
    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/geckoview/PanZoomController;->scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    return-void
.end method

.method public scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V
    .locals 0

    .line 954
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PanZoomController;->buildScrollMessage(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 955
    iget-object p2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p2

    const-string p3, "GeckoView:ScrollTo"

    invoke-virtual {p2, p3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public scrollToBottom()V
    .locals 3

    .line 967
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v0

    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->bottom()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/geckoview/PanZoomController;->scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    return-void
.end method

.method public scrollToTop()V
    .locals 3

    .line 961
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v0

    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->top()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/geckoview/PanZoomController;->scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    return-void
.end method

.method public setIsLongpressEnabled(Z)V
    .locals 1

    .line 668
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 670
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    if-eqz v0, :cond_0

    .line 671
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$mnativeSetIsLongpressEnabled(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Z)V

    :cond_0
    return-void
.end method

.method public setScrollFactor(F)V
    .locals 0

    .line 487
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 488
    iput p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    return-void
.end method
