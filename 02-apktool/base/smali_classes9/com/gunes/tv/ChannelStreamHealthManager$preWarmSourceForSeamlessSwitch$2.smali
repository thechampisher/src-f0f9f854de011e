.class final Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager;->preWarmSourceForSeamlessSwitch(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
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
    c = "com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2"
    f = "ChannelStreamHealthManager.kt"
    i = {
        0x0
    }
    l = {
        0x385
    }
    m = "invokeSuspend"
    n = {
        "startMs"
    }
    s = {
        "J$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $channel:Lcom/gunes/tv/Channel;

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

.field final synthetic $timeoutMs:J

.field J$0:J

.field label:I


# direct methods
.method constructor <init>(JLcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lcom/gunes/tv/ChannelStreamSource;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;",
            ">;)V"
        }
    .end annotation

    iput-wide p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$timeoutMs:J

    iput-object p3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$source:Lcom/gunes/tv/ChannelStreamSource;

    iput-object p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$channel:Lcom/gunes/tv/Channel;

    iput-object p5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$providerHeaders:Ljava/util/Map;

    iput-object p6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$providerId:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;

    iget-wide v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$timeoutMs:J

    iget-object v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$source:Lcom/gunes/tv/ChannelStreamSource;

    iget-object v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$channel:Lcom/gunes/tv/Channel;

    iget-object v5, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$providerHeaders:Ljava/util/Map;

    iget-object v6, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$providerId:Ljava/lang/String;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;-><init>(JLcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 899
    iget v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 900
    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v11

    .line 901
    iget-wide v14, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$timeoutMs:J

    new-instance v4, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;

    iget-object v5, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$source:Lcom/gunes/tv/ChannelStreamSource;

    iget-object v6, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$channel:Lcom/gunes/tv/Channel;

    iget-object v7, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$providerHeaders:Ljava/util/Map;

    iget-object v8, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$providerId:Ljava/lang/String;

    iget-wide v9, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->$timeoutMs:J

    const/4 v13, 0x0

    invoke-direct/range {v4 .. v13}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;-><init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;JJLkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/Continuation;

    iput-wide v11, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->J$0:J

    iput v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;->label:I

    invoke-static {v14, v15, v4, v2}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull(JLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    check-cast v2, Ljava/lang/Boolean;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    .line 1046
    :goto_1
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1
.end method
