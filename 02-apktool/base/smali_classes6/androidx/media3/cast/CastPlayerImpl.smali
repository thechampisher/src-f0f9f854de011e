.class final Landroidx/media3/cast/CastPlayerImpl;
.super Landroidx/media3/common/ForwardingSimpleBasePlayer;
.source "CastPlayerImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/cast/CastPlayerImpl$SessionAvailabilityListenerImpl;
    }
.end annotation


# instance fields
.field private final localPlayer:Landroidx/media3/common/Player;

.field private final remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

.field private final sessionAvailabilityListener:Landroidx/media3/cast/SessionAvailabilityListener;

.field private final transferCallback:Landroidx/media3/cast/CastPlayer$TransferCallback;


# direct methods
.method public constructor <init>(Landroidx/media3/common/Player;Landroidx/media3/cast/RemoteCastPlayer;Landroidx/media3/common/Player;Landroidx/media3/cast/CastPlayer$TransferCallback;)V
    .locals 0

    .line 44
    invoke-direct {p0, p3}, Landroidx/media3/common/ForwardingSimpleBasePlayer;-><init>(Landroidx/media3/common/Player;)V

    .line 45
    iput-object p1, p0, Landroidx/media3/cast/CastPlayerImpl;->localPlayer:Landroidx/media3/common/Player;

    .line 46
    iput-object p2, p0, Landroidx/media3/cast/CastPlayerImpl;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    .line 47
    iput-object p4, p0, Landroidx/media3/cast/CastPlayerImpl;->transferCallback:Landroidx/media3/cast/CastPlayer$TransferCallback;

    .line 48
    new-instance p1, Landroidx/media3/cast/CastPlayerImpl$SessionAvailabilityListenerImpl;

    const/4 p3, 0x0

    invoke-direct {p1, p0, p3}, Landroidx/media3/cast/CastPlayerImpl$SessionAvailabilityListenerImpl;-><init>(Landroidx/media3/cast/CastPlayerImpl;Landroidx/media3/cast/CastPlayerImpl$1;)V

    iput-object p1, p0, Landroidx/media3/cast/CastPlayerImpl;->sessionAvailabilityListener:Landroidx/media3/cast/SessionAvailabilityListener;

    .line 49
    invoke-virtual {p2, p1}, Landroidx/media3/cast/RemoteCastPlayer;->setInternalSessionAvailabilityListener(Landroidx/media3/cast/SessionAvailabilityListener;)V

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/cast/CastPlayerImpl;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Landroidx/media3/cast/CastPlayerImpl;->updateActivePlayer()V

    return-void
.end method

.method private updateActivePlayer()V
    .locals 4

    .line 53
    invoke-virtual {p0}, Landroidx/media3/cast/CastPlayerImpl;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v0

    .line 54
    iget-object v1, p0, Landroidx/media3/cast/CastPlayerImpl;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-virtual {v1}, Landroidx/media3/cast/RemoteCastPlayer;->isCastSessionAvailable()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Landroidx/media3/cast/CastPlayerImpl;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Landroidx/media3/cast/CastPlayerImpl;->localPlayer:Landroidx/media3/common/Player;

    :goto_0
    if-ne v0, v1, :cond_1

    return-void

    .line 58
    :cond_1
    iget-object v2, p0, Landroidx/media3/cast/CastPlayerImpl;->transferCallback:Landroidx/media3/cast/CastPlayer$TransferCallback;

    invoke-interface {v2, v0, v1}, Landroidx/media3/cast/CastPlayer$TransferCallback;->transferState(Landroidx/media3/common/Player;Landroidx/media3/common/Player;)V

    .line 59
    invoke-interface {v0}, Landroidx/media3/common/Player;->getPlaybackState()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    .line 60
    invoke-interface {v1}, Landroidx/media3/common/Player;->prepare()V

    .line 62
    :cond_2
    invoke-interface {v0}, Landroidx/media3/common/Player;->stop()V

    .line 63
    invoke-virtual {p0, v1}, Landroidx/media3/cast/CastPlayerImpl;->setPlayer(Landroidx/media3/common/Player;)V

    return-void
.end method


# virtual methods
.method protected getState()Landroidx/media3/common/SimpleBasePlayer$State;
    .locals 4

    .line 70
    invoke-super {p0}, Landroidx/media3/common/ForwardingSimpleBasePlayer;->getState()Landroidx/media3/common/SimpleBasePlayer$State;

    move-result-object v0

    .line 71
    iget-object v1, v0, Landroidx/media3/common/SimpleBasePlayer$State;->availableCommands:Landroidx/media3/common/Player$Commands;

    const/16 v2, 0x20

    .line 72
    invoke-virtual {v1, v2}, Landroidx/media3/common/Player$Commands;->contains(I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 76
    invoke-virtual {v1}, Landroidx/media3/common/Player$Commands;->buildUpon()Landroidx/media3/common/Player$Commands$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroidx/media3/common/Player$Commands$Builder;->add(I)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/media3/common/Player$Commands$Builder;->build()Landroidx/media3/common/Player$Commands;

    move-result-object v1

    .line 77
    invoke-virtual {v0}, Landroidx/media3/common/SimpleBasePlayer$State;->buildUpon()Landroidx/media3/common/SimpleBasePlayer$State$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroidx/media3/common/SimpleBasePlayer$State$Builder;->setAvailableCommands(Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/SimpleBasePlayer$State$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/SimpleBasePlayer$State$Builder;->build()Landroidx/media3/common/SimpleBasePlayer$State;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method protected handleRelease()Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "*>;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Landroidx/media3/cast/CastPlayerImpl;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    invoke-virtual {v0}, Landroidx/media3/cast/RemoteCastPlayer;->release()V

    .line 85
    iget-object v0, p0, Landroidx/media3/cast/CastPlayerImpl;->remotePlayer:Landroidx/media3/cast/RemoteCastPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/media3/cast/RemoteCastPlayer;->setInternalSessionAvailabilityListener(Landroidx/media3/cast/SessionAvailabilityListener;)V

    .line 86
    iget-object v0, p0, Landroidx/media3/cast/CastPlayerImpl;->localPlayer:Landroidx/media3/common/Player;

    const/16 v1, 0x20

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Landroidx/media3/cast/CastPlayerImpl;->localPlayer:Landroidx/media3/common/Player;

    invoke-interface {v0}, Landroidx/media3/common/Player;->release()V

    .line 89
    :cond_0
    invoke-static {}, Lcom/google/common/util/concurrent/Futures;->immediateVoidFuture()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    return-object v0
.end method
