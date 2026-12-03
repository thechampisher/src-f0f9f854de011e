.class final Landroidx/media3/cast/RemoteCastPlayer$CastListener;
.super Lcom/google/android/gms/cast/Cast$Listener;
.source "RemoteCastPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/RemoteCastPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CastListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/media3/cast/RemoteCastPlayer;


# direct methods
.method private constructor <init>(Landroidx/media3/cast/RemoteCastPlayer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 2184
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$CastListener;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-direct {p0}, Lcom/google/android/gms/cast/Cast$Listener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/cast/RemoteCastPlayer$1;)V
    .locals 0

    .line 2184
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer$CastListener;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    return-void
.end method


# virtual methods
.method public onVolumeChanged()V
    .locals 1

    .line 2188
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$CastListener;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-static {v0}, Landroidx/media3/cast/RemoteCastPlayer;->access$3000(Landroidx/media3/cast/RemoteCastPlayer;)V

    .line 2189
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$CastListener;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-static {v0}, Landroidx/media3/cast/RemoteCastPlayer;->access$1300(Landroidx/media3/cast/RemoteCastPlayer;)Landroidx/media3/common/util/ListenerSet;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    return-void
.end method
