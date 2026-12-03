.class final Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;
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
    c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$4"
    f = "VodLookAheadSubtitleEngine.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $targetLang:Ljava/lang/String;

.field final synthetic $wasEmptyBefore:Z

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine;",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iput-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->$targetLang:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->$wasEmptyBefore:Z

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

    new-instance p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->$targetLang:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->$wasEmptyBefore:Z

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;-><init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 535
    iget v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 536
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 537
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$publishCurrentCues(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    .line 538
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->$targetLang:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager;->findTargetLanguageOption(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move-result-object p1

    .line 539
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$currentLeadSeconds(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)I

    move-result v0

    .line 540
    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    .line 541
    invoke-virtual {p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getFlag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getNativeName()Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getSegments$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\ud83d\udfe2 AI Altyaz\u0131 haz\u0131r: +"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " sn \u00f6nden ("

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2022 "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " sat\u0131r)"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 543
    iget-boolean v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$startWorkerPipeline$1$4;->$wasEmptyBefore:Z

    if-eqz v0, :cond_0

    const-wide/16 v2, 0xc80

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x0

    :goto_0
    const/4 v0, 0x0

    .line 540
    invoke-static {v1, p1, v0, v2, v3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$updateStatus(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Ljava/lang/String;ZJ)V

    .line 546
    :cond_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 535
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
