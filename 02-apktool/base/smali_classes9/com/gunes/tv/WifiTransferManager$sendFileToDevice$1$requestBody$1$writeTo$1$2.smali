.class final Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WifiTransferManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;->writeTo(Lokio/BufferedSink;)V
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
    c = "com.gunes.tv.WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2"
    f = "WifiTransferManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $bytesRead:Lkotlin/jvm/internal/Ref$LongRef;

.field final synthetic $fileNameToSend:Ljava/lang/String;

.field final synthetic $speed:J

.field final synthetic $totalLength:J

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WifiTransferManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Lkotlin/jvm/internal/Ref$LongRef;JJLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WifiTransferManager;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/internal/Ref$LongRef;",
            "JJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$fileNameToSend:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$bytesRead:Lkotlin/jvm/internal/Ref$LongRef;

    iput-wide p4, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$totalLength:J

    iput-wide p6, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$speed:J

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

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iget-object v2, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$fileNameToSend:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$bytesRead:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v4, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$totalLength:J

    iget-wide v6, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$speed:J

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Lkotlin/jvm/internal/Ref$LongRef;JJLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 602
    iget v0, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 603
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-virtual {p1}, Lcom/gunes/tv/WifiTransferManager;->getListener()Lcom/gunes/tv/WifiTransferListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 604
    new-instance v0, Lcom/gunes/tv/TransferProgress;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$fileNameToSend:Ljava/lang/String;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$bytesRead:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v2, v2, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    iget-wide v4, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$totalLength:J

    iget-wide v6, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;->$speed:J

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/TransferProgress;-><init>(Ljava/lang/String;JJJ)V

    .line 603
    invoke-interface {p1, v0}, Lcom/gunes/tv/WifiTransferListener;->onTransferProgress(Lcom/gunes/tv/TransferProgress;)V

    .line 606
    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 602
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
