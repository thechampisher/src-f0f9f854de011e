.class final Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;
.super Ljava/lang/Object;
.source "RemoteCastPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/RemoteCastPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Api30Impl"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2TransferCallbackImpl;,
        Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2RouteCallbackImpl;
    }
.end annotation


# instance fields
.field private final emptyRouteCallback:Landroid/media/MediaRouter2$RouteCallback;

.field private final handler:Landroid/os/Handler;

.field private final mediaRouter2:Landroid/media/MediaRouter2;

.field final synthetic this$0:Landroidx/media3/cast/RemoteCastPlayer;

.field private final transferCallback:Landroid/media/MediaRouter2$TransferCallback;


# direct methods
.method public constructor <init>(Landroidx/media3/cast/RemoteCastPlayer;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 2092
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2093
    invoke-static {p2}, Landroid/media/MediaRouter2;->getInstance(Landroid/content/Context;)Landroid/media/MediaRouter2;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->mediaRouter2:Landroid/media/MediaRouter2;

    .line 2094
    new-instance p1, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2TransferCallbackImpl;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2TransferCallbackImpl;-><init>(Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;Landroidx/media3/cast/RemoteCastPlayer$1;)V

    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->transferCallback:Landroid/media/MediaRouter2$TransferCallback;

    .line 2095
    new-instance p1, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2RouteCallbackImpl;

    invoke-direct {p1, p0, p2}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2RouteCallbackImpl;-><init>(Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;Landroidx/media3/cast/RemoteCastPlayer$1;)V

    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->emptyRouteCallback:Landroid/media/MediaRouter2$RouteCallback;

    .line 2096
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$2900(Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;)V
    .locals 0

    .line 2085
    invoke-direct {p0}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->updateDeviceInfo()V

    return-void
.end method

.method static synthetic lambda$updateDeviceInfo$0(Landroidx/media3/common/DeviceInfo;Landroidx/media3/common/Player$Listener;)V
    .locals 0

    .line 2127
    invoke-interface {p1, p0}, Landroidx/media3/common/Player$Listener;->onDeviceInfoChanged(Landroidx/media3/common/DeviceInfo;)V

    return-void
.end method

.method private updateDeviceInfo()V
    .locals 3

    .line 2122
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-static {v0}, Landroidx/media3/cast/RemoteCastPlayer;->access$2800(Landroidx/media3/cast/RemoteCastPlayer;)Landroidx/media3/common/DeviceInfo;

    move-result-object v0

    .line 2123
    invoke-virtual {p0}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->fetchDeviceInfo()Landroidx/media3/common/DeviceInfo;

    move-result-object v1

    .line 2124
    iget-object v2, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-static {v2, v1}, Landroidx/media3/cast/RemoteCastPlayer;->access$2802(Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/common/DeviceInfo;)Landroidx/media3/common/DeviceInfo;

    .line 2125
    iget-object v2, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-static {v2}, Landroidx/media3/cast/RemoteCastPlayer;->access$2800(Landroidx/media3/cast/RemoteCastPlayer;)Landroidx/media3/common/DeviceInfo;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/media3/common/DeviceInfo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2126
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-static {v0}, Landroidx/media3/cast/RemoteCastPlayer;->access$1300(Landroidx/media3/cast/RemoteCastPlayer;)Landroidx/media3/common/util/ListenerSet;

    move-result-object v0

    new-instance v2, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/common/DeviceInfo;)V

    const/16 v1, 0x1d

    invoke-virtual {v0, v1, v2}, Landroidx/media3/common/util/ListenerSet;->sendEvent(ILandroidx/media3/common/util/ListenerSet$Event;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public fetchDeviceInfo()Landroidx/media3/common/DeviceInfo;
    .locals 3

    .line 2138
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->mediaRouter2:Landroid/media/MediaRouter2;

    invoke-virtual {v0}, Landroid/media/MediaRouter2;->getControllers()Ljava/util/List;

    move-result-object v0

    .line 2141
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    .line 2145
    sget-object v0, Landroidx/media3/cast/RemoteCastPlayer;->DEVICE_INFO_REMOTE_EMPTY:Landroidx/media3/common/DeviceInfo;

    return-object v0

    :cond_0
    const/4 v1, 0x1

    .line 2149
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaRouter2$RoutingController;

    .line 2150
    new-instance v2, Landroidx/media3/common/DeviceInfo$Builder;

    invoke-direct {v2, v1}, Landroidx/media3/common/DeviceInfo$Builder;-><init>(I)V

    const/16 v1, 0x14

    .line 2151
    invoke-virtual {v2, v1}, Landroidx/media3/common/DeviceInfo$Builder;->setMaxVolume(I)Landroidx/media3/common/DeviceInfo$Builder;

    move-result-object v1

    .line 2152
    invoke-virtual {v0}, Landroid/media/MediaRouter2$RoutingController;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/media3/common/DeviceInfo$Builder;->setRoutingControllerId(Ljava/lang/String;)Landroidx/media3/common/DeviceInfo$Builder;

    move-result-object v0

    .line 2153
    invoke-virtual {v0}, Landroidx/media3/common/DeviceInfo$Builder;->build()Landroidx/media3/common/DeviceInfo;

    move-result-object v0

    return-object v0
.end method

.method public initialize()V
    .locals 6

    .line 2101
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->mediaRouter2:Landroid/media/MediaRouter2;

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->handler:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroidx/browser/customtabs/CustomTabsClient$2$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1}, Landroidx/browser/customtabs/CustomTabsClient$2$$ExternalSyntheticLambda3;-><init>(Landroid/os/Handler;)V

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->transferCallback:Landroid/media/MediaRouter2$TransferCallback;

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaRouter2;->registerTransferCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$TransferCallback;)V

    .line 2103
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->mediaRouter2:Landroid/media/MediaRouter2;

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->handler:Landroid/os/Handler;

    .line 2104
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroidx/browser/customtabs/CustomTabsClient$2$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1}, Landroidx/browser/customtabs/CustomTabsClient$2$$ExternalSyntheticLambda3;-><init>(Landroid/os/Handler;)V

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->emptyRouteCallback:Landroid/media/MediaRouter2$RouteCallback;

    new-instance v3, Landroid/media/RouteDiscoveryPreference$Builder;

    .line 2106
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Landroid/media/RouteDiscoveryPreference$Builder;-><init>(Ljava/util/List;Z)V

    .line 2107
    invoke-virtual {v3}, Landroid/media/RouteDiscoveryPreference$Builder;->build()Landroid/media/RouteDiscoveryPreference;

    move-result-object v3

    .line 2103
    invoke-virtual {v0, v2, v1, v3}, Landroid/media/MediaRouter2;->registerRouteCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$RouteCallback;Landroid/media/RouteDiscoveryPreference;)V

    return-void
.end method

.method public release()V
    .locals 2

    .line 2115
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->mediaRouter2:Landroid/media/MediaRouter2;

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->transferCallback:Landroid/media/MediaRouter2$TransferCallback;

    invoke-virtual {v0, v1}, Landroid/media/MediaRouter2;->unregisterTransferCallback(Landroid/media/MediaRouter2$TransferCallback;)V

    .line 2116
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->mediaRouter2:Landroid/media/MediaRouter2;

    iget-object v1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->emptyRouteCallback:Landroid/media/MediaRouter2$RouteCallback;

    invoke-virtual {v0, v1}, Landroid/media/MediaRouter2;->unregisterRouteCallback(Landroid/media/MediaRouter2$RouteCallback;)V

    .line 2117
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method
