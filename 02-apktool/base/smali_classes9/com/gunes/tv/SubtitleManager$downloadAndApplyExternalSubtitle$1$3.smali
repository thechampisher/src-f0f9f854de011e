.class final Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SubtitleManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.SubtitleManager$downloadAndApplyExternalSubtitle$1$3"
    f = "SubtitleManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $e:Ljava/lang/Exception;

.field final synthetic $myGen:J

.field final synthetic $onError:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showToast:Z

.field final synthetic $subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;JLjava/lang/Exception;ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SubtitleManager;",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            "J",
            "Ljava/lang/Exception;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    iput-wide p3, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$myGen:J

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$e:Ljava/lang/Exception;

    iput-boolean p6, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$showToast:Z

    iput-object p7, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$onError:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    iget-wide v3, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$myGen:J

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$e:Ljava/lang/Exception;

    iget-boolean v6, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$showToast:Z

    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$onError:Lkotlin/jvm/functions/Function1;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;-><init>(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;JLjava/lang/Exception;ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 837
    iget v0, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->label:I

    if-nez v0, :cond_6

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 838
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getInFlightOrLoadedExternalSubUrl$p(Lcom/gunes/tv/SubtitleManager;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 839
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->this$0:Lcom/gunes/tv/SubtitleManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/gunes/tv/SubtitleManager;->access$setInFlightOrLoadedExternalSubUrl$p(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V

    .line 841
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getExternalSubtitleLoadGen$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$myGen:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_1

    .line 842
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 844
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$e:Ljava/lang/Exception;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Harici altyaz\u0131 indirme hatas\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SubtitleManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    iget-boolean p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$showToast:Z

    const-string v0, "Bilinmeyen hata"

    if-eqz p1, :cond_3

    .line 847
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object p1

    .line 848
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$e:Ljava/lang/Exception;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    move-object v1, v0

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Altyaz\u0131 indirilemedi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    .line 846
    invoke-static {p1, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 850
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 852
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$onError:Lkotlin/jvm/functions/Function1;

    if-eqz p1, :cond_5

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;->$e:Ljava/lang/Exception;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    move-object v0, v1

    :goto_0
    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 853
    :cond_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 837
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
