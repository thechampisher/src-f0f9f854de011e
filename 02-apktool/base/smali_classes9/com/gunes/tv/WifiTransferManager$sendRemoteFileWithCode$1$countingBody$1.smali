.class public final Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;
.super Lokhttp3/RequestBody;
.source "WifiTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\n\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016\u00a8\u0006\n"
    }
    d2 = {
        "com/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1",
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
.field final synthetic $lastProgressUpdate:Lkotlin/jvm/internal/Ref$LongRef;

.field final synthetic $rawBody:Lokhttp3/RequestBody;

.field final synthetic $serverDisplayName:Ljava/lang/String;

.field final synthetic $startTime:J

.field final synthetic this$0:Lcom/gunes/tv/WifiTransferManager;


# direct methods
.method constructor <init>(Lokhttp3/RequestBody;Lkotlin/jvm/internal/Ref$LongRef;JLcom/gunes/tv/WifiTransferManager;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->$rawBody:Lokhttp3/RequestBody;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->$lastProgressUpdate:Lkotlin/jvm/internal/Ref$LongRef;

    iput-wide p3, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->$startTime:J

    iput-object p5, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iput-object p6, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->$serverDisplayName:Ljava/lang/String;

    .line 729
    invoke-direct {p0}, Lokhttp3/RequestBody;-><init>()V

    return-void
.end method


# virtual methods
.method public contentLength()J
    .locals 2

    .line 731
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->$rawBody:Lokhttp3/RequestBody;

    invoke-virtual {v0}, Lokhttp3/RequestBody;->contentLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 1

    .line 730
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->$rawBody:Lokhttp3/RequestBody;

    invoke-virtual {v0}, Lokhttp3/RequestBody;->contentType()Lokhttp3/MediaType;

    move-result-object v0

    return-object v0
.end method

.method public writeTo(Lokio/BufferedSink;)V
    .locals 9

    const-string/jumbo v0, "sink"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 733
    new-instance v1, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;

    iget-object v4, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->$lastProgressUpdate:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v5, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->$startTime:J

    iget-object v7, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    iget-object v8, p0, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->$serverDisplayName:Ljava/lang/String;

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;-><init>(Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;Lokio/BufferedSink;Lkotlin/jvm/internal/Ref$LongRef;JLcom/gunes/tv/WifiTransferManager;Ljava/lang/String;)V

    .line 756
    check-cast v1, Lokio/Sink;

    invoke-static {v1}, Lokio/Okio;->buffer(Lokio/Sink;)Lokio/BufferedSink;

    move-result-object p1

    .line 757
    iget-object v0, v2, Lcom/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;->$rawBody:Lokhttp3/RequestBody;

    invoke-virtual {v0, p1}, Lokhttp3/RequestBody;->writeTo(Lokio/BufferedSink;)V

    .line 758
    invoke-interface {p1}, Lokio/BufferedSink;->flush()V

    return-void
.end method
