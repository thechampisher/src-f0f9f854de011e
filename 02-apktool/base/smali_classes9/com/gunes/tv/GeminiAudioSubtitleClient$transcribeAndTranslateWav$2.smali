.class final Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AiSubtitleProviderClients.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GeminiAudioSubtitleClient;->transcribeAndTranslateWav([BJJLjava/lang/String;Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nAiSubtitleProviderClients.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiSubtitleProviderClients.kt\ncom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2\n+ 2 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n*L\n1#1,1168:1\n116#2,11:1169\n*S KotlinDebug\n*F\n+ 1 AiSubtitleProviderClients.kt\ncom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2\n*L\n859#1:1169,11\n*E\n"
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
    c = "com.gunes.tv.GeminiAudioSubtitleClient$transcribeAndTranslateWav$2"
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
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x496,
        0x35f
    }
    m = "invokeSuspend"
    n = {
        "cleanApiKey",
        "targetOption",
        "sourceHint",
        "maxSec",
        "prompt",
        "audioBase64",
        "requestRoot",
        "$this$withLock_u24default$iv",
        "$i$f$withLock",
        "cleanApiKey",
        "targetOption",
        "sourceHint",
        "maxSec",
        "prompt",
        "audioBase64",
        "requestRoot",
        "$this$withLock_u24default$iv",
        "$i$f$withLock",
        "$i$a$-withLock$default-GeminiAudioSubtitleClient$transcribeAndTranslateWav$2$1",
        "minSpacingMs",
        "elapsed"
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
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "I$0",
        "I$1",
        "J$0",
        "J$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $apiKey:Ljava/lang/String;

.field final synthetic $chunkDurationMs:J

.field final synthetic $chunkStartOffsetMs:J

.field final synthetic $preferredModel:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

.field final synthetic $sourceLangCode:Ljava/lang/String;

.field final synthetic $targetLangCode:Ljava/lang/String;

.field final synthetic $wavBytes:[B

.field I$0:I

.field I$1:I

.field J$0:J

.field J$1:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[BLcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;JLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J[B",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$apiKey:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$targetLangCode:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    iput-wide p4, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkDurationMs:J

    iput-object p6, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$wavBytes:[B

    iput-object p7, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$preferredModel:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    iput-wide p8, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkStartOffsetMs:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;

    iget-object v1, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$apiKey:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$targetLangCode:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    iget-wide v4, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkDurationMs:J

    iget-object v6, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$wavBytes:[B

    iget-object v7, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$preferredModel:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    iget-wide v8, p0, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkStartOffsetMs:J

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[BLcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;JLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v1, p0

    const-string v2, ") -> s\u0131radaki havuza ge\u00e7iliyor"

    const-string v3, "GeminiSubtitleClient"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 798
    iget v4, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->label:I

    const-string v5, ")"

    const-string v6, ""

    const/4 v8, 0x2

    const/4 v10, 0x1

    if-eqz v4, :cond_2

    if-eq v4, v10, :cond_1

    if-ne v4, v8, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$7:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lkotlinx/coroutines/sync/Mutex;

    iget-object v0, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$6:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    iget-object v8, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$5:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$4:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$2:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$1:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    iget-object v8, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$0:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v20, v2

    move-object/from16 v22, v3

    move-object/from16 v19, v6

    const/4 v6, 0x0

    goto/16 :goto_4

    :catchall_0
    move-exception v0

    const/4 v12, 0x0

    goto/16 :goto_12

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v4, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->I$0:I

    iget-wide v11, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->J$0:J

    iget-object v13, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$7:Ljava/lang/Object;

    check-cast v13, Lkotlinx/coroutines/sync/Mutex;

    iget-object v14, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$6:Ljava/lang/Object;

    check-cast v14, Lorg/json/JSONObject;

    iget-object v15, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$5:Ljava/lang/Object;

    check-cast v15, Ljava/lang/String;

    iget-object v9, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$4:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v7, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$3:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$2:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v10, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$1:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move/from16 v19, v4

    iget-object v4, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$0:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v21, v19

    move-object/from16 v19, v6

    move/from16 v6, v21

    move-object/from16 v21, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v4

    move-object v4, v13

    goto/16 :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 799
    iget-object v4, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$apiKey:Ljava/lang/String;

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v7, Lkotlin/text/Regex;

    const-string v8, "\\s+"

    invoke-direct {v7, v8}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4, v6}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 800
    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-eqz v7, :cond_17

    .line 804
    sget-object v7, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v8, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$targetLangCode:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/gunes/tv/AiSubtitleSettingsManager;->findTargetLanguageOption(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move-result-object v10

    .line 805
    iget-object v7, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    const-string v8, "auto"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    const-string v8, " ("

    if-eqz v7, :cond_3

    .line 806
    const-string v7, "automatically detect the spoken language"

    goto :goto_0

    .line 808
    :cond_3
    sget-object v7, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v9, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    invoke-virtual {v7, v9}, Lcom/gunes/tv/AiSubtitleSettingsManager;->findSourceLanguageOption(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move-result-object v7

    invoke-virtual {v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getEnglishName()Ljava/lang/String;

    move-result-object v7

    iget-object v9, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$sourceLangCode:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string/jumbo v12, "the spoken language is "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 810
    :goto_0
    sget-object v9, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v11, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkDurationMs:J

    long-to-double v11, v11

    const-wide v13, 0x408f400000000000L    # 1000.0

    div-double/2addr v11, v13

    invoke-static {v11, v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    const/4 v12, 0x1

    invoke-static {v11, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    const-string v12, "%.2f"

    invoke-static {v9, v12, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const-string v11, "format(...)"

    invoke-static {v9, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 822
    invoke-virtual {v10}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getEnglishName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getNativeName()Ljava/lang/String;

    move-result-object v12

    iget-object v13, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$targetLangCode:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\n            You are a professional movie & TV subtitle timing and translation engine.\n            Listen carefully to this "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "-second audio clip ("

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ").\n            Extract every spoken dialogue phrase with accurate relative timestamps in seconds from 0.0 up to "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ".\n            Split long sentences into natural subtitle cues (maximum 2 short lines, <= 45 characters per line, <= 4.5 seconds per cue).\n            Ignore pure background music, wind, or non-speech noise. If there is no human speech at all, return [].\n            For each cue:\n            - \"start\": relative start time in seconds (number, e.g. 0.45)\n            - \"end\": relative end time in seconds (number, e.g. 2.80)\n            - \"orig\": exact transcription in the original spoken language\n            - \"trans\": natural, idiomatic movie subtitle translation in "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", ISO code \""

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\"). If the spoken language is already \""

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\", set \"trans\" equal to \"orig\".\n            Return ONLY a valid JSON array of objects: [{\"start\":0.0,\"end\":1.5,\"orig\":\"...\",\"trans\":\"...\"}]\n        "

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 824
    invoke-static {v8}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 826
    iget-object v11, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$wavBytes:[B

    const/4 v12, 0x2

    invoke-static {v11, v12}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v15

    .line 828
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 831
    new-instance v12, Lorg/json/JSONArray;

    invoke-direct {v12}, Lorg/json/JSONArray;-><init>()V

    .line 832
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 835
    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V

    move-object/from16 v19, v6

    .line 837
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 p1, v7

    .line 839
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v20, v9

    .line 840
    const-string v9, "mimeType"

    move-object/from16 v21, v10

    const-string v10, "audio/wav"

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    .line 841
    const-string v9, "data"

    invoke-virtual {v7, v9, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    .line 837
    const-string v9, "inlineData"

    invoke-virtual {v6, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    .line 836
    invoke-virtual {v14, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    .line 844
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v9, "text"

    invoke-virtual {v7, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    .line 833
    const-string v7, "parts"

    invoke-virtual {v13, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 846
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 831
    invoke-virtual {v12, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    .line 829
    const-string v7, "contents"

    invoke-virtual {v11, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 851
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 852
    const-string/jumbo v7, "temperature"

    const-wide v9, 0x3fb999999999999aL    # 0.1

    invoke-virtual {v6, v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 853
    const-string/jumbo v7, "responseMimeType"

    const-string v9, "application/json"

    invoke-virtual {v6, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 854
    sget-object v7, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 849
    const-string v7, "generationConfig"

    invoke-virtual {v11, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 859
    invoke-static {}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$getGeminiPacerMutex$p()Lkotlinx/coroutines/sync/Mutex;

    move-result-object v6

    iget-wide v9, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkDurationMs:J

    .line 1174
    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v4, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$0:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$1:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$2:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$3:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$4:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$5:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$6:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$7:Ljava/lang/Object;

    iput-wide v9, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->J$0:J

    const/4 v12, 0x0

    iput v12, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->I$0:I

    const/4 v12, 0x1

    iput v12, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->label:I

    const/4 v12, 0x0

    invoke-interface {v6, v12, v7}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_4

    goto/16 :goto_3

    :cond_4
    move-object v14, v11

    move-object/from16 v7, v20

    move-wide v11, v9

    move-object/from16 v9, p1

    move-object v10, v8

    move-object v8, v4

    move-object v4, v6

    const/4 v6, 0x0

    :goto_1
    const-wide/16 v22, 0x2af8

    cmp-long v11, v11, v22

    if-gtz v11, :cond_5

    const-wide/16 v11, 0x9c4

    goto :goto_2

    :cond_5
    const-wide/16 v11, 0x251c

    .line 861
    :goto_2
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    invoke-static {}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$getLastGeminiRequestStartedAtMs$p()J

    move-result-wide v24

    move-object/from16 p1, v9

    move-object v13, v10

    sub-long v9, v22, v24

    .line 862
    invoke-static {}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$getLastGeminiRequestStartedAtMs$p()J

    move-result-wide v22

    const-wide/16 v24, 0x0

    cmp-long v20, v22, v24

    if-lez v20, :cond_7

    cmp-long v20, v24, v9

    if-gtz v20, :cond_7

    cmp-long v20, v9, v11

    if-gez v20, :cond_7

    move-object/from16 v20, v2

    move-object/from16 v22, v3

    sub-long v2, v11, v9

    .line 863
    iput-object v8, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$0:Ljava/lang/Object;

    move-object/from16 v23, v7

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$1:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$2:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$3:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$4:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$5:Ljava/lang/Object;

    iput-object v14, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$6:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->L$7:Ljava/lang/Object;

    iput v6, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->I$0:I

    const/4 v6, 0x0

    iput v6, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->I$1:I

    iput-wide v11, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->J$0:J

    iput-wide v9, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->J$1:J

    const/4 v12, 0x2

    iput v12, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->label:I

    invoke-static {v2, v3, v1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_6

    :goto_3
    return-object v0

    :cond_6
    move-object v0, v14

    :goto_4
    move-object v14, v0

    goto :goto_5

    :cond_7
    move-object/from16 v20, v2

    move-object/from16 v22, v3

    const/4 v6, 0x0

    .line 865
    :goto_5
    sget-object v0, Lcom/gunes/tv/GeminiAudioSubtitleClient;->INSTANCE:Lcom/gunes/tv/GeminiAudioSubtitleClient;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$setLastGeminiRequestStartedAtMs$p(J)V

    .line 866
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v12, 0x0

    .line 1178
    invoke-interface {v4, v12}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    .line 868
    invoke-virtual {v14}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v0, "toString(...)"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 871
    sget-object v0, Lcom/gunes/tv/GeminiAudioSubtitleClient;->INSTANCE:Lcom/gunes/tv/GeminiAudioSubtitleClient;

    iget-object v3, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$preferredModel:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    invoke-static {v0, v8, v3}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$resolveCandidateModels(Lcom/gunes/tv/GeminiAudioSubtitleClient;Ljava/lang/String;Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    const/4 v3, 0x5

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v3

    .line 872
    move-object v0, v3

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v7, v6

    const/4 v0, 0x0

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_15

    add-int/lit8 v6, v7, 0x1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    .line 873
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 874
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v12, "https://generativelanguage.googleapis.com/v1beta/models/"

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":generateContent"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 875
    new-instance v12, Lokhttp3/Request$Builder;

    invoke-direct {v12}, Lokhttp3/Request$Builder;-><init>()V

    .line 876
    invoke-virtual {v12, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 877
    const-string/jumbo v12, "x-goog-api-key"

    invoke-virtual {v0, v12, v8}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 878
    sget-object v12, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-static {}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$getJSON_MEDIA_TYPE$p()Lokhttp3/MediaType;

    move-result-object v13

    invoke-virtual {v12, v2, v13}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v12

    invoke-virtual {v0, v12}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 879
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 883
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v12

    if-ge v7, v12, :cond_8

    .line 884
    sget-object v7, Lcom/gunes/tv/AiSubtitleHttpClient;->INSTANCE:Lcom/gunes/tv/AiSubtitleHttpClient;

    invoke-virtual {v7}, Lcom/gunes/tv/AiSubtitleHttpClient;->getFastGeminiAttemptClient()Lokhttp3/OkHttpClient;

    move-result-object v7

    goto :goto_7

    .line 886
    :cond_8
    sget-object v7, Lcom/gunes/tv/AiSubtitleHttpClient;->INSTANCE:Lcom/gunes/tv/AiSubtitleHttpClient;

    invoke-virtual {v7}, Lcom/gunes/tv/AiSubtitleHttpClient;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v7

    .line 890
    :goto_7
    :try_start_2
    invoke-virtual {v7, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/io/Closeable;
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_8
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_7

    :try_start_3
    move-object v0, v7

    check-cast v0, Lokhttp3/Response;

    .line 891
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v12

    if-eqz v12, :cond_9

    invoke-virtual {v12}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v12

    goto :goto_8

    :cond_9
    const/4 v12, 0x0

    :goto_8
    if-nez v12, :cond_a

    move-object/from16 v12, v19

    .line 892
    :cond_a
    new-instance v13, Lkotlin/Triple;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v14

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {v13, v14, v0, v12}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v12, 0x0

    .line 890
    :try_start_4
    invoke-static {v7, v12}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 894
    invoke-virtual {v13}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v13}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-virtual {v13}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 895
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_8
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_7

    sub-long/2addr v13, v10

    if-eqz v7, :cond_b

    .line 897
    :try_start_5
    invoke-static {}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$getModelCooldownUntilMs$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 898
    invoke-static {}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$getStickyWorkingModelByPref$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iget-object v7, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$preferredModel:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    invoke-virtual {v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->getModelId()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 899
    sget-object v0, Lcom/gunes/tv/GeminiAudioSubtitleClient;->INSTANCE:Lcom/gunes/tv/GeminiAudioSubtitleClient;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$setLastGeminiRequestStartedAtMs$p(J)V

    .line 900
    sget-object v0, Lcom/gunes/tv/GeminiAudioSubtitleClient;->INSTANCE:Lcom/gunes/tv/GeminiAudioSubtitleClient;

    invoke-virtual {v0, v12}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->extractGeminiCandidateText$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    .line 901
    sget-object v23, Lcom/gunes/tv/GeminiAudioSubtitleClient;->INSTANCE:Lcom/gunes/tv/GeminiAudioSubtitleClient;
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_8
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    move-object/from16 p1, v2

    move-object v15, v3

    .line 903
    :try_start_6
    iget-wide v2, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkStartOffsetMs:J

    move-wide/from16 v25, v2

    .line 904
    iget-wide v2, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkDurationMs:J

    move-wide/from16 v27, v2

    .line 901
    invoke-virtual/range {v23 .. v28}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->parseAiSubtitleJsonArray$app_release(Ljava/lang/String;JJ)Ljava/util/List;

    move-result-object v0

    .line 908
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_8
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    move-object/from16 v16, v4

    :try_start_7
    iget-wide v3, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkStartOffsetMs:J

    const/16 v7, 0x3e8

    move-wide/from16 v23, v3

    int-to-long v3, v7

    move-wide/from16 v25, v3

    div-long v3, v23, v25
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_8
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    move/from16 v17, v6

    :try_start_8
    iget-wide v6, v1, Lcom/gunes/tv/GeminiAudioSubtitleClient$transcribeAndTranslateWav$2;->$chunkDurationMs:J

    add-long v6, v23, v6

    div-long v6, v6, v25

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v0

    const-string/jumbo v0, "\u2705 ["

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] "

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " sat\u0131r \u00e7evrildi ("

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms | aral\u0131k="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "s.."

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "s)"

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_8} :catch_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    move-object/from16 v2, v22

    .line 906
    :try_start_9
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v21

    :catch_0
    move-exception v0

    goto :goto_b

    :catch_1
    move-exception v0

    goto :goto_a

    :catch_2
    move-exception v0

    goto :goto_9

    :catch_3
    move-exception v0

    move-object/from16 p1, v2

    move-object v15, v3

    :goto_9
    move-object/from16 v16, v4

    :goto_a
    move/from16 v17, v6

    :goto_b
    move-object/from16 v2, v22

    :goto_c
    move-object/from16 v4, v20

    goto/16 :goto_f

    :cond_b
    move-object/from16 p1, v2

    move-object v15, v3

    move-object/from16 v16, v4

    move/from16 v17, v6

    move-object/from16 v2, v22

    const/16 v3, 0x190

    if-eq v0, v3, :cond_c

    const/16 v3, 0x193

    if-ne v0, v3, :cond_d

    .line 913
    :cond_c
    move-object v3, v12

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "API_KEY_INVALID"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    invoke-static {v3, v4, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_13

    .line 914
    move-object v3, v12

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "API key not valid"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_13

    :cond_d
    const/16 v3, 0x194

    if-eq v0, v3, :cond_12

    const/16 v3, 0x1ad

    if-ne v0, v3, :cond_e

    .line 919
    move-object v4, v12

    check-cast v4, Ljava/lang/CharSequence;

    const-string v6, "billing"

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x1

    invoke-static {v4, v6, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_12

    move-object v4, v12

    check-cast v4, Ljava/lang/CharSequence;

    const-string v6, "limit: 0"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v4, v6, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_12

    .line 920
    :cond_e
    move-object v4, v12

    check-cast v4, Ljava/lang/CharSequence;

    const-string v6, "no longer available"

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x1

    invoke-static {v4, v6, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_f

    goto :goto_d

    :cond_f
    const/16 v4, 0x1f7

    .line 923
    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v6, 0x1f4

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v18, 0x1f6

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v18, 0x1f8

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v4, v6, v7, v3}, [Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    const-wide/32 v3, 0x3a980

    goto :goto_e

    :cond_10
    const/16 v3, 0x1ad

    if-ne v0, v3, :cond_11

    const-wide/16 v3, 0x4e20

    goto :goto_e

    :cond_11
    const-wide/32 v3, 0xea60

    goto :goto_e

    :cond_12
    :goto_d
    const-wide/32 v3, 0x36ee80

    .line 927
    :goto_e
    invoke-static {}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$getModelCooldownUntilMs$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    add-long v22, v22, v3

    invoke-static/range {v22 .. v23}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v6, v9, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 928
    sget-object v3, Lcom/gunes/tv/GeminiAudioSubtitleClient;->INSTANCE:Lcom/gunes/tv/GeminiAudioSubtitleClient;

    invoke-static {v3, v12, v0}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$extractGoogleErrorMessage(Lcom/gunes/tv/GeminiAudioSubtitleClient;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 929
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u26a1 Model "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " atland\u0131 ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_9} :catch_8
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    move-object/from16 v4, v20

    :try_start_a
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_11

    :cond_13
    move-object/from16 v4, v20

    .line 916
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "Gemini API anahtar\u0131 ge\u00e7ersiz. L\u00fctfen AI Studio anahtar\u0131n\u0131z\u0131 kontrol edin."

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_a} :catch_8
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4

    :catch_4
    move-exception v0

    goto :goto_f

    :catch_5
    move-exception v0

    goto/16 :goto_c

    :catchall_1
    move-exception v0

    move-object/from16 p1, v2

    move-object v15, v3

    move-object/from16 v16, v4

    move/from16 v17, v6

    move-object/from16 v4, v20

    move-object/from16 v2, v22

    const/16 v18, 0x1

    move-object v3, v0

    .line 890
    :try_start_b
    throw v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :catchall_2
    move-exception v0

    :try_start_c
    invoke-static {v7, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_c} :catch_8
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_6

    :catch_6
    move-exception v0

    goto :goto_10

    :catch_7
    move-exception v0

    move-object/from16 p1, v2

    move-object v15, v3

    move-object/from16 v16, v4

    move/from16 v17, v6

    move-object/from16 v4, v20

    move-object/from16 v2, v22

    :goto_f
    const/16 v18, 0x1

    .line 934
    :goto_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v10

    .line 935
    invoke-static {}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->access$getModelCooldownUntilMs$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const-wide/32 v12, 0x2bf20

    add-long/2addr v10, v12

    invoke-static {v10, v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v3, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 936
    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_14

    const-string v0, "Zaman a\u015f\u0131m\u0131"

    .line 937
    :cond_14
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "\u23f1\ufe0f Model "

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " zaman a\u015f\u0131m\u0131/ba\u011flant\u0131 uyar\u0131s\u0131 ("

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "ms: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 938
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Gemini yo\u011funluk/zaman a\u015f\u0131m\u0131 ("

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_11
    move-object/from16 v22, v2

    move-object/from16 v20, v4

    move-object v3, v15

    move-object/from16 v4, v16

    move/from16 v7, v17

    move-object/from16 v2, p1

    goto/16 :goto_6

    :catch_8
    move-exception v0

    .line 932
    throw v0

    .line 941
    :cond_15
    new-instance v2, Ljava/lang/IllegalStateException;

    if-nez v0, :cond_16

    const-string v0, "Gemini yan\u0131t vermedi"

    :cond_16
    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1178
    :goto_12
    invoke-interface {v4, v12}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0

    .line 801
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Gemini API anahtar\u0131 bo\u015f."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
