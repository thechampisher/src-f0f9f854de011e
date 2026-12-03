.class Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;
.super Ljava/lang/Object;
.source "GeckoMediaDrmBridgeV21.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->resumePendingOperations()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)V
    .locals 0

    .line 641
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 644
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$fgetmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 647
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$fgetmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

    move-result-object v2

    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;->mSession:Ljava/nio/ByteBuffer;

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$fgetmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

    move-result-object v3

    iget-object v3, v3, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;->mData:[B

    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v4}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$fgetmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

    move-result-object v4

    iget-object v4, v4, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;->mMimeType:Ljava/lang/String;

    .line 648
    invoke-static {v1, v2, v3, v4}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$mgetKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;

    move-result-object v1
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 656
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v2, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$fputmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;)V

    .line 658
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$fgetmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

    move-result-object v2

    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;->mSession:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-static {v0, v2, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$mrequestLicense(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;[BLandroid/media/MediaDrm$KeyRequest;)V

    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    .line 653
    :catch_0
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    iget-object v1, v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->LOGTAG:Ljava/lang/String;

    const-string v2, "Cannot get key request after provisioning!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 656
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v1, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$fputmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;)V

    return-void

    :goto_0
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v2, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$fputmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;)V

    .line 657
    throw v1

    .line 660
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$mprocessPendingCreateSessionData(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)V

    return-void
.end method
