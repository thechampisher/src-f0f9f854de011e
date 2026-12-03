.class final Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->handleDownloadVideoClick()V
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
    value = "SMAP\nWebBrowserFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,6060:1\n1#2:6061\n774#3:6062\n865#3,2:6063\n774#3:6065\n865#3,2:6066\n*S KotlinDebug\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2\n*L\n4774#1:6062\n4774#1:6063,2\n4776#1:6065\n4776#1:6066,2\n*E\n"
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
    c = "com.gunes.tv.WebBrowserFragment$handleDownloadVideoClick$2"
    f = "WebBrowserFragment.kt"
    i = {
        0x0,
        0x1,
        0x1
    }
    l = {
        0x1297,
        0x129f
    }
    m = "invokeSuspend"
    n = {
        "targetUrl",
        "targetUrl",
        "nativeResult"
    }
    s = {
        "L$0",
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $currentUrl:Ljava/lang/String;

.field final synthetic $pageTitle:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$currentUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$pageTitle:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance p1, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$currentUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$pageTitle:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 4754
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->label:I

    const/16 v2, 0x96

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4755
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getDetectedPlayerIframeUrl(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 4756
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$currentUrl:Ljava/lang/String;

    invoke-static {v1, p1, v6}, Lcom/gunes/tv/WebBrowserFragment;->access$isValidPlayerIframeCandidate(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    move-object p1, v5

    :goto_0
    if-eqz p1, :cond_4

    goto :goto_1

    .line 4757
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$currentUrl:Ljava/lang/String;

    .line 4759
    :goto_1
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$currentUrl:Ljava/lang/String;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->L$0:Ljava/lang/Object;

    iput v4, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->label:I

    invoke-static {v1, v6, v7}, Lcom/gunes/tv/WebBrowserFragment;->access$tryResolveNativeForCurrentTab(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_5

    goto :goto_3

    :cond_5
    move-object v11, v1

    move-object v1, p1

    move-object p1, v11

    .line 4754
    :goto_2
    check-cast p1, Lcom/gunes/tv/ResolvedStreamCandidate;

    if-eqz p1, :cond_6

    .line 4761
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 4762
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u2b07\ufe0f [WebDownload][Native Pipeline] \u0130ndirme ak\u0131\u015f\u0131 \u00e7\u00f6z\u00fcld\u00fc ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "): "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4763
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$pageTitle:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getHeaders()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getSubtitles()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, v1, v2, v3, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$triggerResolvedDownload(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    .line 4764
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 4767
    :cond_6
    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->L$1:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->label:I

    const-wide/16 v6, 0x4b0

    invoke-static {v6, v7, v4}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    :goto_3
    return-object v0

    :cond_7
    move-object v0, v1

    .line 4769
    :goto_4
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_8

    goto/16 :goto_b

    .line 4774
    :cond_8
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedVideoUrls(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 6062
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 6063
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    .line 4774
    invoke-virtual {v7}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview()Z

    move-result v8

    if-nez v8, :cond_9

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v3, v7}, Lcom/gunes/tv/WebBrowserFragment;->access$isPassiveUnverifiedGuess(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;)Z

    move-result v7

    if-nez v7, :cond_9

    .line 6063
    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 6064
    :cond_a
    check-cast v4, Ljava/util/List;

    .line 4775
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1, v4}, Lcom/gunes/tv/WebBrowserFragment;->access$selectBestMedia(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/List;)Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    move-result-object p1

    if-nez p1, :cond_d

    .line 4776
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedVideoUrls(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 6065
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .line 6066
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_b
    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    .line 4776
    invoke-virtual {v8}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v10, "toLowerCase(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v9}, Lcom/gunes/tv/WebBrowserFragment;->access$isAdOrPreviewMediaUrl(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_b

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4, v8}, Lcom/gunes/tv/WebBrowserFragment;->access$isPassiveUnverifiedGuess(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;)Z

    move-result v8

    if-nez v8, :cond_b

    .line 6066
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 6067
    :cond_c
    check-cast v6, Ljava/util/List;

    .line 4776
    invoke-static {p1, v6}, Lcom/gunes/tv/WebBrowserFragment;->access$selectBestMedia(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/List;)Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    move-result-object p1

    :cond_d
    if-eqz p1, :cond_f

    .line 4778
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getDurationSec()I

    move-result v3

    const/16 v4, 0x12c

    if-ge v3, v4, :cond_e

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview()Z

    move-result v3

    if-nez v3, :cond_f

    .line 4779
    :cond_e
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v0}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u2b07\ufe0f [WebDownload] Tarama sonras\u0131 bulunan ak\u0131\u015f indirmeye y\u00f6nlendiriliyor: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4780
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$pageTitle:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getHeaders()Ljava/util/Map;

    move-result-object p1

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedSubtitles(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v0, v1, v2, p1, v3}, Lcom/gunes/tv/WebBrowserFragment;->access$triggerResolvedDownload(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    .line 4781
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 4785
    :cond_f
    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getDetectedPlayerIframeUrl(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 4786
    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$currentUrl:Ljava/lang/String;

    invoke-static {v3, v2, v4}, Lcom/gunes/tv/WebBrowserFragment;->access$isValidPlayerIframeCandidate(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    goto :goto_7

    :cond_10
    move-object v2, v5

    :goto_7
    if-eqz v2, :cond_11

    move-object v0, v2

    .line 4788
    :cond_11
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "layoutExtractingOverlay"

    const/16 v4, 0x8

    if-nez v2, :cond_13

    const-string v2, "about:blank"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    sget-object v2, Lcom/gunes/tv/WebBrowserFragment;->Companion:Lcom/gunes/tv/WebBrowserFragment$Companion;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/WebBrowserFragment$Companion;->isHomePage(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_13

    .line 4789
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutExtractingOverlay$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/FrameLayout;

    move-result-object p1

    if-nez p1, :cond_12

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_8

    :cond_12
    move-object v5, p1

    :goto_8
    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4790
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 4791
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2b07\ufe0f [WebDownload] Iframe indirme \u00e7\u00f6z\u00fcmleyiciye ge\u00e7iliyor: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4792
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$currentUrl:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$buildBrowserPlayerHeaders(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$currentUrl:Ljava/lang/String;

    .line 4793
    const-string v2, "Referer"

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4795
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$pageTitle:Ljava/lang/String;

    invoke-static {v1, v0, v2, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$launchIframeDownload(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_a

    :cond_13
    if-eqz p1, :cond_14

    .line 4798
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->$pageTitle:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getHeaders()Ljava/util/Map;

    move-result-object p1

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getSniffedSubtitles(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v0, v1, v2, p1, v3}, Lcom/gunes/tv/WebBrowserFragment;->access$triggerResolvedDownload(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    goto :goto_a

    .line 4800
    :cond_14
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutExtractingOverlay$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/FrameLayout;

    move-result-object p1

    if-nez p1, :cond_15

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_9

    :cond_15
    move-object v5, p1

    :goto_9
    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4801
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 4802
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/gunes/tv/R$string;->ui_browser_download_no_stream:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 4805
    :goto_a
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 4770
    :cond_16
    :goto_b
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$handleDownloadVideoClick$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1, v1}, Lcom/gunes/tv/WebBrowserFragment;->access$setPlayerTriggerInProgress$p(Lcom/gunes/tv/WebBrowserFragment;Z)V

    .line 4771
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
