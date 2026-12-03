.class final Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SubtitleManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager;->downloadOnlineSubtitle(Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;Ljava/lang/String;)V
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
    value = "SMAP\nSubtitleManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SubtitleManager.kt\ncom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,4385:1\n1#2:4386\n*E\n"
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
    c = "com.gunes.tv.SubtitleManager$downloadOnlineSubtitle$1"
    f = "SubtitleManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x2
    }
    l = {
        0xcd7,
        0xce0,
        0xce5
    }
    m = "invokeSuspend"
    n = {
        "connection",
        "bytes",
        "ext",
        "file",
        "isVtt",
        "connection",
        "e"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "I$0",
        "L$0",
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $item:Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

.field final synthetic $languageCode:Ljava/lang/String;

.field final synthetic $languageName:Ljava/lang/String;

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            "Lcom/gunes/tv/SubtitleManager;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->$item:Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->$languageCode:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->$languageName:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->$item:Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->$languageCode:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->$languageName:Ljava/lang/String;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;-><init>(Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v1, p0

    const-string/jumbo v0, "subs_"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 3266
    iget v3, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->label:I

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v3, :cond_3

    if-eq v3, v7, :cond_2

    if-eq v3, v5, :cond_1

    if-ne v3, v4, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$0:Ljava/lang/Object;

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
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/net/HttpURLConnection;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_3

    :cond_2
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3268
    :try_start_1
    new-instance v3, Ljava/net/URL;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->$item:Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    invoke-virtual {v8}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v3, v8}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    const-string v8, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/net/HttpURLConnection;

    .line 3269
    const-string v8, "GET"

    invoke-virtual {v3, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 3270
    const-string v8, "User-Agent"

    const-string v9, "VLSub 0.10.2"

    invoke-virtual {v3, v8, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v8, 0x2710

    .line 3271
    invoke-virtual {v3, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v8, 0x3a98

    .line 3272
    invoke-virtual {v3, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 3274
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    const/16 v9, 0xc8

    if-gt v9, v8, :cond_8

    const/16 v9, 0x12c

    if-ge v8, v9, :cond_8

    .line 3275
    new-instance v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    const-string v10, "getInputStream(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v9}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v9

    iput-object v9, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 3276
    iget-object v9, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v9, [B

    array-length v9, v9

    const/4 v10, 0x0

    if-lt v9, v5, :cond_4

    iget-object v5, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v5, [B

    aget-byte v5, v5, v10

    const/16 v9, 0x1f

    if-ne v5, v9, :cond_4

    iget-object v5, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v5, [B

    aget-byte v5, v5, v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/16 v9, -0x75

    if-ne v5, v9, :cond_4

    .line 3278
    :try_start_2
    new-instance v5, Ljava/util/zip/GZIPInputStream;

    new-instance v9, Ljava/io/ByteArrayInputStream;

    iget-object v11, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v11, [B

    invoke-direct {v9, v11}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v9, Ljava/io/InputStream;

    invoke-direct {v5, v9}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v5, Ljava/io/InputStream;

    invoke-static {v5}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v5

    iput-object v5, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 3281
    :catch_0
    :cond_4
    :try_start_3
    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->$item:Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    invoke-virtual {v5}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    const-string v9, ".vtt"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v5, v9, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_5

    .line 3282
    iget-object v5, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v5, [B

    array-length v5, v5

    const/4 v9, 0x6

    if-le v5, v9, :cond_6

    new-instance v5, Ljava/lang/String;

    iget-object v9, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v9, [B

    const/16 v11, 0x14

    invoke-static {v9, v11}, Lkotlin/collections/ArraysKt;->take([BI)Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/util/Collection;

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->toByteArray(Ljava/util/Collection;)[B

    move-result-object v9

    sget-object v11, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v9, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    check-cast v5, Ljava/lang/CharSequence;

    const-string v9, "WEBVTT"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v5, v9, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-eqz v5, :cond_6

    :cond_5
    move v10, v7

    :cond_6
    if-eqz v10, :cond_7

    .line 3283
    const-string/jumbo v5, "vtt"

    goto :goto_1

    :cond_7
    const-string/jumbo v5, "srt"

    .line 3284
    :goto_1
    new-instance v13, Ljava/io/File;

    iget-object v9, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v9}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v13, v9, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 3285
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v9, v0

    check-cast v9, Ljava/io/Closeable;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    :try_start_4
    move-object v0, v9

    check-cast v0, Ljava/io/FileOutputStream;

    iget-object v11, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v11, [B

    invoke-virtual {v0, v11}, Ljava/io/FileOutputStream;->write([B)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    invoke-static {v9, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 3287
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v11, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1$3;

    iget-object v12, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v14, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->$languageCode:Ljava/lang/String;

    iget-object v15, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->$languageName:Ljava/lang/String;

    const/16 v16, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1$3;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/jvm/functions/Function2;

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$2:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$3:Ljava/lang/Object;

    iput v10, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->I$0:I

    iput v7, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->label:I

    invoke-static {v0, v11, v9}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    if-ne v0, v2, :cond_9

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v3, v0

    .line 3285
    :try_start_6
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-static {v9, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 3296
    :cond_8
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1$4;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-direct {v7, v8, v3, v6}, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1$4;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/net/HttpURLConnection;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$0:Ljava/lang/Object;

    iput v5, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->label:I

    invoke-static {v0, v7, v8}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    if-ne v0, v2, :cond_9

    goto :goto_2

    :catch_1
    move-exception v0

    .line 3301
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1$5;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-direct {v5, v7, v0, v6}, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1$5;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$1:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$2:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->L$3:Ljava/lang/Object;

    iput v4, v1, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;->label:I

    invoke-static {v3, v5, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_9

    :goto_2
    return-object v2

    .line 3305
    :cond_9
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
