.class final Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentPlaybackState.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->flushPlaybackStateAndRefreshWatchNext(Lcom/gunes/tv/PlayerFragment;)V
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
    c = "com.gunes.tv.PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1"
    f = "PlayerFragmentPlaybackState.kt"
    i = {}
    l = {
        0x5a,
        0x5f
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $appContext:Landroid/content/Context;

.field final synthetic $state:Lcom/gunes/tv/PlaybackState;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/gunes/tv/PlaybackState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/gunes/tv/PlaybackState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->$appContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->$state:Lcom/gunes/tv/PlaybackState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->$appContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->$state:Lcom/gunes/tv/PlaybackState;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;-><init>(Landroid/content/Context;Lcom/gunes/tv/PlaybackState;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 89
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 90
    sget-object p1, Lcom/gunes/tv/VodDatabase;->Companion:Lcom/gunes/tv/VodDatabase$Companion;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->$appContext:Landroid/content/Context;

    invoke-virtual {p1, v1}, Lcom/gunes/tv/VodDatabase$Companion;->getDatabase(Landroid/content/Context;)Lcom/gunes/tv/VodDatabase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/VodDatabase;->vodDao()Lcom/gunes/tv/VodDao;

    move-result-object p1

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->$state:Lcom/gunes/tv/PlaybackState;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->label:I

    invoke-interface {p1, v1, v4}, Lcom/gunes/tv/VodDao;->updatePlaybackState(Lcom/gunes/tv/PlaybackState;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 93
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->$state:Lcom/gunes/tv/PlaybackState;

    invoke-virtual {p1}, Lcom/gunes/tv/PlaybackState;->getStreamId()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->$state:Lcom/gunes/tv/PlaybackState;

    invoke-virtual {v1}, Lcom/gunes/tv/PlaybackState;->getLastPositionMs()J

    move-result-wide v3

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->$state:Lcom/gunes/tv/PlaybackState;

    invoke-virtual {v1}, Lcom/gunes/tv/PlaybackState;->getDurationMs()J

    move-result-wide v5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v7, "flushed streamId="

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " pos="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " dur="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 91
    const-string v1, "VodPlaybackState"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->$appContext:Landroid/content/Context;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1;->label:I

    invoke-static {p1, v1}, Lcom/gunes/tv/TvHomeRefreshPersistenceKt;->refreshWatchNextFromStorage(Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    :goto_1
    return-object v0

    .line 96
    :cond_4
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
