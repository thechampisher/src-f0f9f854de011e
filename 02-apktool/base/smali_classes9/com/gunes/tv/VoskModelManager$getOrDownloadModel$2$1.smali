.class final Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AiSubtitleProviderClients.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VoskModelManager;->getOrDownloadModel(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lorg/vosk/Model;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAiSubtitleProviderClients.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiSubtitleProviderClients.kt\ncom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1168:1\n1#2:1169\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lorg/vosk/Model;",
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
    c = "com.gunes.tv.VoskModelManager$getOrDownloadModel$2$1"
    f = "AiSubtitleProviderClients.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $onProgress:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $resolved:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$resolved:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$onProgress:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;

    iget-object v1, p0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$resolved:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$onProgress:Lkotlin/jvm/functions/Function1;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;-><init>(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lorg/vosk/Model;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v1, p0

    const-string v0, "Ses modeli indirilemedi (HTTP "

    iget-object v2, v1, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 290
    iget v2, v1, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->label:I

    if-nez v2, :cond_c

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 291
    new-instance v2, Ljava/io/File;

    iget-object v3, v1, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "ai_vosk_models"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 292
    new-instance v3, Ljava/io/File;

    iget-object v4, v1, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$resolved:Ljava/lang/String;

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 293
    sget-object v4, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    invoke-static {v4, v3}, Lcom/gunes/tv/VoskModelManager;->access$findValidExtractedModelRoot(Lcom/gunes/tv/VoskModelManager;Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_a

    .line 296
    invoke-static {}, Lcom/gunes/tv/VoskModelManager;->access$getMODEL_URLS$p()Ljava/util/Map;

    move-result-object v4

    iget-object v6, v1, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$resolved:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_0

    invoke-static {}, Lcom/gunes/tv/VoskModelManager;->access$getMODEL_URLS$p()Ljava/util/Map;

    move-result-object v4

    const-string v6, "en"

    invoke-static {v4, v6}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 297
    :cond_0
    sget-object v6, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v7, v1, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$resolved:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lcom/gunes/tv/AiSubtitleSettingsManager;->findSourceLanguageOption(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getNativeName()Ljava/lang/String;

    move-result-object v6

    .line 298
    iget-object v7, v1, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$onProgress:Lkotlin/jvm/functions/Function1;

    if-eqz v7, :cond_1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "\ud83d\udce5 \u00dccretsiz AI ses paketi indiriliyor ("

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "): %0..."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    :cond_1
    invoke-static {v3}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 301
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 302
    new-instance v7, Ljava/io/File;

    iget-object v8, v1, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$resolved:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "temp_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ".zip"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v2, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 305
    :try_start_0
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v2, v4}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v2

    .line 306
    sget-object v4, Lcom/gunes/tv/AiSubtitleHttpClient;->INSTANCE:Lcom/gunes/tv/AiSubtitleHttpClient;

    invoke-virtual {v4}, Lcom/gunes/tv/AiSubtitleHttpClient;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v4

    invoke-virtual {v4, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v2

    invoke-interface {v2}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v2

    check-cast v2, Ljava/io/Closeable;

    iget-object v4, v1, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$onProgress:Lkotlin/jvm/functions/Function1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_e

    :try_start_1
    move-object v8, v2

    check-cast v8, Lokhttp3/Response;

    .line 307
    invoke-virtual {v8}, Lokhttp3/Response;->isSuccessful()Z

    move-result v9

    if-eqz v9, :cond_9

    .line 310
    invoke-virtual {v8}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 311
    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v8

    .line 315
    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_b

    :try_start_2
    move-object v0, v10

    check-cast v0, Ljava/io/InputStream;

    .line 316
    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v11, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    :try_start_3
    move-object v12, v11

    check-cast v12, Ljava/io/FileOutputStream;

    const v13, 0x8000

    .line 317
    new-array v13, v13, [B

    const/16 v16, -0x1

    move/from16 v14, v16

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    .line 319
    :goto_0
    invoke-virtual {v0, v13}, Ljava/io/InputStream;->read([B)I

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    if-lez v5, :cond_5

    move-object/from16 v19, v0

    const/4 v0, 0x0

    .line 321
    :try_start_4
    invoke-virtual {v12, v13, v0, v5}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v0, v5

    add-long/2addr v0, v15

    cmp-long v5, v8, v17

    if-lez v5, :cond_4

    const-wide/16 v15, 0x64

    mul-long/2addr v15, v0

    move-object v5, v12

    move-object/from16 v20, v13

    .line 324
    div-long v12, v15, v8

    long-to-int v12, v12

    const/16 v13, 0x64

    const/4 v15, 0x0

    invoke-static {v12, v15, v13}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v12

    if-eq v12, v14, :cond_3

    .line 325
    rem-int/lit8 v13, v12, 0x4

    if-nez v13, :cond_3

    long-to-double v13, v0

    const-wide/high16 v15, 0x4130000000000000L    # 1048576.0

    div-double/2addr v13, v15

    move-wide/from16 v21, v0

    long-to-double v0, v8

    div-double/2addr v0, v15

    if-eqz v4, :cond_2

    .line 330
    sget-object v15, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    .line 331
    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-wide/from16 v23, v0

    .line 332
    const-string/jumbo v0, "\ud83d\udce5 AI ses paketi (%s): %%%d (%.1f / %.1f MB)"

    .line 334
    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    .line 335
    invoke-static {v13, v14}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v13

    .line 336
    invoke-static/range {v23 .. v24}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v14

    filled-new-array {v6, v1, v13, v14}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v13, 0x4

    .line 330
    invoke-static {v1, v13}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v15, v0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 329
    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    move-object/from16 v1, p0

    move v14, v12

    move-object/from16 v0, v19

    move-object/from16 v13, v20

    move-wide/from16 v15, v21

    move-object v12, v5

    goto :goto_0

    :cond_3
    move-wide/from16 v21, v0

    goto :goto_1

    :cond_4
    move-wide/from16 v21, v0

    move-object v5, v12

    move-object/from16 v20, v13

    :goto_1
    move-object/from16 v1, p0

    move-object v12, v5

    move-object/from16 v0, v19

    move-object/from16 v13, v20

    move-wide/from16 v15, v21

    goto :goto_0

    .line 342
    :cond_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    const/4 v1, 0x0

    .line 316
    :try_start_5
    invoke-static {v11, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 343
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 315
    :try_start_6
    invoke-static {v10, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 344
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 306
    :try_start_7
    invoke-static {v2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    move-object/from16 v5, p0

    .line 346
    :try_start_8
    iget-object v0, v5, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$onProgress:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\ud83d\udce6 AI ses modeli haz\u0131rlan\u0131yor ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")..."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    :cond_6
    sget-object v0, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    invoke-static {v0, v7, v3}, Lcom/gunes/tv/VoskModelManager;->access$unzipSafely(Lcom/gunes/tv/VoskModelManager;Ljava/io/File;Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_d

    .line 349
    :try_start_9
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    :goto_2
    sget-object v0, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    invoke-static {v0, v3}, Lcom/gunes/tv/VoskModelManager;->access$findValidExtractedModelRoot(Lcom/gunes/tv/VoskModelManager;Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_7

    goto/16 :goto_8

    .line 353
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "\u0130ndirilen ses modeli klas\u00f6r\u00fc do\u011frulanamad\u0131."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1
    move-exception v0

    move-object/from16 v5, p0

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object/from16 v5, p0

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object/from16 v5, p0

    goto :goto_4

    :catchall_4
    move-exception v0

    move-object/from16 v5, p0

    goto :goto_3

    :catchall_5
    move-exception v0

    move-object v5, v1

    :goto_3
    move-object v1, v0

    .line 316
    :try_start_a
    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :catchall_6
    move-exception v0

    :try_start_b
    invoke-static {v11, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    :catchall_7
    move-exception v0

    goto :goto_4

    :catchall_8
    move-exception v0

    move-object v5, v1

    :goto_4
    move-object v1, v0

    .line 315
    :try_start_c
    throw v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    :catchall_9
    move-exception v0

    :try_start_d
    invoke-static {v10, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_8
    move-object v5, v1

    .line 310
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bo\u015f ses modeli yan\u0131t\u0131"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    move-object v5, v1

    .line 308
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v8}, Lokhttp3/Response;->code()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    :catchall_a
    move-exception v0

    goto :goto_5

    :catchall_b
    move-exception v0

    move-object v5, v1

    :goto_5
    move-object v1, v0

    .line 306
    :try_start_e
    throw v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    :catchall_c
    move-exception v0

    :try_start_f
    invoke-static {v2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_d

    :catchall_d
    move-exception v0

    goto :goto_6

    :catchall_e
    move-exception v0

    move-object v5, v1

    :goto_6
    move-object v1, v0

    .line 349
    :try_start_10
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_f

    goto :goto_7

    :catchall_f
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_7
    throw v1

    :cond_a
    move-object v5, v1

    const/4 v1, 0x0

    .line 356
    :goto_8
    :try_start_11
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {}, Lcom/gunes/tv/VoskModelManager;->access$getLoadedModel$p()Lorg/vosk/Model;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lorg/vosk/Model;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_9

    :cond_b
    move-object v0, v1

    :goto_9
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_10

    goto :goto_a

    :catchall_10
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    :goto_a
    new-instance v0, Lorg/vosk/Model;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/vosk/Model;-><init>(Ljava/lang/String;)V

    .line 358
    sget-object v1, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    iget-object v1, v5, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;->$resolved:Ljava/lang/String;

    invoke-static {v1}, Lcom/gunes/tv/VoskModelManager;->access$setLoadedLangCode$p(Ljava/lang/String;)V

    .line 359
    sget-object v1, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    invoke-static {v0}, Lcom/gunes/tv/VoskModelManager;->access$setLoadedModel$p(Lorg/vosk/Model;)V

    return-object v0

    :cond_c
    move-object v5, v1

    .line 290
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
