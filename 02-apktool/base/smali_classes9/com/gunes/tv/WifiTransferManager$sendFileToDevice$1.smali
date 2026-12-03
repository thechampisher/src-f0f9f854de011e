.class final Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WifiTransferManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WifiTransferManager;->sendFileToDevice(Ljava/lang/String;ILjava/io/File;Ljava/lang/String;Ljava/lang/String;)V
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
    c = "com.gunes.tv.WifiTransferManager$sendFileToDevice$1"
    f = "WifiTransferManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $customFileName:Ljava/lang/String;

.field final synthetic $file:Ljava/io/File;

.field final synthetic $pairingCodeInput:Ljava/lang/String;

.field final synthetic $targetIp:Ljava/lang/String;

.field final synthetic $targetPort:I

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WifiTransferManager;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/io/File;Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Lcom/gunes/tv/WifiTransferManager;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$customFileName:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$file:Ljava/io/File;

    iput-object p3, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iput-object p4, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$pairingCodeInput:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$targetIp:Ljava/lang/String;

    iput p6, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$targetPort:I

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

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$customFileName:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$file:Ljava/io/File;

    iget-object v3, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iget-object v4, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$pairingCodeInput:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$targetIp:Ljava/lang/String;

    iget v6, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$targetPort:I

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;-><init>(Ljava/lang/String;Ljava/io/File;Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    const-string v0, ":"

    const-string v2, "Sunucu Hatas\u0131: "

    const-string v3, "http://"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 573
    iget v4, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->label:I

    if-nez v4, :cond_9

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 574
    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$customFileName:Ljava/lang/String;

    if-nez v4, :cond_0

    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    :cond_0
    move-object v10, v4

    .line 575
    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v6

    .line 576
    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-virtual {v4}, Lcom/gunes/tv/WifiTransferManager;->getDeviceName()Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x1

    const/4 v12, 0x0

    .line 579
    :try_start_0
    new-instance v5, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;

    iget-object v8, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$file:Ljava/io/File;

    iget-object v9, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-direct/range {v5 .. v10}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;-><init>(JLjava/io/File;Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;)V

    .line 613
    new-instance v6, Lokhttp3/MultipartBody$Builder;

    invoke-direct {v6, v12, v11, v12}, Lokhttp3/MultipartBody$Builder;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 614
    sget-object v7, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v6, v7}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    move-result-object v6

    .line 615
    const-string/jumbo v7, "senderName"

    invoke-virtual {v6, v7, v4}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    move-result-object v4

    .line 616
    const-string v6, "pairingCode"

    iget-object v7, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$pairingCodeInput:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v8, ""

    if-nez v7, :cond_1

    move-object v7, v8

    :cond_1
    :try_start_1
    invoke-virtual {v4, v6, v7}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    move-result-object v4

    .line 617
    const-string v6, "file"

    check-cast v5, Lokhttp3/RequestBody;

    invoke-virtual {v4, v6, v10, v5}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    move-result-object v4

    .line 618
    invoke-virtual {v4}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v4

    .line 620
    iget-object v5, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$targetIp:Ljava/lang/String;

    move-object v6, v3

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "https://"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 621
    iget v6, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$targetPort:I

    .line 622
    move-object v7, v5

    check-cast v7, Ljava/lang/CharSequence;

    move-object v9, v0

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static {v7, v9, v14, v13, v12}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 623
    move-object v15, v5

    check-cast v15, Ljava/lang/CharSequence;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v16

    const/16 v19, 0x6

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v15 .. v20}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 624
    invoke-interface {v5, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 625
    invoke-static {v5, v11}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_2

    invoke-static {v5}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_0

    :cond_2
    iget v5, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->$targetPort:I

    :goto_0
    move-object/from16 v21, v6

    move v6, v5

    move-object/from16 v5, v21

    .line 628
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/api/upload"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 629
    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    .line 630
    invoke-virtual {v3, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 631
    check-cast v4, Lokhttp3/RequestBody;

    invoke-virtual {v0, v4}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 632
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 634
    iget-object v3, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v3}, Lcom/gunes/tv/WifiTransferManager;->access$getHttpClient$p(Lcom/gunes/tv/WifiTransferManager;)Lokhttp3/OkHttpClient;

    move-result-object v3

    invoke-virtual {v3, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 635
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4

    goto :goto_1

    :cond_4
    move-object v8, v3

    .line 637
    :cond_5
    :goto_1
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 638
    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v0}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$1;

    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-direct {v0, v4, v10, v12}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$1;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_5

    .line 643
    :cond_6
    :try_start_2
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "error"

    const-string v5, "G\u00f6nderim reddedildi veya hata olu\u015ftu"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 645
    :catch_0
    :try_start_3
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 647
    :goto_2
    iget-object v2, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v2}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$2;

    iget-object v5, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-direct {v2, v5, v0, v12}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$2;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v6, v2

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_5

    :catch_1
    move-exception v0

    .line 652
    const-string v2, "Error sending file"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    const-string v4, "WifiTransferManager"

    invoke-static {v4, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 653
    instance-of v2, v0, Ljava/net/ConnectException;

    if-nez v2, :cond_8

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, "ECONNREFUSED"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v11}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-ne v2, v11, :cond_7

    goto :goto_3

    .line 656
    :cond_7
    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Dosya g\u00f6nderilemedi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 654
    :cond_8
    :goto_3
    const-string v0, "Al\u0131c\u0131 cihaza ba\u011flan\u0131lamad\u0131. L\u00fctfen al\u0131c\u0131 cihazda Transfer Merkezinin \'AL (Al\u0131c\u0131 Modu)\' a\u00e7\u0131k oldu\u011fundan emin olun veya a\u015fa\u011f\u0131daki 6 Haneli Kod alan\u0131n\u0131 kullan\u0131n."

    .line 658
    :goto_4
    iget-object v2, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v2}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$3;

    iget-object v5, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-direct {v2, v5, v0, v12}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$3;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v6, v2

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 662
    :goto_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 573
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
