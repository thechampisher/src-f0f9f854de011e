.class public final Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;
.super Lokio/ForwardingSink;
.source "WifiTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->writeTo(Lokio/BufferedSink;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0003H\u0016R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0004\u0010\u0005\"\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0005\u00a8\u0006\u000f"
    }
    d2 = {
        "com/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1",
        "Lokio/ForwardingSink;",
        "bytesWritten",
        "",
        "getBytesWritten",
        "()J",
        "setBytesWritten",
        "(J)V",
        "total",
        "getTotal",
        "write",
        "",
        "source",
        "Lokio/Buffer;",
        "byteCount",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $lastProgressUpdate:Lkotlin/jvm/internal/Ref$LongRef;

.field final synthetic $serverDisplayName:Ljava/lang/String;

.field final synthetic $startTime:J

.field private bytesWritten:J

.field final synthetic this$0:Lcom/gunes/tv/WifiTransferManager;

.field private final total:J


# direct methods
.method constructor <init>(Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;Lokio/BufferedSink;Lkotlin/jvm/internal/Ref$LongRef;JLcom/gunes/tv/WifiTransferManager;Ljava/lang/String;)V
    .locals 0

    iput-object p3, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->$lastProgressUpdate:Lkotlin/jvm/internal/Ref$LongRef;

    iput-wide p4, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->$startTime:J

    iput-object p6, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iput-object p7, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->$serverDisplayName:Ljava/lang/String;

    .line 733
    check-cast p2, Lokio/Sink;

    invoke-direct {p0, p2}, Lokio/ForwardingSink;-><init>(Lokio/Sink;)V

    .line 735
    invoke-virtual {p1}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->contentLength()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->total:J

    return-void
.end method


# virtual methods
.method public final getBytesWritten()J
    .locals 2

    .line 734
    iget-wide v0, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->bytesWritten:J

    return-wide v0
.end method

.method public final getTotal()J
    .locals 2

    .line 735
    iget-wide v0, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->total:J

    return-wide v0
.end method

.method public final setBytesWritten(J)V
    .locals 0

    .line 734
    iput-wide p1, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->bytesWritten:J

    return-void
.end method

.method public write(Lokio/Buffer;J)V
    .locals 12

    const-string/jumbo v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 738
    invoke-super {p0, p1, p2, p3}, Lokio/ForwardingSink;->write(Lokio/Buffer;J)V

    .line 739
    iget-wide v0, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->bytesWritten:J

    add-long/2addr v0, p2

    iput-wide v0, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->bytesWritten:J

    .line 740
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 741
    iget-object p3, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->$lastProgressUpdate:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v0, p3, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0xc8

    cmp-long p3, v0, v2

    if-gtz p3, :cond_1

    iget-wide v0, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->bytesWritten:J

    iget-wide v2, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->total:J

    cmp-long p3, v0, v2

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 742
    :cond_1
    :goto_0
    iget-object p3, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->$lastProgressUpdate:Lkotlin/jvm/internal/Ref$LongRef;

    iput-wide p1, p3, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 743
    iget-wide v0, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->$startTime:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x1

    invoke-static {p1, p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p1

    long-to-double p1, p1

    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double/2addr p1, v0

    const-wide/16 v0, 0x0

    cmpl-double p3, p1, v0

    if-lez p3, :cond_2

    .line 744
    iget-wide v0, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->bytesWritten:J

    long-to-double v0, v0

    div-double/2addr v0, p1

    double-to-long p1, v0

    goto :goto_1

    :cond_2
    const-wide/16 p1, 0x0

    :goto_1
    move-wide v4, p1

    .line 745
    iget-wide p1, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->bytesWritten:J

    iget-wide v0, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->total:J

    cmp-long p1, p1, v0

    if-ltz p1, :cond_3

    .line 746
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {p1}, Lcom/gunes/tv/WifiTransferManager;->access$getContext$p(Lcom/gunes/tv/WifiTransferManager;)Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->cloud_server_waiting_link:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 748
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {p1}, Lcom/gunes/tv/WifiTransferManager;->access$getContext$p(Lcom/gunes/tv/WifiTransferManager;)Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->cloud_uploading_to:I

    iget-object p3, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->$serverDisplayName:Ljava/lang/String;

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_2
    move-object v2, p1

    .line 745
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 750
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {p1}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p2

    move-object v7, p2

    check-cast v7, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1$write$1;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    const/4 v6, 0x0

    move-object v3, p0

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1$write$1;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;JLkotlin/coroutines/Continuation;)V

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v8, 0x0

    move-object v6, p1

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
