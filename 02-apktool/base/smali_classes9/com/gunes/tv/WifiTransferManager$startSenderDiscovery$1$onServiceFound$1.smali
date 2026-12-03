.class public final Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1$onServiceFound$1;
.super Ljava/lang/Object;
.source "WifiTransferManager.kt"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1;->onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/gunes/tv/WifiTransferManager$startSenderDiscovery$1$onServiceFound$1",
        "Landroid/net/nsd/NsdManager$ResolveListener;",
        "onResolveFailed",
        "",
        "serviceInfo",
        "Landroid/net/nsd/NsdServiceInfo;",
        "errorCode",
        "",
        "onServiceResolved",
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
.field final synthetic this$0:Lcom/gunes/tv/WifiTransferManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WifiTransferManager;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1$onServiceFound$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    .line 501
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 1

    const-string/jumbo v0, "serviceInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 503
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Resolve failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiTransferManager"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 10

    const-string/jumbo v0, "serviceInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 507
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 508
    :cond_0
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v1

    .line 509
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object p1

    .line 511
    iget-object v2, p0, Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1$onServiceFound$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-virtual {v2}, Lcom/gunes/tv/WifiTransferManager;->getLocalIpAddress()Ljava/lang/String;

    move-result-object v2

    .line 512
    iget-object v3, p0, Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1$onServiceFound$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-virtual {v3}, Lcom/gunes/tv/WifiTransferManager;->getDeviceName()Ljava/lang/String;

    move-result-object v3

    .line 513
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "127.0.0.1"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x1

    invoke-static {p1, v3, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 518
    :cond_1
    new-instance v3, Lcom/gunes/tv/DiscoveredDevice;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v3, p1, v0, v1, v2}, Lcom/gunes/tv/DiscoveredDevice;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 520
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1$onServiceFound$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {p1}, Lcom/gunes/tv/WifiTransferManager;->access$getDiscoveredDevicesMap$p(Lcom/gunes/tv/WifiTransferManager;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 521
    iget-object p1, p0, Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1$onServiceFound$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    invoke-static {p1}, Lcom/gunes/tv/WifiTransferManager;->access$getScope$p(Lcom/gunes/tv/WifiTransferManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    new-instance p1, Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1$onServiceFound$1$onServiceResolved$1;

    iget-object v0, p0, Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1$onServiceFound$1;->this$0:Lcom/gunes/tv/WifiTransferManager;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v3, v1}, Lcom/gunes/tv/WifiTransferManager$startSenderDiscovery$1$onServiceFound$1$onServiceResolved$1;-><init>(Lcom/gunes/tv/WifiTransferManager;Lcom/gunes/tv/DiscoveredDevice;Lkotlin/coroutines/Continuation;)V

    move-object v7, p1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    .line 514
    :cond_2
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ignoring self device in discovery: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiTransferManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method
