.class public final Lcom/gunes/tv/RemoteLongPressHandlerKt;
.super Ljava/lang/Object;
.source "RemoteLongPressHandler.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a4\u0010\u0002\u001a\u00020\u0003*\u00020\u00042\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u00062\u0016\u0008\u0002\u0010\u0008\u001a\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\n\u0018\u00010\tH\u0000\u001a \u0010\u000b\u001a\u00020\n*\u00020\u00042\u0012\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\r0\tH\u0000\u001a\u000c\u0010\u000e\u001a\u00020\n*\u00020\u0004H\u0000\u001a.\u0010\u000f\u001a\u00020\u0003*\u00020\u00042\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u00062\u0010\u0008\u0002\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\n\u0018\u00010\u0010H\u0000\u001a\u000c\u0010\u0011\u001a\u00020\r*\u00020\u0004H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "DEFAULT_LONG_PRESS_TIMEOUT_MS",
        "",
        "createRemoteLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "Landroid/view/View;",
        "supportedKeys",
        "",
        "",
        "onLongPress",
        "Lkotlin/Function1;",
        "",
        "setConsistentLongClickListener",
        "onLongClick",
        "",
        "clearConsistentLongClickListener",
        "enableRemoteLongClickFallback",
        "Lkotlin/Function0;",
        "dispatchConsistentLongClick",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final DEFAULT_LONG_PRESS_TIMEOUT_MS:J = 0x1f4L


