.class final Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityMediaHubVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityMediaHubVodKt;->fetchMHubV2CatalogForType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/VodSource;JIILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "Lcom/gunes/tv/VodItem;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityMediaHubVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityMediaHubVod.kt\ncom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1233:1\n1#2:1234\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/VodItem;",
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
    c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2"
    f = "MainActivityMediaHubVod.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $baseTimestamp:J

.field final synthetic $catalogBaseUrl:Ljava/lang/String;

.field final synthetic $catalogId:Ljava/lang/String;

.field final synthetic $catalogType:Ljava/lang/String;

.field final synthetic $itemType:Ljava/lang/String;

.field final synthetic $maxPages:I

.field final synthetic $offset:I

.field final synthetic $searchQuery:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/gunes/tv/VodSource;JILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/VodSource;",
            "JI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$catalogBaseUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$catalogType:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$catalogId:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$searchQuery:Ljava/lang/String;

    iput p5, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$maxPages:I

    iput-object p6, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$itemType:Ljava/lang/String;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$source:Lcom/gunes/tv/VodSource;

    iput-wide p8, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$baseTimestamp:J

    iput p10, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$offset:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p11}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 12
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

    new-instance v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$catalogBaseUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$catalogType:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$catalogId:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$searchQuery:Ljava/lang/String;

    iget v5, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$maxPages:I

    iget-object v6, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$itemType:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$source:Lcom/gunes/tv/VodSource;

    iget-wide v8, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$baseTimestamp:J

    iget v10, p0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$offset:I

    move-object v11, p2

    invoke-direct/range {v0 .. v11}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/gunes/tv/VodSource;JILkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/VodItem;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 52

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 257
    iget v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->label:I

    if-nez v0, :cond_2c

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 258
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v0

    check-cast v2, Ljava/util/List;

    .line 259
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    move-object v3, v0

    check-cast v3, Ljava/util/Set;

    .line 260
    iget-object v0, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$catalogBaseUrl:Ljava/lang/String;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$catalogType:Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$catalogId:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/catalog/"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".json"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 261
    iget-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$searchQuery:Ljava/lang/String;

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const-string v6, "?"

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz v4, :cond_2

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 262
    :cond_0
    iget-object v4, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$searchQuery:Ljava/lang/String;

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 263
    move-object v9, v0

    check-cast v9, Ljava/lang/CharSequence;

    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v9, v10, v7, v5, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&search="

    goto :goto_0

    :cond_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "?search="

    :goto_0
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_1
    move-object v4, v0

    .line 267
    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    move v9, v7

    .line 270
    :goto_2
    iget v10, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$maxPages:I

    if-ge v9, v10, :cond_2b

    add-int/lit8 v9, v9, 0x1

    .line 272
    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    const-string v10, "0"

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    .line 273
    move-object v10, v4

    check-cast v10, Ljava/lang/CharSequence;

    move-object v11, v6

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11, v7, v5, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "&cursor="

    goto :goto_3

    :cond_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "?cursor="

    :goto_3
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_4

    :cond_4
    move-object v10, v4

    .line 276
    :goto_4
    iget-object v11, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$itemType:Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$source:Lcom/gunes/tv/VodSource;

    iget-wide v13, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$baseTimestamp:J

    iget v15, v1, Lcom/gunes/tv/MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2;->$offset:I

    :try_start_0
    sget-object v16, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 277
    new-instance v5, Lokhttp3/Request$Builder;

    invoke-direct {v5}, Lokhttp3/Request$Builder;-><init>()V

    .line 278
    invoke-virtual {v5, v10}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    .line 279
    const-string v10, "User-Agent"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_d

    :try_start_1
    const-string v7, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36"

    invoke-virtual {v5, v10, v7}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    .line 280
    const-string v7, "Accept"

    const-string v10, "application/json"

    invoke-virtual {v5, v7, v10}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    .line 281
    invoke-virtual {v5}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v5

    .line 283
    invoke-static {}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->access$getMediaHubHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v7

    invoke-virtual {v7, v5}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v5

    invoke-interface {v5}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v5

    check-cast v5, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_c

    :try_start_2
    move-object v7, v5

    check-cast v7, Lokhttp3/Response;

    .line 284
    invoke-virtual {v7}, Lokhttp3/Response;->isSuccessful()Z

    move-result v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    if-nez v10, :cond_5

    :try_start_3
    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    invoke-direct {v0, v7, v8}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 283
    :goto_5
    :try_start_4
    invoke-static {v5, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_c

    move-object/from16 v40, v3

    move-object/from16 v37, v4

    move-object/from16 v38, v6

    move/from16 v41, v9

    const/16 v34, 0x0

    goto/16 :goto_21

    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object/from16 v40, v3

    move-object/from16 v37, v4

    move-object/from16 v38, v6

    :goto_6
    move/from16 v41, v9

    :goto_7
    const/16 v34, 0x0

    goto/16 :goto_24

    .line 285
    :cond_5
    :try_start_5
    invoke-virtual {v7}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    if-eqz v7, :cond_6

    :try_start_6
    invoke-virtual {v7}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v7

    goto :goto_8

    :cond_6
    move-object v7, v8

    :goto_8
    if-nez v7, :cond_7

    const-string v7, ""
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 286
    :cond_7
    :try_start_7
    move-object v10, v7

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_9

    if-eqz v10, :cond_8

    :try_start_8
    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    invoke-direct {v0, v7, v8}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_5

    .line 288
    :cond_8
    :try_start_9
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 289
    const-string v7, "items"

    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    if-nez v7, :cond_9

    :try_start_a
    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    invoke-direct {v0, v7, v8}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_5

    :cond_9
    move-object/from16 v16, v12

    .line 290
    :try_start_b
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v12
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    if-nez v12, :cond_a

    .line 291
    :try_start_c
    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    invoke-direct {v0, v7, v8}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    goto :goto_5

    .line 293
    :cond_a
    :try_start_d
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v8, v17

    check-cast v8, Ljava/util/List;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    move-object/from16 v35, v0

    const/4 v0, 0x0

    :goto_9
    if-ge v0, v12, :cond_26

    .line 295
    :try_start_e
    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_b

    move/from16 v36, v0

    move-object/from16 v40, v3

    move-object/from16 v37, v4

    move-object/from16 v38, v6

    move-object/from16 v39, v7

    :goto_a
    move/from16 v41, v9

    move-object/from16 v18, v11

    move v1, v12

    move-wide v6, v13

    move v0, v15

    move-object/from16 v3, v16

    goto/16 :goto_1d

    :cond_b
    move/from16 v36, v0

    .line 296
    const-string v0, "ids"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    move-object/from16 v37, v4

    .line 297
    const-string/jumbo v4, "tmdb"

    move-object/from16 v38, v6

    const-string v6, "optString(...)"

    if-eqz v0, :cond_e

    :try_start_f
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/CharSequence;

    invoke-static/range {v17 .. v17}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v17
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    if-nez v17, :cond_c

    goto :goto_b

    :cond_c
    const/4 v0, 0x0

    :goto_b
    if-nez v0, :cond_d

    goto :goto_c

    :cond_d
    move-object/from16 v39, v7

    goto :goto_e

    :catchall_1
    move-exception v0

    move-object v1, v0

    move-object/from16 v40, v3

    goto/16 :goto_6

    .line 298
    :cond_e
    :goto_c
    :try_start_10
    const-string v0, "id"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v17, "tmdb:"

    move-object/from16 v39, v7

    move-object/from16 v7, v17

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v0, v7}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_f

    goto :goto_d

    :cond_f
    const/4 v0, 0x0

    :goto_d
    if-nez v0, :cond_10

    goto/16 :goto_1c

    .line 301
    :cond_10
    :goto_e
    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_25

    .line 303
    const-string v7, "name"
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    move-object/from16 v40, v3

    :try_start_11
    const-string/jumbo v3, "\u0130simsiz"

    invoke-virtual {v1, v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 304
    const-string v7, "images"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    if-eqz v7, :cond_11

    move-object/from16 v17, v3

    .line 305
    :try_start_12
    const-string v3, "poster"

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_12

    move-object/from16 v18, v3

    check-cast v18, Ljava/lang/CharSequence;

    invoke-static/range {v18 .. v18}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v18
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_2

    if-nez v18, :cond_12

    move-object/from16 v51, v17

    move-object/from16 v17, v3

    move-object/from16 v3, v16

    move-object/from16 v16, v51

    goto :goto_f

    :catchall_2
    move-exception v0

    move-object v1, v0

    goto/16 :goto_6

    :cond_11
    move-object/from16 v17, v3

    :cond_12
    move-object/from16 v3, v16

    move-object/from16 v16, v17

    const/16 v17, 0x0

    :goto_f
    if-eqz v7, :cond_14

    move-object/from16 v18, v3

    .line 306
    :try_start_13
    const-string v3, "backdrops"

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    if-eqz v3, :cond_15

    move/from16 v41, v9

    const/4 v9, 0x0

    :try_start_14
    invoke-virtual {v3, v9}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_16

    move-object v9, v3

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_13

    goto :goto_10

    :cond_13
    const/4 v3, 0x0

    :goto_10
    if-nez v3, :cond_18

    goto :goto_11

    :cond_14
    move-object/from16 v18, v3

    :cond_15
    move/from16 v41, v9

    :cond_16
    :goto_11
    if-eqz v7, :cond_17

    .line 307
    const-string v3, "backdrop"

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_17

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_17

    goto :goto_12

    :catchall_3
    move-exception v0

    goto/16 :goto_1f

    :cond_17
    const/4 v3, 0x0

    .line 308
    :cond_18
    :goto_12
    const-string v7, "description"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 309
    const-string/jumbo v7, "releaseDate"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 310
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    move-object/from16 v19, v3

    const/4 v3, 0x4

    if-lt v9, v3, :cond_19

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v9, 0x0

    invoke-virtual {v7, v9, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v7, "substring(...)"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v25, v3

    goto :goto_13

    :cond_19
    const/16 v25, 0x0

    .line 312
    :goto_13
    const-string v3, "genres"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 313
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/List;

    if-eqz v3, :cond_1b

    .line 315
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v9

    move/from16 v21, v12

    const/4 v12, 0x0

    :goto_14
    if-ge v12, v9, :cond_1c

    move/from16 v22, v9

    .line 316
    invoke-virtual {v3, v12}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    .line 317
    move-object/from16 v23, v9

    check-cast v23, Ljava/lang/CharSequence;

    invoke-interface/range {v23 .. v23}, Ljava/lang/CharSequence;->length()I

    move-result v23

    if-lez v23, :cond_1a

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1a
    add-int/lit8 v12, v12, 0x1

    move/from16 v9, v22

    goto :goto_14

    :cond_1b
    move/from16 v21, v12

    .line 320
    :cond_1c
    move-object v3, v7

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_3

    const-string v6, "Genel"

    if-nez v3, :cond_1d

    :try_start_15
    move-object/from16 v42, v7

    check-cast v42, Ljava/lang/Iterable;

    const-string v3, ", "

    move-object/from16 v43, v3

    check-cast v43, Ljava/lang/CharSequence;

    const/16 v49, 0x3e

    const/16 v50, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    invoke-static/range {v42 .. v50}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_15

    :cond_1d
    move-object v3, v6

    .line 321
    :goto_15
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_1e

    goto :goto_16

    :cond_1e
    move-object v6, v7

    .line 323
    :goto_16
    const-string/jumbo v7, "ratings"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_20

    move-wide/from16 v22, v13

    const-wide/16 v12, 0x0

    .line 324
    invoke-virtual {v1, v4, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v26

    invoke-static/range {v26 .. v27}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v26

    cmpl-double v4, v26, v12

    if-lez v4, :cond_1f

    goto :goto_17

    :cond_1f
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_21

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    sget-object v1, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    const-string v1, "%.1f"

    invoke-static {v12, v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v7, 0x1

    invoke-static {v4, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "format(...)"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v26, v1

    goto :goto_18

    :cond_20
    move-wide/from16 v22, v13

    :cond_21
    const/16 v26, 0x0

    .line 326
    :goto_18
    invoke-static {v11, v0, v6}, Lcom/gunes/tv/VodStreamIdsKt;->buildMediaHubVodStreamId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 327
    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_19

    :cond_22
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 329
    :goto_19
    new-instance v4, Lcom/gunes/tv/VodItem;

    .line 330
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v13

    move-wide/from16 v6, v22

    .line 339
    const-string v22, "m3u8"

    .line 340
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    add-int/2addr v9, v15

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v12

    add-int/2addr v9, v12

    move-object v12, v3

    move-object/from16 v23, v4

    int-to-long v3, v9

    sub-long v3, v6, v3

    .line 343
    const-string v27, "MediaHub"

    if-nez v19, :cond_23

    move-object/from16 v29, v17

    goto :goto_1a

    :cond_23
    move-object/from16 v29, v19

    .line 346
    :goto_1a
    const-string/jumbo v9, "series"

    invoke-static {v11, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_24

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v19, v1

    const-string/jumbo v1, "tmdb_tv_"

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1b

    :cond_24
    move/from16 v19, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "tmdb_movie_"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1b
    move-object/from16 v30, v0

    const v32, 0x40001

    const/16 v33, 0x0

    move v0, v15

    move/from16 v15, v19

    move-object/from16 v19, v12

    const/4 v12, 0x0

    move/from16 v1, v21

    const/16 v21, 0x0

    const/16 v28, 0x0

    const/16 v31, 0x0

    move-object/from16 v51, v18

    move-object/from16 v18, v11

    move-object/from16 v11, v23

    move-wide/from16 v23, v3

    move-object/from16 v3, v51

    .line 329
    invoke-direct/range {v11 .. v33}, Lcom/gunes/tv/VodItem;-><init>(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 348
    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_3

    goto :goto_1d

    :catchall_4
    move-exception v0

    goto :goto_1e

    :cond_25
    :goto_1c
    move-object/from16 v40, v3

    goto/16 :goto_a

    :goto_1d
    add-int/lit8 v4, v36, 0x1

    move v15, v0

    move v12, v1

    move-object/from16 v16, v3

    move v0, v4

    move-wide v13, v6

    move-object/from16 v11, v18

    move-object/from16 v4, v37

    move-object/from16 v6, v38

    move-object/from16 v7, v39

    move-object/from16 v3, v40

    move/from16 v9, v41

    move-object/from16 v1, p0

    goto/16 :goto_9

    :catchall_5
    move-exception v0

    move-object/from16 v40, v3

    goto :goto_1e

    :catchall_6
    move-exception v0

    move-object/from16 v40, v3

    move-object/from16 v37, v4

    move-object/from16 v38, v6

    :goto_1e
    move/from16 v41, v9

    :goto_1f
    move-object v1, v0

    goto/16 :goto_7

    :cond_26
    move-object/from16 v40, v3

    move-object/from16 v37, v4

    move-object/from16 v38, v6

    move/from16 v41, v9

    .line 351
    :try_start_16
    const-string v0, "nextCursor"

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 352
    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_8

    if-nez v1, :cond_27

    const/16 v34, 0x0

    :try_start_17
    invoke-static/range {v34 .. v34}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_28

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {v35 .. v35}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    goto :goto_20

    :cond_27
    const/16 v34, 0x0

    :cond_28
    const/4 v0, 0x0

    .line 354
    :goto_20
    new-instance v1, Lkotlin/Pair;

    invoke-direct {v1, v8, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_7

    const/4 v3, 0x0

    .line 283
    :try_start_18
    invoke-static {v5, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v0, v1

    .line 276
    :goto_21
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_b

    goto :goto_26

    :catchall_7
    move-exception v0

    goto :goto_23

    :catchall_8
    move-exception v0

    goto :goto_22

    :catchall_9
    move-exception v0

    move-object/from16 v40, v3

    move-object/from16 v37, v4

    move-object/from16 v38, v6

    move/from16 v41, v9

    :goto_22
    const/16 v34, 0x0

    :goto_23
    move-object v1, v0

    .line 283
    :goto_24
    :try_start_19
    throw v1
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_a

    :catchall_a
    move-exception v0

    :try_start_1a
    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_b

    :catchall_b
    move-exception v0

    goto :goto_25

    :catchall_c
    move-exception v0

    move-object/from16 v40, v3

    move-object/from16 v37, v4

    move-object/from16 v38, v6

    move/from16 v41, v9

    const/16 v34, 0x0

    goto :goto_25

    :catchall_d
    move-exception v0

    move-object/from16 v40, v3

    move-object/from16 v37, v4

    move-object/from16 v38, v6

    move/from16 v34, v7

    move/from16 v41, v9

    .line 276
    :goto_25
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 356
    :goto_26
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_29

    const/4 v3, 0x0

    goto :goto_27

    :cond_29
    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_27
    check-cast v0, Lkotlin/Pair;

    .line 358
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 359
    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2b

    .line 360
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_28

    :cond_2a
    move-object v0, v1

    move-object v8, v3

    move/from16 v7, v34

    move-object/from16 v4, v37

    move-object/from16 v6, v38

    move-object/from16 v3, v40

    move/from16 v9, v41

    const/4 v5, 0x2

    move-object/from16 v1, p0

    goto/16 :goto_2

    :cond_2b
    :goto_28
    return-object v2

    .line 257
    :cond_2c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
