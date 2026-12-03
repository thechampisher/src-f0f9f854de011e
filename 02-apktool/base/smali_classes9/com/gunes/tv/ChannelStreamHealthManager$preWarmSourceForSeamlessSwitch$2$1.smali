.class final Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1"
    f = "ChannelStreamHealthManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x3ba,
        0x3f0
    }
    m = "invokeSuspend"
    n = {
        "$this$withTimeoutOrNull",
        "cleanUrl",
        "baseHeaders",
        "effectiveUrl",
        "headers",
        "manifestCall",
        "cachedManifestUrl",
        "cachedManifestBytes",
        "cachedManifestCt",
        "segmentTargetUrl",
        "variantUrlToRefresh",
        "variantBytesToRefresh",
        "variantCtToRefresh",
        "isHlsLike",
        "$this$withTimeoutOrNull",
        "cleanUrl",
        "baseHeaders",
        "effectiveUrl",
        "headers",
        "manifestCall",
        "cachedManifestUrl",
        "cachedManifestBytes",
        "cachedManifestCt",
        "segmentTargetUrl",
        "variantUrlToRefresh",
        "variantBytesToRefresh",
        "variantCtToRefresh",
        "segUrl",
        "segCall",
        "$this$invokeSuspend_u24lambda_u240",
        "isHlsLike",
        "manifestOk",
        "remaining",
        "$i$a$-runCatching-ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "L$12",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "L$12",
        "L$13",
        "L$14",
        "L$15",
        "I$0",
        "Z$0",
        "J$0",
        "I$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $providerHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $providerId:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/ChannelStreamSource;

.field final synthetic $startMs:J

.field final synthetic $timeoutMs:J

.field I$0:I

.field I$1:I

.field J$0:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$10:Ljava/lang/Object;

.field L$11:Ljava/lang/Object;

.field L$12:Ljava/lang/Object;

.field L$13:Ljava/lang/Object;

.field L$14:Ljava/lang/Object;

.field L$15:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field Z$0:Z

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;JJLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelStreamSource;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "JJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$source:Lcom/gunes/tv/ChannelStreamSource;

    iput-object p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$channel:Lcom/gunes/tv/Channel;

    iput-object p3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$providerHeaders:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$providerId:Ljava/lang/String;

    iput-wide p5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$timeoutMs:J

    iput-wide p7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$startMs:J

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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$source:Lcom/gunes/tv/ChannelStreamSource;

    iget-object v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$channel:Lcom/gunes/tv/Channel;

    iget-object v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$providerHeaders:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$providerId:Ljava/lang/String;

    iget-wide v5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$timeoutMs:J

    iget-wide v7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$startMs:J

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;-><init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;JJLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 33

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 901
    iget v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->label:I

    const/4 v5, 0x2

    const/4 v7, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v7, :cond_1

    if-ne v3, v5, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$15:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$14:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Call;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$13:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$12:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$11:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$10:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$9:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$8:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$7:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$6:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$5:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Call;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$4:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$3:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_8

    :catchall_0
    move-exception v0

    goto/16 :goto_9

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->I$0:I

    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$12:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$11:Ljava/lang/Object;

    check-cast v9, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$10:Ljava/lang/Object;

    check-cast v10, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v11, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$9:Ljava/lang/Object;

    check-cast v11, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v12, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$8:Ljava/lang/Object;

    check-cast v12, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$7:Ljava/lang/Object;

    check-cast v13, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v14, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$6:Ljava/lang/Object;

    check-cast v14, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$5:Ljava/lang/Object;

    check-cast v15, Lokhttp3/Call;

    iget-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$4:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$3:Ljava/lang/Object;

    check-cast v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$2:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    iget-object v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v20, v0

    move-object v0, v6

    move-object v6, v8

    move-object v8, v14

    move-object v14, v9

    move-object v9, v5

    move v5, v3

    move-object v3, v2

    move-object/from16 v2, p1

    goto/16 :goto_6

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 902
    iget-object v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$source:Lcom/gunes/tv/ChannelStreamSource;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 903
    move-object v3, v7

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_4

    :cond_3
    const/4 v6, 0x0

    goto :goto_0

    .line 904
    :cond_4
    const-string v3, "http://"

    const/4 v4, 0x1

    invoke-static {v7, v3, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "https://"

    invoke-static {v7, v3, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 905
    :cond_5
    const-string v3, "http://localhost/"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v7, v3, v6, v5, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 907
    :goto_0
    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 910
    :cond_6
    sget-object v3, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$source:Lcom/gunes/tv/ChannelStreamSource;

    iget-object v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$channel:Lcom/gunes/tv/Channel;

    iget-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$providerHeaders:Ljava/util/Map;

    invoke-static {v3, v4, v5, v6}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$buildProbeHeaders(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v6

    .line 911
    new-instance v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 912
    new-instance v4, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iput-object v6, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 914
    invoke-static {v7}, Lcom/gunes/tv/KoolResolverKt;->isMediaHubMxUrl(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 915
    iget-object v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$providerId:Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v8}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8, v7}, Lcom/gunes/tv/KoolResolverKt;->buildMediaHubMxResolverCacheKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 916
    invoke-static {v7, v5}, Lcom/gunes/tv/KoolResolverKt;->peekCachedKoolPlaybackUrl(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/KoolPlaybackResolveResult;

    move-result-object v5

    if-nez v5, :cond_7

    const/4 v8, 0x0

    const/4 v9, 0x2

    .line 917
    invoke-static {v7, v8, v9, v8}, Lcom/gunes/tv/KoolResolverKt;->peekCachedKoolPlaybackUrl$default(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/KoolPlaybackResolveResult;

    move-result-object v5

    if-nez v5, :cond_7

    const/16 v16, 0x0

    .line 918
    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 919
    :cond_7
    invoke-virtual {v5}, Lcom/gunes/tv/KoolPlaybackResolveResult;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/gunes/tv/PlayerFragmentSetupKt;->normalizeLiveStreamUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 920
    invoke-virtual {v5}, Lcom/gunes/tv/KoolPlaybackResolveResult;->getHeaders()Ljava/util/Map;

    move-result-object v5

    invoke-static {v6, v5}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    iput-object v5, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    goto :goto_3

    .line 922
    :cond_8
    sget-object v5, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v5, v7}, Lcom/gunes/tv/IframeResolverPipeline;->getCachedStream(Ljava/lang/String;)Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object v5

    if-eqz v5, :cond_9

    .line 923
    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_9

    .line 924
    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 925
    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getHeaders()Ljava/util/Map;

    move-result-object v5

    invoke-static {v6, v5}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    iput-object v5, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    goto :goto_3

    .line 928
    :cond_9
    invoke-static {v7}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isWatchtivoOrStalkerLiveUrl(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_b

    invoke-static {v7}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isXtreamLiveUrl(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    goto :goto_1

    :cond_a
    move-object v5, v7

    goto :goto_2

    :cond_b
    :goto_1
    invoke-static {v7}, Lcom/gunes/tv/PlayerFragmentSetupKt;->normalizeLiveStreamUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 927
    :goto_2
    iput-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 934
    :goto_3
    iget-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isDynamicTokenHlsUrl(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_17

    sget-object v5, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    iget-object v8, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->isCacheableRequest(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_c

    goto/16 :goto_c

    .line 938
    :cond_c
    iget-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v5, Ljava/lang/CharSequence;

    const-string v8, ".m3u8"

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v9, 0x1

    invoke-static {v5, v8, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_e

    .line 939
    iget-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v5, Ljava/lang/CharSequence;

    const-string v8, "extension=m3u8"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v5, v8, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-eqz v5, :cond_d

    goto :goto_4

    :cond_d
    const/4 v5, 0x0

    goto :goto_5

    :cond_e
    :goto_4
    const/4 v5, 0x1

    :goto_5
    if-nez v5, :cond_f

    const/16 v16, 0x0

    .line 941
    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 944
    :cond_f
    sget-object v8, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-static {v8}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$getProbeClient(Lcom/gunes/tv/ChannelStreamHealthManager;)Lokhttp3/OkHttpClient;

    move-result-object v8

    sget-object v9, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v10, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v11, Ljava/util/Map;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildRequest$default(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/Object;)Lokhttp3/Request;

    move-result-object v9

    invoke-virtual {v8, v9}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v15

    .line 946
    new-instance v20, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct/range {v20 .. v20}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 947
    new-instance v21, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct/range {v21 .. v21}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 948
    new-instance v22, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct/range {v22 .. v22}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 949
    new-instance v28, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct/range {v28 .. v28}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 950
    new-instance v29, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct/range {v29 .. v29}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 951
    new-instance v30, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct/range {v30 .. v30}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 952
    new-instance v31, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct/range {v31 .. v31}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 954
    sget-object v8, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    new-instance v18, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1;

    iget-wide v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$timeoutMs:J

    iget-wide v11, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$startMs:J

    const/16 v32, 0x0

    move-object/from16 v19, v3

    move-object/from16 v27, v4

    move-wide/from16 v23, v9

    move-wide/from16 v25, v11

    invoke-direct/range {v18 .. v32}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;JJLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    move-object/from16 p1, v6

    move-object/from16 v9, v20

    move-object/from16 v10, v21

    move-object/from16 v12, v22

    move-object/from16 v11, v28

    move-object/from16 v13, v29

    move-object/from16 v14, v30

    move-object/from16 v6, v31

    move-object/from16 v19, v7

    move-object/from16 v7, v18

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object/from16 v18, v2

    move-object v2, v1

    check-cast v2, Lkotlin/coroutines/Continuation;

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$0:Ljava/lang/Object;

    move-object/from16 v20, v0

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$1:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$2:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$3:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$4:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$5:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$6:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$7:Ljava/lang/Object;

    iput-object v12, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$8:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$9:Ljava/lang/Object;

    iput-object v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$10:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$11:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$12:Ljava/lang/Object;

    iput v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->I$0:I

    move-object v0, v3

    const/4 v3, 0x1

    iput v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->label:I

    invoke-static {v8, v15, v7, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$executeCancelable(Lcom/gunes/tv/ChannelStreamHealthManager;Lokhttp3/Call;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v3, v18

    if-ne v2, v3, :cond_10

    goto/16 :goto_7

    :cond_10
    move-object v7, v13

    move-object v13, v10

    move-object v10, v7

    move-object v8, v9

    move-object/from16 v7, v19

    move-object v9, v0

    move-object/from16 v0, p1

    :goto_6
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_11

    const/16 v16, 0x0

    .line 1000
    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_11
    move-object/from16 p1, v0

    .line 1002
    iget-object v0, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 1003
    move-object/from16 v18, v0

    check-cast v18, Ljava/lang/CharSequence;

    if-eqz v18, :cond_14

    invoke-static/range {v18 .. v18}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_12

    goto/16 :goto_b

    :cond_12
    move-object/from16 v18, v7

    sget-object v7, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v7, v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->isCacheableRequest(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_14

    move/from16 v19, v2

    move-object v7, v3

    .line 1004
    iget-wide v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$timeoutMs:J

    sget-object v21, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual/range {v21 .. v21}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v21

    move-wide/from16 v23, v2

    iget-wide v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->$startMs:J

    sub-long v21, v21, v2

    sub-long v2, v23, v21

    const-wide/16 v21, 0x15e

    cmp-long v21, v2, v21

    if-lez v21, :cond_14

    .line 1006
    sget-object v21, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    move-object/from16 v22, v0

    invoke-static/range {v21 .. v21}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$getProbeClient(Lcom/gunes/tv/ChannelStreamHealthManager;)Lokhttp3/OkHttpClient;

    move-result-object v0

    sget-object v21, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    move-object/from16 v27, v7

    iget-object v7, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v23, v7

    check-cast v23, Ljava/util/Map;

    const/16 v25, 0x4

    const/16 v26, 0x0

    const/16 v24, 0x0

    invoke-static/range {v21 .. v26}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildRequest$default(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/Object;)Lokhttp3/Request;

    move-result-object v7

    move-object/from16 v21, v4

    move-object/from16 v4, v22

    invoke-virtual {v0, v7}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    .line 1007
    :try_start_1
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 1008
    sget-object v7, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    move-object/from16 v22, v11

    new-instance v11, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;

    move-object/from16 v23, v15

    const/4 v15, 0x0

    invoke-direct {v11, v2, v3, v4, v15}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;-><init>(JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/jvm/functions/Function2;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$0:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$1:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$2:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$4:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$5:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$6:Ljava/lang/Object;

    iput-object v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$7:Ljava/lang/Object;

    iput-object v12, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$8:Ljava/lang/Object;

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$9:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$10:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$11:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$12:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$13:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$14:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->L$15:Ljava/lang/Object;

    iput v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->I$0:I

    move/from16 v4, v19

    iput-boolean v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->Z$0:Z

    iput-wide v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->J$0:J

    const/4 v2, 0x0

    iput v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->I$1:I

    const/4 v5, 0x2

    iput v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->label:I

    invoke-static {v7, v0, v11, v1}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$executeCancelable(Lcom/gunes/tv/ChannelStreamHealthManager;Lokhttp3/Call;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object/from16 v3, v27

    if-ne v0, v3, :cond_13

    :goto_7
    return-object v3

    :cond_13
    move-object v2, v6

    move-object v4, v10

    move-object v5, v12

    move-object v6, v13

    move-object v3, v14

    .line 1027
    :goto_8
    :try_start_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1007
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_a

    :catchall_1
    move-exception v0

    move-object v2, v6

    move-object v4, v10

    move-object v5, v12

    move-object v6, v13

    move-object v3, v14

    :goto_9
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_a
    move-object v14, v3

    move-object v10, v4

    move-object v12, v5

    move-object v13, v6

    move-object v6, v2

    .line 1032
    :cond_14
    :goto_b
    iget-object v0, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 1033
    iget-object v2, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, [B

    if-eqz v0, :cond_15

    if-eqz v2, :cond_15

    .line 1035
    sget-object v3, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    iget-object v4, v12, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v0, v2, v4}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putManifestOrResource(Ljava/lang/String;[BLjava/lang/String;)V

    .line 1036
    iget-object v3, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 1037
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    iget-object v3, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v12, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v3, v2, v4}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putManifestOrResource(Ljava/lang/String;[BLjava/lang/String;)V

    .line 1040
    :cond_15
    iget-object v0, v10, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 1041
    iget-object v2, v14, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, [B

    if-eqz v0, :cond_16

    if-eqz v2, :cond_16

    .line 1043
    sget-object v3, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    iget-object v4, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v0, v2, v4}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putManifestOrResource(Ljava/lang/String;[BLjava/lang/String;)V

    :cond_16
    const/16 v17, 0x1

    .line 1045
    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_17
    :goto_c
    const/16 v16, 0x0

    .line 935
    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
