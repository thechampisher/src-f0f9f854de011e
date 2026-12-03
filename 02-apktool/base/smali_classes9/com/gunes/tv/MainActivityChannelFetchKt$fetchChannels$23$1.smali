.class final Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityChannelFetch.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$1"
    f = "MainActivityChannelFetch.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $cachedChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $headersToPassToFragment:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $listFragment:Lcom/gunes/tv/IListFragment;

.field final synthetic $persistedCache:Lcom/gunes/tv/PersistedLiveChannelCache;

.field final synthetic $this_fetchChannels:Lcom/gunes/tv/MainActivity;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Ljava/util/List;Lcom/gunes/tv/IListFragment;Lcom/gunes/tv/PersistedLiveChannelCache;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Lcom/gunes/tv/IListFragment;",
            "Lcom/gunes/tv/PersistedLiveChannelCache;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$cachedChannels:Ljava/util/List;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$persistedCache:Lcom/gunes/tv/PersistedLiveChannelCache;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$headersToPassToFragment:Ljava/util/HashMap;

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

    new-instance v0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$cachedChannels:Ljava/util/List;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$persistedCache:Lcom/gunes/tv/PersistedLiveChannelCache;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$headersToPassToFragment:Ljava/util/HashMap;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/util/List;Lcom/gunes/tv/IListFragment;Lcom/gunes/tv/PersistedLiveChannelCache;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 599
    iget v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 600
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$cachedChannels:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/MainActivity;->setAllChannels(Ljava/util/List;)V

    .line 601
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$cachedChannels:Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$persistedCache:Lcom/gunes/tv/PersistedLiveChannelCache;

    invoke-virtual {v1}, Lcom/gunes/tv/PersistedLiveChannelCache;->getPayload()Lcom/gunes/tv/LiveChannelCachePayload;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/LiveChannelCachePayload;->getHeaders()Ljava/util/HashMap;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$headersToPassToFragment:Ljava/util/HashMap;

    :cond_0
    invoke-interface {p1, v0, v1}, Lcom/gunes/tv/IListFragment;->updateChannels(Ljava/util/List;Ljava/util/HashMap;)V

    .line 602
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$23$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/gunes/tv/IListFragment;->showRefreshIndicator(Z)V

    .line 603
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 599
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
