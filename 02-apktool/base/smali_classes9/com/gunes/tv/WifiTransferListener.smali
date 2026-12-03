.class public interface abstract Lcom/gunes/tv/WifiTransferListener;
.super Ljava/lang/Object;
.source "WifiTransferManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\u0008f\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J3\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0008\u001a\u00020\t2!\u0010\n\u001a\u001d\u0012\u0013\u0012\u00110\u000c\u00a2\u0006\u000c\u0008\r\u0012\u0008\u0008\u000e\u0012\u0004\u0008\u0008(\u000f\u0012\u0004\u0012\u00020\u00030\u000bH&J\u0010\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u0012H&J \u0010\u0013\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H&J\u0010\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u0018\u001a\u00020\u0019H&J\u0010\u0010\u001b\u001a\u00020\u00032\u0006\u0010\u001c\u001a\u00020\u0019H&\u00a8\u0006\u001d\u00c0\u0006\u0003"
    }
    d2 = {
        "Lcom/gunes/tv/WifiTransferListener;",
        "",
        "onDeviceDiscovered",
        "",
        "device",
        "Lcom/gunes/tv/DiscoveredDevice;",
        "onDeviceLost",
        "onIncomingTransferRequest",
        "request",
        "Lcom/gunes/tv/IncomingTransferRequest;",
        "onDecision",
        "Lkotlin/Function1;",
        "",
        "Lkotlin/ParameterName;",
        "name",
        "accepted",
        "onTransferProgress",
        "progress",
        "Lcom/gunes/tv/TransferProgress;",
        "onTransferCompleted",
        "savedFile",
        "Ljava/io/File;",
        "fileType",
        "Lcom/gunes/tv/TransferredFileType;",
        "fileName",
        "",
        "onSendCompleted",
        "onError",
        "errorMessage",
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


# virtual methods
.method public abstract onDeviceDiscovered(Lcom/gunes/tv/DiscoveredDevice;)V
.end method

.method public abstract onDeviceLost(Lcom/gunes/tv/DiscoveredDevice;)V
.end method

.method public abstract onError(Ljava/lang/String;)V
.end method

.method public abstract onIncomingTransferRequest(Lcom/gunes/tv/IncomingTransferRequest;Lkotlin/jvm/functions/Function1;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/IncomingTransferRequest;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onSendCompleted(Ljava/lang/String;)V
.end method

.method public abstract onTransferCompleted(Ljava/io/File;Lcom/gunes/tv/TransferredFileType;Ljava/lang/String;)V
.end method

.method public abstract onTransferProgress(Lcom/gunes/tv/TransferProgress;)V
.end method
