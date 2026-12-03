.class final Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityM3u8Vod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityM3u8VodKt;->fetchM3u8Vod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityM3u8Vod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityM3u8Vod.kt\ncom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,313:1\n1869#2,2:314\n*S KotlinDebug\n*F\n+ 1 MainActivityM3u8Vod.kt\ncom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2\n*L\n227#1:314,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.MainActivityM3u8VodKt$fetchM3u8Vod$2"
    f = "MainActivityM3u8Vod.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3
    }
    l = {
        0xaf,
        0xd9,
        0xda,
        0xe4
    }
    m = "invokeSuspend"
    n = {
        "existingStreamIds",
        "detectedJson",
        "parseResult",
        "updatedSource",
        "existingStreamIds",
        "detectedJson",
        "parseResult",
        "updatedSource",
        "existingStreamIds",
        "detectedJson",
        "parseResult",
        "$this$forEach$iv",
        "element$iv",
        "chunk",
        "$i$f$forEach",
        "$i$a$-forEach-MainActivityM3u8VodKt$fetchM3u8Vod$2$1"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$7",
        "L$8",
        "I$0",
        "I$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $dao:Lcom/gunes/tv/VodDao;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $this_fetchM3u8Vod:Lcom/gunes/tv/MainActivity;

.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDao;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/MainActivity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$dao:Lcom/gunes/tv/VodDao;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$this_fetchM3u8Vod:Lcom/gunes/tv/MainActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$this_fetchM3u8Vod:Lcom/gunes/tv/MainActivity;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;-><init>(Lcom/gunes/tv/VodDao;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 34

    move-object/from16 v1, p0

    const-string v0, "Empty body for "

    const-string v2, "HTTP error "

    const-string v3, "Bos liste geldi, mevcut DB korunuyor (sourceId="

    const-string/jumbo v4, "\u0130\u00e7erik JSON format\u0131nda tespit edildi, kaynak tipi DIZIPAL olarak g\u00fcncelleniyor (sourceId="

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 173
    iget v6, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->label:I

    const/4 v7, 0x4

    const/4 v8, 0x3

    const-string v9, "M3u8Vod"

    const/4 v10, 0x1

    const/4 v11, 0x2

    const/4 v12, 0x0

    if-eqz v6, :cond_4

    if-eq v6, v10, :cond_3

    if-eq v6, v11, :cond_2

    if-eq v6, v8, :cond_1

    if-ne v6, v7, :cond_0

    iget v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->I$0:I

    iget-object v2, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$8:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v2, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$6:Ljava/lang/Object;

    check-cast v2, Ljava/util/Iterator;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$5:Ljava/lang/Object;

    check-cast v3, Lcom/gunes/tv/VodSource;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$4:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/VodDao;

    iget-object v6, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$3:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Iterable;

    iget-object v8, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$2:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/M3u8VodStreamParseResult;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$1:Ljava/lang/Object;

    check-cast v11, Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$0:Ljava/lang/Object;

    check-cast v13, Ljava/util/HashSet;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v15, v7

    move-object v7, v8

    move-object v8, v2

    move v2, v0

    move v0, v10

    move v10, v12

    goto/16 :goto_a

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$2:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/M3u8VodStreamParseResult;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashSet;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :cond_2
    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    iget-object v2, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$2:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/M3u8VodStreamParseResult;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$1:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$0:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashSet;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v10, v12

    goto/16 :goto_d

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object/from16 v6, p1

    goto :goto_0

    :catch_0
    move-exception v0

    move v10, v12

    goto/16 :goto_11

    :cond_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 175
    :try_start_3
    iget-object v6, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v13}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v13

    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput v10, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->label:I

    invoke-interface {v6, v13, v14}, Lcom/gunes/tv/VodDao;->getAllStreamIdsForSource(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v5, :cond_5

    goto/16 :goto_e

    :cond_5
    :goto_0
    check-cast v6, Ljava/util/Collection;

    new-instance v13, Ljava/util/HashSet;

    invoke-direct {v13, v6}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 176
    new-instance v6, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 179
    iget-object v14, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v14}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v14

    const-string v15, "content://"

    const/4 v8, 0x0

    invoke-static {v14, v15, v12, v11, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v14

    const/16 v15, 0x2000

    if-eqz v14, :cond_8

    .line 180
    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v0}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 181
    iget-object v2, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$this_fetchM3u8Vod:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v2}, Lcom/gunes/tv/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_7

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v14, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v14}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v2, Ljava/io/Reader;

    instance-of v0, v2, Ljava/io/BufferedReader;

    if-eqz v0, :cond_6

    check-cast v2, Ljava/io/BufferedReader;

    goto :goto_1

    :cond_6
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v2, v15}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v2, v0

    :goto_1
    check-cast v2, Ljava/io/Closeable;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v14, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$dao:Lcom/gunes/tv/VodDao;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    move-object v15, v2

    check-cast v15, Ljava/io/BufferedReader;

    .line 182
    invoke-virtual {v0}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v0

    move-object v7, v13

    check-cast v7, Ljava/util/Set;

    invoke-static {v15, v0, v14, v7}, Lcom/gunes/tv/MainActivityM3u8VodKt;->access$parseAndInsertM3u8VodStreaming(Ljava/io/BufferedReader;ILcom/gunes/tv/VodDao;Ljava/util/Set;)Lcom/gunes/tv/M3u8VodStreamParseResult;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 181
    :try_start_5
    invoke-static {v2, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    if-eqz v0, :cond_7

    :goto_2
    move-object v2, v0

    move v0, v10

    move-object/from16 v18, v13

    goto/16 :goto_9

    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_6
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 183
    :cond_7
    new-instance v16, Lcom/gunes/tv/M3u8VodStreamParseResult;

    const/16 v20, 0x4

    const/16 v21, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-direct/range {v16 .. v21}, Lcom/gunes/tv/M3u8VodStreamParseResult;-><init>(IZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move v0, v10

    move-object/from16 v18, v13

    move-object/from16 v2, v16

    goto/16 :goto_9

    .line 186
    :cond_8
    iget-object v7, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v7

    const-string v14, "http://"

    invoke-static {v7, v14, v12, v11, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b

    iget-object v7, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v7}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v7

    const-string v14, "https://"

    invoke-static {v7, v14, v12, v11, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_4

    .line 208
    :cond_9
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v7, Ljava/io/InputStreamReader;

    new-instance v14, Ljava/io/FileInputStream;

    invoke-direct {v14, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v14, Ljava/io/InputStream;

    invoke-direct {v7, v14, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v7, Ljava/io/Reader;

    instance-of v0, v7, Ljava/io/BufferedReader;

    if-eqz v0, :cond_a

    check-cast v7, Ljava/io/BufferedReader;

    goto :goto_3

    :cond_a
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v7, v15}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v7, v0

    :goto_3
    check-cast v7, Ljava/io/Closeable;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v2, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$dao:Lcom/gunes/tv/VodDao;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    :try_start_8
    move-object v14, v7

    check-cast v14, Ljava/io/BufferedReader;

    .line 209
    invoke-virtual {v0}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v0

    move-object v15, v13

    check-cast v15, Ljava/util/Set;

    invoke-static {v14, v0, v2, v15}, Lcom/gunes/tv/MainActivityM3u8VodKt;->access$parseAndInsertM3u8VodStreaming(Ljava/io/BufferedReader;ILcom/gunes/tv/VodDao;Ljava/util/Set;)Lcom/gunes/tv/M3u8VodStreamParseResult;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 208
    :try_start_9
    invoke-static {v7, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    goto/16 :goto_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    :try_start_a
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_3
    move-exception v0

    :try_start_b
    invoke-static {v7, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 187
    :cond_b
    :goto_4
    iget-object v7, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-static {v7}, Lcom/gunes/tv/MainActivityM3u8VodKt;->access$buildM3u8VodRequest(Lcom/gunes/tv/VodSource;)Lokhttp3/Request;

    move-result-object v7

    .line 188
    sget-object v14, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v14}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v14

    invoke-virtual {v14, v7}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v7

    invoke-interface {v7}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v7

    check-cast v7, Ljava/io/Closeable;

    iget-object v14, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v10, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$dao:Lcom/gunes/tv/VodDao;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    :try_start_c
    move-object v15, v7

    check-cast v15, Lokhttp3/Response;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    .line 189
    :try_start_d
    invoke-virtual {v14}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v15}, Lcom/gunes/tv/MainActivityM3u8VodKt;->access$logM3u8VodResponse(Ljava/lang/String;Lokhttp3/Response;)V

    .line 190
    invoke-virtual {v15}, Lokhttp3/Response;->isSuccessful()Z

    move-result v12

    if-eqz v12, :cond_1a

    .line 194
    const-string v2, "Content-Type"

    invoke-static {v15, v2, v8, v11, v8}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    if-eqz v2, :cond_c

    :try_start_e
    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v12, "toLowerCase(...)"

    invoke-static {v2, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    if-nez v2, :cond_d

    goto :goto_5

    :catchall_4
    move-exception v0

    move-object v2, v0

    const/4 v10, 0x0

    goto/16 :goto_10

    :cond_c
    :goto_5
    :try_start_f
    const-string v2, ""

    .line 195
    :cond_d
    move-object v12, v2

    check-cast v12, Ljava/lang/CharSequence;

    const-string v18, "application/json"

    move-object/from16 v19, v2

    move-object/from16 v2, v18

    check-cast v2, Ljava/lang/CharSequence;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    move-object/from16 v18, v13

    const/4 v13, 0x0

    :try_start_10
    invoke-static {v12, v2, v13, v11, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    if-nez v2, :cond_11

    :try_start_11
    move-object/from16 v2, v19

    check-cast v2, Ljava/lang/CharSequence;

    const-string/jumbo v12, "text/json"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v2, v12, v13, v11, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_7

    .line 199
    :cond_e
    invoke-virtual {v15}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    if-eqz v2, :cond_10

    .line 200
    invoke-virtual {v2}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v0

    instance-of v2, v0, Ljava/io/BufferedReader;

    if-eqz v2, :cond_f

    check-cast v0, Ljava/io/BufferedReader;

    goto :goto_6

    :cond_f
    new-instance v2, Ljava/io/BufferedReader;

    const/16 v12, 0x2000

    invoke-direct {v2, v0, v12}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v0, v2

    :goto_6
    move-object v2, v0

    check-cast v2, Ljava/io/Closeable;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    :try_start_12
    move-object v0, v2

    check-cast v0, Ljava/io/BufferedReader;

    .line 201
    invoke-virtual {v14}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v12

    move-object/from16 v13, v18

    check-cast v13, Ljava/util/Set;

    invoke-static {v0, v12, v10, v13}, Lcom/gunes/tv/MainActivityM3u8VodKt;->access$parseAndInsertM3u8VodStreaming(Ljava/io/BufferedReader;ILcom/gunes/tv/VodDao;Ljava/util/Set;)Lcom/gunes/tv/M3u8VodStreamParseResult;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_5

    .line 200
    :try_start_13
    invoke-static {v2, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    move-object v2, v0

    const/4 v0, 0x1

    goto :goto_8

    :catchall_5
    move-exception v0

    move-object v3, v0

    :try_start_14
    throw v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    :catchall_6
    move-exception v0

    :try_start_15
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 199
    :cond_10
    new-instance v2, Ljava/io/IOException;

    invoke-virtual {v14}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_4

    :cond_11
    :goto_7
    const/4 v0, 0x1

    .line 196
    :try_start_16
    iput-boolean v0, v6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 197
    new-instance v2, Lcom/gunes/tv/M3u8VodStreamParseResult;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    const/4 v13, 0x0

    :try_start_17
    invoke-direct {v2, v13, v13, v0}, Lcom/gunes/tv/M3u8VodStreamParseResult;-><init>(IZZ)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_7

    .line 188
    :goto_8
    :try_start_18
    invoke-static {v7, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 214
    :goto_9
    iget-boolean v7, v6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_1

    const-string v8, ")"

    if-nez v7, :cond_17

    :try_start_19
    invoke-virtual {v2}, Lcom/gunes/tv/M3u8VodStreamParseResult;->isJsonFormat()Z

    move-result v7

    if-eqz v7, :cond_12

    goto/16 :goto_c

    .line 221
    :cond_12
    invoke-virtual {v2}, Lcom/gunes/tv/M3u8VodStreamParseResult;->getInsertedCount()I

    move-result v4

    if-gtz v4, :cond_13

    .line 222
    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v0}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v17, 0x0

    .line 223
    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 226
    :cond_13
    invoke-virtual {v2}, Lcom/gunes/tv/M3u8VodStreamParseResult;->getCompleted()Z

    move-result v3

    if-eqz v3, :cond_16

    move-object/from16 v13, v18

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_16

    .line 227
    move-object/from16 v13, v18

    check-cast v13, Ljava/lang/Iterable;

    const/16 v3, 0x1f4

    invoke-static {v13, v3}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    .line 314
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move-object v11, v6

    move-object/from16 v13, v18

    move-object v6, v3

    move-object v3, v7

    move-object v7, v2

    const/4 v2, 0x0

    :cond_14
    :goto_a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_15

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v12, v10

    check-cast v12, Ljava/util/List;

    .line 228
    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v14

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$0:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$1:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$2:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$3:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$4:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$5:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$6:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$7:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$8:Ljava/lang/Object;

    iput v2, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->I$0:I
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_1

    const/4 v10, 0x0

    :try_start_1a
    iput v10, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->I$1:I

    const/4 v15, 0x4

    iput v15, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->label:I

    invoke-interface {v4, v14, v12, v1}, Lcom/gunes/tv/VodDao;->deleteItemsByStreamIds(ILjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v5, :cond_14

    goto/16 :goto_e

    :cond_15
    const/4 v10, 0x0

    move-object v2, v7

    goto :goto_b

    :catch_1
    move-exception v0

    const/4 v10, 0x0

    goto/16 :goto_11

    :cond_16
    const/4 v10, 0x0

    .line 234
    :goto_b
    invoke-virtual {v2}, Lcom/gunes/tv/M3u8VodStreamParseResult;->getInsertedCount()I

    move-result v3

    invoke-virtual {v2}, Lcom/gunes/tv/M3u8VodStreamParseResult;->getCompleted()Z

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Streaming parse tamamlandi: inserted="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", completed="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 232
    invoke-static {v9, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v10, v0

    goto/16 :goto_12

    :cond_17
    :goto_c
    const/4 v10, 0x0

    .line 215
    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v0}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    iget-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$source:Lcom/gunes/tv/VodSource;

    sget-object v22, Lcom/gunes/tv/VodSource$SourceType;->DIZIPAL:Lcom/gunes/tv/VodSource$SourceType;

    const/16 v32, 0xffb

    const/16 v33, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v33}, Lcom/gunes/tv/VodSource;->copy$default(Lcom/gunes/tv/VodSource;ILjava/lang/String;Lcom/gunes/tv/VodSource$SourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/VodSource;

    move-result-object v0

    .line 217
    iget-object v3, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$dao:Lcom/gunes/tv/VodDao;

    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$0:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$1:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$2:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$3:Ljava/lang/Object;

    iput v11, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->label:I

    invoke-interface {v3, v0, v4}, Lcom/gunes/tv/VodDao;->updateVodSource(Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_18

    goto :goto_e

    :cond_18
    move-object v3, v6

    move-object/from16 v4, v18

    .line 218
    :goto_d
    iget-object v6, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$this_fetchM3u8Vod:Lcom/gunes/tv/MainActivity;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->$dao:Lcom/gunes/tv/VodDao;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$0:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$1:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$2:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->L$3:Ljava/lang/Object;

    const/4 v2, 0x3

    iput v2, v1, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;->label:I

    invoke-static {v6, v0, v7, v8}, Lcom/gunes/tv/MainActivityDizipalVodKt;->fetchDizipalVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_2

    if-ne v0, v5, :cond_19

    :goto_e
    return-object v5

    :cond_19
    return-object v0

    :catch_2
    move-exception v0

    goto :goto_11

    :catchall_7
    move-exception v0

    move v10, v13

    goto :goto_f

    :cond_1a
    const/4 v10, 0x0

    .line 191
    :try_start_1b
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {v15}, Lokhttp3/Response;->code()I

    move-result v3

    invoke-virtual {v15}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_8

    :catchall_8
    move-exception v0

    goto :goto_f

    :catchall_9
    move-exception v0

    const/4 v10, 0x0

    goto :goto_f

    :catchall_a
    move-exception v0

    move v10, v12

    :goto_f
    move-object v2, v0

    .line 188
    :goto_10
    :try_start_1c
    throw v2
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_b

    :catchall_b
    move-exception v0

    :try_start_1d
    invoke-static {v7, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_2

    .line 238
    :goto_11
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "fetchM3u8Vod hatasi: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v9, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 239
    :goto_12
    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
