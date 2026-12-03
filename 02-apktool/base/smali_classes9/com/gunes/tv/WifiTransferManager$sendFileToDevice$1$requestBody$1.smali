.class public final Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;
.super Lokhttp3/RequestBody;
.source "WifiTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWifiTransferManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WifiTransferManager.kt\ncom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1362:1\n1#2:1363\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\n\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016\u00a8\u0006\n"
    }
    d2 = {
        "com/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1",
        "Lokhttp3/RequestBody;",
        "contentType",
        "Lokhttp3/MediaType;",
        "contentLength",
        "",
        "writeTo",
        "",
        "sink",
        "Lokio/BufferedSink;",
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
.field final synthetic $file:Ljava/io/File;

.field final synthetic $fileNameToSend:Ljava/lang/String;

.field final synthetic $totalLength:J

.field final synthetic this$0:Lcom/gunes/tv/WifiTransferManager;


# direct methods
.method constructor <init>(JLjava/io/File;Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;)V
    .locals 0

    iput-wide p1, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;->$totalLength:J

    iput-object p3, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;->$file:Ljava/io/File;

    iput-object p4, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iput-object p5, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;->$fileNameToSend:Ljava/lang/String;

    .line 579
    invoke-direct {p0}, Lokhttp3/RequestBody;-><init>()V

    return-void
.end method


# virtual methods
.method public contentLength()J
    .locals 2

    .line 581
    iget-wide v0, p0, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;->$totalLength:J

    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 2

    .line 580
    sget-object v0, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    const-string v1, "application/octet-stream"

    invoke-virtual {v0, v1}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    return-object v0
.end method

.method public writeTo(Lokio/BufferedSink;)V
    .locals 24

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string/jumbo v2, "sink"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/io/FileInputStream;

    .line 584
    iget-object v3, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;->$file:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/Closeable;

    iget-object v4, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iget-object v5, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;->$fileNameToSend:Ljava/lang/String;

    iget-wide v7, v1, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1;->$totalLength:J

    :try_start_0
    move-object v12, v2

    check-cast v12, Ljava/io/FileInputStream;

    const/16 v3, 0x2000

    .line 585
    new-array v13, v3, [B

    .line 586
    new-instance v6, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 587
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const-wide/16 v16, 0x0

    .line 591
    :goto_0
    invoke-virtual {v12, v13}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    const/4 v11, -0x1

    if-eq v3, v11, :cond_2

    const/4 v11, 0x0

    .line 592
    invoke-interface {v0, v13, v11, v3}, Lokio/BufferedSink;->write([BII)Lokio/BufferedSink;

    .line 593
    iget-wide v14, v6, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    int-to-long v0, v3

    add-long/2addr v14, v0

    iput-wide v14, v6, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 595
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long v14, v0, v9

    const-wide/16 v18, 0xc8

    cmp-long v3, v14, v18

    if-ltz v3, :cond_1

    long-to-double v9, v14

    const-wide v14, 0x408f400000000000L    # 1000.0

    div-double/2addr v9, v14

    const-wide/16 v14, 0x0

    cmpl-double v3, v9, v14

    if-lez v3, :cond_0

    .line 598
    iget-wide v14, v6, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long v14, v14, v16

    long-to-double v14, v14

    div-double/2addr v14, v9

    double-to-long v9, v14

    goto :goto_1

    :cond_0
    const-wide/16 v9, 0x0

    .line 600
    :goto_1
    iget-wide v14, v6, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 602
    invoke-static {v4}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v18

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    move-object/from16 v19, v3

    check-cast v19, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;

    const/4 v11, 0x0

    invoke-direct/range {v3 .. v11}, Lcom/gunes/tv/WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2;-><init>(Lcom/gunes/tv/WifiTransferManager;Ljava/lang/String;Lkotlin/jvm/internal/Ref$LongRef;JJLkotlin/coroutines/Continuation;)V

    move-object/from16 v21, v3

    check-cast v21, Lkotlin/jvm/functions/Function2;

    const/16 v22, 0x2

    const/16 v23, 0x0

    const/16 v20, 0x0

    invoke-static/range {v18 .. v23}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-wide v9, v0

    move-wide/from16 v16, v14

    :cond_1
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    goto :goto_0

    .line 609
    :cond_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 584
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-void

    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {v2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method
