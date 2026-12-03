.class public final Landroidx/media3/cast/CastPlayer$Builder;
.super Ljava/lang/Object;
.source "CastPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/CastPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private buildCalled:Z

.field private final context:Landroid/content/Context;

.field private localPlayer:Landroidx/media3/common/Player;

.field private remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

.field private transferCallback:Landroidx/media3/cast/CastPlayer$TransferCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    iput-object p1, p0, Landroidx/media3/cast/CastPlayer$Builder;->context:Landroid/content/Context;

    .line 104
    sget-object p1, Landroidx/media3/cast/CastPlayer$TransferCallback;->DEFAULT:Landroidx/media3/cast/CastPlayer$TransferCallback;

    iput-object p1, p0, Landroidx/media3/cast/CastPlayer$Builder;->transferCallback:Landroidx/media3/cast/CastPlayer$TransferCallback;

    return-void
.end method


# virtual methods
.method public build()Landroidx/media3/cast/CastPlayer;
    .locals 5

    .line 158
    iget-boolean v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->buildCalled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 159
    iput-boolean v1, p0, Landroidx/media3/cast/CastPlayer$Builder;->buildCalled:Z

    .line 160
    iget-object v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->localPlayer:Landroidx/media3/common/Player;

    if-nez v0, :cond_0

    .line 161
    new-instance v0, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    iget-object v1, p0, Landroidx/media3/cast/CastPlayer$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->localPlayer:Landroidx/media3/common/Player;

    .line 163
    :cond_0
    iget-object v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    if-nez v0, :cond_1

    .line 164
    new-instance v0, Landroidx/media3/cast/RemoteCastPlayer$Builder;

    iget-object v1, p0, Landroidx/media3/cast/CastPlayer$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/media3/cast/RemoteCastPlayer$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroidx/media3/cast/RemoteCastPlayer$Builder;->build()Landroidx/media3/cast/RemoteCastPlayer;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    .line 167
    :cond_1
    iget-object v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-virtual {v0}, Landroidx/media3/cast/RemoteCastPlayer;->isCastSessionAvailable()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->localPlayer:Landroidx/media3/common/Player;

    .line 168
    :goto_0
    new-instance v1, Landroidx/media3/cast/CastPlayerImpl;

    iget-object v2, p0, Landroidx/media3/cast/CastPlayer$Builder;->localPlayer:Landroidx/media3/common/Player;

    iget-object v3, p0, Landroidx/media3/cast/CastPlayer$Builder;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    iget-object v4, p0, Landroidx/media3/cast/CastPlayer$Builder;->transferCallback:Landroidx/media3/cast/CastPlayer$TransferCallback;

    invoke-direct {v1, v2, v3, v0, v4}, Landroidx/media3/cast/CastPlayerImpl;-><init>(Landroidx/media3/common/Player;Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/common/Player;Landroidx/media3/cast/CastPlayer$TransferCallback;)V

    .line 170
    new-instance v0, Landroidx/media3/cast/CastPlayer;

    iget-object v2, p0, Landroidx/media3/cast/CastPlayer$Builder;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroidx/media3/cast/CastPlayer;-><init>(Landroidx/media3/cast/CastPlayerImpl;Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/cast/CastPlayer$1;)V

    return-object v0
.end method

.method public setLocalPlayer(Landroidx/media3/common/Player;)Landroidx/media3/cast/CastPlayer$Builder;
    .locals 1

    .line 132
    iget-boolean v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 133
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/common/Player;

    iput-object p1, p0, Landroidx/media3/cast/CastPlayer$Builder;->localPlayer:Landroidx/media3/common/Player;

    return-object p0
.end method

.method public setRemotePlayer(Landroidx/media3/cast/RemoteCastPlayer;)Landroidx/media3/cast/CastPlayer$Builder;
    .locals 1

    .line 147
    iget-boolean v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 148
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/cast/RemoteCastPlayer;

    iput-object p1, p0, Landroidx/media3/cast/CastPlayer$Builder;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    return-object p0
.end method

.method public setTransferCallback(Landroidx/media3/cast/CastPlayer$TransferCallback;)Landroidx/media3/cast/CastPlayer$Builder;
    .locals 1

    .line 117
    iget-boolean v0, p0, Landroidx/media3/cast/CastPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 118
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/cast/CastPlayer$TransferCallback;

    iput-object p1, p0, Landroidx/media3/cast/CastPlayer$Builder;->transferCallback:Landroidx/media3/cast/CastPlayer$TransferCallback;

    return-object p0
.end method
