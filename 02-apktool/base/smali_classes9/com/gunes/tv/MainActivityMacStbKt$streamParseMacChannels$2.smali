.class final Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMacStb.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMacStbKt;->streamParseMacChannels(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MacProvider;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Ljava/util/List<",
        "+",
        "Lcom/gunes/tv/Channel;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityMacStb.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityMacStb.kt\ncom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2\n+ 2 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,568:1\n216#2,2:569\n1#3:571\n*S KotlinDebug\n*F\n+ 1 MainActivityMacStb.kt\ncom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2\n*L\n405#1:569,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/Channel;",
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
    c = "com.gunes.tv.MainActivityMacStbKt$streamParseMacChannels$2"
    f = "MainActivityMacStb.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $genreMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $portalUrl:Ljava/lang/String;

.field final synthetic $provider:Lcom/gunes/tv/MacProvider;

.field final synthetic $url:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gunes/tv/MacProvider;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MacProvider;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$portalUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$provider:Lcom/gunes/tv/MacProvider;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$headers:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$url:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$genreMap:Ljava/util/Map;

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

    new-instance v0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$portalUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$provider:Lcom/gunes/tv/MacProvider;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$headers:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$url:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$genreMap:Ljava/util/Map;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;-><init>(Ljava/lang/String;Lcom/gunes/tv/MacProvider;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 39

    move-object/from16 v1, p0

    const-string v0, "ffmpeg "

    iget-object v2, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 392
    iget v2, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->label:I

    if-nez v2, :cond_2a

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 393
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 395
    :try_start_0
    new-instance v4, Ljava/net/URI;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$portalUrl:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v4, 0x0

    :goto_0
    const/4 v5, -0x1

    .line 396
    const-string v6, ""

    if-eqz v4, :cond_1

    .line 397
    invoke-virtual {v4}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4}, Ljava/net/URI;->getPort()I

    move-result v9

    if-eq v9, v5, :cond_0

    invoke-virtual {v4}, Ljava/net/URI;->getPort()I

    move-result v4

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, ":"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_0
    move-object v4, v6

    :goto_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "://"

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_1
    move-object v4, v6

    .line 400
    :goto_2
    iget-object v7, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$provider:Lcom/gunes/tv/MacProvider;

    invoke-virtual {v7}, Lcom/gunes/tv/MacProvider;->getUserAgent()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_2

    .line 401
    const-string v7, "Mozilla/5.0 (QtEmbedded; U; Linux; C) AppleWebKit/533.3 (KHTML, like Gecko) MAG200 stbapp ver: 2 rev: 250 Safari/533.3"

    :cond_2
    move-object/from16 v16, v7

    .line 402
    iget-object v7, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$headers:Ljava/util/Map;

    const-string v8, "Cookie"

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_3

    move-object/from16 v23, v6

    goto :goto_3

    :cond_3
    move-object/from16 v23, v7

    .line 404
    :goto_3
    new-instance v7, Lokhttp3/Request$Builder;

    invoke-direct {v7}, Lokhttp3/Request$Builder;-><init>()V

    iget-object v8, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$url:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v7

    .line 405
    iget-object v8, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$headers:Ljava/util/Map;

    .line 569
    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 405
    invoke-virtual {v7, v10, v9}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_4

    .line 407
    :cond_4
    invoke-static {}, Lcom/gunes/tv/MainActivityMacStbKt;->access$getMacStbStreamHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v8

    invoke-virtual {v7}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v7

    invoke-virtual {v8, v7}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v7

    invoke-interface {v7}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v7

    .line 408
    invoke-virtual {v7}, Lokhttp3/Response;->isSuccessful()Z

    move-result v8

    const-string v9, "MAC_STB"

    if-nez v8, :cond_5

    .line 409
    invoke-virtual {v7}, Lokhttp3/Response;->close()V

    .line 410
    invoke-virtual {v7}, Lokhttp3/Response;->code()I

    move-result v0

    iget-object v2, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$url:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "streamParse HTTP hatas\u0131: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 414
    :cond_5
    invoke-virtual {v7}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v34

    if-nez v34, :cond_6

    invoke-virtual {v7}, Lokhttp3/Response;->close()V

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 417
    :cond_6
    :try_start_1
    new-instance v8, Lcom/google/gson/stream/JsonReader;

    invoke-virtual/range {v34 .. v34}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v10

    invoke-direct {v8, v10}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V

    const/4 v10, 0x1

    .line 418
    invoke-virtual {v8, v10}, Lcom/google/gson/stream/JsonReader;->setLenient(Z)V

    .line 420
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->beginObject()V

    .line 421
    :goto_5
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_29

    .line 422
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v11

    .line 423
    const-string v12, "js"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_28

    .line 424
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->beginObject()V

    .line 425
    :goto_6
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_27

    .line 426
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v11

    .line 427
    const-string v12, "data"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_26

    .line 428
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->beginArray()V

    const/16 v35, 0x0

    .line 430
    :goto_7
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_25

    .line 433
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->beginObject()V

    move-object v5, v6

    move-object v12, v5

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    const/16 v17, 0x0

    .line 434
    :goto_8
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_1b

    .line 435
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_19

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v19

    sparse-switch v19, :sswitch_data_0

    goto/16 :goto_c

    :sswitch_0
    const-string v3, "genre_id"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    goto/16 :goto_c

    .line 441
    :cond_7
    move-object v3, v15

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-static {v8}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_8

    move-object v15, v6

    goto :goto_8

    :cond_8
    move-object v15, v3

    goto :goto_8

    .line 435
    :sswitch_1
    const-string v3, "name"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    goto/16 :goto_c

    .line 437
    :cond_9
    invoke-static {v8}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_a

    move-object v3, v6

    :cond_a
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_8

    .line 435
    :sswitch_2
    const-string v3, "logo"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    goto/16 :goto_c

    .line 439
    :cond_b
    invoke-static {v8}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_c

    move-object v5, v6

    goto :goto_8

    :cond_c
    move-object v5, v3

    goto :goto_8

    .line 435
    :sswitch_3
    const-string v3, "cmd"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    goto/16 :goto_c

    .line 438
    :cond_d
    invoke-static {v8}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_e

    move-object v3, v6

    :cond_e
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_8

    .line 435
    :sswitch_4
    const-string v3, "id"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    goto/16 :goto_c

    .line 436
    :cond_f
    invoke-static {v8}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_10

    move-object v12, v6

    goto/16 :goto_8

    :cond_10
    move-object v12, v3

    goto/16 :goto_8

    .line 435
    :sswitch_5
    const-string v3, "number"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    goto :goto_c

    .line 443
    :cond_11
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;

    move-result-object v3

    if-nez v3, :cond_12

    const/4 v3, -0x1

    goto :goto_9

    .line 444
    :cond_12
    sget-object v11, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lcom/google/gson/stream/JsonToken;->ordinal()I

    move-result v3

    aget v3, v11, v3

    :goto_9
    if-eq v3, v10, :cond_16

    const/4 v11, 0x2

    if-eq v3, v11, :cond_15

    const/4 v11, 0x3

    if-eq v3, v11, :cond_13

    .line 448
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto :goto_a

    .line 447
    :cond_13
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->nextNull()V

    :cond_14
    :goto_a
    const/16 v17, 0x0

    goto :goto_d

    .line 446
    :cond_15
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v3

    const-string v11, "nextString(...)"

    invoke-static {v3, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_14

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move/from16 v17, v3

    goto :goto_d

    .line 445
    :cond_16
    :try_start_2
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->nextInt()I

    move-result v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v10, v3

    goto :goto_b

    :catch_1
    :try_start_3
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->nextDouble()D

    move-result-wide v10

    double-to-int v10, v10

    :goto_b
    move/from16 v17, v10

    goto :goto_d

    .line 435
    :sswitch_6
    const-string/jumbo v10, "tv_genre_id"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_17

    goto :goto_c

    .line 440
    :cond_17
    invoke-static {v8}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_18

    move-object v15, v6

    goto :goto_d

    :cond_18
    move-object v15, v10

    goto :goto_d

    .line 451
    :cond_19
    :goto_c
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    :cond_1a
    :goto_d
    const/4 v10, 0x1

    goto/16 :goto_8

    .line 454
    :cond_1b
    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->endObject()V

    .line 456
    move-object v10, v12

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_23

    move-object v10, v13

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_23

    move-object v10, v14

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_1c

    goto/16 :goto_12

    :cond_1c
    const/4 v3, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x2

    .line 458
    invoke-static {v14, v0, v3, v11, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v19
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v3, "http"

    if-eqz v19, :cond_1d

    .line 459
    :try_start_4
    invoke-static {v14, v0, v10, v11, v10}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v37, v0

    :goto_e
    move-object v11, v10

    goto :goto_f

    :cond_1d
    move-object/from16 v37, v0

    const/4 v0, 0x0

    .line 460
    invoke-static {v14, v3, v0, v11, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_24

    .line 461
    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_e

    .line 465
    :goto_f
    move-object v0, v11

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    const/4 v0, 0x2

    const/4 v10, 0x0

    const/4 v14, 0x0

    .line 468
    invoke-static {v5, v3, v14, v0, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_10

    .line 469
    :cond_1e
    const-string v3, "/"

    invoke-static {v5, v3, v14, v0, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    move-object v0, v4

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_10

    :cond_1f
    move-object v5, v10

    .line 472
    :goto_10
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$genreMap:Ljava/util/Map;

    invoke-interface {v0, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_20

    const-string v0, "Di\u011fer"

    :cond_20
    move-object v15, v0

    .line 475
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MAC_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-lez v17, :cond_21

    goto :goto_11

    :cond_21
    add-int/lit8 v17, v35, 0x1

    .line 483
    :goto_11
    iget-object v3, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$provider:Lcom/gunes/tv/MacProvider;

    invoke-virtual {v3}, Lcom/gunes/tv/MacProvider;->getReferer()Ljava/lang/String;

    move-result-object v3

    .line 484
    iget-object v12, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$provider:Lcom/gunes/tv/MacProvider;

    invoke-virtual {v12}, Lcom/gunes/tv/MacProvider;->getOrigin()Ljava/lang/String;

    move-result-object v18

    move-object v12, v8

    .line 474
    new-instance v8, Lcom/gunes/tv/Channel;

    move-object/from16 v19, v12

    .line 478
    const-string v12, "STB"

    move-object/from16 v21, v19

    .line 486
    const-string v19, "live"

    .line 487
    iget-object v10, v1, Lcom/gunes/tv/MainActivityMacStbKt$streamParseMacChannels$2;->$portalUrl:Ljava/lang/String;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const v32, 0x5fb800

    const/16 v33, 0x0

    const/16 v22, 0x1

    const/16 v20, 0x0

    move-object/from16 v24, v21

    const/16 v21, 0x0

    move/from16 v25, v22

    const/16 v22, 0x0

    move-object/from16 v26, v24

    const/16 v24, 0x0

    move/from16 v27, v25

    const/16 v25, 0x0

    move-object/from16 v28, v26

    const/16 v26, 0x0

    move/from16 v29, v27

    const/16 v27, 0x0

    move-object/from16 v30, v28

    const/16 v28, 0x0

    move/from16 v31, v29

    const/16 v29, 0x0

    move/from16 v38, v31

    const/16 v31, 0x0

    move-object/from16 v36, v9

    move-object v9, v0

    move-object/from16 v0, v30

    move-object/from16 v30, v10

    move-object v10, v13

    move/from16 v13, v17

    move-object/from16 v17, v3

    move/from16 v3, v38

    move/from16 v38, v14

    move-object v14, v5

    move-object/from16 v5, v36

    const/16 v36, 0x0

    .line 474
    :try_start_5
    invoke-direct/range {v8 .. v33}, Lcom/gunes/tv/Channel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v35, 0x1

    .line 490
    rem-int/lit16 v9, v8, 0x1388

    if-nez v9, :cond_22

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Streaming parse: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " kanal i\u015flendi..."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_22
    move v10, v3

    move-object v9, v5

    move/from16 v35, v8

    const/4 v5, -0x1

    move-object v8, v0

    move-object/from16 v0, v37

    goto/16 :goto_7

    :cond_23
    :goto_12
    move-object/from16 v37, v0

    :cond_24
    move-object v0, v8

    move-object v5, v9

    const/4 v3, 0x1

    const/16 v36, 0x0

    const/16 v38, 0x0

    move-object v8, v0

    move v10, v3

    move-object v9, v5

    move-object/from16 v0, v37

    const/4 v5, -0x1

    goto/16 :goto_7

    :cond_25
    move-object/from16 v37, v0

    move-object v0, v8

    move-object v5, v9

    move v3, v10

    const/16 v36, 0x0

    .line 492
    invoke-virtual {v0}, Lcom/google/gson/stream/JsonReader;->endArray()V

    .line 493
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Streaming parse tamamland\u0131: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " kanal"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    goto :goto_13

    :cond_26
    move-object/from16 v37, v0

    move-object v0, v8

    move-object v5, v9

    move v3, v10

    const/16 v36, 0x0

    .line 495
    invoke-virtual {v0}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    :goto_13
    move-object v8, v0

    move v10, v3

    move-object v9, v5

    move-object/from16 v0, v37

    const/4 v5, -0x1

    goto/16 :goto_6

    :cond_27
    move-object/from16 v37, v0

    move-object v0, v8

    move-object v5, v9

    move v3, v10

    const/16 v36, 0x0

    .line 498
    invoke-virtual {v0}, Lcom/google/gson/stream/JsonReader;->endObject()V

    goto :goto_14

    :cond_28
    move-object/from16 v37, v0

    move-object v0, v8

    move-object v5, v9

    move v3, v10

    const/16 v36, 0x0

    .line 500
    invoke-virtual {v0}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    :goto_14
    move-object v8, v0

    move v10, v3

    move-object v9, v5

    move-object/from16 v0, v37

    const/4 v5, -0x1

    goto/16 :goto_5

    :cond_29
    move-object v0, v8

    move-object v5, v9

    .line 503
    invoke-virtual {v0}, Lcom/google/gson/stream/JsonReader;->endObject()V

    .line 504
    invoke-virtual {v0}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 508
    :goto_15
    invoke-virtual/range {v34 .. v34}, Lokhttp3/ResponseBody;->close()V

    .line 509
    invoke-virtual {v7}, Lokhttp3/Response;->close()V

    goto :goto_17

    :catch_2
    move-exception v0

    goto :goto_16

    :catchall_0
    move-exception v0

    goto :goto_18

    :catch_3
    move-exception v0

    move-object v5, v9

    .line 506
    :goto_16
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Streaming parse hatas\u0131: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v5, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_15

    :goto_17
    return-object v2

    .line 508
    :goto_18
    invoke-virtual/range {v34 .. v34}, Lokhttp3/ResponseBody;->close()V

    .line 509
    invoke-virtual {v7}, Lokhttp3/Response;->close()V

    throw v0

    .line 392
    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_data_0
    .sparse-switch
        -0x7c86558c -> :sswitch_6
        -0x3da724b7 -> :sswitch_5
        0xd1b -> :sswitch_4
        0x1813a -> :sswitch_3
        0x32c5ab -> :sswitch_2
        0x337a8b -> :sswitch_1
        0x6c995557 -> :sswitch_0
    .end sparse-switch
.end method