# direct methods
.method public static synthetic $r8$lambda$F6O2vqHBX-2ZRDggPWg0UqJXKRA(Lkotlin/jvm/functions/Function1;Landroid/view/View;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$lambda$0(Lkotlin/jvm/functions/Function1;Landroid/view/View;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JnPY-Z6MWFkGIiGj0pL59pfK8Ng(Lkotlin/jvm/functions/Function1;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener$lambda$0(Lkotlin/jvm/functions/Function1;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$JvLVI31ddfy0_LU9ReTIcuKnppU(Lcom/gunes/tv/RemoteLongPressHandler;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->enableRemoteLongClickFallback$lambda$1(Lcom/gunes/tv/RemoteLongPressHandler;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Rsu1rBAL80LMVGibXddipI6g46E(Lkotlin/jvm/functions/Function0;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->enableRemoteLongClickFallback$lambda$0$0(Lkotlin/jvm/functions/Function0;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$nK5rYTQO4hPQorvK32JpNplRxMM(Landroid/view/View$OnLongClickListener;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener$lambda$1$0(Landroid/view/View$OnLongClickListener;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$rVZ1Djf4hS97YJBlPh-Zzuh1rSk(Lcom/gunes/tv/TouchLongPressHandler;Landroid/view/View$OnLongClickListener;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener$lambda$1(Lcom/gunes/tv/TouchLongPressHandler;Landroid/view/View$OnLongClickListener;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$snM-xLKwgOm117wPvuTSaCxSjlY(Lcom/gunes/tv/TouchLongPressHandler;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener$lambda$2(Lcom/gunes/tv/TouchLongPressHandler;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static final clearConsistentLongClickListener(Landroid/view/View;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 391
    sget v0, Lcom/gunes/tv/R$id;->tag_touch_long_press_handler:I

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/TouchLongPressHandler;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/gunes/tv/TouchLongPressHandler;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/TouchLongPressHandler;->dispose()V

    .line 392
    :cond_1
    sget v0, Lcom/gunes/tv/R$id;->tag_touch_long_press_handler:I

    invoke-virtual {p0, v0, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 393
    sget v0, Lcom/gunes/tv/R$id;->tag_consistent_long_click_callback:I

    invoke-virtual {p0, v0, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 394
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 395
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public static final createRemoteLongPressHandler(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/gunes/tv/RemoteLongPressHandler;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "supportedKeys"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 358
    new-instance v1, Lcom/gunes/tv/RemoteLongPressHandler;

    .line 361
    new-instance v4, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda1;

    invoke-direct {v4, p2, p0}, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V

    const/16 v7, 0x8

    const/4 v8, 0x0

    const-wide/16 v5, 0x0

    move-object v2, p0

    move-object v3, p1

    .line 358
    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/RemoteLongPressHandler;-><init>(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public static synthetic createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    .line 355
    sget-object p1, Lcom/gunes/tv/RemoteLongPressHandler;->Companion:Lcom/gunes/tv/RemoteLongPressHandler$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/RemoteLongPressHandler$Companion;->getCENTER_KEYS()Ljava/util/Set;

    move-result-object p1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/4 p2, 0x0

    .line 354
    :cond_1
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p0

    return-object p0
.end method

.method private static final createRemoteLongPressHandler$lambda$0(Lkotlin/jvm/functions/Function1;Landroid/view/View;I)Lkotlin/Unit;
    .locals 0

    if-eqz p0, :cond_0

    .line 363
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 365
    :cond_0
    invoke-static {p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->dispatchConsistentLongClick(Landroid/view/View;)Z

    .line 367
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final dispatchConsistentLongClick(Landroid/view/View;)Z
    .locals 2

    .line 416
    sget v0, Lcom/gunes/tv/R$id;->tag_consistent_long_click_callback:I

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View$OnLongClickListener;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/View$OnLongClickListener;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 418
    invoke-interface {v0, p0}, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z

    move-result p0

    return p0

    .line 420
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->performLongClick()Z

    move-result p0

    return p0
.end method

.method public static final enableRemoteLongClickFallback(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function0;)Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/gunes/tv/RemoteLongPressHandler;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "supportedKeys"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 405
    new-instance v0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda5;

    invoke-direct {v0, p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda5;-><init>(Lkotlin/jvm/functions/Function0;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 402
    :goto_0
    invoke-static {p0, p1, v0}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    .line 408
    new-instance p2, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda6;

    invoke-direct {p2, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/RemoteLongPressHandler;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-object p1
.end method

.method public static synthetic enableRemoteLongClickFallback$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    .line 399
    sget-object p1, Lcom/gunes/tv/RemoteLongPressHandler;->Companion:Lcom/gunes/tv/RemoteLongPressHandler$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/RemoteLongPressHandler$Companion;->getCENTER_KEYS()Ljava/util/Set;

    move-result-object p1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/4 p2, 0x0

    .line 398
    :cond_1
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->enableRemoteLongClickFallback(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function0;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p0

    return-object p0
.end method

.method private static final enableRemoteLongClickFallback$lambda$0$0(Lkotlin/jvm/functions/Function0;I)Lkotlin/Unit;
    .locals 0

    .line 405
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final enableRemoteLongClickFallback$lambda$1(Lcom/gunes/tv/RemoteLongPressHandler;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 409
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p3}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static final setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onLongClick"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 374
    invoke-static {p0}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->clearConsistentLongClickListener(Landroid/view/View;)V

    .line 376
    new-instance v1, Lcom/gunes/tv/TouchLongPressHandler;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-wide/16 v3, 0x0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/TouchLongPressHandler;-><init>(Landroid/view/View;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 377
    new-instance p0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda2;

    invoke-direct {p0, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function1;)V

    .line 378
    sget p1, Lcom/gunes/tv/R$id;->tag_touch_long_press_handler:I

    invoke-virtual {v2, p1, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 379
    sget p1, Lcom/gunes/tv/R$id;->tag_consistent_long_click_callback:I

    invoke-virtual {v2, p1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/4 p1, 0x1

    .line 380
    invoke-virtual {v2, p1}, Landroid/view/View;->setLongClickable(Z)V

    .line 382
    new-instance p1, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda3;

    invoke-direct {p1, v1, p0}, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/TouchLongPressHandler;Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 385
    new-instance p0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda4;

    invoke-direct {p0, v1}, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/TouchLongPressHandler;)V

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static final setConsistentLongClickListener$lambda$0(Lkotlin/jvm/functions/Function1;Landroid/view/View;)Z
    .locals 0

    .line 377
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final setConsistentLongClickListener$lambda$1(Lcom/gunes/tv/TouchLongPressHandler;Landroid/view/View$OnLongClickListener;Landroid/view/View;)Z
    .locals 1

    .line 383
    new-instance v0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda0;-><init>(Landroid/view/View$OnLongClickListener;Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lcom/gunes/tv/TouchLongPressHandler;->handleFrameworkLongClick(Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    return p0
.end method

.method private static final setConsistentLongClickListener$lambda$1$0(Landroid/view/View$OnLongClickListener;Landroid/view/View;)Z
    .locals 0

    .line 383
    invoke-interface {p0, p1}, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method private static final setConsistentLongClickListener$lambda$2(Lcom/gunes/tv/TouchLongPressHandler;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 386
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Lcom/gunes/tv/TouchLongPressHandler;->handleTouch(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method
