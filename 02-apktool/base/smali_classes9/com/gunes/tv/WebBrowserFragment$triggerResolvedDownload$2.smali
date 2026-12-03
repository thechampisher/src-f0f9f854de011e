.class final Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->triggerResolvedDownload(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V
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
    value = "SMAP\nWebBrowserFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,6060:1\n774#2:6061\n865#2,2:6062\n*S KotlinDebug\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2\n*L\n4887#1:6061\n4887#1:6062,2\n*E\n"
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
    c = "com.gunes.tv.WebBrowserFragment$triggerResolvedDownload$2"
    f = "WebBrowserFragment.kt"
    i = {
        0x0
    }
    l = {
        0x1321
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
.field final synthetic $act:Landroidx/fragment/app/FragmentActivity;

.field final synthetic $cleanTitle:Ljava/lang/String;

.field final synthetic $combinedSubtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ctx:Landroid/content/Context;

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

.field final synthetic $poster:Ljava/lang/String;

.field final synthetic $rawUrl:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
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
            "Landroid/content/Context;",
            "Landroidx/fragment/app/FragmentActivity;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$rawUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$headers:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$ctx:Landroid/content/Context;

    iput-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$act:Landroidx/fragment/app/FragmentActivity;

    iput-object p6, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$cleanTitle:Ljava/lang/String;

    iput-object p7, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$combinedSubtitles:Ljava/util/List;

    iput-object p8, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$poster:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$rawUrl:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$headers:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$ctx:Landroid/content/Context;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$act:Landroidx/fragment/app/FragmentActivity;

    iget-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$cleanTitle:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$combinedSubtitles:Ljava/util/List;

    iget-object v8, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$poster:Ljava/lang/String;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 4885
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->L$0:Ljava/lang/Object;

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

    .line 4886
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v7, p1

    check-cast v7, Ljava/util/Map;

    .line 4887
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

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

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    .line 4887
    invoke-virtual {v4}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview()Z

    move-result v4

    if-nez v4, :cond_2

    .line 6062
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 6063
    :cond_3
    check-cast v1, Ljava/util/List;

    .line 4887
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

    .line 4888
    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getResolution()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "toLowerCase(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4890
    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "1080"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v8, 0x0

    invoke-static {v3, v4, v5, v6, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v3, "1080p"

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v7, v3, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 4891
    :cond_5
    const-string v4, "720"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5, v6, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const-string v3, "720p"

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v7, v3, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 4892
    :cond_6
    const-string v4, "480"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5, v6, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const-string v3, "480p"

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v7, v3, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 4893
    :cond_7
    const-string v4, "360"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5, v6, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "360p"

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v7, v3, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    .line 4897
    :cond_8
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2$result$1;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$rawUrl:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$headers:Ljava/util/Map;

    iget-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$ctx:Landroid/content/Context;

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2$result$1;-><init>(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->label:I

    invoke-static {p1, v3, v1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    return-object v0

    .line 4885
    :cond_9
    :goto_2
    check-cast p1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    .line 4905
    invoke-virtual {p1}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getPlayUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http"

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 4906
    invoke-virtual {p1}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->getPlayUrl()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    .line 4908
    :cond_a
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$rawUrl:Ljava/lang/String;

    :goto_3
    move-object v7, p1

    .line 4910
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$act:Landroidx/fragment/app/FragmentActivity;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$ctx:Landroid/content/Context;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$cleanTitle:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$combinedSubtitles:Ljava/util/List;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$headers:Ljava/util/Map;

    iget-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$2;->$poster:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/WebBrowserFragment;->access$triggerResolvedDownload$dispatchDownload(Lcom/gunes/tv/WebBrowserFragment;Landroidx/fragment/app/FragmentActivity;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 4911
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
