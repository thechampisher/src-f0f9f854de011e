.class public final Lcom/gunes/tv/SpeedTestManager;
.super Ljava/lang/Object;
.source "SpeedTestManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SpeedTestManager$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSpeedTestManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SpeedTestManager.kt\ncom/gunes/tv/SpeedTestManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,292:1\n1869#2,2:293\n*S KotlinDebug\n*F\n+ 1 SpeedTestManager.kt\ncom/gunes/tv/SpeedTestManager\n*L\n224#1:293,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0004\u0008\u0007\u0018\u0000 )2\u00020\u0001:\u0001)B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0018J\u0006\u0010\u0019\u001a\u00020\u0016J\u000e\u0010\u001a\u001a\u00020\u0016H\u0082@\u00a2\u0006\u0002\u0010\u001bJ\u0010\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001fH\u0002J\u0016\u0010 \u001a\u00020\u001d2\u000c\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u001d0\"H\u0002J \u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020\u001d2\u0006\u0010(\u001a\u00020\u001dH\u0002R\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0008\u0010\t\u001a\u0004\u0008\u0006\u0010\u0007R\u0014\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006*"
    }
    d2 = {
        "Lcom/gunes/tv/SpeedTestManager;",
        "",
        "<init>",
        "()V",
        "httpClient",
        "Lokhttp3/OkHttpClient;",
        "getHttpClient",
        "()Lokhttp3/OkHttpClient;",
        "httpClient$delegate",
        "Lkotlin/Lazy;",
        "_state",
        "Lkotlinx/coroutines/flow/MutableStateFlow;",
        "Lcom/gunes/tv/SpeedTestState;",
        "state",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "getState",
        "()Lkotlinx/coroutines/flow/StateFlow;",
        "testJob",
        "Lkotlinx/coroutines/Job;",
        "isRunning",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "startTest",
        "",
        "coroutineScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "cancelTest",
        "runSpeedTest",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "measureSinglePing",
        "",
        "url",
        "",
        "calculateJitter",
        "samples",
        "",
        "calculateVerdict",
        "Lcom/gunes/tv/StreamQualityVerdict;",
        "speedMbps",
        "",
        "pingMs",
        "jitterMs",
        "Companion",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final Companion:Lcom/gunes/tv/SpeedTestManager$Companion;

.field private static final DOWNLOAD_ENDPOINTS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PARALLEL_STREAMS:I = 0x2

.field private static final PING_ENDPOINTS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "SpeedTestManager"

.field private static final TEST_DURATION_MS:J = 0x1770L


# instance fields
.field private final _state:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/gunes/tv/SpeedTestState;",
            ">;"
        }
    .end annotation
.end field

.field private final httpClient$delegate:Lkotlin/Lazy;

.field private final isRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final state:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/gunes/tv/SpeedTestState;",
            ">;"
        }
    .end annotation
.end field

.field private testJob:Lkotlinx/coroutines/Job;


