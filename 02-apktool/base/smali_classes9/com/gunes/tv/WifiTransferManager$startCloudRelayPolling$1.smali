.class final Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WifiTransferManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WifiTransferManager;->startCloudRelayPolling(Ljava/lang/String;)V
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
    c = "com.gunes.tv.WifiTransferManager$startCloudRelayPolling$1"
    f = "WifiTransferManager.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x14d
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "pollUrl"
    }
    s = {
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $cleanCode:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WifiTransferManager;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gunes/tv/WifiTransferManager;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/WifiTransferManager;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->$cleanCode:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->$cleanCode:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-direct {v0, v1, v2, p2}, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/WifiTransferManager;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v1, p0

    const-string v2, "URL"

    const-string/jumbo v3, "type"

    const-string/jumbo v4, "url"

    const-string v5, ""

    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->L$0:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    .line 329
    iget v0, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->label:I

    const-string v8, "WifiTransferManager"

    const/4 v9, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v9, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->L$1:Ljava/lang/Object;

    move-object v10, v0

    check-cast v10, Ljava/lang/String;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object/from16 v22, v5

    goto/16 :goto_6

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 330
    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->$cleanCode:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "https://gunestv-68e9d-default-rtdb.firebaseio.com/transfers/"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".json"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    .line 331
    :goto_0
    invoke-static {v6}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 333
    :try_start_1
    move-object v0, v1

    check-cast v0, Lkotlin/coroutines/Continuation;

    iput-object v6, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->L$0:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->L$1:Ljava/lang/Object;

    iput v9, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->label:I

    const-wide/16 v11, 0x5dc

    invoke-static {v11, v12, v0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_2

    return-object v7

    .line 334
    :cond_2
    :goto_1
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v0, v10}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 335
    iget-object v11, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v11}, Lcom/gunes/tv/WifiTransferManager;->access$getHttpClient$p(Lcom/gunes/tv/WifiTransferManager;)Lokhttp3/OkHttpClient;

    move-result-object v11

    invoke-virtual {v11, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 336
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v11

    if-eqz v11, :cond_3

    invoke-virtual {v11}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v11

    goto :goto_2

    :cond_3
    const/4 v11, 0x0

    .line 338
    :goto_2
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_8

    move-object v0, v11

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_8

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_5

    :cond_4
    const-string v0, "null"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 339
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 340
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 341
    const-string v13, "base64Data"

    invoke-virtual {v0, v13, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 342
    const-string v14, "fileName"

    const-string/jumbo v15, "remote_file.m3u"

    invoke-virtual {v0, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 343
    const-string/jumbo v15, "senderName"

    const-string v9, "Web Taray\u0131c\u0131"

    invoke-virtual {v0, v15, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 344
    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v15, "optString(...)"

    invoke-static {v0, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v12, "ROOT"

    invoke-static {v15, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v12, "toUpperCase(...)"

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 348
    :try_start_2
    new-instance v12, Lokhttp3/Request$Builder;

    invoke-direct {v12}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v12, v10}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v12
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object/from16 v22, v5

    const/4 v5, 0x0

    const/4 v15, 0x1

    :try_start_3
    invoke-static {v12, v5, v15, v5}, Lokhttp3/Request$Builder;->delete$default(Lokhttp3/Request$Builder;Lokhttp3/RequestBody;ILjava/lang/Object;)Lokhttp3/Request$Builder;

    move-result-object v12

    invoke-virtual {v12}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v5

    .line 349
    iget-object v12, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v12}, Lcom/gunes/tv/WifiTransferManager;->access$getHttpClient$p(Lcom/gunes/tv/WifiTransferManager;)Lokhttp3/OkHttpClient;

    move-result-object v12

    invoke-virtual {v12, v5}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v5

    invoke-interface {v5}, Lokhttp3/Call;->execute()Lokhttp3/Response;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catch_1
    move-object/from16 v22, v5

    const/4 v15, 0x1

    .line 352
    :catch_2
    :goto_3
    :try_start_4
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v5, v13

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    const/4 v12, 0x0

    if-nez v5, :cond_5

    .line 355
    :try_start_5
    invoke-static {v13, v12}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 356
    iget-object v5, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-virtual {v5}, Lcom/gunes/tv/WifiTransferManager;->getReceivedFilesDirectory()Ljava/io/File;

    move-result-object v5

    .line 357
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v5, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 358
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v9, v0}, Lkotlin/io/FilesKt;->writeBytes(Ljava/io/File;[B)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 362
    :try_start_6
    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v0}, Lcom/gunes/tv/WifiTransferManager;->access$getContext$p(Lcom/gunes/tv/WifiTransferManager;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 363
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    const/4 v11, 0x0

    .line 361
    invoke-static {v0, v5, v11, v11}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    .line 369
    :catch_3
    :try_start_7
    sget-object v0, Lcom/gunes/tv/WifiTransferManager;->Companion:Lcom/gunes/tv/WifiTransferManager$Companion;

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, v14, v9}, Lcom/gunes/tv/WifiTransferManager$Companion;->detectFileType(Ljava/lang/String;Ljava/io/File;)Lcom/gunes/tv/TransferredFileType;

    move-result-object v20

    .line 370
    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v0}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v23

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    move-object/from16 v24, v0

    check-cast v24, Lkotlin/coroutines/CoroutineContext;

    new-instance v16, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1$3;

    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    const/16 v21, 0x0

    move-object/from16 v17, v0

    move-object/from16 v19, v9

    move-object/from16 v18, v14

    invoke-direct/range {v16 .. v21}, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1$3;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/io/File;Lcom/gunes/tv/TransferredFileType;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v26, v16

    check-cast v26, Lkotlin/jvm/functions/Function2;

    const/16 v27, 0x2

    const/16 v28, 0x0

    const/16 v25, 0x0

    invoke-static/range {v23 .. v28}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    goto/16 :goto_7

    :catch_4
    move-exception v0

    .line 375
    :try_start_8
    const-string v5, "Error decoding direct Base64 file"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v8, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_7

    :cond_5
    move-object v5, v14

    .line 377
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v11

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_9

    .line 378
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 379
    const-string v0, ".url"

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static {v11, v0, v12, v13, v14}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 380
    move-object v0, v11

    check-cast v0, Ljava/lang/CharSequence;

    const-string v16, "playlist_link"

    move-object/from16 v15, v16

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v0, v15, v12, v13, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_4

    .line 399
    :cond_6
    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0, v11, v5, v9}, Lcom/gunes/tv/WifiTransferManager;->access$downloadAndImportRemoteFile(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 383
    :cond_7
    :goto_4
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 384
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 385
    invoke-virtual {v0, v4, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 386
    const-string v9, "listName"

    invoke-virtual {v0, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 387
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v9, "toString(...)"

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 389
    iget-object v9, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-virtual {v9}, Lcom/gunes/tv/WifiTransferManager;->getReceivedFilesDirectory()Ljava/io/File;

    move-result-object v9

    .line 390
    new-instance v11, Ljava/io/File;

    const-string v12, "playlist_link.url"

    invoke-direct {v11, v9, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 391
    sget-object v9, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v11, v0, v9}, Lkotlin/io/FilesKt;->writeText(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    .line 393
    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v0}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v23

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    move-object/from16 v24, v0

    check-cast v24, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1$4;

    iget-object v9, v1, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    const/4 v14, 0x0

    invoke-direct {v0, v9, v5, v11, v14}, Lcom/gunes/tv/WifiTransferManager$startCloudRelayPolling$1$4;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/io/File;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v26, v0

    check-cast v26, Lkotlin/jvm/functions/Function2;

    const/16 v27, 0x2

    const/16 v28, 0x0

    const/16 v25, 0x0

    invoke-static/range {v23 .. v28}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    goto :goto_7

    :catch_5
    move-exception v0

    goto :goto_6

    :cond_8
    :goto_5
    move-object/from16 v22, v5

    goto :goto_7

    .line 404
    :goto_6
    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "Cloud relay polling error: "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_7
    move-object/from16 v5, v22

    const/4 v9, 0x1

    goto/16 :goto_0

    .line 407
    :cond_a
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
