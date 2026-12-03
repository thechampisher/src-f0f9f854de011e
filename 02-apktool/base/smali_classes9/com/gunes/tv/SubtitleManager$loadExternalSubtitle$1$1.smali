.class final Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SubtitleManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.SubtitleManager$loadExternalSubtitle$1$1"
    f = "SubtitleManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $isDelayAdjustment:Z

.field final synthetic $languageCode:Ljava/lang/String;

.field final synthetic $languageName:Ljava/lang/String;

.field final synthetic $myGen:J

.field final synthetic $parsedCues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showToast:Z

.field final synthetic $uri:Landroid/net/Uri;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SubtitleManager;JLjava/util/List;ZZLjava/lang/String;Ljava/lang/String;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SubtitleManager;",
            "J",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;",
            ">;ZZ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput-wide p2, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$myGen:J

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$parsedCues:Ljava/util/List;

    iput-boolean p5, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$isDelayAdjustment:Z

    iput-boolean p6, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$showToast:Z

    iput-object p7, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$languageName:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$languageCode:Ljava/lang/String;

    iput-object p9, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$uri:Landroid/net/Uri;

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

    new-instance v0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-wide v2, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$myGen:J

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$parsedCues:Ljava/util/List;

    iget-boolean v5, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$isDelayAdjustment:Z

    iget-boolean v6, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$showToast:Z

    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$languageName:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$languageCode:Ljava/lang/String;

    iget-object v9, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$uri:Landroid/net/Uri;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;-><init>(Lcom/gunes/tv/SubtitleManager;JLjava/util/List;ZZLjava/lang/String;Ljava/lang/String;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 561
    iget v0, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->label:I

    if-nez v0, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 562
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getExternalSubtitleLoadGen$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$myGen:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    .line 563
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 565
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$parsedCues:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 566
    const-string p1, "SubtitleManager"

    const-string v1, "Ayr\u0131\u015ft\u0131r\u0131lan altyaz\u0131 listesi bo\u015f!"

    invoke-static {p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 567
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/gunes/tv/SubtitleManager;->access$setInFlightOrLoadedExternalSubUrl$p(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V

    .line 568
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object p1

    const-string v1, "Altyaz\u0131 okunamad\u0131 veya bi\u00e7im desteklenmiyor"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 569
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 573
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getPlayer$p(Lcom/gunes/tv/SubtitleManager;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v1}, Lcom/gunes/tv/SubtitleManager;->access$getPlayer$p(Lcom/gunes/tv/SubtitleManager;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v1

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v1

    .line 574
    invoke-virtual {v1}, Landroidx/media3/common/TrackSelectionParameters;->buildUpon()Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    const/4 v2, 0x3

    .line 575
    invoke-virtual {v1, v2}, Landroidx/media3/common/TrackSelectionParameters$Builder;->clearOverridesOfType(I)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    const/4 v3, 0x1

    .line 576
    invoke-virtual {v1, v2, v3}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    .line 577
    invoke-virtual {v1}, Landroidx/media3/common/TrackSelectionParameters$Builder;->build()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v1

    .line 573
    invoke-interface {p1, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 578
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getOnTrackSelectionParametersChanged$p(Lcom/gunes/tv/SubtitleManager;)Lkotlin/jvm/functions/Function1;

    move-result-object p1

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v1}, Lcom/gunes/tv/SubtitleManager;->access$getPlayer$p(Lcom/gunes/tv/SubtitleManager;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v1

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v1

    const-string v2, "getTrackSelectionParameters(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 580
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$parsedCues:Ljava/util/List;

    invoke-static {p1, v1}, Lcom/gunes/tv/SubtitleManager;->access$setActiveExternalCues$p(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;)V

    .line 581
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    sget-object v1, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v2}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v3}, Lcom/gunes/tv/SubtitleManager;->access$getCurrentContentKey$p(Lcom/gunes/tv/SubtitleManager;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/MediaTrackMemoryManager;->getContentSubtitle(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getDelayMs()J

    move-result-wide v1

    goto :goto_0

    .line 582
    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v1}, Lcom/gunes/tv/SubtitleManager;->access$getSubtitlePrefs$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string/jumbo v2, "sub_delay"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 581
    :goto_0
    invoke-static {p1, v1, v2}, Lcom/gunes/tv/SubtitleManager;->access$setCurrentExternalDelayMs$p(Lcom/gunes/tv/SubtitleManager;J)V

    .line 584
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager;->applySubtitleSettings()V

    .line 585
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getPlayer$p(Lcom/gunes/tv/SubtitleManager;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 586
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$startExternalCueTicker(Lcom/gunes/tv/SubtitleManager;)V

    goto :goto_1

    .line 588
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager;->updateExternalCuesAtCurrentPosition()V

    .line 591
    :goto_1
    iget-boolean p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$isDelayAdjustment:Z

    if-nez p1, :cond_4

    iget-boolean p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$showToast:Z

    if-eqz p1, :cond_4

    .line 593
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object p1

    .line 594
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v1}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/gunes/tv/R$string;->toast_subtitle_added_format:I

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$languageName:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 592
    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 596
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 600
    :cond_4
    sget-object v0, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    .line 601
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object v1

    .line 602
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getCurrentContentKey$p(Lcom/gunes/tv/SubtitleManager;)Ljava/lang/String;

    move-result-object v2

    .line 603
    sget-object v3, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->EXTERNAL:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    .line 604
    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$languageCode:Ljava/lang/String;

    .line 605
    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$languageName:Ljava/lang/String;

    .line 606
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$uri:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    .line 607
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getCurrentExternalDelayMs$p(Lcom/gunes/tv/SubtitleManager;)J

    move-result-wide v7

    .line 600
    invoke-virtual/range {v0 .. v8}, Lcom/gunes/tv/MediaTrackMemoryManager;->saveContentSubtitle(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 610
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getOnSubtitleLoaded$p(Lcom/gunes/tv/SubtitleManager;)Lkotlin/jvm/functions/Function3;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$uri:Landroid/net/Uri;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$languageCode:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;->$languageName:Ljava/lang/String;

    invoke-interface {p1, v0, v1, v2}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 561
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