# direct methods
.method public static synthetic $r8$lambda$38wptny0F2vuV01T6-ef1ESIVNc()Lokhttp3/OkHttpClient;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/SpeedTestManager;->httpClient_delegate$lambda$0()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/gunes/tv/SpeedTestManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/SpeedTestManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/SpeedTestManager;->Companion:Lcom/gunes/tv/SpeedTestManager$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/SpeedTestManager;->$stable:I

    .line 50
    const-string v0, "https://1.1.1.1/cdn-cgi/trace"

    .line 51
    const-string v1, "https://www.google.com/generate_204"

    .line 52
    const-string v2, "https://speed.cloudflare.com/__down?bytes=0"

    filled-new-array {v2, v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/SpeedTestManager;->PING_ENDPOINTS:Ljava/util/List;

    .line 57
    const-string v0, "https://speed.cloudflare.com/__down?bytes=15000000"

    .line 58
    const-string v1, "https://speed.cloudflare.com/__down?bytes=10000000"

    const-string v2, "https://speed.cloudflare.com/__down?bytes=25000000"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 55
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/SpeedTestManager;->DOWNLOAD_ENDPOINTS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 19

    move-object/from16 v0, p0

    .line 43
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v1, Lcom/gunes/tv/SpeedTestManager$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/gunes/tv/SpeedTestManager$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v1

    iput-object v1, v0, Lcom/gunes/tv/SpeedTestManager;->httpClient$delegate:Lkotlin/Lazy;

    .line 74
    new-instance v2, Lcom/gunes/tv/SpeedTestState;

    const/16 v17, 0x1ff

    const/16 v18, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v2 .. v18}, Lcom/gunes/tv/SpeedTestState;-><init>(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/gunes/tv/SpeedTestManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 75
    invoke-static {v1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/gunes/tv/SpeedTestManager;->state:Lkotlinx/coroutines/flow/StateFlow;

    .line 78
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, v0, Lcom/gunes/tv/SpeedTestManager;->isRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public static final synthetic access$getDOWNLOAD_ENDPOINTS$cp()Ljava/util/List;
    .locals 1

    .line 43
    sget-object v0, Lcom/gunes/tv/SpeedTestManager;->DOWNLOAD_ENDPOINTS:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getHttpClient(Lcom/gunes/tv/SpeedTestManager;)Lokhttp3/OkHttpClient;
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/gunes/tv/SpeedTestManager;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$get_state$p(Lcom/gunes/tv/SpeedTestManager;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/gunes/tv/SpeedTestManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$isRunning$p(Lcom/gunes/tv/SpeedTestManager;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/gunes/tv/SpeedTestManager;->isRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method public static final synthetic access$runSpeedTest(Lcom/gunes/tv/SpeedTestManager;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/gunes/tv/SpeedTestManager;->runSpeedTest(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final calculateJitter(Ljava/util/List;)J
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)J"
        }
    .end annotation

    .line 276
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    const-wide/16 v2, 0x0

    if-ge v0, v1, :cond_0

    return-wide v2

    .line 278
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    add-int/lit8 v4, v1, 0x1

    .line 279
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    sub-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    add-long/2addr v2, v5

    move v1, v4

    goto :goto_0

    .line 281
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    int-to-long v0, p1

    div-long/2addr v2, v0

    return-wide v2
.end method

.method private final calculateVerdict(DJJ)Lcom/gunes/tv/StreamQualityVerdict;
    .locals 0

    const-wide/high16 p5, 0x403e000000000000L    # 30.0

    cmpl-double p5, p1, p5

    if-ltz p5, :cond_0

    const-wide/16 p5, 0x78

    cmp-long p5, p3, p5

    if-gez p5, :cond_0

    .line 286
    sget-object p1, Lcom/gunes/tv/StreamQualityVerdict;->EXCELLENT:Lcom/gunes/tv/StreamQualityVerdict;

    return-object p1

    :cond_0
    const-wide/high16 p5, 0x4028000000000000L    # 12.0

    cmpl-double p1, p1, p5

    if-ltz p1, :cond_1

    const-wide/16 p1, 0xc8

    cmp-long p1, p3, p1

    if-gez p1, :cond_1

    .line 287
    sget-object p1, Lcom/gunes/tv/StreamQualityVerdict;->GOOD:Lcom/gunes/tv/StreamQualityVerdict;

    return-object p1

    .line 288
    :cond_1
    sget-object p1, Lcom/gunes/tv/StreamQualityVerdict;->POOR:Lcom/gunes/tv/StreamQualityVerdict;

    return-object p1
.end method

.method private final getHttpClient()Lokhttp3/OkHttpClient;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/gunes/tv/SpeedTestManager;->httpClient$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private static final httpClient_delegate$lambda$0()Lokhttp3/OkHttpClient;
    .locals 6

    .line 66
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->newSafeOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 67
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x5

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v4, 0x8

    .line 68
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v4, v5, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 69
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 70
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->retryOnConnectionFailure(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 71
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method private final measureSinglePing(Ljava/lang/String;)J
    .locals 6

    const-wide/16 v0, -0x1

    .line 256
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 257
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    .line 258
    invoke-virtual {v4, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 259
    const-string v4, "User-Agent"

    const-string v5, "GunesTV-SpeedTest/1.0"

    invoke-virtual {p1, v4, v5}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 260
    const-string v4, "Cache-Control"

    const-string v5, "no-cache"

    invoke-virtual {p1, v4, v5}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 261
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 263
    invoke-direct {p0}, Lcom/gunes/tv/SpeedTestManager;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v4

    invoke-virtual {v4, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    check-cast p1, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v4, p1

    check-cast v4, Lokhttp3/Response;

    .line 264
    invoke-virtual {v4}, Lokhttp3/Response;->isSuccessful()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 265
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sub-long/2addr v4, v2

    goto :goto_0

    :cond_0
    move-wide v4, v0

    :goto_0
    const/4 v2, 0x0

    .line 263
    :try_start_2
    invoke-static {p1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-wide v4

    :catchall_0
    move-exception v2

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-static {p1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-wide v0
.end method

.method private final runSpeedTest(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 63
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;

    iget v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    iget v1, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;

    invoke-direct {v2, v0, v1}, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;-><init>(Lcom/gunes/tv/SpeedTestManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 108
    iget v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->label:I

    const/4 v7, 0x2

    const/4 v11, 0x1

    if-eqz v3, :cond_3

    if-eq v3, v11, :cond_2

    if-ne v3, v7, :cond_1

    iget-wide v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$7:J

    iget-wide v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$6:J

    iget-wide v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$5:J

    iget-wide v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->D$1:D

    iget-wide v12, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->D$0:D

    iget-wide v14, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$4:J

    const-wide/16 v16, 0x0

    iget-wide v9, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$3:J

    move-wide/from16 v18, v9

    iget-wide v8, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$2:J

    move-wide/from16 v20, v8

    iget-wide v7, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$1:J

    iget-wide v10, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$0:J

    iget-object v5, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v9, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object/from16 v24, v1

    iget-object v1, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/util/concurrent/atomic/AtomicLong;

    move-object/from16 v25, v1

    iget-object v1, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-static/range {v24 .. v24}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide/from16 v61, v7

    move-object v8, v1

    move-object/from16 v1, v25

    move-wide/from16 v24, v3

    move-wide/from16 v3, v61

    move-object v7, v9

    const/4 v0, 0x2

    move-wide/from16 v61, v12

    move-wide v11, v10

    move-wide/from16 v9, v61

    move-wide/from16 v61, v18

    move-wide/from16 v18, v14

    move-wide/from16 v13, v20

    move-wide/from16 v20, v61

    goto/16 :goto_9

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    move-object/from16 v24, v1

    const-wide/16 v16, 0x0

    iget-wide v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$2:J

    iget-wide v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$1:J

    iget v1, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->I$2:I

    iget-wide v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$0:J

    iget v1, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->I$1:I

    iget v1, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->I$0:I

    iget-object v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$2:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/util/Iterator;

    iget-object v4, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$0:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-static/range {v24 .. v24}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v2

    move-object v8, v4

    goto :goto_1

    :cond_3
    move-object/from16 v24, v1

    const-wide/16 v16, 0x0

    invoke-static/range {v24 .. v24}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 109
    iget-object v1, v0, Lcom/gunes/tv/SpeedTestManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v24, Lcom/gunes/tv/SpeedTestState;

    .line 110
    sget-object v25, Lcom/gunes/tv/SpeedTestStage;->PING:Lcom/gunes/tv/SpeedTestStage;

    const/16 v39, 0x1be

    const/16 v40, 0x0

    const-wide/16 v26, 0x0

    const-wide/16 v28, 0x0

    const-wide/16 v30, 0x0

    const-wide/16 v32, 0x0

    const-wide/16 v34, 0x0

    const/16 v36, 0x5

    const/16 v37, 0x0

    const/16 v38, 0x0

    .line 109
    invoke-direct/range {v24 .. v40}, Lcom/gunes/tv/SpeedTestState;-><init>(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, v24

    invoke-interface {v1, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 115
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 116
    sget-object v3, Lcom/gunes/tv/SpeedTestManager;->PING_ENDPOINTS:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v8, v1

    move-object v7, v2

    const/4 v1, 0x0

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-wide/16 v11, 0x0

    if-eqz v2, :cond_8

    add-int/lit8 v2, v1, 0x1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 117
    iget-object v5, v0, Lcom/gunes/tv/SpeedTestManager;->isRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-nez v5, :cond_4

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 118
    :cond_4
    invoke-direct {v0, v4}, Lcom/gunes/tv/SpeedTestManager;->measureSinglePing(Ljava/lang/String;)J

    move-result-wide v9

    cmp-long v5, v9, v11

    if-lez v5, :cond_5

    .line 120
    invoke-static {v9, v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    mul-int/lit8 v5, v2, 0xf

    .line 122
    sget-object v13, Lcom/gunes/tv/SpeedTestManager;->PING_ENDPOINTS:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    div-int/2addr v5, v13

    add-int/lit8 v36, v5, 0x5

    .line 123
    move-object v5, v8

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6

    move-object v5, v8

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->averageOfLong(Ljava/lang/Iterable;)D

    move-result-wide v11

    double-to-long v11, v11

    :cond_6
    move-wide/from16 v26, v11

    .line 124
    invoke-direct {v0, v8}, Lcom/gunes/tv/SpeedTestManager;->calculateJitter(Ljava/util/List;)J

    move-result-wide v28

    .line 126
    iget-object v5, v0, Lcom/gunes/tv/SpeedTestManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v24, v11

    check-cast v24, Lcom/gunes/tv/SpeedTestState;

    const/16 v39, 0x1b9

    const/16 v40, 0x0

    const/16 v25, 0x0

    const-wide/16 v30, 0x0

    const-wide/16 v32, 0x0

    const-wide/16 v34, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    invoke-static/range {v24 .. v40}, Lcom/gunes/tv/SpeedTestState;->copy$default(Lcom/gunes/tv/SpeedTestState;Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/SpeedTestState;

    move-result-object v11

    move-wide/from16 v13, v26

    move-wide/from16 v41, v28

    move/from16 v12, v36

    invoke-interface {v5, v11}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 131
    iput-object v8, v7, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$0:Ljava/lang/Object;

    iput-object v3, v7, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v7, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$2:Ljava/lang/Object;

    iput v2, v7, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->I$0:I

    iput v1, v7, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->I$1:I

    iput-wide v9, v7, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$0:J

    iput v12, v7, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->I$2:I

    iput-wide v13, v7, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$1:J

    move-wide/from16 v4, v41

    iput-wide v4, v7, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$2:J

    const/4 v9, 0x1

    iput v9, v7, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->label:I

    const-wide/16 v4, 0x64

    invoke-static {v4, v5, v7}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v6, :cond_7

    goto/16 :goto_8

    :cond_7
    move v1, v2

    goto/16 :goto_1

    .line 134
    :cond_8
    move-object v1, v8

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    move-object v1, v8

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->averageOfLong(Ljava/lang/Iterable;)D

    move-result-wide v1

    double-to-long v1, v1

    goto :goto_2

    :cond_9
    const-wide/16 v1, 0x23

    :goto_2
    move-wide/from16 v25, v1

    .line 135
    invoke-direct {v0, v8}, Lcom/gunes/tv/SpeedTestManager;->calculateJitter(Ljava/util/List;)J

    move-result-wide v27

    .line 138
    iget-object v1, v0, Lcom/gunes/tv/SpeedTestManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Lcom/gunes/tv/SpeedTestState;

    .line 139
    sget-object v24, Lcom/gunes/tv/SpeedTestStage;->DOWNLOAD:Lcom/gunes/tv/SpeedTestStage;

    const/16 v38, 0x1b8

    const/16 v39, 0x0

    const-wide/16 v29, 0x0

    const-wide/16 v31, 0x0

    const-wide/16 v33, 0x0

    const/16 v35, 0x14

    const/16 v36, 0x0

    const/16 v37, 0x0

    .line 138
    invoke-static/range {v23 .. v39}, Lcom/gunes/tv/SpeedTestState;->copy$default(Lcom/gunes/tv/SpeedTestState;Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/SpeedTestState;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 145
    new-instance v4, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v4, v11, v12}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 146
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v9, 0x1

    invoke-direct {v2, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 147
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 150
    new-instance v15, Ljava/util/ArrayList;

    const/4 v10, 0x2

    invoke-direct {v15, v10}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    :goto_3
    if-ge v1, v10, :cond_a

    .line 151
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v3}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v18

    new-instance v0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;

    const/4 v5, 0x0

    move-object/from16 v3, p0

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;-><init>(ILjava/util/concurrent/atomic/AtomicBoolean;Lcom/gunes/tv/SpeedTestManager;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v61, v3

    move-object v3, v0

    move-object/from16 v0, v61

    move-object/from16 v21, v3

    check-cast v21, Lkotlin/jvm/functions/Function2;

    const/16 v22, 0x3

    const/16 v23, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v18 .. v23}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v3

    .line 150
    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    const/4 v10, 0x2

    goto :goto_3

    :cond_a
    check-cast v15, Ljava/util/List;

    move-object v1, v7

    move-object v7, v2

    move-object v2, v1

    move-object v1, v4

    move-wide/from16 v18, v11

    move-wide/from16 v20, v13

    move-object v5, v15

    move-wide/from16 v9, v16

    move-wide/from16 v11, v25

    move-wide/from16 v3, v27

    move-wide/from16 v24, v9

    .line 182
    :goto_4
    iget-object v15, v0, Lcom/gunes/tv/SpeedTestManager;->isRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v15}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v15

    const-wide v26, 0x412e848000000000L    # 1000000.0

    const-wide v28, 0x408f400000000000L    # 1000.0

    const-wide/high16 v30, 0x4020000000000000L    # 8.0

    if-eqz v15, :cond_10

    move-object v15, v8

    move-wide/from16 v32, v9

    .line 183
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    move-wide/from16 v34, v8

    sub-long v8, v34, v13

    move-wide/from16 v36, v13

    const-wide/16 v13, 0x1770

    cmp-long v10, v8, v13

    if-gez v10, :cond_11

    sub-long v13, v34, v20

    const-wide/16 v40, 0x96

    cmp-long v10, v13, v40

    if-ltz v10, :cond_e

    .line 189
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v20

    move-wide/from16 v40, v3

    sub-long v3, v20, v18

    move-wide/from16 v42, v11

    long-to-double v10, v13

    div-double v10, v10, v28

    cmpl-double v12, v10, v16

    if-lez v12, :cond_d

    long-to-double v3, v3

    mul-double v3, v3, v30

    mul-double v10, v10, v26

    div-double/2addr v3, v10

    cmpg-double v10, v32, v16

    if-nez v10, :cond_b

    goto :goto_5

    :cond_b
    const-wide v10, 0x3fd999999999999aL    # 0.4

    mul-double v10, v10, v32

    const-wide v18, 0x3fe3333333333333L    # 0.6

    mul-double v3, v3, v18

    add-double/2addr v3, v10

    :goto_5
    move-wide/from16 v50, v3

    cmpl-double v3, v50, v24

    if-lez v3, :cond_c

    move-wide/from16 v54, v50

    goto :goto_6

    :cond_c
    move-wide/from16 v54, v24

    :goto_6
    long-to-float v3, v8

    const-wide/16 v10, 0x1770

    long-to-float v4, v10

    div-float/2addr v3, v4

    const/16 v4, 0x50

    int-to-float v4, v4

    mul-float/2addr v3, v4

    float-to-int v3, v3

    const/16 v4, 0x4f

    const/4 v10, 0x0

    .line 206
    invoke-static {v3, v10, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    add-int/lit8 v56, v3, 0x14

    .line 208
    iget-object v3, v0, Lcom/gunes/tv/SpeedTestManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v44, v4

    check-cast v44, Lcom/gunes/tv/SpeedTestState;

    div-double v52, v50, v30

    const/16 v59, 0x187

    const/16 v60, 0x0

    const/16 v45, 0x0

    const-wide/16 v46, 0x0

    const-wide/16 v48, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    invoke-static/range {v44 .. v60}, Lcom/gunes/tv/SpeedTestState;->copy$default(Lcom/gunes/tv/SpeedTestState;Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/SpeedTestState;

    move-result-object v4

    invoke-interface {v3, v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    move-wide/from16 v32, v50

    move-wide/from16 v24, v54

    :cond_d
    move-wide/from16 v10, v34

    move-wide/from16 v61, v20

    move-wide/from16 v18, v13

    move-wide/from16 v3, v24

    move-wide/from16 v12, v32

    move-object/from16 v20, v15

    move-wide/from16 v14, v61

    goto :goto_7

    :cond_e
    move-wide/from16 v40, v3

    move-wide/from16 v42, v11

    move-wide/from16 v10, v20

    move-wide/from16 v61, v18

    move-wide/from16 v3, v24

    move-object/from16 v20, v15

    move-wide/from16 v18, v13

    move-wide/from16 v14, v61

    move-wide/from16 v12, v32

    .line 219
    :goto_7
    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$1:Ljava/lang/Object;

    iput-object v7, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$2:Ljava/lang/Object;

    iput-object v5, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->L$3:Ljava/lang/Object;

    move-object/from16 v21, v1

    move-wide/from16 v0, v42

    iput-wide v0, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$0:J

    move-wide/from16 v0, v40

    iput-wide v0, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$1:J

    move-wide/from16 v0, v36

    iput-wide v0, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$2:J

    iput-wide v10, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$3:J

    iput-wide v14, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$4:J

    iput-wide v12, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->D$0:D

    iput-wide v3, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->D$1:D

    move-wide/from16 v0, v34

    iput-wide v0, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$5:J

    iput-wide v8, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$6:J

    move-wide/from16 v8, v18

    iput-wide v8, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->J$7:J

    const/4 v0, 0x2

    iput v0, v2, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$1;->label:I

    const-wide/16 v8, 0x32

    invoke-static {v8, v9, v2}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v6, :cond_f

    :goto_8
    return-object v6

    :cond_f
    move-wide/from16 v24, v3

    move-wide/from16 v18, v14

    move-object/from16 v8, v20

    move-object/from16 v1, v21

    move-wide/from16 v3, v40

    move-wide/from16 v20, v10

    move-wide v9, v12

    move-wide/from16 v13, v36

    move-wide/from16 v11, v42

    :goto_9
    move-object/from16 v0, p0

    goto/16 :goto_4

    :cond_10
    move-wide/from16 v32, v9

    move-wide/from16 v36, v13

    :cond_11
    move-object/from16 v21, v1

    move-wide/from16 v40, v3

    move-wide/from16 v42, v11

    const/4 v10, 0x0

    .line 223
    invoke-virtual {v7, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 224
    check-cast v5, Ljava/lang/Iterable;

    .line 293
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/Job;

    const/4 v2, 0x0

    const/4 v9, 0x1

    .line 224
    invoke-static {v1, v2, v9, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_a

    .line 227
    :cond_12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long v0, v0, v36

    long-to-double v0, v0

    div-double v0, v0, v28

    cmpl-double v2, v0, v16

    if-lez v2, :cond_13

    .line 229
    invoke-virtual/range {v21 .. v21}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    long-to-double v2, v2

    mul-double v2, v2, v30

    mul-double v0, v0, v26

    div-double/2addr v2, v0

    move-wide/from16 v9, v32

    goto :goto_b

    :cond_13
    move-wide/from16 v2, v32

    move-wide v9, v2

    .line 234
    :goto_b
    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    cmpl-double v0, v1, v24

    if-lez v0, :cond_14

    move-wide/from16 v28, v1

    goto :goto_c

    :cond_14
    move-wide/from16 v28, v24

    :goto_c
    move-object/from16 v0, p0

    move-wide/from16 v7, v30

    move-wide/from16 v5, v40

    move-wide/from16 v3, v42

    .line 240
    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SpeedTestManager;->calculateVerdict(DJJ)Lcom/gunes/tv/StreamQualityVerdict;

    move-result-object v31

    move-wide/from16 v42, v3

    move-wide/from16 v40, v5

    .line 242
    iget-object v3, v0, Lcom/gunes/tv/SpeedTestManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v18, v4

    check-cast v18, Lcom/gunes/tv/SpeedTestState;

    .line 243
    sget-object v19, Lcom/gunes/tv/SpeedTestStage;->COMPLETED:Lcom/gunes/tv/SpeedTestStage;

    div-double v26, v1, v7

    const/16 v33, 0x100

    const/16 v34, 0x0

    const/16 v30, 0x64

    const/16 v32, 0x0

    move-wide/from16 v24, v1

    move-wide/from16 v22, v40

    move-wide/from16 v20, v42

    .line 242
    invoke-static/range {v18 .. v34}, Lcom/gunes/tv/SpeedTestState;->copy$default(Lcom/gunes/tv/SpeedTestState;Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/SpeedTestState;

    move-result-object v1

    invoke-interface {v3, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 252
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method


# virtual methods
.method public final cancelTest()V
    .locals 19

    move-object/from16 v0, p0

    .line 102
    iget-object v1, v0, Lcom/gunes/tv/SpeedTestManager;->isRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 103
    iget-object v1, v0, Lcom/gunes/tv/SpeedTestManager;->testJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 104
    :cond_0
    invoke-direct {v0}, Lcom/gunes/tv/SpeedTestManager;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/OkHttpClient;->dispatcher()Lokhttp3/Dispatcher;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/Dispatcher;->cancelAll()V

    .line 105
    iget-object v1, v0, Lcom/gunes/tv/SpeedTestManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v2, Lcom/gunes/tv/SpeedTestState;

    sget-object v3, Lcom/gunes/tv/SpeedTestStage;->IDLE:Lcom/gunes/tv/SpeedTestStage;

    const/16 v17, 0x1fe

    const/16 v18, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v2 .. v18}, Lcom/gunes/tv/SpeedTestState;-><init>(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final getState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/gunes/tv/SpeedTestState;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/gunes/tv/SpeedTestManager;->state:Lkotlinx/coroutines/flow/StateFlow;

    return-object v0
.end method

.method public final startTest(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 9

    const-string v0, "coroutineScope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    iget-object v0, p0, Lcom/gunes/tv/SpeedTestManager;->isRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 83
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SpeedTestManager;->testJob:Lkotlinx/coroutines/Job;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 84
    :cond_1
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SpeedTestManager$startTest$1;

    invoke-direct {v0, p0, v2}, Lcom/gunes/tv/SpeedTestManager$startTest$1;-><init>(Lcom/gunes/tv/SpeedTestManager;Lkotlin/coroutines/Continuation;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SpeedTestManager;->testJob:Lkotlinx/coroutines/Job;

    return-void
.end method
