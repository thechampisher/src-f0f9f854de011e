.class final Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;
.super Ljava/lang/Object;
.source "RemoteCastPlayer.java"

# interfaces
.implements Lcom/google/android/gms/common/api/ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/RemoteCastPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SeekResultCallback"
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

    .line 2027
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/cast/RemoteCastPlayer$1;)V
    .locals 0

    .line 2027
    invoke-direct {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;-><init>(Landroidx/media3/cast/RemoteCastPlayer;)V

    return-void
.end method


# virtual methods
.method public onResult(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$MediaChannelResult;)V
    .locals 2

    .line 2031
    invoke-interface {p1}, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$MediaChannelResult;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x837

    if-eq p1, v0, :cond_0

    .line 2033
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Seek failed. Error code "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2035
    invoke-static {p1}, Landroidx/media3/cast/CastUtils;->getLogString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2033
    const-string v0, "RemoteCastPlayer"

    invoke-static {v0, p1}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 2037
    :cond_0
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer;->access$2206(Landroidx/media3/cast/RemoteCastPlayer;)I

    move-result p1

    if-nez p1, :cond_1

    .line 2038
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-static {p1}, Landroidx/media3/cast/RemoteCastPlayer;->access$2400(Landroidx/media3/cast/RemoteCastPlayer;)I

    move-result v0

    invoke-static {p1, v0}, Landroidx/media3/cast/RemoteCastPlayer;->access$2302(Landroidx/media3/cast/RemoteCastPlayer;I)I

    .line 2039
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Landroidx/media3/cast/RemoteCastPlayer;->access$2402(Landroidx/media3/cast/RemoteCastPlayer;I)I

    .line 2040
    iget-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;->this$0:Landroidx/media3/cast/RemoteCastPlayer;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {p1, v0, v1}, Landroidx/media3/cast/RemoteCastPlayer;->access$2502(Landroidx/media3/cast/RemoteCastPlayer;J)J

    :cond_1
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

    .line 2027
    check-cast p1, Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$MediaChannelResult;

    invoke-virtual {p0, p1}, Landroidx/media3/cast/RemoteCastPlayer$SeekResultCallback;->onResult(Lcom/google/android/gms/cast/framework/media/RemoteMediaClient$MediaChannelResult;)V

    return-void
.end method
