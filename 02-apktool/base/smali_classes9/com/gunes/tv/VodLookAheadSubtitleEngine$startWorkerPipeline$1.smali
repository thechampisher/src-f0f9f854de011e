.class final Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodLookAheadSubtitleEngine.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodLookAheadSubtitleEngine;->startWorkerPipeline(Lkotlinx/coroutines/channels/Channel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$WhenMappings;
    }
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
    value = "SMAP\nVodLookAheadSubtitleEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodLookAheadSubtitleEngine.kt\ncom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1172:1\n1563#2:1173\n1634#2,3:1174\n1573#2:1177\n1604#2,3:1178\n1607#2:1182\n1761#2,3:1183\n1#3:1181\n*S KotlinDebug\n*F\n+ 1 VodLookAheadSubtitleEngine.kt\ncom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1\n*L\n479#1:1173\n479#1:1174,3\n488#1:1177\n488#1:1178,3\n488#1:1182\n564#1:1183,3\n*E\n"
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
    c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1"
    f = "VodLookAheadSubtitleEngine.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x8,
        0x9,
        0x9,
        0x9,
        0x9,
        0x9,
        0x9,
        0x9,
        0x9,
        0x9,
        0xa,
        0xa,
        0xa,
        0xa,
        0xa,
        0xa,
        0xb,
        0xb,
        0xb,
        0xb,
        0xb,
        0xb,
        0xb
    }
    l = {
        0x198,
        0x1a5,
        0x1b6,
        0x1bf,
        0x1ce,
        0x1de,
        0x1f3,
        0x202,
        0x217,
        0x224,
        0x22f,
        0x235
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "$this$launch",
        "chunk",
        "chunkEndMs",
        "nowPosMs",
        "$this$launch",
        "chunk",
        "vad",
        "chunkEndMs",
        "nowPosMs",
        "leadSec",
        "$this$launch",
        "chunk",
        "vad",
        "chunkEndMs",
        "nowPosMs",
        "$this$launch",
        "chunk",
        "vad",
        "provider",
        "targetLang",
        "spokenLang",
        "voskLang",
        "chunkEndMs",
        "nowPosMs",
        "$this$launch",
        "chunk",
        "vad",
        "provider",
        "targetLang",
        "spokenLang",
        "voskLang",
        "rawPhrases",
        "resolvedSrc",
        "chunkEndMs",
        "nowPosMs",
        "$this$launch",
        "chunk",
        "vad",
        "provider",
        "targetLang",
        "spokenLang",
        "key",
        "wav",
        "chunkEndMs",
        "nowPosMs",
        "$this$launch",
        "chunk",
        "vad",
        "provider",
        "targetLang",
        "spokenLang",
        "key",
        "wav",
        "chunkEndMs",
        "nowPosMs",
        "$this$launch",
        "chunk",
        "vad",
        "provider",
        "targetLang",
        "spokenLang",
        "newSegments",
        "chunkEndMs",
        "nowPosMs",
        "wasEmptyBefore",
        "$this$launch",
        "chunk",
        "vad",
        "provider",
        "targetLang",
        "spokenLang",
        "newSegments",
        "chunkEndMs",
        "nowPosMs",
        "$this$launch",
        "chunk",
        "vad",
        "illegal",
        "chunkEndMs",
        "nowPosMs",
        "$this$launch",
        "chunk",
        "vad",
        "e",
        "chunkEndMs",
        "nowPosMs",
        "hasReadyAhead"
    }
    s = {
        "L$0",
        "L$0",
        "L$2",
        "J$0",
        "J$1",
        "L$0",
        "L$2",
        "L$3",
        "J$0",
        "J$1",
        "I$0",
        "L$0",
        "L$2",
        "L$3",
        "J$0",
        "J$1",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "J$0",
        "J$1",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "J$0",
        "J$1",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "J$0",
        "J$1",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "J$0",
        "J$1",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "J$0",
        "J$1",
        "Z$0",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "J$0",
        "J$1",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "J$0",
        "J$1",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "J$0",
        "J$1",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $ch:Lkotlinx/coroutines/channels/Channel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/channels/Channel<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            ">;"
        }
    .end annotation
.end field

.field I$0:I

.field J$0:J

.field J$1:J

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

.field Z$0:Z

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;


