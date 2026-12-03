.class final Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityChannelParsers.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityChannelParsersKt;->parseM3u8(Lcom/gunes/tv/MainActivity;Ljava/lang/String;ZLjava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/M3u8Data;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityChannelParsers.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityChannelParsers.kt\ncom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,788:1\n1#2:789\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/M3u8Data;",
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
    c = "com.gunes.tv.MainActivityChannelParsersKt$parseM3u8$2"
    f = "MainActivityChannelParsers.kt"
    i = {}
    l = {
        0xa7
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $defaultHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $isFile:Z

.field final synthetic $source:Ljava/lang/String;

.field final synthetic $this_parseM3u8:Lcom/gunes/tv/MainActivity;

.field label:I


# direct methods
.method constructor <init>(ZLjava/lang/String;Lcom/gunes/tv/MainActivity;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MainActivity;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$isFile:Z

    iput-object p2, p0, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$source:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$this_parseM3u8:Lcom/gunes/tv/MainActivity;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$defaultHeaders:Ljava/util/Map;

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

    new-instance v0, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;

    iget-boolean v1, p0, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$isFile:Z

    iget-object v2, p0, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$source:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$this_parseM3u8:Lcom/gunes/tv/MainActivity;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$defaultHeaders:Ljava/util/Map;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;-><init>(ZLjava/lang/String;Lcom/gunes/tv/MainActivity;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/M3u8Data;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 51

    move-object/from16 v1, p0

    const-string/jumbo v0, "toLowerCase(...)"

    const-string v2, "Cookie"

    const-string v3, "Origin"

    const-string v4, "Referer"

    const-string v5, "User-Agent"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 156
    iget v7, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->label:I

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v7, :cond_1

    if-ne v7, v10, :cond_0

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v7, p1

    goto/16 :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_20

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 158
    :try_start_1
    iget-boolean v7, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$isFile:Z

    if-eqz v7, :cond_4

    .line 159
    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$source:Ljava/lang/String;

    const-string v7, "content://"

    invoke-static {v6, v7, v9, v8, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 160
    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$source:Ljava/lang/String;

    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 161
    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$this_parseM3u8:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v7}, Lcom/gunes/tv/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v6

    if-eqz v6, :cond_3

    check-cast v6, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    move-object v7, v6

    check-cast v7, Ljava/io/InputStream;

    invoke-static {v7}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v7

    invoke-static {v7}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$decodeBytesWithFallback([B)Ljava/lang/String;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-static {v6, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 163
    :cond_2
    new-instance v6, Ljava/io/File;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$source:Ljava/lang/String;

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 164
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-static {v6}, Lkotlin/io/FilesKt;->readBytes(Ljava/io/File;)[B

    move-result-object v6

    invoke-static {v6}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$decodeBytesWithFallback([B)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_3
    move-object v12, v11

    goto :goto_2

    .line 167
    :cond_4
    iget-object v7, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$this_parseM3u8:Lcom/gunes/tv/MainActivity;

    check-cast v7, Landroid/content/Context;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$source:Ljava/lang/String;

    iget-object v13, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$defaultHeaders:Ljava/util/Map;

    if-nez v13, :cond_5

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v13

    :cond_5
    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput v10, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->label:I

    invoke-static {v7, v12, v13, v14}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v6, :cond_6

    return-object v6

    .line 156
    :cond_6
    :goto_0
    check-cast v7, Ljava/lang/String;

    :goto_1
    move-object v12, v7

    :goto_2
    if-eqz v12, :cond_2b

    .line 170
    iget-object v6, v1, Lcom/gunes/tv/MainActivityChannelParsersKt$parseM3u8$2;->$defaultHeaders:Ljava/util/Map;

    .line 171
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/List;

    .line 172
    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v13, Ljava/util/Map;

    move-object v14, v13

    .line 173
    const-string v13, "\r\n"

    move-object v15, v14

    const-string v14, "\n"

    const/16 v16, 0x4

    const/16 v17, 0x0

    move-object/from16 v18, v15

    const/4 v15, 0x0

    move-object/from16 v10, v18

    invoke-static/range {v12 .. v17}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    const-string v21, "\r"

    const-string v22, "\n"

    const/16 v24, 0x4

    const/16 v25, 0x0

    const/16 v23, 0x0

    invoke-static/range {v20 .. v25}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v12

    .line 176
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_7
    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    const-string v15, "#EXTINF"

    if-eqz v14, :cond_8

    :try_start_6
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 177
    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    .line 178
    invoke-static {v14, v15, v9, v8, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_8

    .line 179
    invoke-static {v14}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$parseM3uHeaderLine(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v14

    if-eqz v14, :cond_7

    invoke-virtual {v14}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v14}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 180
    invoke-interface {v10, v15, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_8
    move v13, v9

    .line 185
    :goto_4
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v14

    if-ge v13, v14, :cond_2a

    .line 186
    invoke-interface {v12, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    .line 187
    invoke-static {v14, v15, v9, v8, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_29

    .line 190
    new-instance v16, Ljava/util/LinkedHashMap;

    invoke-direct/range {v16 .. v16}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 v8, v16

    check-cast v8, Ljava/util/Map;

    add-int/lit8 v16, v13, 0x1

    move-object/from16 v18, v11

    move/from16 v9, v16

    .line 192
    :goto_5
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v11

    if-ge v9, v11, :cond_e

    .line 193
    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    .line 194
    invoke-static {v11}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$parseM3uHeaderLine(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v21

    if-eqz v21, :cond_9

    .line 197
    invoke-virtual/range {v21 .. v21}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual/range {v21 .. v21}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v1, v21

    check-cast v1, Ljava/lang/String;

    .line 198
    invoke-interface {v8, v11, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v21, v9

    move-object/from16 p1, v12

    move/from16 v22, v13

    goto :goto_6

    .line 200
    :cond_9
    const-string v1, "#"

    move/from16 v21, v9

    move-object/from16 p1, v12

    move/from16 v22, v13

    const/4 v9, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static {v11, v1, v12, v9, v13}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    move-object v1, v11

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_a

    if-nez v18, :cond_c

    move-object/from16 v18, v11

    move/from16 v13, v21

    goto :goto_7

    :cond_a
    const/4 v9, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 206
    invoke-static {v11, v15, v12, v9, v13}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    if-nez v18, :cond_b

    add-int/lit8 v13, v21, -0x1

    goto :goto_8

    :cond_b
    move/from16 v13, v22

    goto :goto_8

    :cond_c
    :goto_6
    move/from16 v13, v22

    :goto_7
    add-int/lit8 v9, v21, 0x1

    .line 212
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v9, v1, :cond_d

    move-object/from16 v1, p0

    move-object/from16 v12, p1

    move v13, v9

    goto :goto_5

    :cond_d
    move-object/from16 v1, p0

    move-object/from16 v12, p1

    goto :goto_5

    :cond_e
    move-object/from16 p1, v12

    move/from16 v22, v13

    :goto_8
    if-eqz v18, :cond_28

    .line 216
    invoke-static/range {v18 .. v18}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$parseInlineUrlHeaders(Ljava/lang/String;)Lcom/gunes/tv/InlineUrlHeaders;

    move-result-object v1

    .line 218
    const-string v9, "channel-id"

    .line 219
    const-string v11, "channel_id"

    .line 220
    const-string v12, "gunes-id"

    move-object/from16 v18, v1

    .line 221
    const-string v1, "gunes_id"

    filled-new-array {v9, v11, v12, v1}, [Ljava/lang/String;

    move-result-object v1

    .line 217
    invoke-static {v14, v1}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$extractFirstValue(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 222
    const-string/jumbo v9, "test"

    if-eqz v1, :cond_f

    :try_start_7
    move-object v11, v1

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_f

    const/4 v11, 0x1

    invoke-static {v1, v9, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_f

    goto :goto_9

    :cond_f
    const/4 v1, 0x0

    .line 224
    :goto_9
    const-string/jumbo v11, "tvg-id"

    .line 225
    const-string v12, "epg-id"

    move-object/from16 v21, v1

    .line 226
    const-string v1, "epg_id"

    move/from16 v22, v13

    .line 227
    const-string/jumbo v13, "xmltv-id"

    move-object/from16 v23, v15

    .line 228
    const-string/jumbo v15, "xmltv_id"

    filled-new-array {v11, v12, v1, v13, v15}, [Ljava/lang/String;

    move-result-object v1

    .line 223
    invoke-static {v14, v1}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$extractFirstValue(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 230
    const-string/jumbo v11, "tvg-name"

    invoke-static {v14, v11}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$extractValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 231
    const-string/jumbo v12, "tvg-logo"

    invoke-static {v14, v12}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$extractValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_10

    const-string v13, "http"

    move-object/from16 v50, v7

    move-object/from16 v24, v11

    const/4 v7, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x2

    invoke-static {v12, v13, v11, v15, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_11

    move-object/from16 v30, v12

    goto :goto_a

    :cond_10
    move-object/from16 v50, v7

    move-object/from16 v24, v11

    :cond_11
    const/16 v30, 0x0

    .line 232
    :goto_a
    const-string v7, "group-title"

    invoke-static {v14, v7}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$extractValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 233
    move-object/from16 v31, v14

    check-cast v31, Ljava/lang/CharSequence;

    const/16 v35, 0x6

    const/16 v36, 0x0

    const/16 v32, 0x2c

    const/16 v33, 0x0

    const/16 v34, 0x0

    invoke-static/range {v31 .. v36}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v11

    const/4 v12, -0x1

    if-eq v11, v12, :cond_12

    .line 234
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v12

    add-int/lit8 v11, v11, 0x1

    if-le v12, v11, :cond_12

    invoke-virtual {v14, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    const-string/jumbo v12, "substring(...)"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_b

    :cond_12
    const/4 v11, 0x0

    :goto_b
    if-eqz v11, :cond_14

    .line 235
    move-object v12, v11

    check-cast v12, Ljava/lang/CharSequence;

    invoke-interface {v12}, Ljava/lang/CharSequence;->length()I

    move-result v12

    if-lez v12, :cond_13

    goto :goto_c

    :cond_13
    const/4 v11, 0x0

    :goto_c
    if-nez v11, :cond_16

    :cond_14
    if-eqz v24, :cond_15

    .line 236
    move-object/from16 v11, v24

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_15

    goto :goto_d

    :cond_15
    const/16 v24, 0x0

    :goto_d
    if-nez v24, :cond_17

    .line 237
    const-string/jumbo v11, "\u0130simsiz Kanal"

    :cond_16
    move-object/from16 v26, v11

    goto :goto_e

    :cond_17
    move-object/from16 v26, v24

    :goto_e
    if-nez v21, :cond_1a

    if-eqz v1, :cond_18

    .line 239
    move-object v11, v1

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_18

    const/4 v11, 0x1

    invoke-static {v1, v9, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_18

    move-object v9, v1

    goto :goto_f

    :cond_18
    const/4 v9, 0x0

    :goto_f
    if-nez v9, :cond_19

    move-object/from16 v25, v26

    goto :goto_10

    :cond_19
    move-object/from16 v25, v9

    goto :goto_10

    :cond_1a
    move-object/from16 v25, v21

    .line 242
    :goto_10
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/InlineUrlHeaders;->getHeaders()Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_1c

    .line 243
    invoke-interface {v8, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_1c

    .line 244
    invoke-interface {v10, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_1c

    if-eqz v6, :cond_1b

    .line 245
    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    goto :goto_11

    :cond_1b
    const/16 v32, 0x0

    goto :goto_12

    :cond_1c
    :goto_11
    move-object/from16 v32, v9

    .line 247
    :goto_12
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/InlineUrlHeaders;->getHeaders()Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_1e

    .line 248
    invoke-interface {v8, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_1e

    .line 249
    invoke-interface {v10, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_1e

    if-eqz v6, :cond_1d

    .line 250
    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    goto :goto_13

    :cond_1d
    const/16 v33, 0x0

    goto :goto_14

    :cond_1e
    :goto_13
    move-object/from16 v33, v9

    .line 252
    :goto_14
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/InlineUrlHeaders;->getHeaders()Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_20

    .line 253
    invoke-interface {v8, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_20

    .line 254
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_20

    if-eqz v6, :cond_1f

    .line 255
    invoke-interface {v6, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    goto :goto_15

    :cond_1f
    const/16 v34, 0x0

    goto :goto_16

    :cond_20
    :goto_15
    move-object/from16 v34, v9

    .line 257
    :goto_16
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/InlineUrlHeaders;->getHeaders()Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_23

    .line 258
    invoke-interface {v8, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_22

    .line 259
    invoke-interface {v10, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_22

    if-eqz v6, :cond_21

    .line 260
    invoke-interface {v6, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    goto :goto_17

    :cond_21
    const/16 v39, 0x0

    goto :goto_18

    :cond_22
    :goto_17
    move-object/from16 v39, v8

    goto :goto_18

    :cond_23
    move-object/from16 v39, v9

    .line 262
    :goto_18
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/InlineUrlHeaders;->getUrl()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, ".mp4"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x2

    invoke-static {v8, v9, v12, v15, v13}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_25

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/InlineUrlHeaders;->getUrl()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, ".mkv"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x2

    invoke-static {v8, v9, v12, v15, v11}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_24

    goto :goto_1a

    .line 263
    :cond_24
    const-string v8, "live"

    :goto_19
    move-object/from16 v35, v8

    goto :goto_1b

    :cond_25
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x2

    :goto_1a
    const-string v8, "movie"

    goto :goto_19

    .line 266
    :goto_1b
    new-instance v24, Lcom/gunes/tv/Channel;

    .line 267
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/InlineUrlHeaders;->getUrl()Ljava/lang/String;

    move-result-object v27

    .line 268
    const-string/jumbo v8, "tvg-country"

    invoke-static {v14, v8}, Lcom/gunes/tv/MainActivityChannelParsersKt;->access$extractValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    const-string v9, "Di\u011fer"

    if-nez v8, :cond_26

    move-object/from16 v28, v9

    goto :goto_1c

    :cond_26
    move-object/from16 v28, v8

    .line 269
    :goto_1c
    :try_start_8
    invoke-interface/range {v50 .. v50}, Ljava/util/List;->size()I

    move-result v8

    const/16 v19, 0x1

    add-int/lit8 v29, v8, 0x1

    if-nez v7, :cond_27

    move-object/from16 v31, v9

    goto :goto_1d

    :cond_27
    move-object/from16 v31, v7

    :goto_1d
    const v48, 0x7fa800

    const/16 v49, 0x0

    const/16 v36, 0x0

    const/16 v38, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    move-object/from16 v37, v1

    .line 266
    invoke-direct/range {v24 .. v49}, Lcom/gunes/tv/Channel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v1, v24

    move-object/from16 v7, v50

    .line 265
    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_28
    move/from16 v22, v13

    move-object/from16 v23, v15

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x2

    :goto_1e
    move/from16 v13, v22

    goto :goto_1f

    :cond_29
    move-object/from16 p1, v12

    move-object/from16 v23, v15

    move v15, v8

    move v12, v9

    :goto_1f
    const/16 v19, 0x1

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p0

    move v9, v12

    move v8, v15

    move-object/from16 v15, v23

    move-object/from16 v12, p1

    goto/16 :goto_4

    .line 281
    :cond_2a
    new-instance v0, Lcom/gunes/tv/M3u8Data;

    invoke-direct {v0, v7, v10}, Lcom/gunes/tv/M3u8Data;-><init>(Ljava/util/List;Ljava/util/Map;)V

    return-object v0

    .line 282
    :cond_2b
    new-instance v0, Lcom/gunes/tv/M3u8Data;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/M3u8Data;-><init>(Ljava/util/List;Ljava/util/Map;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    return-object v0

    .line 284
    :goto_20
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "M3U8 ayr\u0131\u015ft\u0131rma hatas\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Ljava/lang/Throwable;

    const-string v2, "MainActivity"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 285
    new-instance v0, Lcom/gunes/tv/M3u8Data;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/M3u8Data;-><init>(Ljava/util/List;Ljava/util/Map;)V

    return-object v0
.end method
