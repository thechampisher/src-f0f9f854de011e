.class final Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodLookAheadSubtitleEngine.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$7"
    f = "VodLookAheadSubtitleEngine.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $e:Ljava/lang/Exception;

.field final synthetic $hasReadyAhead:Z

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/Exception;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine;",
            "Ljava/lang/Exception;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iput-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->$e:Ljava/lang/Exception;

    iput-boolean p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->$hasReadyAhead:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->$e:Ljava/lang/Exception;

    iget-boolean v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->$hasReadyAhead:Z

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/Exception;ZLkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 565
    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->label:I

    if-nez v0, :cond_4

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 566
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 567
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    .line 568
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->$e:Ljava/lang/Exception;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x30

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "Tekrar deneniyor"

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u26a0\ufe0f AI ge\u00e7ici gecikme: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 569
    iget-boolean v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$7;->$hasReadyAhead:Z

    xor-int/lit8 v2, v1, 0x1

    if-eqz v1, :cond_2

    const-wide/16 v3, 0x0

    goto :goto_0

    :cond_2
    const-wide/16 v3, 0xfa0

    .line 567
    :goto_0
    invoke-static {p1, v0, v2, v3, v4}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$updateStatus(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;ZJ)V

    .line 573
    :cond_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 565
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
