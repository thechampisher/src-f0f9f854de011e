.class final Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentSetup.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentSetup.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentSetup.kt\ncom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2184:1\n1#2:2185\n*E\n"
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
    c = "com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1"
    f = "PlayerFragmentSetup.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $detectedFormat:Lcom/gunes/tv/MediaSourceType;

.field final synthetic $headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $requestId:J

.field final synthetic $sourceUrl:Ljava/lang/String;

.field final synthetic $this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;JLcom/gunes/tv/MediaSourceType;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Lcom/gunes/tv/MediaSourceType;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    iput-wide p2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$requestId:J

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$sourceUrl:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$headers:Ljava/util/Map;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    iget-wide v2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$requestId:J

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$sourceUrl:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$headers:Ljava/util/Map;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;-><init>(Lcom/gunes/tv/PlayerFragment;JLcom/gunes/tv/MediaSourceType;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1534
    iget v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->label:I

    if-nez v0, :cond_e

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1535
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    iget-wide v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$requestId:J

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/PlayerFragment;->isPlaybackRequestActive$app_release(J)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1537
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    if-eq p1, v0, :cond_c

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getLastAttemptedFormat$app_release()Lcom/gunes/tv/MediaSourceType;

    move-result-object v0

    if-eq p1, v0, :cond_c

    .line 1538
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Hata sonras\u00c4\u00b1 tespit edilen format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1539
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    if-ne p1, v0, :cond_7

    .line 1540
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getLoadingProgressBar$app_release()Landroid/widget/ProgressBar;

    move-result-object p1

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1541
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$shouldUseHostFormatCache(Lcom/gunes/tv/PlayerFragment;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$sourceUrl:Ljava/lang/String;

    .line 1542
    sget-object v1, Lcom/gunes/tv/PlaybackFormatStore;->INSTANCE:Lcom/gunes/tv/PlaybackFormatStore;

    .line 1544
    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/gunes/tv/PlayerViewModel;->getProviderId()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v0

    .line 1545
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannel$app_release()Lcom/gunes/tv/Channel;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    move-object v4, p1

    goto :goto_1

    :cond_3
    move-object v4, v0

    .line 1547
    :goto_1
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->IFRAME:Lcom/gunes/tv/MediaSourceType;

    const/4 v7, 0x1

    .line 1542
    invoke-virtual/range {v1 .. v7}, Lcom/gunes/tv/PlaybackFormatStore;->rememberFormat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Z)V

    .line 1551
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$sourceUrl:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/gunes/tv/PlayerFragment;->setIframeUrl$app_release(Ljava/lang/String;)V

    .line 1552
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannelName$app_release()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/gunes/tv/PlayerFragment;->setIframeTitle$app_release(Ljava/lang/String;)V

    .line 1553
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$headers:Ljava/util/Map;

    if-nez v1, :cond_5

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getActivePlaybackHeaders$app_release()Ljava/util/Map;

    move-result-object v1

    :cond_5
    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-static {v2}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->getHeadersForCurrentChannel(Lcom/gunes/tv/PlayerFragment;)Ljava/util/Map;

    move-result-object v1

    :cond_6
    invoke-virtual {p1, v1}, Lcom/gunes/tv/PlayerFragment;->setIframeHeaders$app_release(Ljava/util/Map;)V

    .line 1554
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p1, v1, v2, v0}, Lcom/gunes/tv/PlayerFragmentIframeKt;->setupIframePlayback$default(Lcom/gunes/tv/PlayerFragment;ZILjava/lang/Object;)V

    .line 1555
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1557
    :cond_7
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getActivePlaybackHeaders$app_release()Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$headers:Ljava/util/Map;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    if-nez v0, :cond_8

    invoke-static {v1}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->getHeadersForCurrentChannel(Lcom/gunes/tv/PlayerFragment;)Ljava/util/Map;

    move-result-object p1

    goto :goto_2

    :cond_8
    move-object p1, v0

    :cond_9
    :goto_2
    move-object v3, p1

    .line 1558
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getDirectSubtitles$app_release()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isSubtitleManagerInitialized$app_release()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getSubtitleManager$app_release()Lcom/gunes/tv/SubtitleManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager;->getAvailableExternalSubtitles()Ljava/util/List;

    move-result-object p1

    goto :goto_3

    :cond_a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_b
    :goto_3
    move-object v5, p1

    check-cast v5, Ljava/util/List;

    .line 1559
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$sourceUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getSubtitleManager$app_release()Lcom/gunes/tv/SubtitleManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager;->getCurrentSubtitleUri()Landroid/net/Uri;

    move-result-object v4

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/PlayerFragmentSetupKt;->setupPlayerWithFormat(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;Landroid/net/Uri;Ljava/util/List;)V

    .line 1560
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1563
    :cond_c
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->access$tryNextKnownFormat(Lcom/gunes/tv/PlayerFragment;)Z

    move-result p1

    if-nez p1, :cond_d

    .line 1564
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Format tespiti sonrasi alternatif bulunamadi"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1566
    :cond_d
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1534
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
