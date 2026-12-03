.class final Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AiSubtitleProviderClients.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VoskModelManager;->transcribePcm16Mono(Landroid/content/Context;[SIJLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;",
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
    c = "com.gunes.tv.VoskModelManager$transcribePcm16Mono$2"
    f = "AiSubtitleProviderClients.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $chunkStartOffsetMs:J

.field final synthetic $model:Lorg/vosk/Model;

.field final synthetic $pcm16Mono:[S

.field final synthetic $sampleCount:I

.field label:I


# direct methods
.method constructor <init>(Lorg/vosk/Model;JI[SLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/vosk/Model;",
            "JI[S",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$model:Lorg/vosk/Model;

    iput-wide p2, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$chunkStartOffsetMs:J

    iput p4, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$sampleCount:I

    iput-object p5, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$pcm16Mono:[S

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

    new-instance v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;

    iget-object v1, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$model:Lorg/vosk/Model;

    iget-wide v2, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$chunkStartOffsetMs:J

    iget v4, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$sampleCount:I

    iget-object v5, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$pcm16Mono:[S

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;-><init>(Lorg/vosk/Model;JI[SLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 405
    iget v0, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->label:I

    if-nez v0, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 406
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/List;

    .line 407
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 409
    new-instance v1, Lorg/vosk/Recognizer;

    iget-object v2, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$model:Lorg/vosk/Model;

    const/high16 v3, 0x467a0000    # 16000.0f

    invoke-direct {v1, v2, v3}, Lorg/vosk/Recognizer;-><init>(Lorg/vosk/Model;F)V

    check-cast v1, Ljava/lang/AutoCloseable;

    iget v2, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$sampleCount:I

    iget-object v3, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$pcm16Mono:[S

    :try_start_0
    move-object v4, v1

    check-cast v4, Lorg/vosk/Recognizer;

    const/4 v5, 0x1

    .line 410
    invoke-virtual {v4, v5}, Lorg/vosk/Recognizer;->setWords(Z)V

    const/16 v5, 0x1f40

    .line 412
    new-array v5, v5, [B

    .line 414
    array-length v6, v3

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v2, :cond_2

    sub-int v8, v2, v7

    const/16 v9, 0xfa0

    .line 417
    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    move v9, v6

    move v10, v9

    :goto_1
    if-ge v9, v8, :cond_0

    add-int v11, v7, v9

    .line 420
    aget-short v11, v3, v11

    add-int/lit8 v12, v10, 0x1

    and-int/lit16 v13, v11, 0xff

    int-to-byte v13, v13

    .line 421
    aput-byte v13, v5, v10

    add-int/lit8 v10, v10, 0x2

    shr-int/lit8 v11, v11, 0x8

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    .line 422
    aput-byte v11, v5, v12

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_0
    mul-int/lit8 v9, v8, 0x2

    .line 424
    invoke-virtual {v4, v5, v9}, Lorg/vosk/Recognizer;->acceptWaveForm([BI)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 425
    sget-object v9, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    invoke-virtual {v4}, Lorg/vosk/Recognizer;->getResult()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10, p1, v0}, Lcom/gunes/tv/VoskModelManager;->parseVoskResultJson$app_release(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    :cond_1
    add-int/2addr v7, v8

    goto :goto_0

    .line 429
    :cond_2
    sget-object v2, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    invoke-virtual {v4}, Lorg/vosk/Recognizer;->getFinalResult()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, p1, v0}, Lcom/gunes/tv/VoskModelManager;->parseVoskResultJson$app_release(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 430
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    .line 409
    invoke-static {v1, v2}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 432
    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 433
    sget-object v0, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    iget-wide v1, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$chunkStartOffsetMs:J

    invoke-virtual {v0, p1, v1, v2}, Lcom/gunes/tv/VoskModelManager;->segmentVoskWordsIntoPhrases$app_release(Ljava/util/List;J)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 435
    :cond_3
    check-cast v0, Ljava/lang/Iterable;

    const-string p1, " "

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/16 v7, 0x3e

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v8}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 436
    move-object p1, v5

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_4

    .line 437
    iget p1, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$sampleCount:I

    int-to-long v0, p1

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    const/16 p1, 0x3e80

    int-to-long v2, p1

    div-long/2addr v0, v2

    const-wide/16 v2, 0x4b0

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    move-wide v1, v0

    .line 438
    new-instance v0, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;

    move-wide v3, v1

    iget-wide v1, p0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;->$chunkStartOffsetMs:J

    add-long/2addr v3, v1

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;-><init>(JJLjava/lang/String;)V

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 440
    :cond_4
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 409
    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {v1, p1}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v0

    .line 405
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
