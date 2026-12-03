.class public final Landroidx/media3/cast/MediaRouterCallbackKt;
.super Ljava/lang/Object;
.source "MediaRouterCallback.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaRouterCallback.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaRouterCallback.kt\nandroidx/media3/cast/MediaRouterCallbackKt\n+ 2 CancellableContinuation.kt\nkotlinx/coroutines/CancellableContinuationKt\n*L\n1#1,141:1\n351#2,11:142\n*S KotlinDebug\n*F\n+ 1 MediaRouterCallback.kt\nandroidx/media3/cast/MediaRouterCallbackKt\n*L\n76#1:142,11\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0000\n\u0002\u0010\u0001\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u001a(\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u0080@\u00a2\u0006\u0002\u0010\u0008\u001a(\u0010\t\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u0082@\u00a2\u0006\u0002\u0010\u0008\u00a8\u0006\n"
    }
    d2 = {
        "observeCallback",
        "",
        "Landroidx/mediarouter/media/MediaRouter;",
        "selector",
        "Landroidx/mediarouter/media/MediaRouteSelector;",
        "onEvent",
        "Lkotlin/Function0;",
        "",
        "(Landroidx/mediarouter/media/MediaRouter;Landroidx/mediarouter/media/MediaRouteSelector;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "observeCallbackImpl",
        "lib-cast"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final synthetic access$observeCallbackImpl(Landroidx/mediarouter/media/MediaRouter;Landroidx/mediarouter/media/MediaRouteSelector;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-static {p0, p1, p2, p3}, Landroidx/media3/cast/MediaRouterCallbackKt;->observeCallbackImpl(Landroidx/mediarouter/media/MediaRouter;Landroidx/mediarouter/media/MediaRouteSelector;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final observeCallback(Landroidx/mediarouter/media/MediaRouter;Landroidx/mediarouter/media/MediaRouteSelector;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/mediarouter/media/MediaRouter;",
            "Landroidx/mediarouter/media/MediaRouteSelector;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;

    iget v1, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;

    invoke-direct {v0, p3}, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 40
    iget v2, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-eq v2, v3, :cond_1

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$2:Ljava/lang/Object;

    check-cast p0, Lkotlin/jvm/functions/Function0;

    iget-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$1:Ljava/lang/Object;

    check-cast p0, Landroidx/mediarouter/media/MediaRouteSelector;

    iget-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$0:Ljava/lang/Object;

    check-cast p0, Landroidx/mediarouter/media/MediaRouter;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_2
    iget-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$2:Ljava/lang/Object;

    check-cast p0, Lkotlin/jvm/functions/Function0;

    iget-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$1:Ljava/lang/Object;

    check-cast p0, Landroidx/mediarouter/media/MediaRouteSelector;

    iget-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$0:Ljava/lang/Object;

    check-cast p0, Landroidx/mediarouter/media/MediaRouter;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 44
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {p3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    .line 45
    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    iput-object p3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    iput-object p3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$1:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    iput-object p3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$2:Ljava/lang/Object;

    iput v4, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->label:I

    invoke-static {p0, p1, p2, v0}, Landroidx/media3/cast/MediaRouterCallbackKt;->observeCallbackImpl(Landroidx/mediarouter/media/MediaRouter;Landroidx/mediarouter/media/MediaRouteSelector;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    new-instance p0, Lkotlin/KotlinNothingValueException;

    invoke-direct {p0}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw p0

    .line 47
    :cond_5
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-static {p3}, Landroidx/core/os/HandlerCompat;->createAsync(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object p3

    const-string v2, "createAsync(...)"

    invoke-static {p3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-static {p3, v2, v4, v2}, Lkotlinx/coroutines/android/HandlerDispatcherKt;->from$default(Landroid/os/Handler;Ljava/lang/String;ILjava/lang/Object;)Lkotlinx/coroutines/android/HandlerDispatcher;

    move-result-object p3

    check-cast p3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$2;

    invoke-direct {v4, p0, p1, p2, v2}, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$2;-><init>(Landroidx/mediarouter/media/MediaRouter;Landroidx/mediarouter/media/MediaRouteSelector;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$1:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->L$2:Ljava/lang/Object;

    iput v3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallback$1;->label:I

    invoke-static {p3, v4, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_6

    :goto_2
    return-object v1

    :cond_6
    :goto_3
    new-instance p0, Lkotlin/KotlinNothingValueException;

    invoke-direct {p0}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw p0
.end method

.method private static final observeCallbackImpl(Landroidx/mediarouter/media/MediaRouter;Landroidx/mediarouter/media/MediaRouteSelector;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/mediarouter/media/MediaRouter;",
            "Landroidx/mediarouter/media/MediaRouteSelector;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;

    iget v1, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;

    invoke-direct {v0, p3}, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 70
    iget v2, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->label:I

    const/4 v3, 0x0

    const-string v4, "callback"

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v5, :cond_1

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->I$0:I

    iget-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->L$3:Ljava/lang/Object;

    check-cast p0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->L$2:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/functions/Function0;

    iget-object p1, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->L$1:Ljava/lang/Object;

    check-cast p1, Landroidx/mediarouter/media/MediaRouteSelector;

    iget-object p1, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->L$0:Ljava/lang/Object;

    check-cast p1, Landroidx/mediarouter/media/MediaRouter;

    :try_start_0
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object p3, p0

    move-object p0, p1

    goto :goto_2

    :catchall_0
    move-exception p2

    move-object p3, p0

    move-object p0, p1

    goto :goto_3

    :cond_2
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 74
    new-instance p3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {p3}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 142
    :try_start_1
    iput-object p0, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->L$1:Ljava/lang/Object;

    iput-object p2, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->L$2:Ljava/lang/Object;

    iput-object p3, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->L$3:Ljava/lang/Object;

    const/4 v2, 0x0

    iput v2, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->I$0:I

    iput v5, v0, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$1;->label:I

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/Continuation;

    .line 143
    new-instance v6, Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-static {v2}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v2

    invoke-direct {v6, v2, v5}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;I)V

    .line 149
    invoke-virtual {v6}, Lkotlinx/coroutines/CancellableContinuationImpl;->initCancellability()V

    .line 150
    move-object v2, v6

    check-cast v2, Lkotlinx/coroutines/CancellableContinuation;

    .line 77
    new-instance v5, Landroidx/media3/cast/MediaRouterCallback;

    invoke-direct {v5, p2, v2}, Landroidx/media3/cast/MediaRouterCallback;-><init>(Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CancellableContinuation;)V

    iput-object v5, p3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 78
    new-instance p2, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$2$1;

    invoke-direct {p2, p3}, Landroidx/media3/cast/MediaRouterCallbackKt$observeCallbackImpl$2$1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;)V

    check-cast p2, Lkotlin/jvm/functions/Function1;

    invoke-interface {v2, p2}, Lkotlinx/coroutines/CancellableContinuation;->invokeOnCancellation(Lkotlin/jvm/functions/Function1;)V

    .line 79
    iget-object p2, p3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez p2, :cond_3

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v3

    goto :goto_1

    :cond_3
    iget-object p2, p3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p2, Landroidx/media3/cast/MediaRouterCallback;

    :goto_1
    check-cast p2, Landroidx/mediarouter/media/MediaRouter$Callback;

    invoke-virtual {p0, p1, p2}, Landroidx/mediarouter/media/MediaRouter;->addCallback(Landroidx/mediarouter/media/MediaRouteSelector;Landroidx/mediarouter/media/MediaRouter$Callback;)V

    .line 151
    invoke-virtual {v6}, Lkotlinx/coroutines/CancellableContinuationImpl;->getResult()Ljava/lang/Object;

    move-result-object p1

    .line 142
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_4

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/DebugProbesKt;->probeCoroutineSuspended(Lkotlin/coroutines/Continuation;)V

    :cond_4
    if-ne p1, v1, :cond_5

    return-object v1

    .line 76
    :cond_5
    :goto_2
    new-instance p1, Lkotlin/KotlinNothingValueException;

    invoke-direct {p1}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p2

    .line 82
    :goto_3
    iget-object p1, p3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez p1, :cond_6

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_6
    iget-object p1, p3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Landroidx/media3/cast/MediaRouterCallback;

    :goto_4
    check-cast v3, Landroidx/mediarouter/media/MediaRouter$Callback;

    invoke-virtual {p0, v3}, Landroidx/mediarouter/media/MediaRouter;->removeCallback(Landroidx/mediarouter/media/MediaRouter$Callback;)V

    throw p2
.end method
