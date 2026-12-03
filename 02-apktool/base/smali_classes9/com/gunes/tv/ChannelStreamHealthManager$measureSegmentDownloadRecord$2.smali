.class final Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->measureSegmentDownloadRecord(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;IJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/StreamHealthRecord;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelStreamHealthManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1953:1\n1#2:1954\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/StreamHealthRecord;",
        "resp",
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
    c = "com.gunes.tv.ChannelStreamHealthManager$measureSegmentDownloadRecord$2"
    f = "ChannelStreamHealthManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $segCall:Lokhttp3/Call;

.field final synthetic $sourceUrl:Ljava/lang/String;

.field final synthetic $stage1Code:I

.field final synthetic $stage1LatencyMs:J

.field synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;JILokhttp3/Call;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JI",
            "Lokhttp3/Call;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$sourceUrl:Ljava/lang/String;

    iput-wide p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1LatencyMs:J

    iput p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1Code:I

    iput-object p5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$segCall:Lokhttp3/Call;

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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$sourceUrl:Ljava/lang/String;

    iget-wide v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1LatencyMs:J

    iget v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1Code:I

    iget-object v5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$segCall:Lokhttp3/Call;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;-><init>(Ljava/lang/String;JILokhttp3/Call;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lokhttp3/Response;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->invoke(Lokhttp3/Response;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Response;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1741
    iget v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->label:I

    if-nez v2, :cond_a

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1742
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v6

    .line 1743
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v2

    if-nez v2, :cond_0

    const/16 v2, 0xce

    if-eq v6, v2, :cond_0

    .line 1744
    new-instance v3, Lcom/gunes/tv/StreamHealthRecord;

    .line 1745
    iget-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$sourceUrl:Ljava/lang/String;

    .line 1746
    sget-object v5, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    .line 1748
    iget-wide v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1LatencyMs:J

    .line 1749
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Segment HTTP "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/16 v14, 0xd0

    const/4 v15, 0x0

    const-wide/16 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 1744
    invoke-direct/range {v3 .. v15}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 1753
    :cond_0
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 1755
    new-instance v3, Lcom/gunes/tv/StreamHealthRecord;

    .line 1756
    iget-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$sourceUrl:Ljava/lang/String;

    .line 1757
    sget-object v5, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    .line 1759
    iget-wide v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1LatencyMs:J

    const/16 v14, 0xd0

    const/4 v15, 0x0

    const-wide/16 v9, 0x0

    .line 1755
    const-string v11, "Segment bo\u015f"

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v3 .. v15}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 1764
    :cond_2
    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v2

    const/16 v4, 0x4000

    .line 1765
    new-array v5, v4, [B

    const/4 v7, 0x0

    move v8, v7

    :goto_1
    const-wide/16 v9, 0x640

    const/high16 v11, 0x40000

    if-ge v8, v11, :cond_5

    .line 1768
    sget-object v12, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v12}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v12

    sub-long/2addr v12, v2

    cmp-long v12, v12, v9

    if-ltz v12, :cond_3

    if-gtz v8, :cond_5

    :cond_3
    sub-int v12, v11, v8

    .line 1771
    :try_start_0
    invoke-static {v4, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-virtual {v0, v5, v7, v12}, Ljava/io/InputStream;->read([BII)I

    move-result v12
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    if-lez v8, :cond_4

    const/4 v12, -0x1

    :goto_2
    if-lez v12, :cond_5

    add-int/2addr v8, v12

    goto :goto_1

    .line 1773
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Segment okuma hatas\u0131"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    if-ge v8, v11, :cond_6

    .line 1779
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v4

    sub-long/2addr v4, v2

    cmp-long v0, v4, v9

    if-ltz v0, :cond_7

    .line 1781
    :cond_6
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$segCall:Lokhttp3/Call;

    :try_start_1
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-interface {v0}, Lokhttp3/Call;->cancel()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    :goto_3
    if-gtz v8, :cond_8

    .line 1785
    new-instance v3, Lcom/gunes/tv/StreamHealthRecord;

    .line 1786
    iget-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$sourceUrl:Ljava/lang/String;

    .line 1787
    sget-object v5, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    .line 1789
    iget-wide v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1LatencyMs:J

    const/16 v14, 0xd0

    const/4 v15, 0x0

    const-wide/16 v9, 0x0

    .line 1785
    const-string v11, "Segment bo\u015f"

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v3 .. v15}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 1794
    :cond_8
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/16 v2, 0x1

    invoke-static {v4, v5, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v2

    int-to-long v4, v8

    const-wide/16 v6, 0x8

    mul-long/2addr v4, v6

    .line 1795
    div-long/2addr v4, v2

    long-to-int v0, v4

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v12

    if-gt v2, v12, :cond_9

    const/16 v0, 0x4b0

    if-ge v12, v0, :cond_9

    .line 1799
    sget-object v5, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    .line 1803
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Yava\u015f (~"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " kbps)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1797
    new-instance v3, Lcom/gunes/tv/StreamHealthRecord;

    .line 1798
    iget-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$sourceUrl:Ljava/lang/String;

    .line 1800
    iget v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1Code:I

    .line 1801
    iget-wide v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1LatencyMs:J

    const/16 v14, 0x90

    const/4 v15, 0x0

    const-wide/16 v9, 0x0

    const/4 v13, 0x0

    .line 1797
    invoke-direct/range {v3 .. v15}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_4

    .line 1806
    :cond_9
    new-instance v3, Lcom/gunes/tv/StreamHealthRecord;

    .line 1807
    iget-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$sourceUrl:Ljava/lang/String;

    .line 1808
    sget-object v5, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    .line 1809
    iget v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1Code:I

    .line 1810
    iget-wide v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;->$stage1LatencyMs:J

    const/16 v14, 0xb0

    const/4 v15, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    .line 1806
    invoke-direct/range {v3 .. v15}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :goto_4
    return-object v3

    .line 1741
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
