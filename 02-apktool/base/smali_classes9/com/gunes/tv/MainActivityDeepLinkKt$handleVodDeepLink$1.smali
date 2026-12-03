.class final Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityDeepLink.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityDeepLinkKt;->handleVodDeepLink(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)V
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
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.MainActivityDeepLinkKt$handleVodDeepLink$1"
    f = "MainActivityDeepLink.kt"
    i = {
        0x0,
        0x1,
        0x1
    }
    l = {
        0x16d,
        0x16f
    }
    m = "invokeSuspend"
    n = {
        "mainStreamId",
        "mainStreamId",
        "vodItem"
    }
    s = {
        "L$0",
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $sourceId:I

.field final synthetic $startMs:J

.field final synthetic $streamId:Ljava/lang/String;

.field final synthetic $this_handleVodDeepLink:Lcom/gunes/tv/MainActivity;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gunes/tv/MainActivity;IJLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MainActivity;",
            "IJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$streamId:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$this_handleVodDeepLink:Lcom/gunes/tv/MainActivity;

    iput p3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$sourceId:I

    iput-wide p4, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$startMs:J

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

    new-instance v0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$streamId:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$this_handleVodDeepLink:Lcom/gunes/tv/MainActivity;

    iget v3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$sourceId:I

    iget-wide v4, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$startMs:J

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/MainActivity;IJLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 363
    iget v1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodItem;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 364
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$streamId:Ljava/lang/String;

    invoke-static {p1}, Lcom/gunes/tv/VodStreamIdsKt;->extractScopedVodItemStreamId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 365
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$this_handleVodDeepLink:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getVodDatabase$app_release()Lcom/gunes/tv/VodDatabase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/VodDatabase;->vodDao()Lcom/gunes/tv/VodDao;

    move-result-object p1

    iget v4, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$sourceId:I

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->L$0:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->label:I

    invoke-static {p1, v4, v1, v5}, Lcom/gunes/tv/VodPlaybackResolverKt;->resolveVodItemForSourceStream(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 363
    :cond_3
    :goto_0
    move-object v4, p1

    check-cast v4, Lcom/gunes/tv/VodItem;

    .line 367
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$this_handleVodDeepLink:Lcom/gunes/tv/MainActivity;

    iget v6, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$sourceId:I

    iget-object v7, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$streamId:Ljava/lang/String;

    iget-wide v8, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->$startMs:J

    const/4 v10, 0x0

    invoke-direct/range {v3 .. v10}, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;-><init>(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/MainActivity;ILjava/lang/String;JLkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->L$0:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->L$1:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->label:I

    invoke-static {p1, v3, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    :goto_1
    return-object v0

    .line 386
    :cond_4
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
