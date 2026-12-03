.class final Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMacVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMacVodKt;->streamParseMacVodItems(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$WhenMappings;
    }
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
    value = "SMAP\nMainActivityMacVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityMacVod.kt\ncom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2\n+ 2 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,639:1\n216#2,2:640\n216#2,2:645\n1869#3,2:642\n1#4:644\n*S KotlinDebug\n*F\n+ 1 MainActivityMacVod.kt\ncom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2\n*L\n346#1:640,2\n300#1:645,2\n388#1:642,2\n*E\n"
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
    c = "com.gunes.tv.MainActivityMacVodKt$streamParseMacVodItems$2"
    f = "MainActivityMacVod.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $authedHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $dao:Lcom/gunes/tv/VodDao;

.field final synthetic $existingIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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

.field final synthetic $portalUrl:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $type:Ljava/lang/String;

.field final synthetic $vodType:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$ZmrrhTzqpgsxjMPDNC3mR-OKkfA(ILjava/util/concurrent/atomic/AtomicInteger;ILjava/lang/String;ILjava/util/concurrent/Semaphore;Ljava/lang/String;Ljava/util/Map;Lokhttp3/OkHttpClient;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodDao;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;)V
    .locals 0

    invoke-static/range {p0 .. p18}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->invokeSuspend$lambda$8(ILjava/util/concurrent/atomic/AtomicInteger;ILjava/lang/String;ILjava/util/concurrent/Semaphore;Ljava/lang/String;Ljava/util/Map;Lokhttp3/OkHttpClient;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodDao;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dv2DxQcrjOuvDUBZAkwwojFWyBY(Ljava/util/Map$Entry;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->invokeSuspend$lambda$0(Ljava/util/Map$Entry;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/util/Set;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/VodDao;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$authedHeaders:Ljava/util/Map;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$genreMap:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$portalUrl:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$vodType:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$source:Lcom/gunes/tv/VodSource;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$existingIds:Ljava/util/Set;

    iput-object p8, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$dao:Lcom/gunes/tv/VodDao;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$fetchAndParsePage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lokhttp3/OkHttpClient;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodDao;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;I)Lkotlin/Pair;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lokhttp3/OkHttpClient;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/gunes/tv/VodDao;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/VodSource;",
            "J",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "I)",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    move-object/from16 v9, p1

    move/from16 v12, p14

    .line 298
    const-string v13, "] Sayfa "

    const-string v14, "["

    const-string v15, "MAC_VOD"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?action=get_ordered_list&type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&p="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "&JsHttpRequest=1-xml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 299
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 645
    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 300
    invoke-virtual {v0, v3, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_0

    :cond_0
    const/16 v16, -0x1

    const/16 v17, 0x0

    .line 301
    :try_start_0
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    move-object/from16 v1, p3

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v18
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 305
    invoke-virtual/range {v18 .. v18}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual/range {v18 .. v18}, Lokhttp3/Response;->close()V

    new-instance v0, Lkotlin/Pair;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 306
    :cond_1
    invoke-virtual/range {v18 .. v18}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v19

    if-nez v19, :cond_2

    invoke-virtual/range {v18 .. v18}, Lokhttp3/Response;->close()V

    new-instance v0, Lkotlin/Pair;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 308
    :cond_2
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 311
    new-instance v10, Lcom/google/gson/stream/JsonReader;

    invoke-virtual/range {v19 .. v19}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v1

    invoke-direct {v10, v1}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V

    .line 312
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->beginObject()V

    move/from16 v1, v17

    move v2, v1

    .line 313
    :goto_1
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 314
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "js"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto :goto_1

    .line 315
    :cond_3
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->beginObject()V

    move/from16 v20, v1

    .line 316
    :goto_2
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 317
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v1

    .line 318
    const-string/jumbo v3, "total_items"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->nextInt()I

    move-result v20

    goto :goto_2

    .line 319
    :cond_4
    const-string v3, "data"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    move-object v11, v0

    check-cast v11, Ljava/util/List;

    move-object/from16 v2, p4

    move-object/from16 v1, p7

    move-object/from16 v3, p8

    move-wide/from16 v4, p9

    move-object/from16 v6, p11

    move-object/from16 v7, p12

    move-object/from16 v8, p13

    move-object/from16 v21, v0

    move-object/from16 v0, p6

    invoke-static/range {v0 .. v11}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->invokeSuspend$parseVodItemsFromReader(Ljava/lang/String;Ljava/util/Map;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/lang/String;Lcom/google/gson/stream/JsonReader;Ljava/util/List;)I

    move-result v11

    move v2, v11

    goto :goto_3

    :cond_5
    move-object/from16 v21, v0

    .line 320
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    :goto_3
    move-object/from16 v0, v21

    goto :goto_2

    :cond_6
    move-object/from16 v21, v0

    .line 323
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->endObject()V

    move/from16 v1, v20

    move-object/from16 v0, v21

    goto :goto_1

    :cond_7
    move-object/from16 v21, v0

    .line 325
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->endObject()V

    .line 326
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->close()V

    .line 327
    move-object/from16 v0, v21

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    .line 328
    move-object/from16 v0, v21

    check-cast v0, Ljava/util/List;

    move-object/from16 v3, p5

    invoke-interface {v3, v0}, Lcom/gunes/tv/VodDao;->insertAllItemsSync(Ljava/util/List;)V

    .line 330
    :cond_8
    new-instance v0, Lkotlin/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 335
    invoke-virtual/range {v19 .. v19}, Lokhttp3/ResponseBody;->close()V

    .line 336
    invoke-virtual/range {v18 .. v18}, Lokhttp3/Response;->close()V

    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_4

    :catch_0
    move-exception v0

    .line 332
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " parse hatas\u0131: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    new-instance v0, Lkotlin/Pair;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 335
    invoke-virtual/range {v19 .. v19}, Lokhttp3/ResponseBody;->close()V

    .line 336
    invoke-virtual/range {v18 .. v18}, Lokhttp3/Response;->close()V

    return-object v0

    .line 335
    :goto_4
    invoke-virtual/range {v19 .. v19}, Lokhttp3/ResponseBody;->close()V

    .line 336
    invoke-virtual/range {v18 .. v18}, Lokhttp3/Response;->close()V

    throw v0

    :catch_1
    move-exception v0

    .line 302
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " istek hatas\u0131: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    new-instance v0, Lkotlin/Pair;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private static final invokeSuspend$lambda$0(Ljava/util/Map$Entry;)Ljava/lang/CharSequence;
    .locals 3

    .line 186
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\"\u2192\""

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private static final invokeSuspend$lambda$8(ILjava/util/concurrent/atomic/AtomicInteger;ILjava/lang/String;ILjava/util/concurrent/Semaphore;Ljava/lang/String;Ljava/util/Map;Lokhttp3/OkHttpClient;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodDao;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;)V
    .locals 18

    move/from16 v15, p2

    .line 440
    const-string v0, "/"

    .line 0
    const-string v1, "["

    move/from16 v14, p0

    move-object/from16 v2, p7

    move-object/from16 v3, p8

    move-object/from16 v4, p9

    move-object/from16 v5, p10

    move-object/from16 v6, p11

    move-object/from16 v7, p12

    move-object/from16 v8, p13

    move-wide/from16 v9, p14

    move-object/from16 v11, p16

    move-object/from16 v12, p17

    move-object/from16 v13, p18

    move-object/from16 v17, v0

    move-object/from16 v16, v1

    move-object/from16 v1, p3

    move-object/from16 v0, p6

    .line 441
    :try_start_0
    invoke-static/range {v0 .. v14}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->invokeSuspend$fetchAndParsePage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lokhttp3/OkHttpClient;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodDao;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;I)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-lez v0, :cond_1

    move-object/from16 v1, p1

    .line 443
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    move-result v0

    .line 444
    rem-int/lit8 v1, v14, 0x32

    if-eqz v1, :cond_0

    if-ne v14, v15, :cond_1

    .line 445
    :cond_0
    const-string v1, "MAC_VOD"

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v16

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v3, p3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] Sayfa "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v3, v17

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " OK. Toplam: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, p4

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 449
    :cond_1
    invoke-virtual/range {p5 .. p5}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual/range {p5 .. p5}, Ljava/util/concurrent/Semaphore;->release()V

    throw v0
.end method

.method private static final invokeSuspend$parseVodItemsFromReader(Ljava/lang/String;Ljava/util/Map;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/lang/String;Lcom/google/gson/stream/JsonReader;Ljava/util/List;)I
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/gunes/tv/VodSource;",
            "J",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Ljava/lang/String;",
            "Lcom/google/gson/stream/JsonReader;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodItem;",
            ">;)I"
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v0, p8

    .line 195
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->beginArray()V

    const/4 v2, 0x0

    .line 196
    :goto_0
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    .line 199
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->beginObject()V

    const-string v3, ""

    move-object v4, v3

    move-object v5, v4

    move-object v6, v5

    move-object v8, v6

    move-object v9, v8

    move-object v10, v9

    move-object v11, v10

    .line 200
    :goto_1
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v12

    const/4 v13, 0x1

    if-eqz v12, :cond_2b

    .line 201
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_2a

    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v15

    const-string v1, "nextString(...)"

    const/4 v14, 0x3

    const/16 v17, -0x1

    sparse-switch v15, :sswitch_data_0

    goto/16 :goto_8

    :sswitch_0
    const-string v15, "genre_id"

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_0

    goto/16 :goto_8

    .line 227
    :cond_0
    move-object v12, v8

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 228
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;

    move-result-object v8

    if-nez v8, :cond_1

    goto :goto_2

    :cond_1
    sget-object v12, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v8}, Lcom/google/gson/stream/JsonToken;->ordinal()I

    move-result v8

    aget v17, v12, v8

    :goto_2
    move/from16 v8, v17

    if-eq v8, v13, :cond_4

    const/4 v12, 0x2

    if-eq v8, v12, :cond_3

    if-eq v8, v14, :cond_2

    .line 232
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto :goto_3

    .line 231
    :cond_2
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->nextNull()V

    :goto_3
    move-object v8, v3

    goto :goto_1

    .line 230
    :cond_3
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->nextInt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_4
    move-object v8, v1

    goto :goto_1

    .line 229
    :cond_4
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 234
    :cond_5
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto :goto_1

    .line 201
    :sswitch_1
    const-string v15, "category_id"

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_6

    goto/16 :goto_8

    .line 217
    :cond_6
    move-object v12, v8

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_b

    .line 218
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;

    move-result-object v8

    if-nez v8, :cond_7

    goto :goto_5

    :cond_7
    sget-object v12, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v8}, Lcom/google/gson/stream/JsonToken;->ordinal()I

    move-result v8

    aget v17, v12, v8

    :goto_5
    move/from16 v8, v17

    if-eq v8, v13, :cond_a

    const/4 v12, 0x2

    if-eq v8, v12, :cond_9

    if-eq v8, v14, :cond_8

    .line 222
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto :goto_3

    .line 221
    :cond_8
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->nextNull()V

    goto :goto_3

    .line 220
    :cond_9
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->nextInt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 219
    :cond_a
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 224
    :cond_b
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_1

    .line 201
    :sswitch_2
    const-string v1, "o_cmd"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    goto/16 :goto_8

    .line 205
    :cond_c
    move-object v1, v6

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-static/range {p10 .. p10}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_d

    move-object v1, v3

    :cond_d
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_1

    :cond_e
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_1

    .line 201
    :sswitch_3
    const-string v1, "plot"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_8

    .line 209
    :cond_f
    move-object v1, v9

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-static/range {p10 .. p10}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_10

    move-object v1, v3

    :cond_10
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    goto/16 :goto_1

    :cond_11
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_1

    .line 201
    :sswitch_4
    const-string v1, "name"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto/16 :goto_8

    .line 203
    :cond_12
    invoke-static/range {p10 .. p10}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_13

    move-object v1, v3

    :cond_13
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_1

    .line 201
    :sswitch_5
    const-string v1, "pic"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_8

    .line 207
    :cond_14
    move-object v1, v11

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-static/range {p10 .. p10}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_15

    :goto_6
    move-object v11, v3

    goto/16 :goto_1

    :cond_15
    move-object v11, v1

    goto/16 :goto_1

    :cond_16
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_1

    .line 201
    :sswitch_6
    const-string v1, "cmd"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    goto/16 :goto_8

    .line 204
    :cond_17
    invoke-static/range {p10 .. p10}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_18

    move-object v1, v3

    :cond_18
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_1

    .line 201
    :sswitch_7
    const-string v1, "id"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    goto/16 :goto_8

    .line 202
    :cond_19
    invoke-static/range {p10 .. p10}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1a

    move-object v4, v3

    goto/16 :goto_1

    :cond_1a
    move-object v4, v1

    goto/16 :goto_1

    .line 201
    :sswitch_8
    const-string/jumbo v1, "screenshot_uri"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    goto/16 :goto_8

    .line 206
    :cond_1b
    move-object v1, v11

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-static/range {p10 .. p10}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_15

    goto :goto_6

    :cond_1c
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_1

    .line 201
    :sswitch_9
    const-string v1, "genres_str"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    goto/16 :goto_8

    .line 211
    :cond_1d
    move-object v1, v10

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 212
    invoke-static/range {p10 .. p10}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1e

    move-object v1, v3

    :cond_1e
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Ljava/lang/CharSequence;

    .line 213
    const-string v1, ","

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v13

    const/16 v16, 0x6

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1f

    .line 212
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1f

    move-object v10, v1

    goto/16 :goto_1

    :cond_1f
    move-object v10, v3

    goto/16 :goto_1

    .line 214
    :cond_20
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_1

    .line 201
    :sswitch_a
    const-string v1, "description"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    goto/16 :goto_8

    .line 208
    :cond_21
    move-object v1, v9

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-static/range {p10 .. p10}, Lcom/gunes/tv/MainActivityMacStbKt;->nextStringOrNull(Lcom/google/gson/stream/JsonReader;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_22

    move-object v1, v3

    :cond_22
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    goto/16 :goto_1

    :cond_23
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_1

    .line 201
    :sswitch_b
    const-string/jumbo v15, "tv_genre_id"

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_24

    goto :goto_8

    .line 237
    :cond_24
    move-object v12, v8

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_29

    .line 238
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;

    move-result-object v8

    if-nez v8, :cond_25

    goto :goto_7

    :cond_25
    sget-object v12, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v8}, Lcom/google/gson/stream/JsonToken;->ordinal()I

    move-result v8

    aget v17, v12, v8

    :goto_7
    move/from16 v8, v17

    if-eq v8, v13, :cond_28

    const/4 v12, 0x2

    if-eq v8, v12, :cond_27

    if-eq v8, v14, :cond_26

    .line 242
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_3

    .line 241
    :cond_26
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->nextNull()V

    goto/16 :goto_3

    .line 240
    :cond_27
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->nextInt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_4

    .line 239
    :cond_28
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 244
    :cond_29
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_1

    .line 246
    :cond_2a
    :goto_8
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto/16 :goto_1

    .line 249
    :cond_2b
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->endObject()V

    .line 251
    move-object v1, v4

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_38

    move-object v1, v5

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2c

    goto/16 :goto_10

    .line 252
    :cond_2c
    move-object v1, v6

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string/jumbo v12, "series"

    if-eqz v3, :cond_2d

    invoke-static {v7, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    .line 255
    :cond_2d
    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v14, "http"

    const/4 v15, 0x0

    if-eqz v3, :cond_2e

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "mac_series:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_9

    .line 256
    :cond_2e
    const-string v3, "ffmpeg "

    move-object/from16 v18, v1

    const/4 v1, 0x0

    const/4 v13, 0x2

    invoke-static {v6, v3, v1, v13, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_2f

    invoke-static {v6, v3, v15, v13, v15}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v1, v3

    goto :goto_9

    .line 257
    :cond_2f
    invoke-static {v6, v14, v1, v13, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-static/range {v18 .. v18}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_9

    .line 258
    :cond_30
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "mac_cmd:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 260
    :goto_9
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_38

    const/4 v3, 0x0

    const/4 v13, 0x2

    .line 262
    invoke-static {v11, v14, v3, v13, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_31

    move-object v6, v11

    goto :goto_a

    :cond_31
    move-object v6, v15

    :goto_a
    move-object/from16 v11, p1

    .line 263
    invoke-interface {v11, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    if-nez v13, :cond_35

    .line 264
    move-object v13, v10

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_32

    move-object v13, v15

    :cond_32
    check-cast v13, Ljava/lang/String;

    if-nez v13, :cond_35

    .line 266
    iget-boolean v13, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v13, :cond_33

    move-object v13, v8

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_33

    .line 267
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "["

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v14, p9

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] genreId=\'"

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "\' genreMap\'te bulunamad\u0131! genres_str=\'"

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "\'"

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v8, "MAC_VOD"

    invoke-static {v8, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x1

    .line 268
    iput-boolean v3, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    goto :goto_b

    :cond_33
    move-object/from16 v14, p9

    .line 270
    :goto_b
    invoke-static {v7, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    const-string v3, "Diziler"

    goto :goto_c

    :cond_34
    const-string v3, "Filmler"

    :goto_c
    move-object v13, v3

    goto :goto_d

    :cond_35
    move-object/from16 v14, p9

    .line 272
    :goto_d
    invoke-static {v13}, Lcom/gunes/tv/VodStreamIdsKt;->normalizeVodCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 273
    invoke-static {v7, v4, v8}, Lcom/gunes/tv/VodStreamIdsKt;->buildMacVodStreamId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 274
    invoke-static {v4}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_36

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_e

    :cond_36
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    .line 277
    :goto_e
    invoke-virtual/range {p3 .. p3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v10

    .line 284
    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_37

    goto :goto_f

    :cond_37
    move-object v15, v9

    :goto_f
    move-object v9, v15

    check-cast v9, Ljava/lang/String;

    int-to-long v12, v2

    add-long v12, p4, v12

    .line 276
    new-instance v0, Lcom/gunes/tv/VodItem;

    move v15, v2

    move v2, v10

    move-object v10, v1

    const/4 v1, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    move/from16 v16, v15

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const v21, 0x7b001

    const/16 v22, 0x0

    move/from16 v23, v16

    const/16 v24, 0x0

    move-object/from16 v16, p6

    invoke-direct/range {v0 .. v22}, Lcom/gunes/tv/VodItem;-><init>(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v1, v0

    move-object/from16 v0, p11

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p7

    .line 290
    invoke-interface {v1, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v2, v23, 0x1

    move-object/from16 v7, p0

    move-object/from16 v0, p8

    goto/16 :goto_0

    :cond_38
    :goto_10
    move-object/from16 v1, p7

    move-object/from16 v0, p11

    move/from16 v23, v2

    const/16 v24, 0x0

    move-object/from16 v7, p0

    move-object/from16 v0, p8

    move/from16 v2, v23

    goto/16 :goto_0

    :cond_39
    move/from16 v23, v2

    .line 293
    invoke-virtual/range {p10 .. p10}, Lcom/google/gson/stream/JsonReader;->endArray()V

    return v23

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7c86558c -> :sswitch_b
        -0x66ca7c04 -> :sswitch_a
        -0x5351133e -> :sswitch_9
        -0x1f52a8ed -> :sswitch_8
        0xd1b -> :sswitch_7
        0x1813a -> :sswitch_6
        0x1b18a -> :sswitch_5
        0x337a8b -> :sswitch_4
        0x348ce1 -> :sswitch_3
        0x648e16a -> :sswitch_2
        0x5ba8abfc -> :sswitch_1
        0x6c995557 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$authedHeaders:Ljava/util/Map;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$genreMap:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$portalUrl:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$vodType:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$existingIds:Ljava/util/Set;

    iget-object v8, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$dao:Lcom/gunes/tv/VodDao;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;-><init>(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/util/Set;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->L$0:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 175
    iget v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->label:I

    if-nez v0, :cond_18

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 176
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$authedHeaders:Ljava/util/Map;

    const-string v2, "Cookie"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    move-object v8, v0

    .line 177
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 180
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    const-wide/16 v2, 0xa

    .line 181
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v5}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v2, 0x3c

    .line 182
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v5}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 183
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v14

    .line 185
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$genreMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const/4 v15, 0x5

    const-string v2, "["

    const-string v3, "MAC_VOD"

    if-nez v0, :cond_1

    .line 186
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$genreMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0, v15}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Ljava/lang/Iterable;

    new-instance v22, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda0;

    invoke-direct/range {v22 .. v22}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda0;-><init>()V

    const/16 v23, 0x1f

    const/16 v24, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v16 .. v24}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 187
    iget-object v5, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "] genreMap \u00f6rnek: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 189
    :cond_1
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] genreMap BO\u015e \u2014 genres_str fallback kullan\u0131lacak"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    :goto_0
    new-instance v10, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v10}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 341
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$portalUrl:Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "?action=get_all_channels&type="

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&JsHttpRequest=1-xml"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 342
    iget-object v5, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "] Bulk deneniyor: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v5, 0x4

    const/16 v16, -0x1

    .line 345
    :try_start_0
    new-instance v9, Lokhttp3/Request$Builder;

    invoke-direct {v9}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v9, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$authedHeaders:Ljava/util/Map;

    .line 640
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 346
    invoke-virtual {v0, v12, v11}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_1

    .line 347
    :cond_2
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 348
    invoke-virtual {v14, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v17

    .line 349
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->code()I

    move-result v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] Bulk HTTP "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->close()V

    :goto_2
    move-object v15, v3

    move/from16 p1, v5

    move-object/from16 v19, v14

    move-object v14, v2

    goto/16 :goto_12

    .line 352
    :cond_3
    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v18

    if-nez v18, :cond_4

    .line 353
    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_9

    goto :goto_2

    .line 356
    :cond_4
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    const/16 v9, 0x1388

    invoke-direct {v0, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 357
    new-instance v12, Lcom/google/gson/stream/JsonReader;

    invoke-virtual/range {v18 .. v18}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v9

    invoke-direct {v12, v9}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V

    .line 359
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;

    move-result-object v9

    if-nez v9, :cond_5

    move/from16 v9, v16

    goto :goto_3

    :cond_5
    sget-object v11, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v9}, Lcom/google/gson/stream/JsonToken;->ordinal()I

    move-result v9

    aget v9, v11, v9

    :goto_3
    if-eq v9, v5, :cond_e

    if-eq v9, v15, :cond_6

    move-object v15, v3

    move/from16 p1, v5

    move-object/from16 v19, v14

    move/from16 v9, v16

    move-object v14, v2

    goto/16 :goto_d

    .line 364
    :cond_6
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->beginObject()V

    move/from16 v9, v16

    .line 365
    :goto_4
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_d

    .line 366
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v11

    const-string v13, "js"

    invoke-static {v11, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7

    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto :goto_4

    .line 367
    :cond_7
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;

    move-result-object v11

    if-nez v11, :cond_8

    move/from16 v11, v16

    goto :goto_5

    :cond_8
    sget-object v13, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v11}, Lcom/google/gson/stream/JsonToken;->ordinal()I

    move-result v11

    aget v11, v13, v11

    :goto_5
    if-eq v11, v5, :cond_c

    if-eq v11, v15, :cond_9

    .line 379
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    goto :goto_4

    .line 372
    :cond_9
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->beginObject()V

    .line 373
    :goto_6
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_b

    .line 374
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v11

    const-string v13, "data"

    invoke-static {v11, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_7
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    if-eqz v11, :cond_a

    move-object v11, v2

    :try_start_2
    iget-object v2, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$vodType:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    move-object v9, v3

    :try_start_3
    iget-object v3, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$genreMap:Ljava/util/Map;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    move v13, v5

    :try_start_4
    iget-object v5, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$source:Lcom/gunes/tv/VodSource;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move-object/from16 v19, v9

    :try_start_5
    iget-object v9, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$existingIds:Ljava/util/Set;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    move-object/from16 v20, v11

    :try_start_6
    iget-object v11, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move/from16 v21, v13

    :try_start_7
    move-object v13, v0

    check-cast v13, Ljava/util/List;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-object/from16 v15, v19

    move/from16 p1, v21

    move-object/from16 v19, v14

    move-object/from16 v14, v20

    :try_start_8
    invoke-static/range {v2 .. v13}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->invokeSuspend$parseVodItemsFromReader(Ljava/lang/String;Ljava/util/Map;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/lang/String;Lcom/google/gson/stream/JsonReader;Ljava/util/List;)I

    move-result v9

    goto/16 :goto_b

    :catchall_0
    move-exception v0

    move-object/from16 v15, v19

    move/from16 p1, v21

    goto :goto_7

    :catch_0
    move-exception v0

    move-object/from16 v15, v19

    move/from16 p1, v21

    goto :goto_8

    :catchall_1
    move-exception v0

    move/from16 p1, v13

    move-object/from16 v15, v19

    :goto_7
    move-object/from16 v19, v14

    move-object/from16 v14, v20

    goto/16 :goto_10

    :catch_1
    move-exception v0

    move/from16 p1, v13

    move-object/from16 v15, v19

    :goto_8
    move-object/from16 v19, v14

    move-object/from16 v14, v20

    goto/16 :goto_f

    :catchall_2
    move-exception v0

    move/from16 p1, v13

    move-object/from16 v15, v19

    goto :goto_9

    :catch_2
    move-exception v0

    move/from16 p1, v13

    move-object/from16 v15, v19

    goto :goto_a

    :catchall_3
    move-exception v0

    move-object v15, v9

    move/from16 p1, v13

    goto :goto_9

    :catch_3
    move-exception v0

    move-object v15, v9

    move/from16 p1, v13

    goto :goto_a

    :catchall_4
    move-exception v0

    move/from16 p1, v5

    move-object v15, v9

    goto :goto_9

    :catch_4
    move-exception v0

    move/from16 p1, v5

    move-object v15, v9

    goto :goto_a

    :catchall_5
    move-exception v0

    move-object v15, v3

    move/from16 p1, v5

    :goto_9
    move-object/from16 v19, v14

    move-object v14, v11

    goto/16 :goto_10

    :catch_5
    move-exception v0

    move-object v15, v3

    move/from16 p1, v5

    :goto_a
    move-object/from16 v19, v14

    move-object v14, v11

    goto/16 :goto_f

    :cond_a
    move-object v15, v3

    move/from16 p1, v5

    move-object/from16 v19, v14

    move-object v14, v2

    .line 375
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->skipValue()V

    :goto_b
    move/from16 v5, p1

    move-object v2, v14

    move-object v3, v15

    move-object/from16 v14, v19

    const/4 v15, 0x5

    goto/16 :goto_6

    :cond_b
    move-object v15, v3

    move/from16 p1, v5

    move-object/from16 v19, v14

    move-object v14, v2

    .line 377
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->endObject()V

    :goto_c
    move/from16 v5, p1

    move-object v2, v14

    move-object v3, v15

    move-object/from16 v14, v19

    const/4 v15, 0x5

    goto/16 :goto_4

    :cond_c
    move-object v15, v3

    move/from16 p1, v5

    move-object/from16 v19, v14

    move-object v14, v2

    .line 369
    iget-object v2, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$vodType:Ljava/lang/String;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$genreMap:Ljava/util/Map;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$existingIds:Ljava/util/Set;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    move-object v13, v0

    check-cast v13, Ljava/util/List;

    invoke-static/range {v2 .. v13}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->invokeSuspend$parseVodItemsFromReader(Ljava/lang/String;Ljava/util/Map;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/lang/String;Lcom/google/gson/stream/JsonReader;Ljava/util/List;)I

    move-result v9

    goto :goto_c

    :cond_d
    move-object v15, v3

    move/from16 p1, v5

    move-object/from16 v19, v14

    move-object v14, v2

    .line 382
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->endObject()V

    goto :goto_d

    :cond_e
    move-object v15, v3

    move/from16 p1, v5

    move-object/from16 v19, v14

    move-object v14, v2

    .line 361
    iget-object v2, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$vodType:Ljava/lang/String;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$genreMap:Ljava/util/Map;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$existingIds:Ljava/util/Set;

    iget-object v11, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    move-object v13, v0

    check-cast v13, Ljava/util/List;

    invoke-static/range {v2 .. v13}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->invokeSuspend$parseVodItemsFromReader(Ljava/lang/String;Ljava/util/Map;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/lang/String;Lcom/google/gson/stream/JsonReader;Ljava/util/List;)I

    move-result v9

    .line 386
    :goto_d
    invoke-virtual {v12}, Lcom/google/gson/stream/JsonReader;->close()V

    .line 387
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f

    .line 388
    check-cast v0, Ljava/lang/Iterable;

    const/16 v2, 0x1f4

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    iget-object v2, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$dao:Lcom/gunes/tv/VodDao;

    .line 642
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 388
    invoke-interface {v2, v3}, Lcom/gunes/tv/VodDao;->insertAllItemsSync(Ljava/util/List;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    goto :goto_e

    .line 395
    :cond_f
    :try_start_9
    invoke-virtual/range {v18 .. v18}, Lokhttp3/ResponseBody;->close()V

    .line 396
    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_8

    move/from16 v16, v9

    goto/16 :goto_12

    :catch_6
    move-exception v0

    goto :goto_f

    :catchall_6
    move-exception v0

    move-object v15, v3

    move/from16 p1, v5

    move-object/from16 v19, v14

    move-object v14, v2

    goto :goto_10

    :catch_7
    move-exception v0

    move-object v15, v3

    move/from16 p1, v5

    move-object/from16 v19, v14

    move-object v14, v2

    .line 392
    :goto_f
    :try_start_a
    iget-object v2, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] Bulk parse hatas\u0131: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 395
    :try_start_b
    invoke-virtual/range {v18 .. v18}, Lokhttp3/ResponseBody;->close()V

    .line 396
    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->close()V

    goto :goto_12

    :catchall_7
    move-exception v0

    .line 395
    :goto_10
    invoke-virtual/range {v18 .. v18}, Lokhttp3/ResponseBody;->close()V

    .line 396
    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->close()V

    throw v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_8

    :catch_8
    move-exception v0

    goto :goto_11

    :catch_9
    move-exception v0

    move-object v15, v3

    move/from16 p1, v5

    move-object/from16 v19, v14

    move-object v14, v2

    .line 401
    :goto_11
    iget-object v2, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] Bulk istek hatas\u0131: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_12
    move/from16 v0, v16

    const/4 v2, 0x1

    if-lez v0, :cond_10

    .line 407
    iget-object v3, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] Bulk ba\u015far\u0131l\u0131: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " i\u00e7erik tek seferde al\u0131nd\u0131."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move/from16 p1, v2

    move-object v11, v14

    goto/16 :goto_15

    .line 410
    :cond_10
    iget-object v3, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] Bulk ba\u015far\u0131s\u0131z (sonu\u00e7="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "), sayfalama ile devam ediliyor..."

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v2

    .line 412
    iget-object v2, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$portalUrl:Ljava/lang/String;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    move-object v12, v4

    iget-object v4, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$authedHeaders:Ljava/util/Map;

    move-wide/from16 v17, v6

    iget-object v7, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$dao:Lcom/gunes/tv/VodDao;

    move-object v13, v8

    iget-object v8, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$vodType:Ljava/lang/String;

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$genreMap:Ljava/util/Map;

    move-object/from16 v21, v10

    iget-object v10, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$source:Lcom/gunes/tv/VodSource;

    move-object/from16 v20, v14

    iget-object v14, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$existingIds:Ljava/util/Set;

    const/16 v16, 0x1

    move-object v6, v12

    move-object/from16 v26, v15

    move-wide/from16 v11, v17

    move-object/from16 v5, v19

    move-object/from16 v25, v20

    move-object/from16 v15, v21

    invoke-static/range {v2 .. v16}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->invokeSuspend$fetchAndParsePage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lokhttp3/OkHttpClient;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodDao;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;I)Lkotlin/Pair;

    move-result-object v2

    move-object v4, v6

    move-wide v6, v11

    move-object v8, v13

    move-object v10, v15

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-lez v3, :cond_17

    if-gtz v2, :cond_11

    goto/16 :goto_16

    .line 418
    :cond_11
    iget-object v5, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    move-object/from16 v11, v25

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "] Sayfa 1 OK: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " item, toplam: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v9, v26

    invoke-static {v9, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int v5, v2, v3

    sub-int/2addr v5, v0

    .line 421
    div-int/2addr v5, v3

    .line 422
    iget-object v12, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "] Ger\u00e7ek sayfa boyutu: "

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", toplam sayfa: "

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v12, 0x2710

    .line 425
    invoke-static {v5, v12}, Ljava/lang/Math;->min(II)I

    move-result v13

    if-le v5, v12, :cond_12

    .line 427
    iget-object v12, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "] "

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " sayfa var ama max 10000 \u00e7ekilecek"

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    if-le v13, v0, :cond_16

    .line 432
    invoke-static/range {p1 .. p1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v5

    move-object/from16 v20, v11

    move-object/from16 v11, v19

    move-object/from16 v19, v8

    .line 433
    new-instance v8, Ljava/util/concurrent/Semaphore;

    move/from16 v12, p1

    invoke-direct {v8, v12}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    move-object v12, v4

    .line 434
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 435
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v13}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v14, 0x2

    if-gt v14, v13, :cond_13

    .line 438
    :goto_13
    invoke-virtual {v8}, Ljava/util/concurrent/Semaphore;->acquire()V

    move-wide/from16 v17, v6

    .line 439
    iget-object v6, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    move-object v15, v9

    iget-object v9, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$portalUrl:Ljava/lang/String;

    move-object/from16 v21, v10

    iget-object v10, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$authedHeaders:Ljava/util/Map;

    move-object v7, v5

    move v5, v13

    iget-object v13, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$dao:Lcom/gunes/tv/VodDao;

    move-object/from16 v16, v3

    move v3, v14

    iget-object v14, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$vodType:Ljava/lang/String;

    move-object/from16 v26, v15

    iget-object v15, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$genreMap:Ljava/util/Map;

    move/from16 p1, v0

    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$source:Lcom/gunes/tv/VodSource;

    move-object/from16 v22, v0

    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$existingIds:Ljava/util/Set;

    move-object/from16 v23, v7

    move v7, v2

    new-instance v2, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;

    move-object/from16 v1, v16

    move-object/from16 v27, v20

    move-object/from16 v16, v22

    move-object/from16 v28, v26

    move-object/from16 v20, v0

    move-object/from16 v0, v23

    invoke-direct/range {v2 .. v21}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;-><init>(ILjava/util/concurrent/atomic/AtomicInteger;ILjava/lang/String;ILjava/util/concurrent/Semaphore;Ljava/lang/String;Ljava/util/Map;Lokhttp3/OkHttpClient;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodDao;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;)V

    move v14, v3

    move-object v9, v4

    move-object v3, v8

    move-object v4, v12

    move-object/from16 v8, v19

    move-object/from16 v10, v21

    move-object/from16 v19, v11

    move-object v11, v2

    move v2, v7

    move-wide/from16 v6, v17

    invoke-interface {v0, v11}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v11

    .line 452
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eq v14, v5, :cond_14

    add-int/lit8 v14, v14, 0x1

    move-object v12, v4

    move v13, v5

    move-object v4, v9

    move-object/from16 v11, v19

    move-object/from16 v20, v27

    move-object/from16 v9, v28

    move-object v5, v0

    move-object/from16 v19, v8

    move/from16 v0, p1

    move-object v8, v3

    move-object v3, v1

    move-object/from16 v1, p0

    goto :goto_13

    :cond_13
    move/from16 p1, v0

    move-object v1, v3

    move-object v0, v5

    move-object/from16 v28, v9

    move-object/from16 v27, v20

    move-object v9, v4

    .line 455
    :cond_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/32 v5, 0x15f90

    add-long/2addr v3, v5

    .line 456
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-string v5, "iterator(...)"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    const-string v6, "next(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/util/concurrent/Future;

    .line 457
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long v6, v3, v6

    const-wide/16 v10, 0x0

    cmp-long v8, v6, v10

    if-lez v8, :cond_15

    .line 459
    :try_start_c
    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v5, v6, v7, v8}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_a

    goto :goto_14

    .line 462
    :catch_a
    :cond_15
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    move-object/from16 v1, p0

    .line 463
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    move-object/from16 v11, v27

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] Sayfalama tamamland\u0131. Toplam: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v15, v28

    invoke-static {v15, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_15

    :cond_16
    move/from16 p1, v0

    move-object v15, v9

    .line 467
    :goto_15
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] \u0130\u00e7erik \u00e7ekme tamamland\u0131. anySuccess=true"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_17
    :goto_16
    move-object/from16 v11, v25

    move-object/from16 v15, v26

    .line 414
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$type:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] \u0130lk sayfa bo\u015f veya hatal\u0131. firstPageItems="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", totalItems="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 415
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 175
    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
