.class final Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->performHttpProbe$app_release(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/StreamHealthRecord;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelStreamHealthManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1953:1\n1#2:1954\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/StreamHealthRecord;",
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
    c = "com.gunes.tv.ChannelStreamHealthManager$performHttpProbe$2"
    f = "ChannelStreamHealthManager.kt"
    i = {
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
        0x2,
        0x2,
        0x2,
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
        0x3,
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
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7
    }
    l = {
        0x49f,
        0x4a7,
        0x4b7,
        0x4c2,
        0x4ea,
        0x508,
        0x515,
        0x52c
    }
    m = "invokeSuspend"
    n = {
        "$this$withContext",
        "cleanUrl",
        "baseHeaders",
        "cacheKey",
        "koolResult",
        "startMs",
        "$this$withContext",
        "cleanUrl",
        "baseHeaders",
        "cacheKey",
        "koolResult",
        "effectiveUrl",
        "mergedHeaders",
        "startMs",
        "$this$withContext",
        "cleanUrl",
        "baseHeaders",
        "cacheKey",
        "koolResult",
        "effectiveUrl",
        "mergedHeaders",
        "outcome",
        "startMs",
        "$this$withContext",
        "cleanUrl",
        "baseHeaders",
        "cacheKey",
        "koolResult",
        "effectiveUrl",
        "mergedHeaders",
        "outcome",
        "refreshed",
        "refreshedUrl",
        "startMs",
        "$this$withContext",
        "cleanUrl",
        "baseHeaders",
        "cachedIframe",
        "cachedHeaders",
        "startMs",
        "isStalkerOrXtream",
        "$this$withContext",
        "cleanUrl",
        "baseHeaders",
        "startMs",
        "isStalkerOrXtream",
        "isDedicatedNative",
        "$this$withContext",
        "cleanUrl",
        "baseHeaders",
        "effectiveDirectUrl",
        "startMs",
        "isStalkerOrXtream",
        "isDedicatedNative",
        "$this$withContext",
        "cleanUrl",
        "baseHeaders",
        "effectiveDirectUrl",
        "directOutcome",
        "startMs",
        "isStalkerOrXtream",
        "isDedicatedNative"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "J$0",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "J$0",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "J$0",
        "I$0",
        "I$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $allowDeepResolve:Z

.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $measureSegmentSpeed:Z

.field final synthetic $providerHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $providerId:Ljava/lang/String;

.field final synthetic $source:Lcom/gunes/tv/ChannelStreamSource;

.field I$0:I

.field I$1:I

.field J$0:J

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
.method public static synthetic $r8$lambda$bxoHFR6uqmXElgBrWf4HLQCyBS4(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/KoolPlaybackResolveResult;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->invokeSuspend$lambda$0(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/KoolPlaybackResolveResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yzmo6cXpZjP6YtwIVXHLiwlCODo(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/KoolPlaybackResolveResult;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->invokeSuspend$lambda$1(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/KoolPlaybackResolveResult;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;ZZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelStreamSource;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "ZZ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$source:Lcom/gunes/tv/ChannelStreamSource;

    iput-object p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$channel:Lcom/gunes/tv/Channel;

    iput-object p3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$providerHeaders:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$providerId:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$allowDeepResolve:Z

    iput-boolean p6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$measureSegmentSpeed:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/KoolPlaybackResolveResult;
    .locals 6

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    .line 1184
    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/KoolResolverKt;->resolveKoolPlaybackUrl$default(Ljava/lang/String;Ljava/lang/String;ZZILjava/lang/Object;)Lcom/gunes/tv/KoolPlaybackResolveResult;

    move-result-object p0

    return-object p0
.end method

.method private static final invokeSuspend$lambda$1(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/KoolPlaybackResolveResult;
    .locals 1

    const/4 v0, 0x1

    .line 1208
    invoke-static {p0, p1, v0, v0}, Lcom/gunes/tv/KoolResolverKt;->resolveKoolPlaybackUrl(Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/gunes/tv/KoolPlaybackResolveResult;

    move-result-object p0

    return-object p0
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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$source:Lcom/gunes/tv/ChannelStreamSource;

    iget-object v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$channel:Lcom/gunes/tv/Channel;

    iget-object v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$providerHeaders:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$providerId:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$allowDeepResolve:Z

    iget-boolean v6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$measureSegmentSpeed:Z

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;-><init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;ZZLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 44

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$0:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 1156
    iget v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->label:I

    const-wide/16 v4, 0x1770

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto/16 :goto_14

    :pswitch_1
    iget v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->I$1:I

    iget v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->I$0:I

    iget-wide v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iget-object v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/util/Map;

    iget-object v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v19, v9

    move-object/from16 v18, v10

    const/16 v16, 0x193

    move v10, v0

    move-object/from16 v0, p1

    goto/16 :goto_11

    :pswitch_2
    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object p1

    :pswitch_3
    iget v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->I$0:I

    iget-wide v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iget-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    check-cast v9, Ljava/util/Map;

    iget-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    check-cast v9, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    iget-object v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    check-cast v13, Ljava/util/Map;

    iget-object v14, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide/from16 v27, v4

    move/from16 v17, v10

    const/16 v16, 0x193

    move v4, v0

    move-object/from16 v0, p1

    goto/16 :goto_b

    :pswitch_4
    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$9:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$8:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/KoolPlaybackResolveResult;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$7:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$5:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/KoolPlaybackResolveResult;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v0

    move-object/from16 v0, p1

    goto/16 :goto_4

    :pswitch_5
    iget-wide v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$7:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;

    iget-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$6:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    iget-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$5:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/KoolPlaybackResolveResult;

    iget-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/util/Map;

    iget-object v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v13, v10

    move-wide v10, v4

    move-object/from16 v4, p1

    goto/16 :goto_3

    :pswitch_6
    iget-wide v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$5:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/KoolPlaybackResolveResult;

    iget-object v11, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v12, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    check-cast v12, Ljava/util/Map;

    iget-object v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v24, v0

    move-object v6, v9

    move-object v9, v12

    const/16 v16, 0x193

    move-object/from16 v0, p1

    goto/16 :goto_2

    :pswitch_7
    iget-wide v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/KoolPlaybackResolveResult;

    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    check-cast v15, Ljava/util/Map;

    const/16 v16, 0x193

    iget-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v7, p1

    move/from16 v17, v10

    goto/16 :goto_1

    :pswitch_8
    const/16 v16, 0x193

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1157
    iget-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$source:Lcom/gunes/tv/ChannelStreamSource;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1158
    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_0

    goto :goto_0

    :cond_0
    const-string v6, "http://"

    invoke-static {v0, v6, v11}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "https://"

    invoke-static {v0, v6, v11}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_1

    .line 1159
    :goto_0
    new-instance v17, Lcom/gunes/tv/StreamHealthRecord;

    sget-object v19, Lcom/gunes/tv/StreamHealthStatus;->UNKNOWN:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v28, 0xfc

    const/16 v29, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v18, v0

    invoke-direct/range {v17 .. v29}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v17

    .line 1162
    :cond_1
    const-string v6, "http://localhost/"

    invoke-static {v0, v6, v10, v9, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1163
    new-instance v17, Lcom/gunes/tv/StreamHealthRecord;

    sget-object v19, Lcom/gunes/tv/StreamHealthStatus;->UNKNOWN:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v28, 0xfc

    const/16 v29, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v18, v0

    invoke-direct/range {v17 .. v29}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v17

    .line 1166
    :cond_2
    sget-object v6, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v6}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v13

    .line 1167
    sget-object v6, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$source:Lcom/gunes/tv/ChannelStreamSource;

    move/from16 v17, v10

    iget-object v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$channel:Lcom/gunes/tv/Channel;

    iget-object v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$providerHeaders:Ljava/util/Map;

    invoke-static {v6, v15, v10, v7}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$buildProbeHeaders(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v15

    .line 1170
    invoke-static {v0}, Lcom/gunes/tv/KoolResolverKt;->isMediaHubMxUrl(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_11

    .line 1171
    iget-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$providerId:Ljava/lang/String;

    iget-object v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v7}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v0}, Lcom/gunes/tv/KoolResolverKt;->buildMediaHubMxResolverCacheKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1172
    invoke-static {v0, v6}, Lcom/gunes/tv/KoolResolverKt;->peekCachedKoolPlaybackUrl(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/KoolPlaybackResolveResult;

    move-result-object v7

    if-nez v7, :cond_3

    .line 1173
    invoke-static {v0, v12, v9, v12}, Lcom/gunes/tv/KoolResolverKt;->peekCachedKoolPlaybackUrl$default(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/KoolPlaybackResolveResult;

    move-result-object v7

    :cond_3
    if-nez v7, :cond_6

    .line 1176
    iget-boolean v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$allowDeepResolve:Z

    if-nez v8, :cond_4

    .line 1177
    new-instance v17, Lcom/gunes/tv/StreamHealthRecord;

    .line 1179
    sget-object v19, Lcom/gunes/tv/StreamHealthStatus;->UNKNOWN:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v28, 0xdc

    const/16 v29, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    .line 1177
    const-string v25, "API \u00e7\u00f6z\u00fcmlenmedi"

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v18, v0

    invoke-direct/range {v17 .. v29}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v17

    .line 1183
    :cond_4
    sget-object v8, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    new-instance v10, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2$$ExternalSyntheticLambda0;

    invoke-direct {v10, v0, v6}, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iput v11, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->label:I

    invoke-static {v8, v4, v5, v10, v12}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$runBlockingWithTimeout(Lcom/gunes/tv/ChannelStreamHealthManager;JLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v3, :cond_5

    goto/16 :goto_13

    :cond_5
    move-object/from16 v42, v6

    move-object v6, v0

    move-object/from16 v0, v42

    .line 1156
    :goto_1
    check-cast v7, Lcom/gunes/tv/KoolPlaybackResolveResult;

    move-object/from16 v42, v6

    move-object v6, v0

    move-object/from16 v0, v42

    :cond_6
    if-eqz v7, :cond_e

    .line 1189
    invoke-virtual {v7}, Lcom/gunes/tv/KoolPlaybackResolveResult;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/gunes/tv/PlayerFragmentSetupKt;->normalizeLiveStreamUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 1190
    invoke-virtual {v7}, Lcom/gunes/tv/KoolPlaybackResolveResult;->getHeaders()Ljava/util/Map;

    move-result-object v8

    invoke-static {v15, v8}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v24

    .line 1191
    sget-object v21, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1195
    iget-boolean v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$measureSegmentSpeed:Z

    .line 1196
    move-object/from16 v28, v1

    check-cast v28, Lkotlin/coroutines/Continuation;

    .line 1191
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$5:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$6:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iput v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->label:I

    move-object/from16 v22, v0

    move/from16 v25, v8

    move-wide/from16 v26, v13

    invoke-static/range {v21 .. v28}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$probeDirectMediaUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_7

    goto/16 :goto_13

    :cond_7
    move-object v11, v6

    move-object v10, v7

    move-object v9, v15

    move-object/from16 v13, v22

    move-object/from16 v6, v23

    move-wide/from16 v7, v26

    .line 1156
    :goto_2
    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;

    .line 1200
    invoke-virtual {v10}, Lcom/gunes/tv/KoolPlaybackResolveResult;->getFromCache()Z

    move-result v12

    if-eqz v12, :cond_b

    .line 1201
    iget-boolean v12, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$allowDeepResolve:Z

    if-eqz v12, :cond_b

    .line 1202
    instance-of v12, v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    if-eqz v12, :cond_b

    .line 1203
    move-object v12, v0

    check-cast v12, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    invoke-virtual {v12}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;->getRecord()Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v14

    invoke-virtual {v14}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v14

    sget-object v15, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v14, v15, :cond_b

    const/16 v14, 0x191

    .line 1204
    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x194

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x19a

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v14, v15, v4, v5}, [Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v12}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;->getRecord()Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/StreamHealthRecord;->getHttpCode()I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 1206
    const-string v4, "probe_expired"

    invoke-static {v13, v11, v4}, Lcom/gunes/tv/KoolResolverKt;->invalidateResolvedKoolUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1207
    sget-object v4, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    new-instance v5, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2$$ExternalSyntheticLambda1;

    invoke-direct {v5, v13, v11}, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$0:Ljava/lang/Object;

    iput-object v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$5:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$6:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$7:Ljava/lang/Object;

    iput-wide v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    const/4 v14, 0x3

    iput v14, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->label:I

    const-wide/16 v14, 0x1770

    invoke-static {v4, v14, v15, v5, v12}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$runBlockingWithTimeout(Lcom/gunes/tv/ChannelStreamHealthManager;JLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_8

    goto/16 :goto_13

    :cond_8
    move-wide/from16 v42, v7

    move-object v7, v10

    move-object v8, v11

    move-wide/from16 v10, v42

    .line 1156
    :goto_3
    check-cast v4, Lcom/gunes/tv/KoolPlaybackResolveResult;

    if-eqz v4, :cond_a

    .line 1216
    invoke-virtual {v4}, Lcom/gunes/tv/KoolPlaybackResolveResult;->getUrl()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/gunes/tv/PlayerFragmentSetupKt;->normalizeLiveStreamUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1217
    invoke-virtual {v4}, Lcom/gunes/tv/KoolPlaybackResolveResult;->getHeaders()Ljava/util/Map;

    move-result-object v12

    invoke-static {v9, v12}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v12

    move-object v14, v7

    move-object v7, v5

    .line 1218
    sget-object v5, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    move-object v15, v9

    .line 1222
    iget-boolean v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$measureSegmentSpeed:Z

    move-object/from16 v16, v8

    move-object v8, v12

    .line 1223
    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    .line 1218
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$0:Ljava/lang/Object;

    iput-object v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$5:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$6:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$7:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$8:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$9:Ljava/lang/Object;

    iput-wide v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    const/4 v0, 0x4

    iput v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->label:I

    move-object v6, v13

    invoke-static/range {v5 .. v12}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$probeDirectMediaUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_9

    goto/16 :goto_13

    .line 1156
    :cond_9
    :goto_4
    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;

    goto :goto_5

    :cond_a
    move-object v6, v13

    :goto_5
    move-object v3, v6

    goto :goto_6

    :cond_b
    move-object v3, v13

    .line 1229
    :goto_6
    instance-of v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    if-eqz v2, :cond_c

    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;->getRecord()Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v0

    return-object v0

    .line 1230
    :cond_c
    instance-of v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    if-eqz v2, :cond_d

    new-instance v2, Lcom/gunes/tv/StreamHealthRecord;

    .line 1232
    sget-object v4, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    .line 1233
    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->getHttpCode()I

    move-result v5

    .line 1234
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->getLatencyMs()J

    move-result-wide v6

    const/16 v13, 0xd0

    const/4 v14, 0x0

    const-wide/16 v8, 0x0

    .line 1230
    const-string v10, "Ge\u00e7ersiz API yan\u0131t\u0131 (HTML)"

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v2 .. v14}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v2

    .line 1228
    :cond_d
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :cond_e
    move-object/from16 v22, v0

    move-wide/from16 v26, v13

    .line 1240
    invoke-static/range {v22 .. v22}, Lcom/gunes/tv/KoolResolverKt;->isKnownMediaHubMxHost(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static/range {v22 .. v22}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isXtreamLiveUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_7

    :cond_f
    move-object/from16 v0, v22

    move-wide/from16 v13, v26

    goto :goto_8

    .line 1241
    :cond_10
    :goto_7
    new-instance v21, Lcom/gunes/tv/StreamHealthRecord;

    .line 1243
    sget-object v23, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    .line 1245
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v2

    sub-long v2, v2, v26

    const-wide/16 v4, 0x1

    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v25

    const/16 v32, 0xd0

    const/16 v33, 0x0

    const/16 v24, -0x1

    const-wide/16 v27, 0x0

    .line 1241
    const-string v29, "API \u00e7\u00f6z\u00fclemedi"

    const/16 v30, 0x0

    const/16 v31, 0x0

    invoke-direct/range {v21 .. v33}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v21

    .line 1251
    :cond_11
    :goto_8
    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isWatchtivoOrStalkerLiveUrl(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_13

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isXtreamLiveUrl(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12

    goto :goto_9

    :cond_12
    move/from16 v4, v17

    goto :goto_a

    :cond_13
    :goto_9
    move v4, v11

    :goto_a
    if-nez v4, :cond_18

    .line 1255
    sget-object v5, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v5, v0}, Lcom/gunes/tv/IframeResolverPipeline;->getCachedStream(Ljava/lang/String;)Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    move-result-object v9

    if-eqz v9, :cond_18

    .line 1256
    invoke-virtual {v9}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_18

    .line 1257
    invoke-virtual {v9}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getHeaders()Ljava/util/Map;

    move-result-object v5

    invoke-static {v15, v5}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v25

    .line 1258
    sget-object v22, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1260
    invoke-virtual {v9}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object v24

    .line 1262
    iget-boolean v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$measureSegmentSpeed:Z

    .line 1263
    move-object/from16 v29, v1

    check-cast v29, Lkotlin/coroutines/Continuation;

    .line 1258
    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$0:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    invoke-static/range {v25 .. v25}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iput v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->I$0:I

    const/4 v6, 0x5

    iput v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->label:I

    move-object/from16 v23, v0

    move/from16 v26, v5

    move-wide/from16 v27, v13

    invoke-static/range {v22 .. v29}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$probeDirectMediaUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_14

    goto/16 :goto_13

    :cond_14
    move-object v13, v15

    move-object/from16 v14, v23

    .line 1156
    :goto_b
    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;

    .line 1265
    instance-of v5, v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    if-eqz v5, :cond_16

    .line 1266
    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;->getRecord()Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v5

    sget-object v6, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v5, v6, :cond_15

    .line 1267
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;->getRecord()Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v5

    sget-object v6, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v5, v6, :cond_16

    .line 1269
    :cond_15
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;->getRecord()Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v0

    return-object v0

    .line 1271
    :cond_16
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v9}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->getVideoUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v14, v5}, Lcom/gunes/tv/IframeResolverPipeline;->invalidateCachedStream(Ljava/lang/String;Ljava/lang/String;)V

    .line 1272
    iget-boolean v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$allowDeepResolve:Z

    if-nez v0, :cond_17

    .line 1273
    new-instance v29, Lcom/gunes/tv/StreamHealthRecord;

    .line 1275
    sget-object v31, Lcom/gunes/tv/StreamHealthStatus;->WEB_IFRAME:Lcom/gunes/tv/StreamHealthStatus;

    .line 1277
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v2

    sub-long v2, v2, v27

    const-wide/16 v4, 0x1

    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v33

    const/16 v40, 0xd0

    const/16 v41, 0x0

    const/16 v32, 0xc8

    const-wide/16 v35, 0x0

    .line 1273
    const-string v37, "Web/Iframe"

    const/16 v38, 0x0

    const/16 v39, 0x0

    move-object/from16 v30, v14

    invoke-direct/range {v29 .. v41}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v29

    :cond_17
    move-object/from16 v30, v14

    move v5, v4

    move-object/from16 v33, v13

    move-object/from16 v4, v30

    :goto_c
    move-wide/from16 v13, v27

    goto :goto_d

    :cond_18
    move-object/from16 v23, v0

    move-wide/from16 v27, v13

    move v5, v4

    move-object/from16 v33, v15

    move-object/from16 v4, v23

    goto :goto_c

    :goto_d
    if-nez v5, :cond_1a

    .line 1286
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v0, v4}, Lcom/gunes/tv/IframeResolverPipeline;->canHandleNative(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_e

    :catchall_0
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_e
    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_19

    move-object v0, v6

    :cond_19
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1a

    move v10, v11

    goto :goto_f

    :cond_1a
    move/from16 v10, v17

    .line 1287
    :goto_f
    iget-boolean v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$allowDeepResolve:Z

    if-eqz v0, :cond_1c

    if-eqz v10, :cond_1c

    .line 1288
    sget-object v31, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1291
    iget-boolean v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$measureSegmentSpeed:Z

    .line 1294
    sget-object v6, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v6}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v6

    sub-long/2addr v6, v13

    const-wide/16 v8, 0x1

    invoke-static {v6, v7, v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v38

    move-object/from16 v40, v1

    check-cast v40, Lkotlin/coroutines/Continuation;

    .line 1288
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$0:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    invoke-static/range {v33 .. v33}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    iput-wide v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iput v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->I$0:I

    iput v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->I$1:I

    const/4 v2, 0x6

    iput v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->label:I

    const/16 v37, 0xc8

    move/from16 v34, v0

    move-object/from16 v32, v4

    move-wide/from16 v35, v13

    invoke-static/range {v31 .. v40}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$resolveAndProbeHtmlIframe(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/util/Map;ZJIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_1b

    goto/16 :goto_13

    :cond_1b
    return-object v0

    :cond_1c
    move-wide v6, v13

    move-object/from16 v15, v33

    if-eqz v5, :cond_1d

    .line 1299
    invoke-static {v4}, Lcom/gunes/tv/PlayerFragmentSetupKt;->normalizeLiveStreamUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v33, v0

    goto :goto_10

    :cond_1d
    move-object/from16 v33, v4

    .line 1301
    :goto_10
    sget-object v31, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1305
    iget-boolean v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$measureSegmentSpeed:Z

    .line 1306
    move-object/from16 v38, v1

    check-cast v38, Lkotlin/coroutines/Continuation;

    .line 1301
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$0:Ljava/lang/Object;

    iput-object v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    iput-object v15, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    invoke-static/range {v33 .. v33}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    const/4 v8, 0x0

    iput-object v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    iput-wide v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iput v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->I$0:I

    iput v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->I$1:I

    const/4 v8, 0x7

    iput v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->label:I

    move/from16 v35, v0

    move-object/from16 v32, v4

    move-wide/from16 v36, v6

    move-object/from16 v34, v15

    invoke-static/range {v31 .. v38}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$probeDirectMediaUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    move-wide/from16 v35, v36

    if-ne v0, v3, :cond_1e

    goto/16 :goto_13

    :cond_1e
    move v4, v5

    move-object/from16 v19, v15

    move-object/from16 v18, v32

    move-object/from16 v5, v33

    move-wide/from16 v7, v35

    .line 1156
    :goto_11
    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;

    .line 1309
    instance-of v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    if-eqz v6, :cond_1f

    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;->getRecord()Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v0

    goto/16 :goto_15

    .line 1310
    :cond_1f
    instance-of v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    if-eqz v6, :cond_23

    .line 1311
    iget-boolean v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$allowDeepResolve:Z

    if-nez v6, :cond_21

    .line 1312
    new-instance v20, Lcom/gunes/tv/StreamHealthRecord;

    .line 1314
    sget-object v22, Lcom/gunes/tv/StreamHealthStatus;->WEB_IFRAME:Lcom/gunes/tv/StreamHealthStatus;

    .line 1315
    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->getHttpCode()I

    move-result v23

    .line 1316
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->getLatencyMs()J

    move-result-wide v24

    .line 1317
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->getHttpCode()I

    move-result v0

    move/from16 v2, v16

    if-ne v0, v2, :cond_20

    .line 1318
    const-string v0, "Taray\u0131c\u0131 do\u011frulamas\u0131 (403)"

    goto :goto_12

    .line 1320
    :cond_20
    const-string v0, "Web/Iframe"

    :goto_12
    move-object/from16 v28, v0

    const/16 v31, 0xd0

    const/16 v32, 0x0

    const-wide/16 v26, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v21, v18

    .line 1312
    invoke-direct/range {v20 .. v32}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v20

    goto :goto_15

    .line 1324
    :cond_21
    sget-object v17, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1327
    iget-boolean v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->$measureSegmentSpeed:Z

    .line 1329
    move-object v9, v0

    check-cast v9, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    invoke-virtual {v9}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->getHttpCode()I

    move-result v23

    .line 1330
    invoke-virtual {v9}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->getLatencyMs()J

    move-result-wide v24

    move-object/from16 v26, v1

    check-cast v26, Lkotlin/coroutines/Continuation;

    .line 1324
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$0:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$1:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$2:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$3:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->L$4:Ljava/lang/Object;

    iput-wide v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->J$0:J

    iput v4, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->I$0:I

    iput v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->I$1:I

    const/16 v0, 0x8

    iput v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;->label:I

    move/from16 v20, v6

    move-wide/from16 v21, v7

    invoke-static/range {v17 .. v26}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$resolveAndProbeHtmlIframe(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/util/Map;ZJIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_22

    :goto_13
    return-object v3

    :cond_22
    :goto_14
    check-cast v0, Lcom/gunes/tv/StreamHealthRecord;

    :goto_15
    return-object v0

    .line 1300
    :cond_23
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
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
