.class final Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentSetup.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$4"
    f = "PlayerFragmentSetup.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $externalSubtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $headersMap:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $initialFormat:Lcom/gunes/tv/MediaSourceType;

.field final synthetic $preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $requestId:J

.field final synthetic $subtitleUri:Landroid/net/Uri;

.field final synthetic $this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

.field final synthetic $useHostFormatCache:Z

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;JLcom/gunes/tv/MediaSourceType;Lkotlin/jvm/internal/Ref$ObjectRef;ZLkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Lcom/gunes/tv/MediaSourceType;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;Z",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    iput-wide p2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$requestId:J

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$initialFormat:Lcom/gunes/tv/MediaSourceType;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-boolean p6, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$useHostFormatCache:Z

    iput-object p7, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$headersMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p8, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$subtitleUri:Landroid/net/Uri;

    iput-object p9, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$externalSubtitles:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    iget-wide v2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$requestId:J

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$initialFormat:Lcom/gunes/tv/MediaSourceType;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-boolean v6, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$useHostFormatCache:Z

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$headersMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$subtitleUri:Landroid/net/Uri;

    iget-object v9, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$externalSubtitles:Ljava/util/List;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;-><init>(Lcom/gunes/tv/PlayerFragment;JLcom/gunes/tv/MediaSourceType;Lkotlin/jvm/internal/Ref$ObjectRef;ZLkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 480
    iget v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->label:I

    if-nez v0, :cond_6

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 481
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    iget-wide v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$requestId:J

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/PlayerFragment;->isPlaybackRequestActive$app_release(J)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 482
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$initialFormat:Lcom/gunes/tv/MediaSourceType;

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    if-ne p1, v0, :cond_5

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    const-string v0, "direct"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 483
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cache/URL tahmini IFRAME d\u00f6nd\u00fc \u2192 WebView modu: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getLoadingProgressBar$app_release()Landroid/widget/ProgressBar;

    move-result-object p1

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 485
    :cond_1
    iget-boolean p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$useHostFormatCache:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object v3, v1

    .line 486
    sget-object v1, Lcom/gunes/tv/PlaybackFormatStore;->INSTANCE:Lcom/gunes/tv/PlaybackFormatStore;

    .line 488
    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerViewModel;->getProviderId()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_2
    move-object v4, v0

    .line 489
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    move-object p1, v0

    .line 490
    :goto_1
    iget-object v3, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v5, v3

    check-cast v5, Ljava/lang/String;

    .line 491
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    const/4 v7, 0x1

    move-object v3, v4

    move-object v4, p1

    .line 486
    invoke-virtual/range {v1 .. v7}, Lcom/gunes/tv/PlaybackFormatStore;->rememberFormat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Z)V

    .line 495
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    const-string v1, "iframe"

    invoke-virtual {p1, v1}, Lcom/gunes/tv/PlayerFragment;->setPlaybackMode$app_release(Ljava/lang/String;)V

    .line 496
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/gunes/tv/PlayerFragment;->setIframeUrl$app_release(Ljava/lang/String;)V

    .line 497
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannelName$app_release()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/gunes/tv/PlayerFragment;->setIframeTitle$app_release(Ljava/lang/String;)V

    .line 498
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$headersMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    invoke-virtual {p1, v1}, Lcom/gunes/tv/PlayerFragment;->setIframeHeaders$app_release(Ljava/util/Map;)V

    .line 499
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p1, v1, v2, v0}, Lcom/gunes/tv/PlayerFragmentIframeKt;->setupIframePlayback$default(Lcom/gunes/tv/PlayerFragment;ZILjava/lang/Object;)V

    goto :goto_2

    .line 501
    :cond_5
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$initialFormat:Lcom/gunes/tv/MediaSourceType;

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$headersMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v6, p1

    check-cast v6, Ljava/util/Map;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$subtitleUri:Landroid/net/Uri;

    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$4;->$externalSubtitles:Ljava/util/List;

    invoke-static/range {v3 .. v8}, Lcom/gunes/tv/PlayerFragmentSetupKt;->setupPlayerWithFormat(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;Landroid/net/Uri;Ljava/util/List;)V

    .line 503
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 480
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
