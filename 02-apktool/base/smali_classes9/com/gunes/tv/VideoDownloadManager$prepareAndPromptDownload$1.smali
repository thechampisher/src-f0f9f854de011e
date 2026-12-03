.class final Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VideoDownloadManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VideoDownloadManager;->prepareAndPromptDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;)V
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
    c = "com.gunes.tv.VideoDownloadManager$prepareAndPromptDownload$1"
    f = "VideoDownloadManager.kt"
    i = {
        0x1
    }
    l = {
        0x1a5,
        0x1ad
    }
    m = "invokeSuspend"
    n = {
        "analysis"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $activity:Landroid/app/Activity;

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

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/app/Activity;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$cleanUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$headers:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$activity:Landroid/app/Activity;

    iput-object p4, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$appContext:Landroid/content/Context;

    iput-object p5, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$title:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$subtitles:Ljava/util/List;

    iput-object p7, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$posterUrl:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$cleanUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$headers:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$activity:Landroid/app/Activity;

    iget-object v4, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$appContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$title:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$subtitles:Ljava/util/List;

    iget-object v7, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$posterUrl:Ljava/lang/String;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;-><init>(Ljava/lang/String;Ljava/util/Map;Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 420
    iget v0, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v3, :cond_1

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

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

    .line 421
    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->label:I

    const-wide/16 v3, 0x15e

    invoke-static {v3, v4, p1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    .line 423
    :cond_3
    :goto_0
    :try_start_0
    sget-object p1, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$cleanUrl:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$headers:Ljava/util/Map;

    invoke-virtual {p1, v0, v3}, Lcom/gunes/tv/HlsVideoDownloader;->analyzeMasterManifest(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 425
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Manifest \u00f6n-analizi yap\u0131lamad\u0131, do\u011frudan varsay\u0131lan kaliteyle indirilecek: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VideoDownloadManager"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    :goto_1
    move-object v4, p1

    .line 429
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;

    iget-object v5, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$activity:Landroid/app/Activity;

    iget-object v6, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$appContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$title:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$cleanUrl:Ljava/lang/String;

    iget-object v9, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$headers:Ljava/util/Map;

    iget-object v10, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$subtitles:Ljava/util/List;

    iget-object v11, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->$posterUrl:Ljava/lang/String;

    const/4 v12, 0x0

    invoke-direct/range {v3 .. v12}, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1$1;-><init>(Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/VideoDownloadManager$prepareAndPromptDownload$1;->label:I

    invoke-static {p1, v3, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    :goto_2
    return-object v1

    .line 458
    :cond_4
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
