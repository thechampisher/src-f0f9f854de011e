.class final Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WifiTransferManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WifiTransferManager;->sendRemoteFileWithCode(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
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
    value = "SMAP\nWifiTransferManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WifiTransferManager.kt\ncom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1362:1\n1#2:1363\n*E\n"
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
    c = "com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1"
    f = "WifiTransferManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $chosenServer:Ljava/lang/String;

.field final synthetic $cleanCode:Ljava/lang/String;

.field final synthetic $customFileName:Ljava/lang/String;

.field final synthetic $file:Ljava/io/File;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WifiTransferManager;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/io/File;Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Lcom/gunes/tv/WifiTransferManager;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$customFileName:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    iput-object p3, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iput-object p4, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$chosenServer:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$cleanCode:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$customFileName:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    iget-object v3, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iget-object v4, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$chosenServer:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$cleanCode:Ljava/lang/String;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;-><init>(Ljava/lang/String;Ljava/io/File;Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28

    move-object/from16 v1, p0

    const-string v0, "litterbox"

    const-string/jumbo v2, "toLowerCase(...)"

    const-string v3, "US"

    const-string v4, "WifiTransferManager"

    const-string v5, "Bulut aktar\u0131m sinyali iletilemedi. (HTTP "

    const-string v6, "https://"

    const-string v7, "Litterbox "

    const-string v8, "https://gunestv-68e9d-default-rtdb.firebaseio.com/transfers/"

    const-string v9, "Cloud server upload error: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 677
    iget v10, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->label:I

    if-nez v10, :cond_1e

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 679
    :try_start_0
    new-instance v13, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v13}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iget-object v11, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$customFileName:Ljava/lang/String;

    if-nez v11, :cond_0

    iget-object v11, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    :cond_0
    iput-object v11, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 680
    iget-object v11, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v14

    .line 682
    iget-object v11, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v11}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v11

    move-object/from16 v18, v11

    check-cast v18, Lkotlin/coroutines/CoroutineContext;

    new-instance v11, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$1;

    iget-object v12, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    const/16 v16, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$1;-><init>(Lcom/gunes/tv/WifiTransferManager;Lkotlin/jvm/internal/Ref$ObjectRef;JLkotlin/coroutines/Continuation;)V

    move-object/from16 v19, v11

    check-cast v19, Lkotlin/jvm/functions/Function2;

    const/16 v20, 0x2

    const/16 v21, 0x0

    move-object/from16 v11, v18

    const/16 v18, 0x0

    move-object/from16 v16, v17

    move-object/from16 v17, v11

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 686
    const-string v11, "FILE"

    .line 690
    iget-object v12, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v14, "playlist_link.url"

    invoke-static {v12, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6

    const-string/jumbo v14, "url"

    const/4 v15, 0x0

    if-nez v12, :cond_2

    :try_start_1
    iget-object v12, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    invoke-static {v12}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6

    if-eqz v12, :cond_1

    goto :goto_0

    :cond_1
    move v12, v15

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v12, 0x1

    :goto_1
    if-eqz v12, :cond_3

    .line 696
    :try_start_2
    iget-object v12, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    sget-object v10, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v12, v10}, Lkotlin/io/FilesKt;->readText(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    .line 697
    const-string/jumbo v12, "{"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object/from16 v19, v4

    move-object/from16 v18, v11

    const/4 v4, 0x0

    const/4 v11, 0x2

    :try_start_3
    invoke-static {v10, v12, v15, v11, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 698
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 699
    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 700
    :try_start_4
    const-string v11, "listName"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_0
    move-object/from16 v19, v4

    move-object/from16 v18, v11

    :catch_1
    const/4 v10, 0x0

    :catch_2
    const/4 v4, 0x0

    goto :goto_2

    :cond_3
    move-object/from16 v19, v4

    move-object/from16 v18, v11

    :cond_4
    const/4 v4, 0x0

    const/4 v10, 0x0

    .line 706
    :goto_2
    :try_start_5
    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    const-string v12, ""

    if-eqz v11, :cond_a

    :try_start_6
    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_5

    goto :goto_4

    .line 707
    :cond_5
    const-string v11, "URL"

    .line 709
    move-object v0, v4

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_6

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_6
    const/4 v15, 0x1

    :cond_7
    if-nez v15, :cond_8

    goto :goto_3

    :cond_8
    const/4 v4, 0x0

    :goto_3
    if-nez v4, :cond_9

    iget-object v0, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    :cond_9
    iput-object v4, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    goto/16 :goto_9

    .line 710
    :cond_a
    :goto_4
    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v10

    const-wide/32 v20, 0xa00000

    cmp-long v4, v10, v20

    if-gtz v4, :cond_b

    .line 712
    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v0}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v20

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    move-object/from16 v21, v0

    check-cast v21, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$4;

    iget-object v2, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    const/4 v4, 0x0

    invoke-direct {v0, v2, v4}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$4;-><init>(Lcom/gunes/tv/WifiTransferManager;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v23, v0

    check-cast v23, Lkotlin/jvm/functions/Function2;

    const/16 v24, 0x2

    const/16 v25, 0x0

    const/16 v22, 0x0

    invoke-static/range {v20 .. v25}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 715
    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    invoke-static {v0}, Lkotlin/io/FilesKt;->readBytes(Ljava/io/File;)[B

    move-result-object v0

    const/4 v11, 0x2

    .line 716
    invoke-static {v0, v11}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    const-string v2, "encodeToString(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v10, v12

    move-object/from16 v11, v18

    move-object v12, v0

    goto/16 :goto_9

    .line 719
    :cond_b
    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$chosenServer:Ljava/lang/String;

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 720
    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    const-string/jumbo v11, "tmpfiles"

    if-eqz v10, :cond_c

    :try_start_7
    const-string v4, "Litterbox"

    :goto_5
    move-object/from16 v26, v4

    goto :goto_6

    .line 721
    :cond_c
    invoke-static {v4, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    const-string v4, "Tmpfiles"

    goto :goto_5

    .line 722
    :cond_d
    const-string v4, "Gofile"

    goto :goto_5

    .line 725
    :goto_6
    new-instance v22, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct/range {v22 .. v22}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 726
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v23

    .line 727
    sget-object v4, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    iget-object v10, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    sget-object v15, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    move-object/from16 v27, v12

    const-string v12, "application/octet-stream"

    invoke-virtual {v15, v12}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v12

    invoke-virtual {v4, v10, v12}, Lokhttp3/RequestBody$Companion;->create(Ljava/io/File;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v21

    .line 729
    new-instance v20, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;

    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    move-object/from16 v25, v4

    invoke-direct/range {v20 .. v26}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;-><init>(Lokhttp3/RequestBody;Lkotlin/jvm/internal/Ref$LongRef;JLcom/gunes/tv/WifiTransferManager;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    .line 763
    :try_start_8
    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$chosenServer:Ljava/lang/String;

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 764
    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 765
    new-instance v0, Lokhttp3/MultipartBody$Builder;

    const/4 v2, 0x1

    const/4 v4, 0x0

    invoke-direct {v0, v4, v2, v4}, Lokhttp3/MultipartBody$Builder;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 766
    sget-object v2, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v0, v2}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    move-result-object v0

    .line 767
    const-string/jumbo v2, "reqtype"

    const-string v3, "fileupload"

    invoke-virtual {v0, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    move-result-object v0

    .line 768
    const-string/jumbo v2, "time"

    const-string v3, "1h"

    invoke-virtual {v0, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    move-result-object v0

    .line 769
    const-string v2, "fileToUpload"

    iget-object v3, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    move-object/from16 v4, v20

    check-cast v4, Lokhttp3/RequestBody;

    invoke-virtual {v0, v2, v3, v4}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    move-result-object v0

    .line 770
    invoke-virtual {v0}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v0

    .line 772
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 773
    const-string v3, "https://litterbox.catbox.moe/resources/internals/api.php"

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 774
    check-cast v0, Lokhttp3/RequestBody;

    invoke-virtual {v2, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 775
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 777
    iget-object v2, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v2}, Lcom/gunes/tv/WifiTransferManager;->access$getHttpClient$p(Lcom/gunes/tv/WifiTransferManager;)Lokhttp3/OkHttpClient;

    move-result-object v2

    invoke-virtual {v2, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 778
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_f

    :cond_e
    move-object/from16 v2, v27

    .line 779
    :cond_f
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v3

    if-eqz v3, :cond_10

    const-string v3, "http"

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v11, 0x2

    invoke-static {v2, v3, v4, v11, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    move-object v10, v2

    goto/16 :goto_8

    .line 782
    :cond_10
    new-instance v2, Ljava/io/IOException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 785
    :cond_11
    invoke-static {v3, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3

    const-string v2, "getString(...)"

    const-string/jumbo v3, "status"

    const-string v4, "file"

    const-string v7, "data"

    if-eqz v0, :cond_15

    .line 786
    :try_start_9
    new-instance v0, Lokhttp3/MultipartBody$Builder;

    const/4 v6, 0x1

    const/4 v10, 0x0

    invoke-direct {v0, v10, v6, v10}, Lokhttp3/MultipartBody$Builder;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 787
    sget-object v6, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v0, v6}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    move-result-object v0

    .line 788
    iget-object v6, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    move-object/from16 v10, v20

    check-cast v10, Lokhttp3/RequestBody;

    invoke-virtual {v0, v4, v6, v10}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    move-result-object v0

    .line 789
    invoke-virtual {v0}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v0

    .line 791
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    .line 792
    const-string v6, "https://tmpfiles.org/api/v1/upload"

    invoke-virtual {v4, v6}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 793
    check-cast v0, Lokhttp3/RequestBody;

    invoke-virtual {v4, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 794
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 796
    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v4}, Lcom/gunes/tv/WifiTransferManager;->access$getHttpClient$p(Lcom/gunes/tv/WifiTransferManager;)Lokhttp3/OkHttpClient;

    move-result-object v4

    invoke-virtual {v4, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 797
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v4

    if-eqz v4, :cond_12

    invoke-virtual {v4}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_13

    :cond_12
    move-object/from16 v4, v27

    .line 798
    :cond_13
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 799
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "success"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 800
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v21, "tmpfiles.org/"

    const-string/jumbo v22, "tmpfiles.org/dl/"

    const/16 v24, 0x4

    const/16 v25, 0x0

    const/16 v23, 0x0

    move-object/from16 v20, v0

    invoke-static/range {v20 .. v25}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_7
    move-object v10, v0

    goto/16 :goto_8

    .line 802
    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Tmpfiles upload error"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 806
    :cond_15
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    const-string v10, "https://api.gofile.io/servers"

    invoke-virtual {v0, v10}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 807
    iget-object v10, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v10}, Lcom/gunes/tv/WifiTransferManager;->access$getHttpClient$p(Lcom/gunes/tv/WifiTransferManager;)Lokhttp3/OkHttpClient;

    move-result-object v10

    invoke-virtual {v10, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 808
    new-instance v10, Lorg/json/JSONObject;

    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    :cond_16
    move-object/from16 v0, v27

    :cond_17
    invoke-direct {v10, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 809
    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string/jumbo v10, "servers"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v10, 0x0

    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v10, "name"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 811
    new-instance v10, Lokhttp3/MultipartBody$Builder;

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-direct {v10, v12, v11, v12}, Lokhttp3/MultipartBody$Builder;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 812
    sget-object v11, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v10, v11}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    move-result-object v10

    .line 813
    iget-object v11, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    move-object/from16 v12, v20

    check-cast v12, Lokhttp3/RequestBody;

    invoke-virtual {v10, v4, v11, v12}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    move-result-object v4

    .line 814
    invoke-virtual {v4}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v4

    .line 816
    new-instance v10, Lokhttp3/Request$Builder;

    invoke-direct {v10}, Lokhttp3/Request$Builder;-><init>()V

    .line 817
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".gofile.io/contents/uploadfile"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 818
    check-cast v4, Lokhttp3/RequestBody;

    invoke-virtual {v0, v4}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 819
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 821
    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v4}, Lcom/gunes/tv/WifiTransferManager;->access$getHttpClient$p(Lcom/gunes/tv/WifiTransferManager;)Lokhttp3/OkHttpClient;

    move-result-object v4

    invoke-virtual {v4, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 822
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v4

    if-eqz v4, :cond_18

    invoke-virtual {v4}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_19

    :cond_18
    move-object/from16 v4, v27

    .line 823
    :cond_19
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 824
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "ok"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 825
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "downloadPage"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    goto/16 :goto_7

    .line 836
    :goto_8
    :try_start_a
    move-object v0, v10

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1c

    move-object/from16 v11, v18

    move-object/from16 v12, v27

    .line 842
    :goto_9
    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v0}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v20

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    move-object/from16 v21, v0

    check-cast v21, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$5;

    iget-object v2, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    const/4 v4, 0x0

    invoke-direct {v0, v2, v4}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$5;-><init>(Lcom/gunes/tv/WifiTransferManager;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v23, v0

    check-cast v23, Lkotlin/jvm/functions/Function2;

    const/16 v24, 0x2

    const/16 v25, 0x0

    const/16 v22, 0x0

    invoke-static/range {v20 .. v25}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 846
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iget-object v3, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$cleanCode:Ljava/lang/String;

    .line 847
    const-string/jumbo v4, "type"

    invoke-virtual {v0, v4, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 848
    invoke-virtual {v0, v14, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 849
    move-object v4, v12

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1a

    .line 850
    const-string v4, "base64Data"

    invoke-virtual {v0, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 852
    :cond_1a
    const-string v4, "fileName"

    iget-object v6, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 853
    const-string/jumbo v4, "senderName"

    invoke-virtual {v2}, Lcom/gunes/tv/WifiTransferManager;->getDeviceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 854
    const-string v2, "pairingCode"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 855
    const-string/jumbo v2, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 858
    sget-object v2, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "toString(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    const-string v4, "application/json; charset=utf-8"

    invoke-virtual {v3, v4}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v0

    .line 859
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 860
    iget-object v3, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$cleanCode:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".json"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 861
    invoke-virtual {v2, v0}, Lokhttp3/Request$Builder;->put(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 862
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 864
    iget-object v2, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v2}, Lcom/gunes/tv/WifiTransferManager;->access$getHttpClient$p(Lcom/gunes/tv/WifiTransferManager;)Lokhttp3/OkHttpClient;

    move-result-object v2

    invoke-virtual {v2, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 865
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 869
    sget-object v0, Lcom/gunes/tv/WifiTransferManager;->Companion:Lcom/gunes/tv/WifiTransferManager$Companion;

    iget-object v2, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    const-string v3, "element"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/String;

    iget-object v3, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    invoke-virtual {v0, v2, v3}, Lcom/gunes/tv/WifiTransferManager$Companion;->detectFileType(Ljava/lang/String;Ljava/io/File;)Lcom/gunes/tv/TransferredFileType;

    move-result-object v15

    .line 870
    iget-object v0, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v0}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v11, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$6;

    iget-object v12, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    move-object/from16 v16, v13

    iget-object v13, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$cleanCode:Ljava/lang/String;

    iget-object v14, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$file:Ljava/io/File;

    const/16 v17, 0x0

    invoke-direct/range {v11 .. v17}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$6;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Ljava/io/File;Lcom/gunes/tv/TransferredFileType;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    move-object v5, v11

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto/16 :goto_b

    .line 866
    :cond_1b
    new-instance v2, Ljava/io/IOException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 837
    :cond_1c
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Bulut sunucuya dosya y\u00fcklemesi ba\u015far\u0131s\u0131z oldu."

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_5

    .line 827
    :cond_1d
    :try_start_b
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Gofile upload error"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    :catch_3
    move-exception v0

    .line 832
    :try_start_c
    iget-object v2, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->$chosenServer:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_5

    move-object/from16 v3, v19

    :try_start_d
    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 833
    new-instance v0, Ljava/io/IOException;

    iget-object v2, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v2}, Lcom/gunes/tv/WifiTransferManager;->access$getContext$p(Lcom/gunes/tv/WifiTransferManager;)Landroid/content/Context;

    move-result-object v2

    sget v4, Lcom/gunes/tv/R$string;->cloud_server_down_error:I

    filled-new-array/range {v26 .. v26}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_4

    :catch_4
    move-exception v0

    goto :goto_a

    :catch_5
    move-exception v0

    move-object/from16 v3, v19

    goto :goto_a

    :catch_6
    move-exception v0

    move-object v3, v4

    .line 877
    :goto_a
    const-string v2, "Error in remote code transfer"

    move-object v4, v0

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v3, v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 878
    iget-object v2, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {v2}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$7;

    iget-object v5, v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    const/4 v6, 0x0

    invoke-direct {v2, v5, v0, v6}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$7;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)V

    move-object v6, v2

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 882
    :goto_b
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 677
    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
