.class final Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityTvHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityTvHomeKt;->refreshRecentLiveChannels(Lcom/gunes/tv/MainActivity;)V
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
    c = "com.gunes.tv.MainActivityTvHomeKt$refreshRecentLiveChannels$1"
    f = "MainActivityTvHome.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $this_refreshRecentLiveChannels:Lcom/gunes/tv/MainActivity;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;->$this_refreshRecentLiveChannels:Lcom/gunes/tv/MainActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;->$this_refreshRecentLiveChannels:Lcom/gunes/tv/MainActivity;

    invoke-direct {p1, v0, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;-><init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    const-string/jumbo v0, "recently_watched_radios"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 115
    iget v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;->label:I

    if-nez v1, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 117
    :try_start_0
    iget-object p1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;->$this_refreshRecentLiveChannels:Lcom/gunes/tv/MainActivity;

    const-string/jumbo v1, "recently_watched"

    const-string/jumbo v2, "recently_watched_channels"

    invoke-static {p1, v1, v2}, Lcom/gunes/tv/MainActivityTvHomeKt;->access$loadRecentChannels(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 118
    iget-object v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;->$this_refreshRecentLiveChannels:Lcom/gunes/tv/MainActivity;

    invoke-static {v1, v0, v0}, Lcom/gunes/tv/MainActivityTvHomeKt;->access$loadRecentChannels(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 119
    iget-object v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;->$this_refreshRecentLiveChannels:Lcom/gunes/tv/MainActivity;

    invoke-static {v1}, Lcom/gunes/tv/MainActivityTvHomeKt;->getTvHomeScreenManager(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/TvHomeScreenManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/gunes/tv/TvHomeScreenManager;->updateRecentTvChannel(Ljava/util/List;)J

    .line 120
    iget-object p1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshRecentLiveChannels$1;->$this_refreshRecentLiveChannels:Lcom/gunes/tv/MainActivity;

    invoke-static {p1}, Lcom/gunes/tv/MainActivityTvHomeKt;->getTvHomeScreenManager(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/TvHomeScreenManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/gunes/tv/TvHomeScreenManager;->updateRecentRadioChannel(Ljava/util/List;)J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 122
    const-string v0, "Recent TV/radyo channel guncellenemedi"

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "TvHome"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 124
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 115
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
