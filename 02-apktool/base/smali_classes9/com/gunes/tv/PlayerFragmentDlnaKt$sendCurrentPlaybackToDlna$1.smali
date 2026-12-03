.class final Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentDlna.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentDlnaKt;->sendCurrentPlaybackToDlna(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/util/Map;Z)V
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
    c = "com.gunes.tv.PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1"
    f = "PlayerFragmentDlna.kt"
    i = {
        0x1
    }
    l = {
        0x60,
        0x69
    }
    m = "invokeSuspend"
    n = {
        "dlnaUrl"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $device:Lcom/gunes/tv/DlnaDevice;

.field final synthetic $effectiveHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $rawUrl:Ljava/lang/String;

.field final synthetic $showToast:Z

.field final synthetic $this_sendCurrentPlaybackToDlna:Lcom/gunes/tv/PlayerFragment;

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ZLcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/DlnaDevice;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/gunes/tv/PlayerFragment;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/DlnaDevice;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$showToast:Z

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$this_sendCurrentPlaybackToDlna:Lcom/gunes/tv/PlayerFragment;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$rawUrl:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$effectiveHeaders:Ljava/util/Map;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$device:Lcom/gunes/tv/DlnaDevice;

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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;

    iget-boolean v1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$showToast:Z

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$this_sendCurrentPlaybackToDlna:Lcom/gunes/tv/PlayerFragment;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$rawUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$effectiveHeaders:Ljava/util/Map;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$device:Lcom/gunes/tv/DlnaDevice;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;-><init>(ZLcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/DlnaDevice;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 95
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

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

    .line 96
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$dlnaUrl$1;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$this_sendCurrentPlaybackToDlna:Lcom/gunes/tv/PlayerFragment;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$rawUrl:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$effectiveHeaders:Ljava/util/Map;

    invoke-direct {v1, v5, v6, v7, v2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$dlnaUrl$1;-><init>(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->label:I

    invoke-static {p1, v1, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 95
    :cond_3
    :goto_0
    check-cast p1, Ljava/lang/String;

    .line 100
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_e

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto/16 :goto_4

    .line 105
    :cond_4
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$result$1;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$this_sendCurrentPlaybackToDlna:Lcom/gunes/tv/PlayerFragment;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$device:Lcom/gunes/tv/DlnaDevice;

    invoke-direct {v4, v5, v6, p1, v2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$result$1;-><init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->L$0:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->label:I

    invoke-static {v1, v4, v2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    :goto_1
    return-object v0

    :cond_5
    :goto_2
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 113
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$this_sendCurrentPlaybackToDlna:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$this_sendCurrentPlaybackToDlna:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_6

    goto/16 :goto_3

    .line 115
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$this_sendCurrentPlaybackToDlna:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$device:Lcom/gunes/tv/DlnaDevice;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$rawUrl:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$effectiveHeaders:Ljava/util/Map;

    iget-boolean v4, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$showToast:Z

    invoke-static {p1}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    move-object v5, p1

    check-cast v5, Lkotlin/Unit;

    .line 116
    invoke-virtual {v0, v1}, Lcom/gunes/tv/PlayerFragment;->setSelectedDlnaDevice$app_release(Lcom/gunes/tv/DlnaDevice;)V

    .line 117
    invoke-virtual {v0, v2}, Lcom/gunes/tv/PlayerFragment;->setDlnaLastSentUrl$app_release(Ljava/lang/String;)V

    .line 118
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/gunes/tv/PlayerFragment;->setDlnaLastSentHeadersHash$app_release(I)V

    .line 119
    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_7

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v2

    invoke-interface {v2, v3}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 120
    :cond_7
    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isAnimationPlayerInitialized$app_release()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v2

    invoke-interface {v2, v3}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    :cond_8
    if-eqz v4, :cond_9

    .line 121
    invoke-virtual {v1}, Lcom/gunes/tv/DlnaDevice;->getFriendlyName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " cihazina gonderildi."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->showErrorToast(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    .line 122
    :cond_9
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$this_sendCurrentPlaybackToDlna:Lcom/gunes/tv/PlayerFragment;

    iget-boolean v1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$showToast:Z

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_c

    .line 123
    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DLNA gonderim hatasi"

    invoke-static {v2, v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz v1, :cond_c

    .line 125
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_a

    const/16 v1, 0x50

    invoke-static {p1, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_b

    :cond_a
    const-string p1, "Bilinmeyen hata"

    .line 126
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DLNA aktarimi basarisiz: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->showErrorToast(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    .line 129
    :cond_c
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 113
    :cond_d
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 101
    :cond_e
    :goto_4
    iget-boolean p1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$showToast:Z

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;->$this_sendCurrentPlaybackToDlna:Lcom/gunes/tv/PlayerFragment;

    const-string v0, "DLNA icin yerel ag adresi olusturulamadi."

    invoke-static {p1, v0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->showErrorToast(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    .line 102
    :cond_f
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
