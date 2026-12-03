.class final Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->launchResolvedPlayer(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V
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
    value = "SMAP\nWebBrowserFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,6060:1\n774#2:6061\n865#2,2:6062\n*S KotlinDebug\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2\n*L\n5281#1:6061\n5281#1:6062,2\n*E\n"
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
    c = "com.gunes.tv.WebBrowserFragment$launchResolvedPlayer$2"
    f = "WebBrowserFragment.kt"
    i = {
        0x0
    }
    l = {
        0x14ab
    }
    m = "invokeSuspend"
    n = {
        "knownQualities"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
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

.field final synthetic $pageTitle:Ljava/lang/String;

.field final synthetic $rawUrl:Ljava/lang/String;

.field final synthetic $subtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$pageTitle:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$headers:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$subtitles:Ljava/util/List;

    iput-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$rawUrl:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$pageTitle:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$headers:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$subtitles:Ljava/util/List;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$rawUrl:Ljava/lang/String;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 5279
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v4, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 5280
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v9, p1

    check-cast v9, Ljava/util/Map;

    .line 5281
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedVideoUrls(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 6061
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 6062
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    .line 5281
    invoke-virtual {v6}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview()Z

    move-result v6

    if-nez v6, :cond_2

    .line 6062
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 6063
    :cond_3
    check-cast v1, Ljava/util/List;

    .line 5281
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    .line 5282
    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getResolution()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "toLowerCase(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5284
    check-cast v5, Ljava/lang/CharSequence;

    const-string v6, "1080"

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x2

    invoke-static {v5, v6, v3, v7, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v5, "1080p"

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v5, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 5285
    :cond_5
    const-string v6, "720"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6, v3, v7, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const-string v5, "720p"

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v5, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 5286
    :cond_6
    const-string v6, "480"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6, v3, v7, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    const-string v5, "480p"

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v5, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 5287
    :cond_7
    const-string v6, "360"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6, v3, v7, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const-string v5, "360p"

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v5, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    .line 5291
    :cond_8
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;

    iget-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$rawUrl:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$headers:Ljava/util/Map;

    iget-object v8, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2$result$1;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->L$0:Ljava/lang/Object;

    iput v4, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->label:I

    invoke-static {p1, v5, v1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    return-object v0

    .line 5279
    :cond_9
    :goto_2
    check-cast p1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    .line 5300
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutExtractingOverlay$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_a

    const-string v0, "layoutExtractingOverlay"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_a
    move-object v2, v0

    :goto_3
    const/16 v0, 0x8

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 5301
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0, v3}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 5303
    invoke-virtual {p1}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getPlayUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, ".mpd"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    :goto_4
    move-object v6, v0

    goto :goto_6

    .line 5304
    :cond_b
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getPlayUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$isHlsUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 5305
    :cond_c
    invoke-virtual {p1}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getPlayUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, ".mp4"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p1}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getPlayUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, ".webm"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p1}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getPlayUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, ".mkv"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_5

    .line 5306
    :cond_d
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 5305
    :cond_e
    :goto_5
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_4

    .line 5308
    :goto_6
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getDetectedQualities()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getPlayUrl()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x96

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\ud83d\ude80 \u00c7\u00f6z\u00fcmlenen en iyi ak\u0131\u015f ba\u015flat\u0131l\u0131yor ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", format="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "): "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5309
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getPlayUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$pageTitle:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$headers:Ljava/util/Map;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$launchResolvedPlayer$2;->$subtitles:Ljava/util/List;

    invoke-static/range {v1 .. v6}, Lcom/gunes/tv/WebBrowserFragment;->access$launchNativePlayer(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;)V

    .line 5310
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
