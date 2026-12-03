.class final Lcom/gunes/tv/TouchLongPressHandler;
.super Ljava/lang/Object;
.source "RemoteLongPressHandler.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000S\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004*\u0001\u0013\u0008\u0002\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000e\u0010\u0017\u001a\u00020\u000f2\u0006\u0010\u0018\u001a\u00020\u0019J\u0014\u0010\u001a\u001a\u00020\u000f2\u000c\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u001cJ\u0006\u0010\u001d\u001a\u00020\u001eJ\u0006\u0010\u001f\u001a\u00020\u001eJ\u0008\u0010 \u001a\u00020\u001eH\u0002J\u0008\u0010!\u001a\u00020\u001eH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0014R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lcom/gunes/tv/TouchLongPressHandler;",
        "",
        "hostView",
        "Landroid/view/View;",
        "timeoutMs",
        "",
        "<init>",
        "(Landroid/view/View;J)V",
        "touchSlop",
        "",
        "activePointerId",
        "",
        "downX",
        "downY",
        "longPressTriggered",
        "",
        "dispatchingFallback",
        "isTimeoutScheduled",
        "detachListener",
        "com/gunes/tv/TouchLongPressHandler$detachListener$1",
        "Lcom/gunes/tv/TouchLongPressHandler$detachListener$1;",
        "timeoutRunnable",
        "Ljava/lang/Runnable;",
        "handleTouch",
        "event",
        "Landroid/view/MotionEvent;",
        "handleFrameworkLongClick",
        "onLongClick",
        "Lkotlin/Function0;",
        "cancel",
        "",
        "dispose",
        "scheduleTimeout",
        "cancelPendingTimeout",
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
.field private activePointerId:I

.field private final detachListener:Lcom/gunes/tv/TouchLongPressHandler$detachListener$1;

.field private dispatchingFallback:Z

.field private downX:F

.field private downY:F

.field private final hostView:Landroid/view/View;

.field private isTimeoutScheduled:Z

.field private longPressTriggered:Z

.field private final timeoutMs:J

.field private final timeoutRunnable:Ljava/lang/Runnable;

.field private final touchSlop:F


# direct methods
.method public static synthetic $r8$lambda$wUGzrF-F79yB68U0CgeIyO_RT4o(Lcom/gunes/tv/TouchLongPressHandler;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/TouchLongPressHandler;->timeoutRunnable$lambda$0(Lcom/gunes/tv/TouchLongPressHandler;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/View;J)V
    .locals 1

    const-string v0, "hostView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 233
    iput-object p1, p0, Lcom/gunes/tv/TouchLongPressHandler;->hostView:Landroid/view/View;

    .line 234
    iput-wide p2, p0, Lcom/gunes/tv/TouchLongPressHandler;->timeoutMs:J

    .line 236
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/gunes/tv/TouchLongPressHandler;->touchSlop:F

    const/4 p2, -0x1

    .line 237
    iput p2, p0, Lcom/gunes/tv/TouchLongPressHandler;->activePointerId:I

    .line 244
    new-instance p2, Lcom/gunes/tv/TouchLongPressHandler$detachListener$1;

    invoke-direct {p2, p0}, Lcom/gunes/tv/TouchLongPressHandler$detachListener$1;-><init>(Lcom/gunes/tv/TouchLongPressHandler;)V

    iput-object p2, p0, Lcom/gunes/tv/TouchLongPressHandler;->detachListener:Lcom/gunes/tv/TouchLongPressHandler$detachListener$1;

    .line 252
    new-instance p3, Lcom/gunes/tv/TouchLongPressHandler$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/gunes/tv/TouchLongPressHandler$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/TouchLongPressHandler;)V

    iput-object p3, p0, Lcom/gunes/tv/TouchLongPressHandler;->timeoutRunnable:Ljava/lang/Runnable;

    .line 265
    check-cast p2, Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/View;JILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    .line 234
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p2

    int-to-long p2, p2

    .line 232
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/TouchLongPressHandler;-><init>(Landroid/view/View;J)V

    return-void
.end method

.method private final cancelPendingTimeout()V
    .locals 2

    .line 348
    iget-boolean v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->isTimeoutScheduled:Z

    if-nez v0, :cond_0

    return-void

    .line 349
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->hostView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/TouchLongPressHandler;->timeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 350
    iput-boolean v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->isTimeoutScheduled:Z

    return-void
.end method

