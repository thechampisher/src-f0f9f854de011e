.class final Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;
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
    c = "com.gunes.tv.SubtitleManager$downloadAndApplyExternalSubtitle$1$2"
    f = "SubtitleManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $finalName:Ljava/lang/String;

.field final synthetic $myGen:J

.field final synthetic $onComplete:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showToast:Z

.field final synthetic $subLangCode:Ljava/lang/String;

.field final synthetic $targetFile:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SubtitleManager;JLkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SubtitleManager;",
            "J",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput-wide p2, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$myGen:J

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$targetFile:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$subLangCode:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$finalName:Ljava/lang/String;

    iput-boolean p7, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$showToast:Z

    iput-object p8, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$onComplete:Lkotlin/jvm/functions/Function0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-wide v2, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$myGen:J

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$targetFile:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$subLangCode:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$finalName:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$showToast:Z

    iget-object v8, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$onComplete:Lkotlin/jvm/functions/Function0;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;-><init>(Lcom/gunes/tv/SubtitleManager;JLkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 822
    iget v0, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 823
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getExternalSubtitleLoadGen$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$myGen:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    .line 824
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 826
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->this$0:Lcom/gunes/tv/SubtitleManager;

    .line 827
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$targetFile:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Ljava/io/File;

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string p1, "fromFile(...)"

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 829
    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$subLangCode:Ljava/lang/String;

    .line 830
    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$finalName:Ljava/lang/String;

    .line 831
    iget-boolean v5, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$showToast:Z

    .line 832
    iget-wide v6, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$myGen:J

    invoke-static {v6, v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v2, 0x0

    .line 826
    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;->loadExternalSubtitle(Landroid/net/Uri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/Long;)V

    .line 834
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;->$onComplete:Lkotlin/jvm/functions/Function0;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 835
    :cond_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 822
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
