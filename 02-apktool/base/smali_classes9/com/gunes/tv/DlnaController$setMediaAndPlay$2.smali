.class final Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "DlnaController.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/DlnaController;->setMediaAndPlay-BWLJW6A(Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lkotlin/Result<",
        "+",
        "Lkotlin/Unit;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Result;",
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
    c = "com.gunes.tv.DlnaController$setMediaAndPlay$2"
    f = "DlnaController.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $device:Lcom/gunes/tv/DlnaDevice;

.field final synthetic $mediaUrl:Ljava/lang/String;

.field final synthetic $title:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/DlnaController;


# direct methods
.method constructor <init>(Lcom/gunes/tv/DlnaController;Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/DlnaController;",
            "Lcom/gunes/tv/DlnaDevice;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->this$0:Lcom/gunes/tv/DlnaController;

    iput-object p2, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->$device:Lcom/gunes/tv/DlnaDevice;

    iput-object p3, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->$mediaUrl:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->$title:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;

    iget-object v1, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->this$0:Lcom/gunes/tv/DlnaController;

    iget-object v2, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->$device:Lcom/gunes/tv/DlnaDevice;

    iget-object v3, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->$mediaUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->$title:Ljava/lang/String;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;-><init>(Lcom/gunes/tv/DlnaController;Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    const-string v0, "SetAVTransportURI (empty metadata) failed, retrying with DIDL metadata: "

    iget-object v1, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 108
    iget v1, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->label:I

    if-nez v1, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 109
    iget-object p1, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->this$0:Lcom/gunes/tv/DlnaController;

    iget-object v1, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->$device:Lcom/gunes/tv/DlnaDevice;

    iget-object v2, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->$mediaUrl:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/DlnaController$setMediaAndPlay$2;->$title:Ljava/lang/String;

    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 111
    :try_start_1
    const-string v4, ""

    invoke-static {p1, v1, v2, v4}, Lcom/gunes/tv/DlnaController;->access$setAvTransportUri(Lcom/gunes/tv/DlnaController;Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 113
    :try_start_2
    const-string v5, "DlnaController"

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    invoke-static {p1, v2, v3}, Lcom/gunes/tv/DlnaController;->access$buildDidlMetadata(Lcom/gunes/tv/DlnaController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/gunes/tv/DlnaController;->access$xmlEscape(Lcom/gunes/tv/DlnaController;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 115
    invoke-static {p1, v1, v2, v0}, Lcom/gunes/tv/DlnaController;->access$setAvTransportUri(Lcom/gunes/tv/DlnaController;Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    :goto_0
    invoke-static {p1, v1}, Lcom/gunes/tv/DlnaController;->access$play(Lcom/gunes/tv/DlnaController;Lcom/gunes/tv/DlnaDevice;)V

    .line 118
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 109
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_1
    invoke-static {p1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object p1

    return-object p1

    .line 108
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
