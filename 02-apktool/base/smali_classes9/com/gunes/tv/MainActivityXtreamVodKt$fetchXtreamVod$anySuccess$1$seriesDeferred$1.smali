.class final Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityXtreamVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1"
    f = "MainActivityXtreamVod.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0x81
    }
    m = "invokeSuspend"
    n = {
        "$this$async",
        "$this$invokeSuspend_u24lambda_u240",
        "$i$a$-runCatching-MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1$1"
    }
    s = {
        "L$0",
        "L$1",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $categoryNameMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $dao:Lcom/gunes/tv/VodDao;

.field final synthetic $seenStreamIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $seriesUrl:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/VodDao;",
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$seriesUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$categoryNameMap:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$dao:Lcom/gunes/tv/VodDao;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$seenStreamIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$seriesUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$source:Lcom/gunes/tv/VodSource;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$categoryNameMap:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$seenStreamIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget-object v0, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 127
    iget v2, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move p1, v4

    .line 128
    iget-object v4, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$seriesUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$source:Lcom/gunes/tv/VodSource;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$categoryNameMap:Ljava/util/Map;

    iget-object v8, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->$seenStreamIds:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    :try_start_1
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 129
    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v2

    const-string/jumbo v6, "series"

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v9, v5

    check-cast v9, Ljava/util/Set;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->L$1:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->I$0:I

    iput p1, p0, Lcom/gunes/tv/MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;->label:I

    move-object v10, p0

    move v5, v2

    invoke-static/range {v4 .. v10}, Lcom/gunes/tv/MainActivityXtreamVodKt;->access$parseAndInsertStream(Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 128
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 130
    :goto_1
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 131
    const-string v1, "VOD_STREAM"

    const-string v2, "Dizi streaming hatasi"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 132
    :cond_3
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move-object p1, v0

    :cond_4
    return-object p1
.end method