# direct methods
.method public static synthetic $r8$lambda$3yTfJlOXP0SWWVq97bNiShO-X-4(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->invokeSuspend$lambda$0$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Bldli6dsZIdhH6DjR0rp_mb3uG8(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->invokeSuspend$lambda$2$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bPY-zQXQn2h2rej4oXS1MyKo5BQ(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rj3bcJd4QwKEhYzuYYvRi7GDa_w(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->invokeSuspend$lambda$2(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lkotlinx/coroutines/channels/Channel;Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/channels/Channel<",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;",
            ">;",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->$ch:Lkotlinx/coroutines/channels/Channel;

    iput-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    .line 469
    invoke-static {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getMainHandler$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 472
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invokeSuspend$lambda$0$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)V
    .locals 3

    .line 470
    invoke-virtual {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-wide/16 v1, 0x1388

    invoke-static {p0, p1, v0, v1, v2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$updateStatus(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;ZJ)V

    :cond_0
    return-void
.end method

.method private static final invokeSuspend$lambda$2(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    .line 483
    invoke-static {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getMainHandler$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 486
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invokeSuspend$lambda$2$0(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;)V
    .locals 3

    .line 484
    invoke-virtual {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-wide/16 v1, 0xfa0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$updateStatus(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;ZJ)V

    :cond_0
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

    new-instance v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->$ch:Lkotlinx/coroutines/channels/Channel;

    iget-object v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-direct {v0, v1, v2, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;-><init>(Lkotlinx/coroutines/channels/Channel;Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 38

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 407
    iget v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    const-string v6, "VodAiSubtitleEngine"

    const/4 v10, 0x0

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/channels/ChannelIterator;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v3

    move-object v5, v6

    goto/16 :goto_2e

    :pswitch_1
    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/lang/IllegalArgumentException;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/channels/ChannelIterator;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v3

    move-object v5, v6

    move-object v15, v10

    goto/16 :goto_32

    :pswitch_2
    iget-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    iget-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    move-object v15, v0

    check-cast v15, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    move-object/from16 v16, v0

    check-cast v16, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    move-object/from16 v17, v0

    check-cast v17, Lkotlinx/coroutines/channels/ChannelIterator;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v3

    move-object/from16 v22, v6

    move-object/from16 v0, v17

    const/16 v10, 0xa

    goto/16 :goto_1a

    :pswitch_3
    iget-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    iget-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    move-object v15, v0

    check-cast v15, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    move-object/from16 v16, v0

    check-cast v16, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    move-object/from16 v17, v0

    check-cast v17, Lkotlinx/coroutines/channels/ChannelIterator;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v4, v3

    move-object/from16 v22, v6

    move-object/from16 v0, v17

    goto/16 :goto_1a

    :catch_0
    move-exception v0

    move-object v4, v3

    move-object/from16 v22, v6

    move-object/from16 v19, v15

    move-object/from16 v8, v17

    goto/16 :goto_2

    :catch_1
    move-exception v0

    move-object v4, v3

    move-object v5, v6

    move-object/from16 v19, v15

    move-object/from16 v8, v17

    goto/16 :goto_30

    :pswitch_4
    iget-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    iget-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$8:Ljava/lang/Object;

    check-cast v0, [B

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    check-cast v15, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    iget-object v4, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    check-cast v9, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/channels/ChannelIterator;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object/from16 v24, v0

    move-object v7, v4

    move-object/from16 v0, p1

    move-object v4, v3

    move-object v3, v15

    goto/16 :goto_c

    :catch_2
    move-exception v0

    move-object/from16 v19, v4

    move-object/from16 v22, v6

    move-object/from16 v16, v9

    const/16 v10, 0xa

    move-object v4, v3

    goto/16 :goto_2c

    :catch_3
    move-exception v0

    move-object/from16 v19, v4

    move-object v5, v6

    move-object/from16 v16, v9

    move-object v4, v3

    goto/16 :goto_30

    :pswitch_5
    iget-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    iget-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$8:Ljava/lang/Object;

    check-cast v0, [B

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v4, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    iget-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    move-object v15, v8

    check-cast v15, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    iget-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    check-cast v9, Lkotlinx/coroutines/channels/ChannelIterator;

    :try_start_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_6

    move-object/from16 v30, v5

    move-object/from16 v18, v8

    move-object v8, v15

    const/4 v7, 0x0

    const/4 v10, 0x2

    move-object v5, v4

    move-object v4, v3

    move-object v3, v0

    move-object/from16 v0, p1

    goto/16 :goto_f

    :pswitch_6
    iget-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    iget-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$9:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$8:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v4, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v4, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    move-object v15, v9

    check-cast v15, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    check-cast v9, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-object v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/channels/ChannelIterator;

    :try_start_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/util/concurrent/CancellationException; {:try_start_4 .. :try_end_4} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    move-object v10, v4

    move-object v4, v3

    move-object v3, v10

    move-object v10, v5

    move-object/from16 v19, v15

    move-object/from16 v5, p1

    goto/16 :goto_16

    :catch_4
    move-exception v0

    move-object v4, v3

    move-object/from16 v22, v6

    move-object v8, v7

    move-object/from16 v16, v9

    goto :goto_1

    :catch_5
    move-exception v0

    move-object v4, v3

    move-object v5, v6

    move-object v8, v7

    move-object/from16 v16, v9

    goto :goto_3

    :pswitch_7
    iget-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    iget-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v4, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    iget-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    move-object v15, v8

    check-cast v15, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    iget-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    check-cast v9, Lkotlinx/coroutines/channels/ChannelIterator;

    :try_start_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/util/concurrent/CancellationException; {:try_start_5 .. :try_end_5} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_7
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_6

    move-object v10, v5

    move-object/from16 v30, v7

    move-object/from16 v19, v15

    move-object v5, v4

    move-object v4, v3

    move-object v3, v0

    move-object/from16 v0, p1

    move-object/from16 v36, v9

    move-object v9, v8

    move-wide v7, v13

    move-object/from16 v13, v36

    :goto_0
    move-wide v14, v11

    goto/16 :goto_14

    :catch_6
    move-exception v0

    move-object v4, v3

    move-object/from16 v22, v6

    move-object/from16 v16, v8

    move-object v8, v9

    :goto_1
    move-object/from16 v19, v15

    :goto_2
    const/16 v10, 0xa

    goto/16 :goto_2c

    :catch_7
    move-exception v0

    move-object v4, v3

    move-object v5, v6

    move-object/from16 v16, v8

    move-object v8, v9

    :goto_3
    move-object/from16 v19, v15

    goto/16 :goto_30

    :catch_8
    move-exception v0

    goto/16 :goto_33

    :pswitch_8
    iget-wide v4, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    iget-wide v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    check-cast v9, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-object v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    check-cast v11, Lkotlinx/coroutines/channels/ChannelIterator;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide/from16 v36, v4

    move-object v4, v3

    move-object v3, v11

    move-wide/from16 v10, v36

    goto/16 :goto_9

    :pswitch_9
    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    :pswitch_a
    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/channels/ChannelIterator;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v3

    goto/16 :goto_6

    :pswitch_b
    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/channels/ChannelIterator;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    goto :goto_5

    :pswitch_c
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 408
    iget-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->$ch:Lkotlinx/coroutines/channels/Channel;

    invoke-interface {v0}, Lkotlinx/coroutines/channels/Channel;->iterator()Lkotlinx/coroutines/channels/ChannelIterator;

    move-result-object v0

    :goto_4
    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    const/4 v5, 0x1

    iput v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    invoke-interface {v0, v4}, Lkotlinx/coroutines/channels/ChannelIterator;->hasNext(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_0

    move-object v4, v3

    goto/16 :goto_31

    :cond_0
    :goto_5
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_21

    invoke-interface {v0}, Lkotlinx/coroutines/channels/ChannelIterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    .line 409
    iget-object v4, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result v4

    if-eqz v4, :cond_21

    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_34

    .line 410
    :cond_1
    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getStartMs()J

    move-result-wide v4

    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getDurationMs()J

    move-result-wide v7

    add-long/2addr v7, v4

    .line 411
    iget-object v4, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getCachedMainPlayerPosMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)J

    move-result-wide v4

    const-wide/16 v11, 0x4b0

    add-long/2addr v11, v4

    cmp-long v11, v7, v11

    if-gez v11, :cond_4

    .line 418
    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getStartMs()J

    move-result-wide v11

    const/16 v13, 0x3e8

    int-to-long v13, v13

    div-long/2addr v11, v13

    move-wide/from16 v19, v11

    div-long v10, v7, v13

    div-long v12, v4, v13

    new-instance v14, Ljava/lang/StringBuilder;

    const-string/jumbo v15, "\u23e9 Ge\u00e7mi\u015fte kalan ses par\u00e7as\u0131 atland\u0131 ("

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v21, v3

    move-wide/from16 v22, v4

    move-wide/from16 v3, v19

    invoke-virtual {v14, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "s.."

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "s < oynat\u0131c\u0131 "

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "s)"

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 416
    invoke-static {v6, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    iget-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getExtractedHeadMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)J

    move-result-wide v3

    const-wide/16 v10, 0x1388

    add-long v10, v22, v10

    cmp-long v3, v3, v10

    if-gez v3, :cond_3

    iget-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getUsingLiveTapFallback$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 421
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$1;

    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v15, 0x0

    invoke-direct {v4, v5, v15}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$1;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    iput-wide v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    move-wide/from16 v10, v22

    iput-wide v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    const/4 v7, 0x2

    iput v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    invoke-static {v3, v4, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v21

    if-ne v3, v4, :cond_2

    goto/16 :goto_31

    :cond_2
    :goto_6
    move-object v3, v4

    :goto_7
    const/4 v10, 0x0

    goto/16 :goto_4

    :cond_3
    move-object/from16 v4, v21

    goto :goto_8

    :cond_4
    move-wide v10, v4

    move-object v4, v3

    .line 430
    iget-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getStartMs()J

    move-result-wide v12

    invoke-static {v3, v12, v13, v7, v8}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$isRangeAlreadyCovered(Lcom/gunes/tv/VodLookAheadSubtitleEngine;JJ)Z

    move-result v3

    if-eqz v3, :cond_5

    :goto_8
    goto :goto_6

    .line 434
    :cond_5
    sget-object v3, Lcom/gunes/tv/Pcm16kWavUtils;->INSTANCE:Lcom/gunes/tv/Pcm16kWavUtils;

    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getPcm16Mono()[S

    move-result-object v5

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-static {v3, v5, v13, v12, v15}, Lcom/gunes/tv/Pcm16kWavUtils;->analyzeSpeechActivity$default(Lcom/gunes/tv/Pcm16kWavUtils;[SIILjava/lang/Object;)Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;

    move-result-object v3

    .line 435
    invoke-virtual {v3}, Lcom/gunes/tv/Pcm16kWavUtils$SpeechActivityResult;->getHasSpeech()Z

    move-result v5

    if-nez v5, :cond_6

    .line 436
    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getStartMs()J

    move-result-wide v12

    invoke-static {v5, v12, v13, v7, v8}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$markRangeCovered(Lcom/gunes/tv/VodLookAheadSubtitleEngine;JJ)V

    .line 437
    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v5}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$currentLeadSeconds(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)I

    move-result v5

    .line 438
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v12

    check-cast v12, Lkotlin/coroutines/CoroutineContext;

    new-instance v13, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$2;

    iget-object v14, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v15, 0x0

    invoke-direct {v13, v14, v5, v15}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$2;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;ILkotlin/coroutines/Continuation;)V

    check-cast v13, Lkotlin/jvm/functions/Function2;

    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    iput-wide v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iput-wide v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    iput v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->I$0:I

    const/4 v3, 0x3

    iput v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    invoke-static {v12, v13, v14}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v4, :cond_2

    goto/16 :goto_31

    .line 446
    :cond_6
    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v5}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getSegments$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 447
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v5

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    new-instance v12, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$3;

    iget-object v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v15, 0x0

    invoke-direct {v12, v13, v15}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$3;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/coroutines/Continuation;)V

    check-cast v12, Lkotlin/jvm/functions/Function2;

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    iput-wide v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iput-wide v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    const/4 v14, 0x4

    iput v14, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    invoke-static {v5, v12, v13}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_7

    goto/16 :goto_31

    :cond_7
    move-object/from16 v36, v3

    move-object v3, v0

    move-object/from16 v0, v36

    :goto_9
    move-wide v13, v7

    move-object v8, v3

    move-object v3, v0

    :goto_a
    move-wide v11, v10

    goto :goto_b

    :cond_8
    move-wide v13, v7

    move-object v8, v0

    goto :goto_a

    .line 455
    :goto_b
    :try_start_6
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;
    :try_end_6
    .catch Ljava/util/concurrent/CancellationException; {:try_start_6 .. :try_end_6} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_34
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_33

    :try_start_7
    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v5}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getContext$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getProvider(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    move-result-object v5

    .line 456
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getContext$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getTargetLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 457
    iget-object v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$detectEffectiveSpokenLanguage(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/lang/String;

    move-result-object v24

    .line 459
    sget-object v7, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v5}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->ordinal()I

    move-result v10

    aget v7, v7, v10
    :try_end_7
    .catch Ljava/util/concurrent/CancellationException; {:try_start_7 .. :try_end_7} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_32
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_33

    const/4 v10, 0x1

    if-eq v7, v10, :cond_f

    const/4 v10, 0x2

    if-eq v7, v10, :cond_c

    const/4 v10, 0x3

    if-ne v7, v10, :cond_b

    .line 511
    :try_start_8
    sget-object v7, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v10}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getContext$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v7, v10}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGroqApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v23

    if-eqz v23, :cond_a

    .line 513
    sget-object v7, Lcom/gunes/tv/Pcm16kWavUtils;->INSTANCE:Lcom/gunes/tv/Pcm16kWavUtils;

    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getPcm16Mono()[S

    move-result-object v10
    :try_end_8
    .catch Ljava/util/concurrent/CancellationException; {:try_start_8 .. :try_end_8} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_8} :catch_c
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_b

    move-object/from16 p1, v3

    move-object/from16 v30, v5

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v15, 0x2

    :try_start_9
    invoke-static {v7, v10, v3, v15, v5}, Lcom/gunes/tv/Pcm16kWavUtils;->encodePcm16MonoToWav$default(Lcom/gunes/tv/Pcm16kWavUtils;[SIILjava/lang/Object;)[B

    move-result-object v20

    .line 514
    sget-object v19, Lcom/gunes/tv/GroqAudioSubtitleClient;->INSTANCE:Lcom/gunes/tv/GroqAudioSubtitleClient;

    .line 516
    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getStartMs()J

    move-result-wide v21

    .line 519
    move-object/from16 v26, v1

    check-cast v26, Lkotlin/coroutines/Continuation;

    .line 514
    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v30 .. v30}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$8:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iput-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    const/16 v3, 0x8

    iput v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    move-object/from16 v25, v0

    invoke-virtual/range {v19 .. v26}, Lcom/gunes/tv/GroqAudioSubtitleClient;->transcribeAndTranslateWav([BJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_9
    .catch Ljava/util/concurrent/CancellationException; {:try_start_9 .. :try_end_9} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_9} :catch_e
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_d

    move-object/from16 v3, v25

    if-ne v0, v4, :cond_9

    goto/16 :goto_31

    :cond_9
    move-object/from16 v7, p1

    move-object/from16 v5, v30

    :goto_c
    :try_start_a
    check-cast v0, Ljava/util/List;
    :try_end_a
    .catch Ljava/util/concurrent/CancellationException; {:try_start_a .. :try_end_a} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_a} :catch_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_9

    move-object v10, v3

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    :goto_d
    move-object v3, v9

    move-wide v7, v13

    goto/16 :goto_10

    :catch_9
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v19, v7

    :goto_e
    move-object/from16 v16, v9

    goto/16 :goto_2

    :catch_a
    move-exception v0

    move-object v5, v6

    move-object/from16 v19, v7

    goto/16 :goto_2f

    :cond_a
    move-object/from16 p1, v3

    .line 512
    :try_start_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "Groq API anahtar\u0131 bulunamad\u0131."

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_b
    move-exception v0

    move-object/from16 p1, v3

    goto/16 :goto_11

    :catch_c
    move-exception v0

    move-object/from16 p1, v3

    goto/16 :goto_12

    :cond_b
    move-object/from16 p1, v3

    .line 459
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0
    :try_end_b
    .catch Ljava/util/concurrent/CancellationException; {:try_start_b .. :try_end_b} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_b} :catch_e
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_d

    :catch_d
    move-exception v0

    goto/16 :goto_11

    :catch_e
    move-exception v0

    goto/16 :goto_12

    :cond_c
    move-object/from16 p1, v3

    move-object/from16 v30, v5

    move-object v3, v0

    .line 496
    :try_start_c
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v5}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getContext$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGeminiApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v25

    if-eqz v25, :cond_e

    .line 498
    sget-object v0, Lcom/gunes/tv/Pcm16kWavUtils;->INSTANCE:Lcom/gunes/tv/Pcm16kWavUtils;

    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getPcm16Mono()[S

    move-result-object v5
    :try_end_c
    .catch Ljava/util/concurrent/CancellationException; {:try_start_c .. :try_end_c} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_c} :catch_12
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_11

    const/4 v7, 0x0

    const/4 v10, 0x2

    const/4 v15, 0x0

    :try_start_d
    invoke-static {v0, v5, v7, v10, v15}, Lcom/gunes/tv/Pcm16kWavUtils;->encodePcm16MonoToWav$default(Lcom/gunes/tv/Pcm16kWavUtils;[SIILjava/lang/Object;)[B

    move-result-object v20

    .line 499
    sget-object v19, Lcom/gunes/tv/GeminiAudioSubtitleClient;->INSTANCE:Lcom/gunes/tv/GeminiAudioSubtitleClient;

    .line 501
    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getStartMs()J

    move-result-wide v21

    move-object/from16 v27, v24

    .line 502
    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getDurationMs()J

    move-result-wide v23

    .line 504
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v5}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getContext$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGeminiModel(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    move-result-object v26

    .line 506
    move-object/from16 v29, v1

    check-cast v29, Lkotlin/coroutines/Continuation;

    .line 499
    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v30 .. v30}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v27 .. v27}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v25 .. v25}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$8:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iput-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    const/4 v0, 0x7

    iput v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    move-object/from16 v28, v3

    invoke-virtual/range {v19 .. v29}, Lcom/gunes/tv/GeminiAudioSubtitleClient;->transcribeAndTranslateWav([BJJLjava/lang/String;Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_d
    .catch Ljava/util/concurrent/CancellationException; {:try_start_d .. :try_end_d} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d .. :try_end_d} :catch_e
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_d

    move-object/from16 v3, v27

    move-object/from16 v5, v28

    if-ne v0, v4, :cond_d

    goto/16 :goto_31

    :cond_d
    move-object/from16 v18, v9

    move-object v9, v8

    move-object/from16 v8, p1

    :goto_f
    :try_start_e
    check-cast v0, Ljava/util/List;
    :try_end_e
    .catch Ljava/util/concurrent/CancellationException; {:try_start_e .. :try_end_e} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_e} :catch_10
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_f

    move-object/from16 v24, v3

    move-object v10, v5

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-wide v7, v13

    move-object/from16 v3, v18

    move-object/from16 v5, v30

    :goto_10
    move-wide v13, v11

    goto/16 :goto_19

    :catch_f
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v19, v8

    move-object v8, v9

    move-object/from16 v16, v18

    goto/16 :goto_2

    :catch_10
    move-exception v0

    move-object v5, v6

    move-object/from16 v19, v8

    move-object v8, v9

    move-object/from16 v16, v18

    goto/16 :goto_30

    :cond_e
    const/4 v7, 0x0

    const/4 v10, 0x2

    .line 497
    :try_start_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "Gemini API anahtar\u0131 bulunamad\u0131."

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f
    .catch Ljava/util/concurrent/CancellationException; {:try_start_f .. :try_end_f} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f .. :try_end_f} :catch_e
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_d

    :catch_11
    move-exception v0

    const/4 v7, 0x0

    const/4 v10, 0x2

    :goto_11
    move-object/from16 v19, p1

    move-object/from16 v22, v6

    goto/16 :goto_e

    :catch_12
    move-exception v0

    const/4 v7, 0x0

    const/4 v10, 0x2

    :goto_12
    move-object/from16 v19, p1

    move-object v5, v6

    goto/16 :goto_2f

    :cond_f
    move-object/from16 p1, v3

    move-object/from16 v30, v5

    move-object/from16 v3, v24

    const/4 v7, 0x0

    const/4 v10, 0x2

    move-object v5, v0

    .line 461
    :try_start_10
    const-string v0, "auto"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_10
    .catch Ljava/util/concurrent/CancellationException; {:try_start_10 .. :try_end_10} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_10} :catch_31
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_30

    if-eqz v0, :cond_10

    :try_start_11
    const-string v24, "en"
    :try_end_11
    .catch Ljava/util/concurrent/CancellationException; {:try_start_11 .. :try_end_11} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11 .. :try_end_11} :catch_e
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_d

    move-object/from16 v0, v24

    goto :goto_13

    :cond_10
    move-object v0, v3

    .line 462
    :goto_13
    :try_start_12
    sget-object v19, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    .line 463
    iget-object v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getContext$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/content/Context;

    move-result-object v20

    .line 464
    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getPcm16Mono()[S

    move-result-object v21

    .line 465
    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getPcm16Mono()[S

    move-result-object v7

    array-length v7, v7

    .line 466
    invoke-virtual {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getStartMs()J

    move-result-wide v23

    .line 462
    iget-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    new-instance v15, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$$ExternalSyntheticLambda1;

    invoke-direct {v15, v10}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    move-object/from16 v27, v1

    check-cast v27, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v30 .. v30}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iput-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    const/4 v10, 0x5

    iput v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    move-object/from16 v25, v0

    move/from16 v22, v7

    move-object/from16 v26, v15

    invoke-virtual/range {v19 .. v27}, Lcom/gunes/tv/VoskModelManager;->transcribePcm16Mono(Landroid/content/Context;[SIJLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_12
    .catch Ljava/util/concurrent/CancellationException; {:try_start_12 .. :try_end_12} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_12} :catch_31
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_30

    if-ne v0, v4, :cond_11

    goto/16 :goto_31

    :cond_11
    move-wide/from16 v36, v13

    move-object v13, v8

    move-wide/from16 v7, v36

    move-object/from16 v19, p1

    move-object v10, v5

    move-object v5, v3

    move-object/from16 v3, v25

    goto/16 :goto_0

    .line 407
    :goto_14
    :try_start_13
    check-cast v0, Ljava/util/List;

    .line 474
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v11
    :try_end_13
    .catch Ljava/util/concurrent/CancellationException; {:try_start_13 .. :try_end_13} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_13 .. :try_end_13} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_2e

    if-eqz v11, :cond_12

    .line 475
    :try_start_14
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_14
    .catch Ljava/util/concurrent/CancellationException; {:try_start_14 .. :try_end_14} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14 .. :try_end_14} :catch_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_13

    move-object/from16 v24, v5

    move-object v3, v9

    move-object/from16 v20, v13

    move-wide v13, v14

    move-object/from16 v5, v30

    goto/16 :goto_19

    :catch_13
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v16, v9

    move-wide v11, v14

    const/16 v10, 0xa

    move-wide/from16 v36, v7

    move-object v8, v13

    move-wide/from16 v13, v36

    goto/16 :goto_2c

    :catch_14
    move-exception v0

    move-object v5, v6

    move-object/from16 v16, v9

    move-wide v11, v14

    move-wide/from16 v36, v7

    move-object v8, v13

    move-wide/from16 v13, v36

    goto/16 :goto_30

    .line 477
    :cond_12
    :try_start_15
    sget-object v11, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    invoke-virtual {v11, v3}, Lcom/gunes/tv/VoskModelManager;->resolveSupportedModelLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 478
    sget-object v12, Lcom/gunes/tv/FreeTranslationClient;->INSTANCE:Lcom/gunes/tv/FreeTranslationClient;

    move-object/from16 v20, v3

    .line 479
    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    move-object/from16 p1, v5

    .line 1173
    new-instance v5, Ljava/util/ArrayList;
    :try_end_15
    .catch Ljava/util/concurrent/CancellationException; {:try_start_15 .. :try_end_15} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_15} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_2e

    move-object/from16 v21, v11

    move-object/from16 v22, v12

    const/16 v11, 0xa

    :try_start_16
    invoke-static {v3, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12
    :try_end_16
    .catch Ljava/util/concurrent/CancellationException; {:try_start_16 .. :try_end_16} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_16} :catch_2d
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_2c

    :try_start_17
    invoke-direct {v5, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 1174
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_15
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11
    :try_end_17
    .catch Ljava/util/concurrent/CancellationException; {:try_start_17 .. :try_end_17} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17 .. :try_end_17} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_2e

    if-eqz v11, :cond_13

    :try_start_18
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1175
    check-cast v11, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;

    .line 479
    invoke-virtual {v11}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getText()Ljava/lang/String;

    move-result-object v11

    .line 1175
    invoke-interface {v5, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_18
    .catch Ljava/util/concurrent/CancellationException; {:try_start_18 .. :try_end_18} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_18 .. :try_end_18} :catch_14
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_13

    goto :goto_15

    .line 1176
    :cond_13
    :try_start_19
    check-cast v5, Ljava/util/List;

    .line 478
    iget-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    new-instance v11, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$$ExternalSyntheticLambda2;

    invoke-direct {v11, v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v30 .. v30}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$8:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$9:Ljava/lang/Object;

    iput-wide v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iput-wide v14, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    const/4 v3, 0x6

    iput v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I
    :try_end_19
    .catch Ljava/util/concurrent/CancellationException; {:try_start_19 .. :try_end_19} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_19} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_2e

    move-object v3, v9

    move-object/from16 v9, v21

    move-wide/from16 v20, v7

    move-object/from16 v7, v22

    move-object v8, v5

    :try_start_1a
    invoke-virtual/range {v7 .. v12}, Lcom/gunes/tv/FreeTranslationClient;->translateBatch(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5
    :try_end_1a
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1a .. :try_end_1a} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a .. :try_end_1a} :catch_2b
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_2a

    if-ne v5, v4, :cond_14

    goto/16 :goto_31

    :cond_14
    move-object v9, v3

    move-object v7, v13

    move-wide v11, v14

    move-wide/from16 v13, v20

    move-object/from16 v8, v30

    move-object/from16 v3, p1

    .line 407
    :goto_16
    :try_start_1b
    check-cast v5, Ljava/util/List;

    .line 488
    check-cast v0, Ljava/lang/Iterable;

    .line 1177
    new-instance v15, Ljava/util/ArrayList;
    :try_end_1b
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1b .. :try_end_1b} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_1b} :catch_29
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_28

    move-object/from16 p1, v3

    move-object/from16 v20, v7

    const/16 v3, 0xa

    :try_start_1c
    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7
    :try_end_1c
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1c .. :try_end_1c} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1c .. :try_end_1c} :catch_27
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_26

    :try_start_1d
    invoke-direct {v15, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v15, Ljava/util/Collection;

    .line 1179
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7
    :try_end_1d
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1d .. :try_end_1d} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_1d} :catch_25
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_24

    if-eqz v7, :cond_19

    :try_start_1e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v21, v3, 0x1

    if-gez v3, :cond_15

    .line 1180
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_15
    check-cast v7, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;

    .line 489
    invoke-static {v5, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_16

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_18

    :cond_16
    const/4 v3, 0x0

    :goto_18
    if-nez v3, :cond_17

    const-string v3, ""

    :cond_17
    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v22

    if-nez v22, :cond_18

    invoke-virtual {v7}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getText()Ljava/lang/String;

    move-result-object v3

    :cond_18
    move-object/from16 v35, v3

    check-cast v35, Ljava/lang/String;

    .line 490
    new-instance v29, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    invoke-virtual {v7}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getStartMs()J

    move-result-wide v30

    invoke-virtual {v7}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getEndMs()J

    move-result-wide v32

    invoke-virtual {v7}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;->getText()Ljava/lang/String;

    move-result-object v34

    invoke-direct/range {v29 .. v35}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;-><init>(JJLjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v3, v29

    .line 1180
    invoke-interface {v15, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_1e
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1e .. :try_end_1e} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1e .. :try_end_1e} :catch_16
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_15

    move/from16 v3, v21

    goto :goto_17

    :catch_15
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v16, v9

    move-object/from16 v8, v20

    goto/16 :goto_2

    :catch_16
    move-exception v0

    move-object v5, v6

    move-object/from16 v16, v9

    move-object/from16 v8, v20

    goto/16 :goto_30

    .line 1182
    :cond_19
    :try_start_1f
    move-object v0, v15

    check-cast v0, Ljava/util/List;
    :try_end_1f
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1f .. :try_end_1f} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f .. :try_end_1f} :catch_25
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_24

    move-object/from16 v24, p1

    move-object v5, v8

    goto/16 :goto_d

    .line 524
    :goto_19
    :try_start_20
    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getStartMs()J

    move-result-wide v11

    invoke-virtual {v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getStartMs()J

    move-result-wide v21

    invoke-virtual {v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;->getDurationMs()J

    move-result-wide v25
    :try_end_20
    .catch Ljava/util/concurrent/CancellationException; {:try_start_20 .. :try_end_20} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_20 .. :try_end_20} :catch_23
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_22

    move-wide/from16 v29, v7

    add-long v7, v21, v25

    :try_start_21
    invoke-static {v9, v11, v12, v7, v8}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$markRangeCovered(Lcom/gunes/tv/VodLookAheadSubtitleEngine;JJ)V

    .line 525
    move-object v7, v0

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7
    :try_end_21
    .catch Ljava/util/concurrent/CancellationException; {:try_start_21 .. :try_end_21} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_21 .. :try_end_21} :catch_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_20

    if-nez v7, :cond_1b

    .line 526
    :try_start_22
    iget-object v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getSegments$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v15

    .line 527
    iget-object v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v7, v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->mergeNewSegments$app_release(Ljava/util/List;)V

    .line 528
    sget-object v7, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    .line 529
    iget-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v8}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getContext$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Landroid/content/Context;

    move-result-object v8

    .line 530
    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v9}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getContentKey$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/lang/String;

    move-result-object v9

    .line 532
    iget-object v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v11}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getCoveredRanges$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v11

    .line 533
    iget-object v12, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v12}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getSegments$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v12

    check-cast v12, Ljava/lang/Iterable;

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v12
    :try_end_22
    .catch Ljava/util/concurrent/CancellationException; {:try_start_22 .. :try_end_22} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22 .. :try_end_22} :catch_1b
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_1a

    move-object/from16 p1, v5

    move-object/from16 v22, v6

    move-wide/from16 v5, v29

    .line 528
    :try_start_23
    invoke-virtual/range {v7 .. v12}, Lcom/gunes/tv/AiSubtitleSettingsManager;->saveCachedSubtitles(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 535
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v7

    check-cast v7, Lkotlin/coroutines/CoroutineContext;

    new-instance v8, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;

    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v11, 0x0

    invoke-direct {v8, v9, v10, v15, v11}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V
    :try_end_23
    .catch Ljava/util/concurrent/CancellationException; {:try_start_23 .. :try_end_23} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_23 .. :try_end_23} :catch_19
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_18

    move v9, v15

    move-object/from16 v11, v20

    :try_start_24
    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    const/4 v15, 0x0

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$8:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$9:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iput-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    iput-boolean v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->Z$0:Z

    const/16 v0, 0x9

    iput v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    invoke-static {v7, v8, v12}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_24
    .catch Ljava/util/concurrent/CancellationException; {:try_start_24 .. :try_end_24} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_24 .. :try_end_24} :catch_1d
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_17

    if-ne v0, v4, :cond_1a

    goto/16 :goto_31

    :cond_1a
    move-object v0, v11

    :goto_1a
    move-object v3, v4

    move-object/from16 v6, v22

    goto/16 :goto_7

    :catch_17
    move-exception v0

    goto :goto_1b

    :catch_18
    move-exception v0

    move-object/from16 v11, v20

    goto :goto_1b

    :catch_19
    move-exception v0

    move-object/from16 v11, v20

    goto/16 :goto_20

    :catch_1a
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v11, v20

    move-wide/from16 v5, v29

    :goto_1b
    move-object/from16 v16, v3

    move-object v8, v11

    move-wide v11, v13

    const/16 v10, 0xa

    goto/16 :goto_1e

    :catch_1b
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v11, v20

    move-wide/from16 v5, v29

    goto/16 :goto_20

    :cond_1b
    move-object/from16 p1, v5

    move-object/from16 v22, v6

    move-object/from16 v11, v20

    move-wide/from16 v5, v29

    .line 548
    :try_start_25
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v7

    check-cast v7, Lkotlin/coroutines/CoroutineContext;

    new-instance v8, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$5;

    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v15, 0x0

    invoke-direct {v8, v9, v15}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$5;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    const/4 v15, 0x0

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$8:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$9:Ljava/lang/Object;

    iput-wide v5, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iput-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J
    :try_end_25
    .catch Ljava/util/concurrent/CancellationException; {:try_start_25 .. :try_end_25} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_25 .. :try_end_25} :catch_1f
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_1e

    const/16 v10, 0xa

    :try_start_26
    iput v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    invoke-static {v7, v8, v9}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_26
    .catch Ljava/util/concurrent/CancellationException; {:try_start_26 .. :try_end_26} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_26 .. :try_end_26} :catch_1d
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_1c

    if-ne v0, v4, :cond_1a

    goto/16 :goto_31

    :catch_1c
    move-exception v0

    goto :goto_1d

    :catch_1d
    move-exception v0

    goto :goto_20

    :catch_1e
    move-exception v0

    goto :goto_1c

    :catch_1f
    move-exception v0

    goto :goto_1f

    :catch_20
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v11, v20

    move-wide/from16 v5, v29

    goto :goto_1c

    :catch_21
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v11, v20

    move-wide/from16 v5, v29

    goto :goto_1f

    :catch_22
    move-exception v0

    move-object/from16 v22, v6

    move-wide v5, v7

    move-object/from16 v11, v20

    :goto_1c
    const/16 v10, 0xa

    :goto_1d
    move-object/from16 v16, v3

    move-object v8, v11

    move-wide v11, v13

    :goto_1e
    move-wide v13, v5

    goto/16 :goto_2c

    :catch_23
    move-exception v0

    move-object/from16 v22, v6

    move-wide v5, v7

    move-object/from16 v11, v20

    :goto_1f
    const/16 v10, 0xa

    :goto_20
    move-object/from16 v16, v3

    move-object v8, v11

    move-wide v11, v13

    move-wide v13, v5

    goto/16 :goto_2a

    :catch_24
    move-exception v0

    move-object/from16 v22, v6

    goto :goto_21

    :catch_25
    move-exception v0

    move-object/from16 v22, v6

    goto :goto_23

    :catch_26
    move-exception v0

    move v10, v3

    move-object/from16 v22, v6

    goto :goto_22

    :catch_27
    move-exception v0

    move v10, v3

    move-object/from16 v22, v6

    goto :goto_24

    :catch_28
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v20, v7

    :goto_21
    const/16 v10, 0xa

    :goto_22
    move-object/from16 v16, v9

    move-object/from16 v8, v20

    goto/16 :goto_2c

    :catch_29
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v20, v7

    :goto_23
    const/16 v10, 0xa

    :goto_24
    move-object/from16 v16, v9

    move-object/from16 v8, v20

    goto/16 :goto_2a

    :catch_2a
    move-exception v0

    move-object/from16 v22, v6

    goto :goto_25

    :catch_2b
    move-exception v0

    move-object/from16 v22, v6

    goto :goto_27

    :catch_2c
    move-exception v0

    move-object/from16 v22, v6

    move-wide/from16 v20, v7

    move-object v3, v9

    move v10, v11

    move-wide v11, v14

    goto :goto_26

    :catch_2d
    move-exception v0

    move-object/from16 v22, v6

    move-wide/from16 v20, v7

    move-object v3, v9

    move v10, v11

    move-wide v11, v14

    goto :goto_28

    :catch_2e
    move-exception v0

    move-object/from16 v22, v6

    move-wide/from16 v20, v7

    move-object v3, v9

    :goto_25
    move-wide v11, v14

    const/16 v10, 0xa

    :goto_26
    move-object/from16 v16, v3

    move-object v8, v13

    move-wide/from16 v13, v20

    goto :goto_2c

    :catch_2f
    move-exception v0

    move-object/from16 v22, v6

    move-wide/from16 v20, v7

    move-object v3, v9

    :goto_27
    move-wide v11, v14

    const/16 v10, 0xa

    :goto_28
    move-object/from16 v16, v3

    move-object v8, v13

    move-wide/from16 v13, v20

    goto :goto_2a

    :catch_30
    move-exception v0

    goto :goto_2b

    :catch_31
    move-exception v0

    goto :goto_29

    :catch_32
    move-exception v0

    move-object/from16 p1, v3

    :goto_29
    move-object/from16 v22, v6

    const/16 v10, 0xa

    move-object/from16 v19, p1

    move-object/from16 v16, v9

    :goto_2a
    move-object/from16 v5, v22

    goto/16 :goto_30

    :catch_33
    move-exception v0

    move-object/from16 p1, v3

    :goto_2b
    move-object/from16 v22, v6

    const/16 v10, 0xa

    move-object/from16 v19, p1

    move-object/from16 v16, v9

    .line 563
    :goto_2c
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "AI par\u00e7a i\u015fleme uyar\u0131s\u0131: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v5, v22

    invoke-static {v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    iget-object v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getSegments$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    iget-object v6, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    .line 1183
    instance-of v7, v3, Ljava/util/Collection;

    if-eqz v7, :cond_1d

    move-object v7, v3

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1d

    :cond_1c
    const/4 v3, 0x0

    goto :goto_2d

    .line 1184
    :cond_1d
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;

    .line 564
    invoke-virtual {v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getEndMs()J

    move-result-wide v20

    invoke-static {v6}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getCachedMainPlayerPosMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)J

    move-result-wide v22

    const-wide/16 v24, 0xbb8

    add-long v22, v22, v24

    cmp-long v7, v20, v22

    if-lez v7, :cond_1e

    const/4 v3, 0x1

    .line 565
    :goto_2d
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v6

    check-cast v6, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;

    iget-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v15, 0x0

    invoke-direct {v7, v9, v0, v3, v15}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/Exception;ZLkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$8:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$9:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iput-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    iput v3, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->I$0:I

    const/16 v0, 0xc

    iput v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    invoke-static {v6, v7, v9}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_1f

    goto :goto_31

    :cond_1f
    move-object v0, v8

    :goto_2e
    move-object v3, v4

    move-object v6, v5

    goto/16 :goto_7

    :catch_34
    move-exception v0

    move-object/from16 p1, v3

    move-object v5, v6

    move-object/from16 v19, p1

    :goto_2f
    move-object/from16 v16, v9

    .line 558
    :goto_30
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "AI API Anahtar Hatas\u0131: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$6;

    iget-object v7, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v15, 0x0

    invoke-direct {v6, v7, v0, v15}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$6;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/IllegalArgumentException;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$0:Ljava/lang/Object;

    iput-object v8, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$1:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$3:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$4:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$5:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$6:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$7:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$8:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->L$9:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$0:J

    iput-wide v11, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->J$1:J

    const/16 v0, 0xb

    iput v0, v1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->label:I

    invoke-static {v3, v6, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_20

    :goto_31
    return-object v4

    :cond_20
    move-object v0, v8

    :goto_32
    move-object v3, v4

    move-object v6, v5

    move-object v10, v15

    goto/16 :goto_4

    .line 556
    :goto_33
    throw v0

    .line 576
    :cond_21
    :goto_34
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