.method private final scheduleTimeout()V
    .locals 4

    .line 342
    invoke-direct {p0}, Lcom/gunes/tv/TouchLongPressHandler;->cancelPendingTimeout()V

    const/4 v0, 0x1

    .line 343
    iput-boolean v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->isTimeoutScheduled:Z

    .line 344
    iget-object v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->hostView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/TouchLongPressHandler;->timeoutRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/gunes/tv/TouchLongPressHandler;->timeoutMs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static final timeoutRunnable$lambda$0(Lcom/gunes/tv/TouchLongPressHandler;)V
    .locals 3

    const/4 v0, 0x0

    .line 253
    iput-boolean v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->isTimeoutScheduled:Z

    .line 254
    iget v1, p0, Lcom/gunes/tv/TouchLongPressHandler;->activePointerId:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    iget-boolean v1, p0, Lcom/gunes/tv/TouchLongPressHandler;->longPressTriggered:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 258
    iput-boolean v1, p0, Lcom/gunes/tv/TouchLongPressHandler;->dispatchingFallback:Z

    .line 259
    iget-object v1, p0, Lcom/gunes/tv/TouchLongPressHandler;->hostView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 260
    iget-object v1, p0, Lcom/gunes/tv/TouchLongPressHandler;->hostView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->performLongClick()Z

    .line 261
    iput-boolean v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->dispatchingFallback:Z

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 1

    .line 330
    invoke-direct {p0}, Lcom/gunes/tv/TouchLongPressHandler;->cancelPendingTimeout()V

    const/4 v0, -0x1

    .line 331
    iput v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->activePointerId:I

    const/4 v0, 0x0

    .line 332
    iput-boolean v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->longPressTriggered:Z

    .line 333
    iput-boolean v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->dispatchingFallback:Z

    return-void
.end method

.method public final dispose()V
    .locals 2

    .line 337
    invoke-virtual {p0}, Lcom/gunes/tv/TouchLongPressHandler;->cancel()V

    .line 338
    iget-object v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->hostView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/TouchLongPressHandler;->detachListener:Lcom/gunes/tv/TouchLongPressHandler$detachListener$1;

    check-cast v1, Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method public final handleFrameworkLongClick(Lkotlin/jvm/functions/Function0;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "onLongClick"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 311
    sget-object v0, Lcom/gunes/tv/ConsistentLongClickState;->INSTANCE:Lcom/gunes/tv/ConsistentLongClickState;

    invoke-virtual {v0}, Lcom/gunes/tv/ConsistentLongClickState;->claimForFrameworkLongClick()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 315
    :cond_0
    iget v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->activePointerId:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 317
    iget-boolean v2, p0, Lcom/gunes/tv/TouchLongPressHandler;->longPressTriggered:Z

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lcom/gunes/tv/TouchLongPressHandler;->dispatchingFallback:Z

    if-nez v2, :cond_2

    .line 318
    invoke-direct {p0}, Lcom/gunes/tv/TouchLongPressHandler;->cancelPendingTimeout()V

    return v1

    :cond_2
    if-eqz v0, :cond_3

    .line 323
    iput-boolean v1, p0, Lcom/gunes/tv/TouchLongPressHandler;->longPressTriggered:Z

    .line 324
    invoke-direct {p0}, Lcom/gunes/tv/TouchLongPressHandler;->cancelPendingTimeout()V

    .line 326
    :cond_3
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public final handleTouch(Landroid/view/MotionEvent;)Z
    .locals 4

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 269
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const/4 v2, 0x1

    if-eq v0, v2, :cond_5

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_5

    const/4 v2, 0x6

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 297
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    if-ltz v0, :cond_7

    .line 298
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iget v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->activePointerId:I

    if-ne p1, v0, :cond_7

    .line 299
    invoke-virtual {p0}, Lcom/gunes/tv/TouchLongPressHandler;->cancel()V

    goto :goto_0

    .line 279
    :cond_1
    iget v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->activePointerId:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_2

    return v1

    .line 283
    :cond_2
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-ne v0, v2, :cond_3

    .line 285
    invoke-virtual {p0}, Lcom/gunes/tv/TouchLongPressHandler;->cancel()V

    return v1

    .line 289
    :cond_3
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iget v3, p0, Lcom/gunes/tv/TouchLongPressHandler;->downX:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 290
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iget v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->downY:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 291
    iget v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->touchSlop:F

    cmpl-float v2, v2, v0

    if-gtz v2, :cond_4

    cmpl-float p1, p1, v0

    if-lez p1, :cond_7

    .line 292
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/TouchLongPressHandler;->cancelPendingTimeout()V

    goto :goto_0

    .line 304
    :cond_5
    invoke-virtual {p0}, Lcom/gunes/tv/TouchLongPressHandler;->cancel()V

    goto :goto_0

    .line 271
    :cond_6
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->activePointerId:I

    .line 272
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/gunes/tv/TouchLongPressHandler;->downX:F

    .line 273
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/gunes/tv/TouchLongPressHandler;->downY:F

    .line 274
    iput-boolean v1, p0, Lcom/gunes/tv/TouchLongPressHandler;->longPressTriggered:Z

    .line 275
    invoke-direct {p0}, Lcom/gunes/tv/TouchLongPressHandler;->scheduleTimeout()V

    :cond_7
    :goto_0
    return v1
.end method
