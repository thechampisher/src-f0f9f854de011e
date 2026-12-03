.class final Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VideoDownloadManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.VideoDownloadManager$prepareAndPromptDownload$1$1"
    f = "VideoDownloadManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $activity:Landroid/app/Activity;

.field final synthetic $analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

.field final synthetic $appContext:Landroid/content/Context;

.field final synthetic $cleanUrl:Ljava/lang/String;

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

.field final synthetic $posterUrl:Ljava/lang/String;

.field final synthetic $subtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $title:Ljava/lang/String;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;",
            "Landroid/app/Activity;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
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
            "Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    iput-object p2, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$appContext:Landroid/content/Context;

    iput-object p4, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$title:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$cleanUrl:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$headers:Ljava/util/Map;

    iput-object p7, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$subtitles:Ljava/util/List;

    iput-object p8, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$posterUrl:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    iget-object v2, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$activity:Landroid/app/Activity;

    iget-object v3, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$appContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$title:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$cleanUrl:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$headers:Ljava/util/Map;

    iget-object v7, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$subtitles:Ljava/util/List;

    iget-object v8, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$posterUrl:Ljava/lang/String;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;-><init>(Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 429
    iget v1, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->label:I

    if-nez v1, :cond_8

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 430
    iget-object v1, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->getQualities()Ljava/util/List;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    if-nez v1, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 431
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_3

    iget-object v3, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->isDestroyed()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 448
    :cond_2
    sget-object v4, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    .line 449
    iget-object v5, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$activity:Landroid/app/Activity;

    .line 450
    iget-object v6, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$title:Ljava/lang/String;

    .line 451
    iget-object v7, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$cleanUrl:Ljava/lang/String;

    .line 452
    iget-object v8, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$headers:Ljava/util/Map;

    .line 453
    iget-object v9, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$subtitles:Ljava/util/List;

    .line 454
    iget-object v10, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 455
    iget-object v11, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$posterUrl:Ljava/lang/String;

    .line 448
    invoke-static/range {v4 .. v11}, Lcom/gunes/tv/VideoDownloadManager;->access$showQualitySelectionDialog(Lcom/gunes/tv/VideoDownloadManager;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;)V

    .line 457
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 432
    :cond_3
    :goto_1
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    .line 433
    sget-object v3, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    .line 434
    iget-object v4, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$appContext:Landroid/content/Context;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 435
    iget-object v5, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$title:Ljava/lang/String;

    .line 436
    iget-object v6, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$cleanUrl:Ljava/lang/String;

    .line 437
    iget-object v7, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$headers:Ljava/util/Map;

    .line 438
    iget-object v8, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$subtitles:Ljava/util/List;

    if-eqz v1, :cond_4

    .line 439
    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getPlaylistUrl()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_4
    move-object v9, v2

    :goto_2
    if-eqz v1, :cond_5

    .line 440
    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getCodecs()Ljava/lang/String;

    move-result-object v10

    goto :goto_3

    :cond_5
    move-object v10, v2

    :goto_3
    if-eqz v1, :cond_6

    .line 441
    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getBandwidth()J

    move-result-wide v11

    invoke-static {v11, v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v11

    goto :goto_4

    :cond_6
    move-object v11, v2

    :goto_4
    if-eqz v1, :cond_7

    .line 442
    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getLabel()Ljava/lang/String;

    move-result-object v2

    :cond_7
    move-object v12, v2

    .line 443
    iget-object v13, v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;->$posterUrl:Ljava/lang/String;

    const/16 v15, 0x400

    const/16 v16, 0x0

    const/4 v14, 0x0

    .line 433
    invoke-static/range {v3 .. v16}, Lcom/gunes/tv/VideoDownloadManager;->enqueueDownload$default(Lcom/gunes/tv/VideoDownloadManager;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 445
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 429
    :cond_8
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
