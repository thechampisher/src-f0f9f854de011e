.class final Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SubtitleManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager;->downloadRealSubtitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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
    value = "SMAP\nSubtitleManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SubtitleManager.kt\ncom/gunes/tv/SubtitleManager$downloadRealSubtitle$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,4385:1\n1#2:4386\n*E\n"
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
    c = "com.gunes.tv.SubtitleManager$downloadRealSubtitle$1"
    f = "SubtitleManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x3
    }
    l = {
        0xd0b,
        0xd13,
        0xd1c,
        0xd25
    }
    m = "invokeSuspend"
    n = {
        "connection",
        "jsonBody",
        "downloadUrl",
        "connection",
        "jsonBody",
        "downloadUrl",
        "bytes",
        "file",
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
        "L$2",
        "L$3",
        "L$4",
        "L$0",
        "L$1",
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $apiKey:Ljava/lang/String;

.field final synthetic $fileId:Ljava/lang/String;

.field final synthetic $languageCode:Ljava/lang/String;

.field final synthetic $languageName:Ljava/lang/String;

.field final synthetic $token:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/SubtitleManager;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$apiKey:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$token:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$fileId:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$languageCode:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$languageName:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$apiKey:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$token:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$fileId:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$languageCode:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$languageName:Ljava/lang/String;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v1, p0

    const-string v0, "application/json"

    const-string v2, "Bearer "

    const-string/jumbo v3, "subs_"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 3315
    iget v5, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->label:I

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v5, :cond_4

    if-eq v5, v9, :cond_3

    if-eq v5, v8, :cond_2

    if-eq v5, v7, :cond_1

    if-ne v5, v6, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/google/gson/JsonObject;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/net/HttpURLConnection;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :cond_2
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$3:Ljava/lang/Object;

    check-cast v0, [B

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_3
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v2, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$1:Ljava/lang/Object;

    check-cast v2, Lcom/google/gson/JsonObject;

    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$0:Ljava/lang/Object;

    check-cast v5, Ljava/net/HttpURLConnection;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_1

    :cond_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3317
    :try_start_2
    new-instance v5, Ljava/net/URL;

    const-string v11, "https://api.opensubtitles.com/api/v1/download"

    invoke-direct {v5, v11}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 3318
    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    .line 3317
    const-string v11, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v5, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/net/HttpURLConnection;

    .line 3319
    const-string v11, "POST"

    invoke-virtual {v5, v11}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 3320
    const-string v11, "Api-Key"

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$apiKey:Ljava/lang/String;

    invoke-virtual {v5, v11, v12}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3321
    const-string v11, "Content-Type"

    invoke-virtual {v5, v11, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3322
    const-string v11, "User-Agent"

    const-string v12, "GunesTV"

    invoke-virtual {v5, v11, v12}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3323
    const-string v11, "Accept"

    invoke-virtual {v5, v11, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3324
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$token:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 3325
    const-string v11, "Authorization"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v11, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3327
    :cond_5
    invoke-virtual {v5, v9}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 3329
    new-instance v2, Lcom/google/gson/JsonObject;

    invoke-direct {v2}, Lcom/google/gson/JsonObject;-><init>()V

    .line 3330
    const-string v0, "file_id"

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$fileId:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v2, v0, v11}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 3331
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v2}, Lcom/google/gson/JsonObject;->toString()Ljava/lang/String;

    move-result-object v11

    const-string/jumbo v12, "toString(...)"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v12, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v11, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v11

    const-string v12, "getBytes(...)"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/io/OutputStream;->write([B)V

    .line 3333
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v11, 0xc8

    if-ne v0, v11, :cond_7

    .line 3334
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 3335
    new-instance v7, Ljava/io/BufferedReader;

    new-instance v11, Ljava/io/InputStreamReader;

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v11, Ljava/io/Reader;

    invoke-direct {v7, v11}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    check-cast v7, Ljava/io/Reader;

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v7

    .line 3336
    const-class v11, Lcom/gunes/tv/SubtitleManager$OsDownloadResponse;

    .line 3334
    invoke-virtual {v0, v7, v11}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/SubtitleManager$OsDownloadResponse;

    .line 3337
    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$OsDownloadResponse;->getLink()Ljava/lang/String;

    move-result-object v0

    .line 3339
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v7

    check-cast v7, Lkotlin/coroutines/CoroutineContext;

    new-instance v11, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1$1;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-direct {v11, v12, v10}, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1$1;-><init>(Lcom/gunes/tv/SubtitleManager;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/jvm/functions/Function2;

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$1:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$2:Ljava/lang/Object;

    iput v9, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->label:I

    invoke-static {v7, v11, v12}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v4, :cond_6

    goto/16 :goto_2

    .line 3343
    :cond_6
    :goto_1
    new-instance v7, Ljava/net/URL;

    invoke-direct {v7, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readBytes(Ljava/net/URL;)[B

    move-result-object v7

    .line 3344
    new-instance v13, Ljava/io/File;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v9}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ".srt"

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v13, v9, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 3345
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v3, Ljava/io/Closeable;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    move-object v9, v3

    check-cast v9, Ljava/io/FileOutputStream;

    invoke-virtual {v9, v7}, Ljava/io/FileOutputStream;->write([B)V

    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-static {v3, v10}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 3347
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v11, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1$3;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v14, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$languageCode:Ljava/lang/String;

    iget-object v15, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->$languageName:Ljava/lang/String;

    const/16 v16, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1$3;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/jvm/functions/Function2;

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$1:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$2:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$3:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$4:Ljava/lang/Object;

    iput v8, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->label:I

    invoke-static {v3, v11, v9}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    if-ne v0, v4, :cond_8

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 3345
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-static {v3, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 3356
    :cond_7
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1$4;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-direct {v3, v8, v5, v10}, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1$4;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/net/HttpURLConnection;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$1:Ljava/lang/Object;

    iput v7, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->label:I

    invoke-static {v0, v3, v8}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    if-ne v0, v4, :cond_8

    goto :goto_2

    :catch_0
    move-exception v0

    .line 3365
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1$5;

    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-direct {v3, v5, v0, v10}, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1$5;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$0:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$1:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$2:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$3:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->L$4:Ljava/lang/Object;

    iput v6, v1, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;->label:I

    invoke-static {v2, v3, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_8

    :goto_2
    return-object v4

    .line 3373
    :cond_8
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
