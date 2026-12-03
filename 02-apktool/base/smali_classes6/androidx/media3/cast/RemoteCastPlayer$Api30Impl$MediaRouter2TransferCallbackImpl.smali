.class final Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2TransferCallbackImpl;
.super Landroid/media/MediaRouter2$TransferCallback;
.source "RemoteCastPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MediaRouter2TransferCallbackImpl"
.end annotation


# instance fields
.field final synthetic this$1:Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;


# direct methods
.method private constructor <init>(Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 2170
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2TransferCallbackImpl;->this$1:Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;

    invoke-direct {p0}, Landroid/media/MediaRouter2$TransferCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;Landroidx/media3/cast/RemoteCastPlayer$1;)V
    .locals 0

    .line 2170
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2TransferCallbackImpl;-><init>(Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;)V

    return-void
.end method


# virtual methods
.method public onStop(Landroid/media/MediaRouter2$RoutingController;)V
    .locals 0

    .line 2179
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2TransferCallbackImpl;->this$1:Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;

    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->access$2900(Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;)V

    return-void
.end method

.method public onTransfer(Landroid/media/MediaRouter2$RoutingController;Landroid/media/MediaRouter2$RoutingController;)V
    .locals 0

    .line 2174
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2TransferCallbackImpl;->this$1:Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;

    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;->access$2900(Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;)V

    return-void
.end method
