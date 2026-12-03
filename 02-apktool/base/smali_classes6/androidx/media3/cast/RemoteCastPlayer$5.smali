.class Landroidx/media3/cast/RemoteCastPlayer$5;
.super Ljava/lang/Object;
.source "RemoteCastPlayer.java"

# interfaces
.implements Lcom/google/android/gms/common/api/ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/cast/RemoteCastPlayer;->updateTracksAndNotifyIfChanged(Lcom/google/android/gms/common/api/ResultCallback;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/ResultCallback<",
        "Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$MediaChannelResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/media3/cast/RemoteCastPlayer;


# direct methods
.method constructor <init>(Landroidx/media3/cast/RemoteCastPlayer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1504
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$5;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$MediaChannelResult;)V
    .locals 1

    .line 1507
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$5;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer;->access$1100(Landroidx/media3/cast/RemoteCastPlayer;)Lcom/google/android/gms/cast/framework/media/RemoteMediaClient;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1508
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$5;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Landroidx/media3/cast/RemoteCastPlayer;->access$1700(Landroidx/media3/cast/RemoteCastPlayer;Lcom/google/android/gms/common/api/ResultCallback;I)V

    .line 1510
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$5;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer;->access$1300(Landroidx/media3/cast/RemoteCastPlayer;)Landroidx/media3/common/util/ListenerSet;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/common/util/ListenerSet;->flushEvents()V

    :cond_0
    return-void
.end method

.method public bridge synthetic onResult(Lcom/google/android/gms/common/api/Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1504
    check-cast p1, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$MediaChannelResult;

    invoke-virtual {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer$5;->onResult(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$MediaChannelResult;)V

    return-void
.end method
