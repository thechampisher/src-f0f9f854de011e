.class final Lcom/gunes/tv/IframeVideoExtractor$extract$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "IframeVideoExtractor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/IframeVideoExtractor;->extract(Ljava/lang/String;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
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
    c = "com.gunes.tv.IframeVideoExtractor$extract$2"
    f = "IframeVideoExtractor.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $iframeUrl:Ljava/lang/String;

.field final synthetic $initialHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onProgress:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/IframeVideoExtractor;


# direct methods
.method public static synthetic $r8$lambda$-_gFD1_c7KHMDcuywbkcVottkjE(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->invokeSuspend$lambda$1$0(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$aMLsCxL1ORdDxdry8xtZO0LdmEo(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->invokeSuspend$lambda$1(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zJ1Bb49nOdWYdsp6hSQtwiZTgjc(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/ResolvedStreamCandidate;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->invokeSuspend$lambda$0(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/ResolvedStreamCandidate;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/IframeVideoExtractor;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/IframeVideoExtractor;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/IframeVideoExtractor$extract$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$iframeUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$initialHeaders:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    iput-object p4, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$onProgress:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/ResolvedStreamCandidate;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;)V
    .locals 1

    .line 233
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted$app_release()Z

    move-result v0

    if-nez v0, :cond_0

    .line 234
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/IframeVideoExtractor;->setActiveExtractionTier$app_release(Ljava/lang/String;)V

    .line 235
    check-cast p2, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;

    invoke-virtual {p0, p2}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    :cond_0
    return-void
.end method

.method private static final invokeSuspend$lambda$1(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)V
    .locals 3

    .line 244
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 245
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->stopFunMessages$app_release()V

    .line 246
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->startFunMessages$app_release()V

    .line 248
    new-instance v0, Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getContext$app_release()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getParentView$app_release()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/GhostGeckoExtractor;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;)V

    .line 249
    invoke-virtual {p0, v0}, Lcom/gunes/tv/IframeVideoExtractor;->setGhostGeckoExtractor$app_release(Lcom/gunes/tv/GhostGeckoExtractor;)V

    .line 250
    new-instance v1, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/IframeVideoExtractor;)V

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/gunes/tv/GhostGeckoExtractor;->startExtraction(Ljava/lang/String;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 261
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u274c GhostGeckoView ba\u015flat\u0131lamad\u0131: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "IframeExtractor"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getGhostGeckoExtractor$app_release()Lcom/gunes/tv/GhostGeckoExtractor;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/gunes/tv/GhostGeckoExtractor;->release()V

    :cond_1
    const/4 p1, 0x0

    .line 263
    invoke-virtual {p0, p1}, Lcom/gunes/tv/IframeVideoExtractor;->setGhostGeckoExtractor$app_release(Lcom/gunes/tv/GhostGeckoExtractor;)V

    .line 265
    new-instance p1, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Error;

    .line 266
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->getContext$app_release()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/gunes/tv/R$string;->iframe_extract_timeout:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string p3, "getString(...)"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 265
    invoke-direct {p1, p2}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Error;-><init>(Ljava/lang/String;)V

    check-cast p1, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;

    .line 264
    invoke-virtual {p0, p1}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static final invokeSuspend$lambda$1$0(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)Lkotlin/Unit;
    .locals 1

    .line 255
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 256
    :cond_0
    const-string v0, "GHOST_GECKOVIEW"

    invoke-virtual {p0, v0}, Lcom/gunes/tv/IframeVideoExtractor;->setActiveExtractionTier$app_release(Ljava/lang/String;)V

    .line 257
    invoke-virtual {p0, p1}, Lcom/gunes/tv/IframeVideoExtractor;->deliverResult$app_release(Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)V

    .line 258
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$iframeUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$initialHeaders:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    iget-object v4, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$onProgress:Lkotlin/jvm/functions/Function1;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/IframeVideoExtractor$extract$2;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/IframeVideoExtractor;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/IframeVideoExtractor$extract$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 214
    iget v0, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 215
    sget-object p1, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$iframeUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$initialHeaders:Ljava/util/Map;

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/IframeResolverPipeline;->tryResolveNativeSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 216
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 217
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x78

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u26a1 Tier 1 Yerel \u00c7\u00f6z\u00fcc\u00fc ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") ak\u0131\u015f\u0131 ba\u015far\u0131yla \u00e7\u00f6zd\u00fc: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "IframeExtractor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    new-instance v2, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    .line 219
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v3

    .line 220
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getHeaders()Ljava/util/Map;

    move-result-object v4

    .line 221
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getDetectedReferer()Ljava/lang/String;

    move-result-object v5

    .line 222
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getDetectedFormat()Lcom/gunes/tv/MediaSourceType;

    move-result-object v6

    .line 223
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getSubtitles()Ljava/util/List;

    move-result-object v7

    .line 218
    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;)V

    .line 225
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    .line 226
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getContext$app_release()Landroid/content/Context;

    move-result-object v3

    .line 227
    iget-object v4, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$iframeUrl:Ljava/lang/String;

    .line 229
    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v6

    .line 230
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getExtractionStartedAtMs$app_release()J

    move-result-wide v9

    sub-long/2addr v7, v9

    move-object v5, v2

    move-object v2, v0

    .line 225
    invoke-virtual/range {v2 .. v8}, Lcom/gunes/tv/IframeResolverPipeline;->recordExtractionSuccess(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;J)V

    move-object v2, v5

    .line 232
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    new-instance v3, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1, p1, v2}, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/ResolvedStreamCandidate;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 238
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 243
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {p1}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$iframeUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$initialHeaders:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$onProgress:Lkotlin/jvm/functions/Function1;

    new-instance v4, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0, v1, v2, v3}, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {p1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 271
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 214
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
