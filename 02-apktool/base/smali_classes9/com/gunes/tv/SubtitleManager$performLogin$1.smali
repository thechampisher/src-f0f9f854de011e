.class final Lcom/gunes/tv/SubtitleManager$performLogin$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SubtitleManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager;->performLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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
    c = "com.gunes.tv.SubtitleManager$performLogin$1"
    f = "SubtitleManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x2
    }
    l = {
        0xd96,
        0xd9b,
        0xda0
    }
    m = "invokeSuspend"
    n = {
        "connection",
        "jsonBody",
        "resp",
        "connection",
        "jsonBody",
        "e"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $apiKey:Ljava/lang/String;

.field final synthetic $channelName:Ljava/lang/String;

.field final synthetic $pass:Ljava/lang/String;

.field final synthetic $user:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/SubtitleManager;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$performLogin$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$apiKey:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$user:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$pass:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$channelName:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/SubtitleManager$performLogin$1;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$apiKey:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$user:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$pass:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$channelName:Ljava/lang/String;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager$performLogin$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$performLogin$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$performLogin$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$performLogin$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$performLogin$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 3456
    iget v1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->label:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$1:Ljava/lang/Object;

    check-cast v1, Lcom/google/gson/JsonObject;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/net/HttpURLConnection;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$2:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/SubtitleManager$OsLoginResponse;

    goto :goto_0

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3458
    :try_start_1
    new-instance p1, Ljava/net/URL;

    const-string v1, "https://api.opensubtitles.com/api/v1/login"

    invoke-direct {p1, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 3459
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    .line 3458
    const-string v1, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/net/HttpURLConnection;

    .line 3460
    const-string v1, "POST"

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 3461
    const-string v1, "Api-Key"

    iget-object v6, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$apiKey:Ljava/lang/String;

    invoke-virtual {p1, v1, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3462
    const-string v1, "Content-Type"

    const-string v6, "application/json"

    invoke-virtual {p1, v1, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3463
    const-string v1, "User-Agent"

    const-string v6, "GunesTV"

    invoke-virtual {p1, v1, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3464
    invoke-virtual {p1, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 3466
    new-instance v1, Lcom/google/gson/JsonObject;

    invoke-direct {v1}, Lcom/google/gson/JsonObject;-><init>()V

    .line 3467
    const-string/jumbo v6, "username"

    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$user:Ljava/lang/String;

    invoke-virtual {v1, v6, v7}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3468
    const-string v6, "password"

    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$pass:Ljava/lang/String;

    invoke-virtual {v1, v6, v7}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3469
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    invoke-virtual {v1}, Lcom/google/gson/JsonObject;->toString()Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "toString(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v8, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    const-string v8, "getBytes(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/io/OutputStream;->write([B)V

    .line 3471
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v7, 0xc8

    if-ne v6, v7, :cond_4

    .line 3472
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    .line 3473
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v7, Ljava/io/Reader;

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    check-cast v6, Ljava/io/Reader;

    invoke-static {v6}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v6

    .line 3474
    const-class v7, Lcom/gunes/tv/SubtitleManager$OsLoginResponse;

    .line 3472
    invoke-virtual {v3, v6, v7}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/SubtitleManager$OsLoginResponse;

    .line 3476
    iget-object v6, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-virtual {v3}, Lcom/gunes/tv/SubtitleManager$OsLoginResponse;->getToken()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/gunes/tv/SubtitleManager;->access$saveOpenSubtitlesToken(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V

    .line 3478
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v6

    check-cast v6, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/SubtitleManager$performLogin$1$1;

    iget-object v8, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v9, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->$channelName:Ljava/lang/String;

    invoke-direct {v7, v8, v9, v5}, Lcom/gunes/tv/SubtitleManager$performLogin$1$1;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$0:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$1:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$2:Ljava/lang/Object;

    iput v4, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->label:I

    invoke-static {v6, v7, v8}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    goto :goto_1

    .line 3483
    :cond_4
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lcom/gunes/tv/SubtitleManager$performLogin$1$2;

    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-direct {v6, v7, v5}, Lcom/gunes/tv/SubtitleManager$performLogin$1$2;-><init>(Lcom/gunes/tv/SubtitleManager;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$0:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$1:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->label:I

    invoke-static {v4, v6, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-ne p1, v0, :cond_5

    goto :goto_1

    :catch_0
    move-exception p1

    .line 3488
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/SubtitleManager$performLogin$1$3;

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-direct {v3, v4, p1, v5}, Lcom/gunes/tv/SubtitleManager$performLogin$1$3;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$0:Ljava/lang/Object;

    iput-object v5, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$1:Ljava/lang/Object;

    iput-object v5, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->L$2:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/SubtitleManager$performLogin$1;->label:I

    invoke-static {v1, v3, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    :goto_1
    return-object v0

    .line 3496
    :cond_5
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
