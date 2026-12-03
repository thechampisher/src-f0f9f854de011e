.class final Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SpeedTestManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SpeedTestManager;->runSpeedTest(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.gunes.tv.SpeedTestManager$runSpeedTest$downloadJobs$1$1"
    f = "SpeedTestManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $downloadActive:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic $streamIndex:I

.field final synthetic $totalBytesReceived:Ljava/util/concurrent/atomic/AtomicLong;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SpeedTestManager;


# direct methods
.method constructor <init>(ILjava/util/concurrent/atomic/AtomicBoolean;Lcom/gunes/tv/SpeedTestManager;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            "Lcom/gunes/tv/SpeedTestManager;",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->$streamIndex:I

    iput-object p2, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->$downloadActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->this$0:Lcom/gunes/tv/SpeedTestManager;

    iput-object p4, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->$totalBytesReceived:Ljava/util/concurrent/atomic/AtomicLong;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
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

    new-instance v0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;

    iget v1, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->$streamIndex:I

    iget-object v2, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->$downloadActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v3, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->this$0:Lcom/gunes/tv/SpeedTestManager;

    iget-object v4, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->$totalBytesReceived:Ljava/util/concurrent/atomic/AtomicLong;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;-><init>(ILjava/util/concurrent/atomic/AtomicBoolean;Lcom/gunes/tv/SpeedTestManager;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget-object v0, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 151
    iget v0, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->label:I

    if-nez v0, :cond_3

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 152
    invoke-static {}, Lcom/gunes/tv/SpeedTestManager;->access$getDOWNLOAD_ENDPOINTS$cp()Ljava/util/List;

    move-result-object p1

    iget v0, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->$streamIndex:I

    invoke-static {}, Lcom/gunes/tv/SpeedTestManager;->access$getDOWNLOAD_ENDPOINTS$cp()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 153
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->$downloadActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->this$0:Lcom/gunes/tv/SpeedTestManager;

    invoke-static {v0}, Lcom/gunes/tv/SpeedTestManager;->access$isRunning$p(Lcom/gunes/tv/SpeedTestManager;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 154
    iget-object v0, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->this$0:Lcom/gunes/tv/SpeedTestManager;

    iget-object v1, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->$downloadActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lcom/gunes/tv/SpeedTestManager$runSpeedTest$downloadJobs$1$1;->$totalBytesReceived:Ljava/util/concurrent/atomic/AtomicLong;

    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 155
    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    .line 156
    invoke-virtual {v3, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 157
    const-string v4, "User-Agent"

    const-string v5, "GunesTV-SpeedTest/1.0"

    invoke-virtual {v3, v4, v5}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 158
    const-string v4, "Cache-Control"

    const-string v5, "no-cache"

    invoke-virtual {v3, v4, v5}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 159
    invoke-virtual {v3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v3

    .line 161
    invoke-static {v0}, Lcom/gunes/tv/SpeedTestManager;->access$getHttpClient(Lcom/gunes/tv/SpeedTestManager;)Lokhttp3/OkHttpClient;

    move-result-object v4

    invoke-virtual {v4, v3}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v3

    invoke-interface {v3}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v3

    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v4, v3

    check-cast v4, Lokhttp3/Response;

    .line 162
    invoke-virtual {v4}, Lokhttp3/Response;->isSuccessful()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 163
    invoke-virtual {v4}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v4

    if-nez v4, :cond_0

    goto :goto_2

    :cond_0
    const v5, 0x8000

    .line 164
    new-array v5, v5, [B

    .line 165
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    .line 166
    :goto_1
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-static {v0}, Lcom/gunes/tv/SpeedTestManager;->access$isRunning$p(Lcom/gunes/tv/SpeedTestManager;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    if-eqz v7, :cond_1

    const/4 v7, -0x1

    if-eq v6, v7, :cond_1

    int-to-long v6, v6

    .line 167
    invoke-virtual {v2, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 168
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    goto :goto_1

    .line 170
    :cond_1
    :goto_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x0

    .line 161
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 171
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 154
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    .line 161
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    .line 154
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 173
    :cond_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 151
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
