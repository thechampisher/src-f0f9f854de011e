.class final Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentSetup.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentSetupKt;->attemptDetectedFormatRecovery(Lcom/gunes/tv/PlayerFragment;)Z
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
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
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
    c = "com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1"
    f = "PlayerFragmentSetup.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1
    }
    l = {
        0x5f8,
        0x5fe
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "$this$invokeSuspend_u24lambda_u240",
        "$i$a$-runCatching-PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1",
        "$this$launch",
        "detectedFormat"
    }
    s = {
        "L$0",
        "L$1",
        "I$0",
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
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

.field final synthetic $requestId:J

.field final synthetic $sourceUrl:Ljava/lang/String;

.field final synthetic $this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/PlayerFragment;JLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$sourceUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$headers:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    iput-wide p4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$requestId:J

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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$sourceUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$headers:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    iget-wide v4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$requestId:J

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/PlayerFragment;JLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->L$0:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 1526
    iget v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v4, :cond_1

    if-ne v0, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MediaSourceType;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1527
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$sourceUrl:Ljava/lang/String;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$headers:Ljava/util/Map;

    :try_start_1
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 1528
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1$1;

    const/4 v7, 0x0

    invoke-direct {v6, p1, v0, v7}, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1$1;-><init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->L$0:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->L$1:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->I$0:I

    iput v4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->label:I

    invoke-static {v5, v6, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_3

    goto :goto_3

    :cond_3
    :goto_0
    check-cast p1, Lcom/gunes/tv/MediaSourceType;

    .line 1527
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1529
    :goto_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v4

    if-nez v4, :cond_4

    goto :goto_2

    .line 1530
    :cond_4
    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Format tespiti hata sonras\u00c4\u00b1 ba\u00c5\u0178ar\u00c4\u00b1s\u00c4\u00b1z: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1531
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    .line 1529
    :goto_2
    move-object v8, p1

    check-cast v8, Lcom/gunes/tv/MediaSourceType;

    .line 1534
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$this_attemptDetectedFormatRecovery:Lcom/gunes/tv/PlayerFragment;

    iget-wide v6, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$requestId:J

    iget-object v9, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$sourceUrl:Ljava/lang/String;

    iget-object v10, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->$headers:Ljava/util/Map;

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v11}, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1;-><init>(Lcom/gunes/tv/PlayerFragment;JLcom/gunes/tv/MediaSourceType;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->L$1:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1;->label:I

    invoke-static {p1, v4, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_5

    :goto_3
    return-object v2

    .line 1567
    :cond_5
    :goto_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
