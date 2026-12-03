.class final Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2RouteCallbackImpl;
.super Landroid/media/MediaRouter2$RouteCallback;
.source "RemoteCastPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MediaRouter2RouteCallbackImpl"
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

    .line 2164
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2RouteCallbackImpl;->this$1:Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;

    invoke-direct {p0}, Landroid/media/MediaRouter2$RouteCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;Landroidx/media3/cast/RemoteCastPlayer$1;)V
    .locals 0

    .line 2164
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer$Api30Impl$MediaRouter2RouteCallbackImpl;-><init>(Landroidx/media3/cast/RemoteCastPlayer$Api30Impl;)V

    return-void
.end method
