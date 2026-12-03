.class final Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityChannelFetch.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$19$1"
    f = "MainActivityChannelFetch.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $channels:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $errorMsg:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $extractedEpgUrl:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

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

.field final synthetic $shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/LiveChannelCachePayload;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $this_fetchChannels:Lcom/gunes/tv/MainActivity;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/IListFragment;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/HashMap;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/IListFragment;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;",
            "Lcom/gunes/tv/MainActivity;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/LiveChannelCachePayload;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$extractedEpgUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$channels:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$headersToPassToFragment:Ljava/util/HashMap;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$errorMsg:Lkotlin/jvm/internal/Ref$ObjectRef;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$extractedEpgUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$channels:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$headersToPassToFragment:Ljava/util/HashMap;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v8, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$errorMsg:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;-><init>(Lcom/gunes/tv/IListFragment;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/MainActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/HashMap;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 300
    iget v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->label:I

    if-nez v0, :cond_6

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 301
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$extractedEpgUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/gunes/tv/IListFragment;->updateEpgUrl(Ljava/lang/String;)V

    .line 302
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$extractedEpgUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Service JSON extracted epgUrl="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "EPG"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$channels:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz p1, :cond_2

    .line 304
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$this_fetchChannels:Lcom/gunes/tv/MainActivity;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$channels:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/MainActivity;->setAllChannels(Ljava/util/List;)V

    .line 306
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$shownCachePayload:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Lcom/gunes/tv/LiveChannelCachePayload;

    .line 307
    iget-object v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$channels:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/util/List;

    .line 308
    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$headersToPassToFragment:Ljava/util/HashMap;

    .line 305
    invoke-static {p1, v0, v1}, Lcom/gunes/tv/MainActivityChannelFetchKt;->access$shouldApplyLiveUiUpdate(Lcom/gunes/tv/LiveChannelCachePayload;Ljava/util/List;Ljava/util/HashMap;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 311
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$channels:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$headersToPassToFragment:Ljava/util/HashMap;

    invoke-interface {p1, v0, v1}, Lcom/gunes/tv/IListFragment;->updateChannels(Ljava/util/List;Ljava/util/HashMap;)V

    goto :goto_0

    .line 313
    :cond_0
    const-string p1, "LIVE_CACHE"

    const-string v0, "Service verisi cache ile ayn\u0131, UI yeniden \u00e7izilmedi."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$extractedEpgUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_4

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 315
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    .line 316
    const-string/jumbo v0, "service_epg_url_refresh_without_ui_update"

    .line 315
    invoke-interface {p1, v0}, Lcom/gunes/tv/IListFragment;->triggerEpgRefreshIfPossible(Ljava/lang/String;)V

    goto :goto_0

    .line 320
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean p1, p1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez p1, :cond_4

    .line 321
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$errorMsg:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_3

    const-string v0, "Bilinmeyen hata."

    :cond_3
    invoke-interface {p1, v0}, Lcom/gunes/tv/IListFragment;->showError(Ljava/lang/String;)V

    .line 323
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$hasShownCachedData:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean p1, p1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/gunes/tv/MainActivityChannelFetchKt$fetchChannels$19$1;->$listFragment:Lcom/gunes/tv/IListFragment;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/gunes/tv/IListFragment;->showRefreshIndicator(Z)V

    .line 324
    :cond_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 300
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
