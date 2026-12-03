.class final Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AiSubtitleProviderClients.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GroqAudioSubtitleClient;->transcribeAndTranslateWav([BJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "+",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAiSubtitleProviderClients.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiSubtitleProviderClients.kt\ncom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1168:1\n1563#2:1169\n1634#2,3:1170\n1563#2:1173\n1634#2,3:1174\n1563#2:1178\n1634#2,3:1179\n1573#2:1182\n1604#2,4:1183\n1#3:1177\n*S KotlinDebug\n*F\n+ 1 AiSubtitleProviderClients.kt\ncom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2\n*L\n1090#1:1169\n1090#1:1170,3\n1097#1:1173\n1097#1:1174,3\n1103#1:1178\n1103#1:1179,3\n1108#1:1182\n1108#1:1183,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;",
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
    c = "com.gunes.tv.GroqAudioSubtitleClient$transcribeAndTranslateWav$2"
    f = "AiSubtitleProviderClients.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x44e
    }
    m = "invokeSuspend"
    n = {
        "$this$withContext",
        "cleanKey",
        "multipartBuilder",
        "sttReq",
        "sttJsonText",
        "sttRoot",
        "detectedLangRaw",
        "detectedIso",
        "segArray",
        "rawPhrases"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $apiKey:Ljava/lang/String;

.field final synthetic $chunkStartOffsetMs:J

.field final synthetic $sourceLangCode:Ljava/lang/String;

.field final synthetic $targetLangCode:Ljava/lang/String;

.field final synthetic $wavBytes:[B

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;[BLjava/lang/String;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$apiKey:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$wavBytes:[B

    iput-object p3, p0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    iput-wide p4, p0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkStartOffsetMs:J

    iput-object p6, p0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$targetLangCode:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;

    iget-object v1, p0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$apiKey:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$wavBytes:[B

    iget-object v3, p0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    iget-wide v4, p0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkStartOffsetMs:J

    iget-object v6, p0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$targetLangCode:Ljava/lang/String;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;-><init>(Ljava/lang/String;[BLjava/lang/String;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 33

    move-object/from16 v1, p0

    const-string v0, "Groq Whisper hatas\u0131 (HTTP "

    iget-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 1035
    iget v4, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->label:I

    const-string v5, ""

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v4, :cond_1

    if-ne v4, v8, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$9:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$8:Ljava/lang/Object;

    check-cast v2, Lorg/json/JSONArray;

    iget-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$7:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$6:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$5:Ljava/lang/Object;

    check-cast v2, Lorg/json/JSONObject;

    iget-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$4:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$3:Ljava/lang/Object;

    check-cast v2, Lokhttp3/Request;

    iget-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$2:Ljava/lang/Object;

    check-cast v2, Lokhttp3/MultipartBody$Builder;

    iget-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v14, v0

    move-object/from16 v26, v5

    move-object/from16 v0, p1

    goto/16 :goto_b

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1036
    iget-object v4, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$apiKey:Ljava/lang/String;

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1037
    new-instance v10, Lokhttp3/MultipartBody$Builder;

    invoke-direct {v10, v9, v8, v9}, Lokhttp3/MultipartBody$Builder;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1038
    sget-object v11, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v10, v11}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    move-result-object v10

    .line 1039
    sget-object v11, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    iget-object v12, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$wavBytes:[B

    invoke-static {}, Lcom/gunes/tv/GroqAudioSubtitleClient;->access$getWAV_MEDIA_TYPE$p()Lokhttp3/MediaType;

    move-result-object v13

    const/16 v16, 0x6

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v11 .. v17}, Lokhttp3/RequestBody$Companion;->create$default(Lokhttp3/RequestBody$Companion;[BLokhttp3/MediaType;IIILjava/lang/Object;)Lokhttp3/RequestBody;

    move-result-object v11

    const-string v12, "file"

    const-string v13, "chunk.wav"

    invoke-virtual {v10, v12, v13, v11}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    move-result-object v10

    .line 1040
    const-string v11, "model"

    const-string/jumbo v12, "whisper-large-v3-turbo"

    invoke-virtual {v10, v11, v12}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    move-result-object v10

    .line 1041
    const-string/jumbo v11, "response_format"

    const-string/jumbo v12, "verbose_json"

    invoke-virtual {v10, v11, v12}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    move-result-object v10

    .line 1042
    const-string/jumbo v11, "temperature"

    const-string v12, "0"

    invoke-virtual {v10, v11, v12}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    move-result-object v10

    .line 1044
    iget-object v11, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    const-string v12, "auto"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "language"

    if-nez v11, :cond_2

    iget-object v11, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v13, 0x2

    if-ne v11, v13, :cond_2

    .line 1045
    iget-object v11, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    invoke-virtual {v10, v12, v11}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    .line 1048
    :cond_2
    new-instance v11, Lokhttp3/Request$Builder;

    invoke-direct {v11}, Lokhttp3/Request$Builder;-><init>()V

    .line 1049
    const-string v13, "https://api.groq.com/openai/v1/audio/transcriptions"

    invoke-virtual {v11, v13}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v11

    .line 1050
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Bearer "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "Authorization"

    invoke-virtual {v11, v14, v13}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v11

    .line 1051
    invoke-virtual {v10}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v13

    check-cast v13, Lokhttp3/RequestBody;

    invoke-virtual {v11, v13}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v11

    .line 1052
    invoke-virtual {v11}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v11

    .line 1054
    sget-object v13, Lcom/gunes/tv/AiSubtitleHttpClient;->INSTANCE:Lcom/gunes/tv/AiSubtitleHttpClient;

    invoke-virtual {v13}, Lcom/gunes/tv/AiSubtitleHttpClient;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v13

    invoke-virtual {v13, v11}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v13

    invoke-interface {v13}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v13

    check-cast v13, Ljava/io/Closeable;

    :try_start_0
    move-object v14, v13

    check-cast v14, Lokhttp3/Response;

    .line 1055
    invoke-virtual {v14}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v15

    if-eqz v15, :cond_3

    invoke-virtual {v15}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v15

    goto :goto_0

    :cond_3
    move-object v15, v9

    :goto_0
    if-nez v15, :cond_4

    move-object v15, v5

    .line 1056
    :cond_4
    invoke-virtual {v14}, Lokhttp3/Response;->code()I

    move-result v6

    const/16 v8, 0x191

    if-eq v6, v8, :cond_1b

    .line 1059
    invoke-virtual {v14}, Lokhttp3/Response;->isSuccessful()Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v6, :cond_1a

    .line 1054
    invoke-static {v13, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1065
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v15}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1066
    iget-object v0, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    invoke-virtual {v6, v12, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1067
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    invoke-virtual {v0, v8, v8}, Lcom/gunes/tv/AiSubtitleSettingsManager;->normalizeSpokenLanguageCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5

    const-string v0, "en"

    :cond_5
    move-object v12, v0

    .line 1068
    const-string/jumbo v0, "segments"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    .line 1070
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v14, v0

    check-cast v14, Ljava/util/List;

    .line 1071
    const-string v0, "optString(...)"

    const-string/jumbo v9, "text"

    if-eqz v13, :cond_a

    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v18

    if-lez v18, :cond_a

    .line 1072
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v7

    move-object/from16 v18, v2

    const/4 v2, 0x0

    :goto_1
    move-object/from16 v26, v5

    if-ge v2, v7, :cond_9

    .line 1073
    invoke-virtual {v13, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_6

    move/from16 v19, v2

    move/from16 v20, v7

    move-object/from16 p1, v8

    :goto_2
    move-object/from16 v22, v10

    move-object/from16 v21, v11

    goto/16 :goto_4

    :cond_6
    move/from16 v19, v2

    .line 1074
    const-string v2, "no_speech_prob"

    move/from16 v20, v7

    move-object/from16 p1, v8

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v2, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v21

    .line 1075
    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v32

    .line 1076
    move-object/from16 v2, v32

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_7

    :goto_3
    goto :goto_2

    :cond_7
    const-wide v23, 0x3fea3d70a3d70a3dL    # 0.82

    cmpl-double v2, v21, v23

    if-lez v2, :cond_8

    goto :goto_3

    :cond_8
    move-object v2, v10

    move-object/from16 v21, v11

    .line 1077
    iget-wide v10, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkStartOffsetMs:J

    move-object/from16 v22, v2

    const-string/jumbo v2, "start"

    invoke-virtual {v5, v2, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v23

    const-wide v27, 0x408f400000000000L    # 1000.0

    mul-double v7, v23, v27

    double-to-long v7, v7

    move-wide/from16 v23, v10

    const-wide/16 v10, 0x0

    invoke-static {v7, v8, v10, v11}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v7

    add-long v10, v23, v7

    .line 1078
    iget-wide v7, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkStartOffsetMs:J

    const-string v2, "end"

    move-wide/from16 v23, v7

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v2, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    mul-double v7, v7, v27

    double-to-long v7, v7

    add-long v7, v23, v7

    const-wide/16 v23, 0x28a

    move-wide/from16 v28, v10

    add-long v10, v28, v23

    invoke-static {v7, v8, v10, v11}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v30

    .line 1079
    new-instance v27, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;

    invoke-direct/range {v27 .. v32}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;-><init>(JJLjava/lang/String;)V

    move-object/from16 v2, v27

    invoke-interface {v14, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4
    add-int/lit8 v2, v19, 0x1

    move-object/from16 v8, p1

    move/from16 v7, v20

    move-object/from16 v11, v21

    move-object/from16 v10, v22

    move-object/from16 v5, v26

    goto/16 :goto_1

    :cond_9
    move-object/from16 p1, v8

    move-object/from16 v22, v10

    move-object/from16 v21, v11

    goto :goto_5

    :cond_a
    move-object/from16 v18, v2

    move-object/from16 v26, v5

    move-object/from16 p1, v8

    move-object/from16 v22, v10

    move-object/from16 v21, v11

    .line 1082
    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v32

    .line 1083
    move-object/from16 v0, v32

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_b

    .line 1084
    new-instance v27, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;

    iget-wide v7, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkStartOffsetMs:J

    const-wide/16 v9, 0xbb8

    add-long v30, v7, v9

    move-wide/from16 v28, v7

    invoke-direct/range {v27 .. v32}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;-><init>(JJLjava/lang/String;)V

    move-object/from16 v0, v27

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1088
    :cond_b
    :goto_5
    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 1089
    :cond_c
    iget-object v0, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$targetLangCode:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v5, "ROOT"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1090
    check-cast v14, Ljava/lang/Iterable;

    .line 1169
    new-instance v0, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v14, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 1170
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1171
    check-cast v3, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;

    .line 1091
    new-instance v4, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    invoke-virtual {v3}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getStartMs()J

    move-result-wide v5

    invoke-virtual {v3}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getEndMs()J

    move-result-wide v7

    invoke-virtual {v3}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getText()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getText()Ljava/lang/String;

    move-result-object v10

    invoke-direct/range {v4 .. v10}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;-><init>(JJLjava/lang/String;Ljava/lang/String;)V

    .line 1171
    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1172
    :cond_d
    check-cast v0, Ljava/util/List;

    return-object v0

    .line 1095
    :cond_e
    iget-object v0, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$targetLangCode:Ljava/lang/String;

    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 1096
    sget-object v2, Lcom/gunes/tv/GroqAudioSubtitleClient;->INSTANCE:Lcom/gunes/tv/GroqAudioSubtitleClient;

    .line 1097
    move-object v5, v14

    check-cast v5, Ljava/lang/Iterable;

    .line 1173
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .line 1174
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1175
    check-cast v8, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;

    .line 1097
    invoke-virtual {v8}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getText()Ljava/lang/String;

    move-result-object v8

    .line 1175
    invoke-interface {v7, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 1176
    :cond_f
    check-cast v7, Ljava/util/List;

    .line 1096
    invoke-static {v2, v7, v0, v4}, Lcom/gunes/tv/GroqAudioSubtitleClient;->access$translateBatchViaGroqLlama(Lcom/gunes/tv/GroqAudioSubtitleClient;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1095
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_8

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1101
    :goto_8
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    const/4 v0, 0x0

    :cond_10
    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_12

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v5

    if-ne v2, v5, :cond_11

    goto :goto_9

    :cond_11
    const/4 v0, 0x0

    :goto_9
    if-eqz v0, :cond_12

    goto/16 :goto_c

    :cond_12
    move-object/from16 v2, v18

    .line 1102
    sget-object v18, Lcom/gunes/tv/FreeTranslationClient;->INSTANCE:Lcom/gunes/tv/FreeTranslationClient;

    .line 1103
    move-object v0, v14

    check-cast v0, Ljava/lang/Iterable;

    .line 1178
    new-instance v5, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v0, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 1179
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1180
    check-cast v7, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;

    .line 1103
    invoke-virtual {v7}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getText()Ljava/lang/String;

    move-result-object v7

    .line 1180
    invoke-interface {v5, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 1181
    :cond_13
    move-object/from16 v19, v5

    check-cast v19, Ljava/util/List;

    .line 1105
    iget-object v0, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->$targetLangCode:Ljava/lang/String;

    .line 1102
    move-object/from16 v23, v1

    check-cast v23, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$0:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$1:Ljava/lang/Object;

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$2:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$3:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$4:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$5:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$6:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$7:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$8:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->L$9:Ljava/lang/Object;

    const/4 v2, 0x1

    iput v2, v1, Lcom/gunes/tv/GroqAudioSubtitleClient$transcribeAndTranslateWav$2;->label:I

    const/16 v22, 0x0

    const/16 v24, 0x8

    const/16 v25, 0x0

    move-object/from16 v21, v0

    move-object/from16 v20, v12

    invoke-static/range {v18 .. v25}, Lcom/gunes/tv/FreeTranslationClient;->translateBatch$default(Lcom/gunes/tv/FreeTranslationClient;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_14

    return-object v3

    .line 1035
    :cond_14
    :goto_b
    check-cast v0, Ljava/util/List;

    .line 1108
    :goto_c
    check-cast v14, Ljava/lang/Iterable;

    .line 1182
    new-instance v2, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v14, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 1184
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v6, 0x0

    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v6, 0x1

    if-gez v6, :cond_15

    .line 1185
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_15
    check-cast v4, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;

    .line 1109
    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_16

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_e

    :cond_16
    const/4 v6, 0x0

    :goto_e
    if-nez v6, :cond_17

    move-object/from16 v6, v26

    :cond_17
    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_18

    invoke-virtual {v4}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getText()Ljava/lang/String;

    move-result-object v6

    :cond_18
    move-object v13, v6

    check-cast v13, Ljava/lang/String;

    .line 1110
    new-instance v7, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    .line 1111
    invoke-virtual {v4}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getStartMs()J

    move-result-wide v8

    .line 1112
    invoke-virtual {v4}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getEndMs()J

    move-result-wide v10

    .line 1113
    invoke-virtual {v4}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getText()Ljava/lang/String;

    move-result-object v12

    .line 1110
    invoke-direct/range {v7 .. v13}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;-><init>(JJLjava/lang/String;Ljava/lang/String;)V

    .line 1185
    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v6, v5

    goto :goto_d

    .line 1186
    :cond_19
    check-cast v2, Ljava/util/List;

    return-object v2

    .line 1060
    :cond_1a
    :try_start_2
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-virtual {v14}, Lokhttp3/Response;->code()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1057
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Groq API anahtar\u0131 ge\u00e7ersiz (HTTP 401)."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    move-object v2, v0

    .line 1054
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception v0

    invoke-static {v13, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method
