.class final Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->probeDirectMediaUrl(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lokhttp3/Response;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelStreamHealthManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1953:1\n1#2:1954\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;",
        "response",
        "Lokhttp3/Response;"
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
    c = "com.gunes.tv.ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1"
    f = "ChannelStreamHealthManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $call:Lokhttp3/Call;

.field final synthetic $detectedHlsManifestAtRuntime:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic $finalManifestUrl:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $isHlsLike:Z

.field final synthetic $manifestTextForSpeedProbe:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $measureSegmentSpeed:Z

.field final synthetic $reportUrl:Ljava/lang/String;

.field final synthetic $stage1Code:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $stage1Latency:Lkotlin/jvm/internal/Ref$LongRef;

.field final synthetic $startMs:J

.field final synthetic $targetUrl:Ljava/lang/String;

.field synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(JLkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;ZLjava/lang/String;Ljava/lang/String;ZLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lokhttp3/Call;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "Lkotlin/jvm/internal/Ref$LongRef;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Lokhttp3/Call;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;",
            ">;)V"
        }
    .end annotation

    iput-wide p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$startMs:J

    iput-object p3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$stage1Code:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$stage1Latency:Lkotlin/jvm/internal/Ref$LongRef;

    iput-boolean p5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$isHlsLike:Z

    iput-object p6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$targetUrl:Ljava/lang/String;

    iput-object p7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    iput-boolean p8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$measureSegmentSpeed:Z

    iput-object p9, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$manifestTextForSpeedProbe:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p10, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$finalManifestUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p11, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$detectedHlsManifestAtRuntime:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p12, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$call:Lokhttp3/Call;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p13}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 14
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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;

    iget-wide v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$startMs:J

    iget-object v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$stage1Code:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$stage1Latency:Lkotlin/jvm/internal/Ref$LongRef;

    iget-boolean v5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$isHlsLike:Z

    iget-object v6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$targetUrl:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    iget-boolean v8, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$measureSegmentSpeed:Z

    iget-object v9, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$manifestTextForSpeedProbe:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v10, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$finalManifestUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v11, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$detectedHlsManifestAtRuntime:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v12, p0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$call:Lokhttp3/Call;

    move-object/from16 v13, p2

    invoke-direct/range {v0 .. v13}, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;-><init>(JLkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;ZLjava/lang/String;Ljava/lang/String;ZLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lokhttp3/Call;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lokhttp3/Response;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->invoke(Lokhttp3/Response;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lokhttp3/Response;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/Response;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    const-string v0, "Segment okunamad\u0131"

    iget-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lokhttp3/Response;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1429
    iget v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->label:I

    if-nez v3, :cond_1a

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1430
    sget-object v3, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v3

    iget-wide v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$startMs:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1

    invoke-static {v3, v4, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v11

    .line 1431
    invoke-virtual {v2}, Lokhttp3/Response;->code()I

    move-result v10

    .line 1432
    const-string v3, "Content-Type"

    const/4 v4, 0x2

    const/4 v7, 0x0

    invoke-static {v2, v3, v7, v4, v7}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1433
    iget-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$stage1Code:Lkotlin/jvm/internal/Ref$IntRef;

    iput v10, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 1434
    iget-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$stage1Latency:Lkotlin/jvm/internal/Ref$LongRef;

    iput-wide v11, v4, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 1436
    invoke-virtual {v2}, Lokhttp3/Response;->isSuccessful()Z

    move-result v4

    const/4 v8, 0x1

    if-nez v4, :cond_1

    const/16 v4, 0xce

    if-eq v10, v4, :cond_1

    const/16 v0, 0x193

    if-ne v10, v0, :cond_0

    .line 1438
    iget-boolean v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$isHlsLike:Z

    if-nez v0, :cond_0

    .line 1439
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$targetUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->looksLikeWebPageOrIframeUrl$app_release(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz v3, :cond_0

    .line 1440
    check-cast v3, Ljava/lang/CharSequence;

    const-string/jumbo v0, "text/html"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v3, v0, v8}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-ne v0, v8, :cond_0

    .line 1442
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    invoke-direct {v0, v10, v11, v12}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;-><init>(IJ)V

    return-object v0

    .line 1447
    :cond_0
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    .line 1448
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1449
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    .line 1450
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    .line 1453
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HTTP "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const/16 v18, 0xd0

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 1448
    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1447
    invoke-direct {v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    return-object v0

    .line 1458
    :cond_1
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v7

    :cond_2
    if-nez v7, :cond_3

    .line 1460
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    .line 1461
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1462
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    .line 1463
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v18, 0xd0

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    .line 1461
    const-string v15, "Bo\u015f yan\u0131t"

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1460
    invoke-direct {v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    return-object v0

    .line 1471
    :cond_3
    iget-boolean v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$isHlsLike:Z

    const-string v9, "#EXT-X-"

    const-string v13, "#EXTM3U"

    const/4 v14, 0x0

    if-eqz v4, :cond_b

    .line 1472
    iget-boolean v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$measureSegmentSpeed:Z

    if-eqz v0, :cond_4

    const v15, 0x8000

    goto :goto_0

    :cond_4
    const/16 v15, 0x400

    .line 1473
    :goto_0
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-static {v0, v7, v15}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$readBoundedBytes(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/io/InputStream;I)[B

    move-result-object v0

    .line 1474
    array-length v3, v0

    if-nez v3, :cond_5

    .line 1475
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    .line 1476
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1477
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    .line 1478
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v18, 0xd0

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    .line 1476
    const-string v15, "Veri yok (EOF)"

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1475
    invoke-direct {v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    return-object v0

    :cond_5
    new-instance v3, Ljava/lang/String;

    .line 1486
    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1487
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1488
    const-string v4, "<!DOCTYPE html"

    invoke-static {v0, v4, v8}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_7

    .line 1489
    const-string v4, "<html"

    invoke-static {v0, v4, v8}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_1

    :cond_6
    move v4, v14

    goto :goto_2

    :cond_7
    :goto_1
    move v4, v8

    .line 1490
    :goto_2
    check-cast v0, Ljava/lang/CharSequence;

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v0, v13, v8}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_9

    .line 1491
    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v0, v9, v8}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_3

    :cond_8
    move v8, v14

    :cond_9
    :goto_3
    if-eqz v4, :cond_a

    if-nez v8, :cond_a

    .line 1494
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    .line 1495
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1496
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    .line 1497
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v18, 0xd0

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    .line 1495
    const-string v15, "Ge\u00e7ersiz manifest (HTML)"

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1494
    invoke-direct {v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    return-object v0

    .line 1505
    :cond_a
    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$manifestTextForSpeedProbe:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object v3, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 1506
    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$finalManifestUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-virtual {v2}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 1507
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    .line 1508
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1509
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    .line 1510
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v18, 0xf0

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 1508
    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1507
    invoke-direct {v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    return-object v0

    .line 1515
    :cond_b
    iget-boolean v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$measureSegmentSpeed:Z

    if-eqz v4, :cond_17

    .line 1516
    sget-object v4, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v4}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v16

    const/16 v4, 0x4000

    .line 1517
    new-array v15, v4, [B

    .line 1519
    :try_start_0
    invoke-virtual {v7, v15, v14, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    if-gtz v5, :cond_c

    .line 1524
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    .line 1525
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1526
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    .line 1527
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v18, 0xd0

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    .line 1525
    const-string v15, "Veri yok (EOF)"

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1524
    invoke-direct {v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    return-object v0

    :cond_c
    new-instance v6, Ljava/lang/String;

    const/16 v4, 0x800

    .line 1535
    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    sget-object v8, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v15, v14, v4, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 1536
    sget-object v4, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v4, v3, v6}, Lcom/gunes/tv/ChannelStreamHealthManager;->isHtmlResponsePayload$app_release(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 1537
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$call:Lokhttp3/Call;

    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-interface {v0}, Lokhttp3/Call;->cancel()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1538
    :goto_4
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    invoke-direct {v0, v10, v11, v12}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;-><init>(IJ)V

    return-object v0

    .line 1544
    :cond_d
    check-cast v6, Ljava/lang/CharSequence;

    check-cast v13, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    invoke-static {v6, v13, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    const/4 v8, -0x1

    if-nez v4, :cond_15

    .line 1545
    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v6, v9, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_e

    goto/16 :goto_9

    :cond_e
    :goto_5
    const-wide/16 v2, 0x640

    const/high16 v4, 0x40000

    if-ge v5, v4, :cond_11

    .line 1575
    sget-object v6, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v6}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v20

    sub-long v20, v20, v16

    cmp-long v6, v20, v2

    if-ltz v6, :cond_f

    if-gtz v5, :cond_11

    :cond_f
    sub-int v6, v4, v5

    const/16 v9, 0x4000

    .line 1578
    :try_start_2
    invoke-static {v9, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {v7, v15, v14, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_6

    :catch_0
    if-lez v5, :cond_10

    move v6, v8

    :goto_6
    if-lez v6, :cond_11

    add-int/2addr v5, v6

    goto :goto_5

    .line 1580
    :cond_10
    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_11
    if-ge v5, v4, :cond_12

    .line 1587
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v6

    sub-long v6, v6, v16

    cmp-long v0, v6, v2

    if-ltz v0, :cond_13

    .line 1589
    :cond_12
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$call:Lokhttp3/Call;

    :try_start_3
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-interface {v0}, Lokhttp3/Call;->cancel()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1591
    :cond_13
    :goto_7
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v2

    sub-long v2, v2, v16

    const-wide/16 v6, 0x1

    invoke-static {v2, v3, v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v2

    int-to-long v4, v5

    const-wide/16 v6, 0x8

    mul-long/2addr v4, v6

    .line 1592
    div-long/2addr v4, v2

    long-to-int v0, v4

    const/4 v3, 0x1

    invoke-static {v0, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    if-gt v3, v0, :cond_14

    const/16 v2, 0x4b0

    if-ge v0, v2, :cond_14

    .line 1596
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    .line 1600
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Yava\u015f (~"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " kbps)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 1594
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1595
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    const/16 v18, 0x90

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    const/16 v17, 0x0

    move/from16 v16, v0

    .line 1594
    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_8

    :cond_14
    move/from16 v16, v0

    .line 1603
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1604
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    .line 1605
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v18, 0xb0

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    .line 1603
    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1611
    :goto_8
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    invoke-direct {v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    goto :goto_c

    .line 1547
    :cond_15
    :goto_9
    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$detectedHlsManifestAtRuntime:Lkotlin/jvm/internal/Ref$BooleanRef;

    const/4 v3, 0x1

    iput-boolean v3, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 1548
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v3, 0x1000

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v4, 0x8000

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-direct {v0, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1549
    invoke-virtual {v0, v15, v14, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    :goto_a
    if-ge v5, v4, :cond_16

    sub-int v3, v4, v5

    const/16 v9, 0x4000

    .line 1554
    :try_start_4
    invoke-static {v9, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v7, v15, v14, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_b

    :catch_1
    move v3, v8

    :goto_b
    if-lez v3, :cond_16

    .line 1559
    invoke-virtual {v0, v15, v14, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v5, v3

    goto :goto_a

    .line 1562
    :cond_16
    iget-object v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$manifestTextForSpeedProbe:Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string/jumbo v4, "toByteArray(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 1563
    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$finalManifestUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-virtual {v2}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 1564
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    .line 1565
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1566
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    .line 1567
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v18, 0xf0

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 1565
    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1564
    invoke-direct {v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    :goto_c
    return-object v0

    .line 1521
    :catch_2
    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_17
    const/16 v0, 0x400

    .line 1614
    new-array v0, v0, [B

    .line 1615
    invoke-virtual {v7, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-gtz v2, :cond_18

    .line 1617
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    .line 1618
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1619
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    .line 1620
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v18, 0xd0

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    .line 1618
    const-string v15, "Veri yok (EOF)"

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1617
    invoke-direct {v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    return-object v0

    :cond_18
    new-instance v4, Ljava/lang/String;

    .line 1627
    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v0, v14, v2, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 1628
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v0, v3, v4}, Lcom/gunes/tv/ChannelStreamHealthManager;->isHtmlResponsePayload$app_release(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1629
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$call:Lokhttp3/Call;

    :try_start_5
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-interface {v0}, Lokhttp3/Call;->cancel()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_d

    :catchall_2
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1630
    :goto_d
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    invoke-direct {v0, v10, v11, v12}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;-><init>(IJ)V

    return-object v0

    .line 1635
    :cond_19
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    .line 1636
    new-instance v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1637
    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;->$reportUrl:Ljava/lang/String;

    .line 1638
    sget-object v9, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v18, 0xf0

    const/16 v19, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 1636
    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1635
    invoke-direct {v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    return-object v0

    .line 1429
    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
