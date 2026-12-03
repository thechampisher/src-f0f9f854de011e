.class final Landroidx/media3/session/ConnectedControllersManager;
.super Ljava/lang/Object;
.source "ConnectedControllersManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;,
        Landroidx/media3/session/ConnectedControllersManager$AsyncCommand;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final controllerInfoMap:Landroidx/collection/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArrayMap<",
            "TT;",
            "Landroidx/media3/session/MediaSession$ControllerInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final controllerRecords:Landroidx/collection/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArrayMap<",
            "Landroidx/media3/session/MediaSession$ControllerInfo;",
            "Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private final sessionImpl:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/media3/session/MediaSessionImpl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/media3/session/MediaSessionImpl;)V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Landroidx/collection/ArrayMap;

    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerInfoMap:Landroidx/collection/ArrayMap;

    .line 64
    new-instance v0, Landroidx/collection/ArrayMap;

    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    .line 71
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->sessionImpl:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private flushCommandQueue(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord<",
            "TT;>;)V"
        }
    .end annotation

    .line 382
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->sessionImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/session/MediaSessionImpl;

    if-nez v0, :cond_0

    return-void

    .line 386
    :cond_0
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 388
    :cond_1
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$1000(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Ljava/util/Deque;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Deque;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/session/ConnectedControllersManager$AsyncCommand;

    if-nez v1, :cond_2

    const/4 v0, 0x0

    .line 390
    invoke-static {p1, v0}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$1102(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Z)Z

    return-void

    .line 393
    :cond_2
    new-instance v2, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 396
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$500(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroidx/media3/session/ConnectedControllersManager;->getController(Ljava/lang/Object;)Landroidx/media3/session/MediaSession$ControllerInfo;

    move-result-object v3

    new-instance v4, Landroidx/media3/session/ConnectedControllersManager$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, v1}, Landroidx/media3/session/ConnectedControllersManager$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Landroidx/media3/session/ConnectedControllersManager$AsyncCommand;)V

    .line 395
    invoke-virtual {v0, v3, v4}, Landroidx/media3/session/MediaSessionImpl;->callWithControllerForCurrentRequestSet(Landroidx/media3/session/MediaSession$ControllerInfo;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v1

    .line 397
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 398
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/common/util/concurrent/ListenableFuture;

    .line 399
    invoke-interface {v1}, Lcom/google/common/util/concurrent/ListenableFuture;->isDone()Z

    move-result v2

    if-nez v2, :cond_1

    .line 400
    new-instance v2, Landroidx/media3/session/ConnectedControllersManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, p1}, Landroidx/media3/session/ConnectedControllersManager$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/session/ConnectedControllersManager;Landroidx/media3/session/MediaSessionImpl;Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)V

    .line 402
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object p1

    .line 400
    invoke-interface {v1, v2, p1}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method static synthetic lambda$flushCommandQueue$2(Ljava/util/concurrent/atomic/AtomicReference;Landroidx/media3/session/ConnectedControllersManager$AsyncCommand;)V
    .locals 0

    .line 396
    invoke-interface {p1}, Landroidx/media3/session/ConnectedControllersManager$AsyncCommand;->run()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$removeController$0(Landroidx/media3/session/MediaSessionImpl;Landroidx/media3/session/MediaSession$ControllerInfo;)V
    .locals 1

    .line 240
    invoke-virtual {p0}, Landroidx/media3/session/MediaSessionImpl;->isReleased()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 243
    :cond_0
    invoke-virtual {p0, p1}, Landroidx/media3/session/MediaSessionImpl;->onDisconnectedOnHandler(Landroidx/media3/session/MediaSession$ControllerInfo;)V

    return-void
.end method

.method private verifyApplicationThread()V
    .locals 2

    .line 443
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->sessionImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/session/MediaSessionImpl;

    if-eqz v0, :cond_1

    .line 445
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v0}, Landroidx/media3/session/MediaSessionImpl;->getApplicationHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    :cond_1
    return-void
.end method


# virtual methods
.method public addController(Ljava/lang/Object;Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroidx/media3/session/MediaSession$ControllerInfo;",
            "Landroidx/media3/session/SessionCommands;",
            "Landroidx/media3/common/Player$Commands;",
            ")V"
        }
    .end annotation

    .line 79
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 80
    invoke-virtual {p0, p1}, Landroidx/media3/session/ConnectedControllersManager;->getController(Ljava/lang/Object;)Landroidx/media3/session/MediaSession$ControllerInfo;

    move-result-object v0

    if-nez v0, :cond_1

    .line 82
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerInfoMap:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Landroidx/media3/common/Timeline;->EMPTY:Landroidx/media3/common/Timeline;

    .line 84
    sget-object v1, Landroidx/media3/common/Tracks;->EMPTY:Landroidx/media3/common/Tracks;

    .line 85
    iget-object v2, p0, Landroidx/media3/session/ConnectedControllersManager;->sessionImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/session/MediaSessionImpl;

    if-eqz v2, :cond_0

    .line 87
    invoke-virtual {v2}, Landroidx/media3/session/MediaSessionImpl;->getPlayerWrapper()Landroidx/media3/session/PlayerWrapper;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Landroidx/media3/session/PlayerWrapper;->getCurrentTimelineWithCommandCheck()Landroidx/media3/common/Timeline;

    move-result-object v1

    .line 89
    invoke-virtual {v0}, Landroidx/media3/session/PlayerWrapper;->getCurrentTracksWithCommandCheck()Landroidx/media3/common/Tracks;

    move-result-object v0

    move-object v8, v0

    move-object v7, v1

    goto :goto_0

    :cond_0
    move-object v7, v0

    move-object v8, v1

    .line 91
    :goto_0
    new-instance v2, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    new-instance v4, Landroidx/media3/session/SequencedFutureManager;

    invoke-direct {v4}, Landroidx/media3/session/SequencedFutureManager;-><init>()V

    move-object v3, p1

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v8}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;-><init>(Ljava/lang/Object;Landroidx/media3/session/SequencedFutureManager;Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;Landroidx/media3/common/Timeline;Landroidx/media3/common/Tracks;)V

    .line 99
    iget-object p1, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {p1, p2, v2}, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    move-object v5, p3

    move-object v6, p4

    .line 102
    iget-object p1, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {p1, v0}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    .line 103
    invoke-static {p1, v5}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$002(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/session/SessionCommands;)Landroidx/media3/session/SessionCommands;

    .line 104
    invoke-static {p1, v6}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$102(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    return-void
.end method

.method public addToCommandQueue(Landroidx/media3/session/MediaSession$ControllerInfo;ILandroidx/media3/session/ConnectedControllersManager$AsyncCommand;)V
    .locals 1

    .line 348
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 349
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 352
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$900(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/common/Player$Commands;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/Player$Commands;->buildUpon()Landroidx/media3/common/Player$Commands$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroidx/media3/common/Player$Commands$Builder;->add(I)Landroidx/media3/common/Player$Commands$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/media3/common/Player$Commands$Builder;->build()Landroidx/media3/common/Player$Commands;

    move-result-object p2

    .line 351
    invoke-static {p1, p2}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$902(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    .line 353
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$1000(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Ljava/util/Deque;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public flushCommandQueue(Landroidx/media3/session/MediaSession$ControllerInfo;)V
    .locals 4

    .line 358
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 359
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-nez v0, :cond_0

    goto :goto_0

    .line 363
    :cond_0
    invoke-static {v0}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$900(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/common/Player$Commands;

    move-result-object v1

    .line 364
    sget-object v2, Landroidx/media3/common/Player$Commands;->EMPTY:Landroidx/media3/common/Player$Commands;

    invoke-static {v0, v2}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$902(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    .line 365
    invoke-static {v0}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$1000(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Ljava/util/Deque;

    move-result-object v2

    new-instance v3, Landroidx/media3/session/ConnectedControllersManager$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1, v1}, Landroidx/media3/session/ConnectedControllersManager$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/session/ConnectedControllersManager;Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/common/Player$Commands;)V

    invoke-interface {v2, v3}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    .line 374
    invoke-static {v0}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$1100(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 p1, 0x1

    .line 377
    invoke-static {v0, p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$1102(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Z)Z

    .line 378
    invoke-direct {p0, v0}, Landroidx/media3/session/ConnectedControllersManager;->flushCommandQueue(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)V

    return-void
.end method

.method public getAvailablePlayerCommands(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/common/Player$Commands;
    .locals 1

    .line 126
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 127
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 129
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$100(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/common/Player$Commands;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getAvailableSessionCommands(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/session/SessionCommands;
    .locals 1

    .line 136
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 137
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 139
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$000(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/session/SessionCommands;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getConnectedControllers()Lcom/google/common/collect/ImmutableList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/session/MediaSession$ControllerInfo;",
            ">;"
        }
    .end annotation

    .line 252
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 253
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerInfoMap:Landroidx/collection/ArrayMap;

    invoke-virtual {v0}, Landroidx/collection/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    return-object v0
.end method

.method public getController(Ljava/lang/Object;)Landroidx/media3/session/MediaSession$ControllerInfo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Landroidx/media3/session/MediaSession$ControllerInfo;"
        }
    .end annotation

    .line 320
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 321
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerInfoMap:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/MediaSession$ControllerInfo;

    return-object p1
.end method

.method public getLastSentTimeline(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/common/Timeline;
    .locals 1

    .line 325
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 326
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    .line 327
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$700(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/common/Timeline;

    move-result-object p1

    return-object p1
.end method

.method public getLastSentTracks(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/common/Tracks;
    .locals 1

    .line 331
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 332
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    .line 333
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$800(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/common/Tracks;

    move-result-object p1

    return-object p1
.end method

.method public getPlaybackException(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/common/PlaybackException;
    .locals 1

    .line 188
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 189
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 191
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$300(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/common/PlaybackException;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPlayerCommandsBeforePlaybackException(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/common/Player$Commands;
    .locals 1

    .line 208
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 209
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 211
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$200(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/common/Player$Commands;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPlayerInfoForPlaybackException(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/session/PlayerInfo;
    .locals 1

    .line 198
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 199
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 201
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$400(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/session/PlayerInfo;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getSequencedFutureManager(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/session/SequencedFutureManager;
    .locals 1

    .line 270
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 271
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 272
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$600(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/session/SequencedFutureManager;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getSequencedFutureManager(Ljava/lang/Object;)Landroidx/media3/session/SequencedFutureManager;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Landroidx/media3/session/SequencedFutureManager;"
        }
    .end annotation

    .line 284
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 285
    invoke-virtual {p0, p1}, Landroidx/media3/session/ConnectedControllersManager;->getController(Ljava/lang/Object;)Landroidx/media3/session/MediaSession$ControllerInfo;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 288
    iget-object v1, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v1, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_1

    .line 289
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$600(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/session/SequencedFutureManager;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v0
.end method

.method public isConnected(Landroidx/media3/session/MediaSession$ControllerInfo;)Z
    .locals 1

    .line 257
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 258
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isPlayerCommandAvailable(Landroidx/media3/session/MediaSession$ControllerInfo;I)Z
    .locals 1

    .line 309
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 310
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    .line 311
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->sessionImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/session/MediaSessionImpl;

    if-eqz p1, :cond_0

    .line 313
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$100(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/common/Player$Commands;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroidx/media3/common/Player$Commands;->contains(I)Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz v0, :cond_0

    .line 315
    invoke-virtual {v0}, Landroidx/media3/session/MediaSessionImpl;->getPlayerWrapper()Landroidx/media3/session/PlayerWrapper;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/session/PlayerWrapper;->getAvailableCommands()Landroidx/media3/common/Player$Commands;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroidx/media3/common/Player$Commands;->contains(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isSessionCommandAvailable(Landroidx/media3/session/MediaSession$ControllerInfo;I)Z
    .locals 1

    .line 302
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 303
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 304
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$000(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/session/SessionCommands;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroidx/media3/session/SessionCommands;->contains(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isSessionCommandAvailable(Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/session/SessionCommand;)Z
    .locals 1

    .line 293
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 294
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_1

    .line 296
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$000(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/session/SessionCommands;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroidx/media3/session/SessionCommands;->contains(Landroidx/media3/session/SessionCommand;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p2, Landroidx/media3/session/SessionCommand;->customAction:Ljava/lang/String;

    .line 297
    invoke-static {p1}, Landroidx/media3/session/CommandButton;->isPredefinedCustomCommandButtonCode(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$flushCommandQueue$1$androidx-media3-session-ConnectedControllersManager(Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/common/Player$Commands;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 1

    .line 367
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->sessionImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/session/MediaSessionImpl;

    if-eqz v0, :cond_0

    .line 369
    invoke-virtual {v0, p1, p2}, Landroidx/media3/session/MediaSessionImpl;->onPlayerInteractionFinishedOnHandler(Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/common/Player$Commands;)V

    .line 372
    :cond_0
    invoke-static {}, Lcom/google/common/util/concurrent/Futures;->immediateVoidFuture()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$flushCommandQueue$3$androidx-media3-session-ConnectedControllersManager(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)V
    .locals 0

    .line 401
    invoke-direct {p0, p1}, Landroidx/media3/session/ConnectedControllersManager;->flushCommandQueue(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)V

    return-void
.end method

.method synthetic lambda$flushCommandQueue$4$androidx-media3-session-ConnectedControllersManager(Landroidx/media3/session/MediaSessionImpl;Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)V
    .locals 1

    .line 401
    invoke-virtual {p1}, Landroidx/media3/session/MediaSessionImpl;->getApplicationHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Landroidx/media3/session/ConnectedControllersManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2}, Landroidx/media3/session/ConnectedControllersManager$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/session/ConnectedControllersManager;Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)V

    invoke-static {p1, v0}, Landroidx/media3/common/util/Util;->postOrRun(Landroid/os/Handler;Ljava/lang/Runnable;)Z

    return-void
.end method

.method public release()V
    .locals 1

    .line 248
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->sessionImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    return-void
.end method

.method public removeController(Landroidx/media3/session/MediaSession$ControllerInfo;)V
    .locals 3

    .line 225
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 226
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-nez v0, :cond_0

    goto :goto_0

    .line 230
    :cond_0
    iget-object v1, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerInfoMap:Landroidx/collection/ArrayMap;

    invoke-static {v0}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$500(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/collection/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    invoke-static {v0}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$600(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/session/SequencedFutureManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/session/SequencedFutureManager;->release()V

    .line 233
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->sessionImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/session/MediaSessionImpl;

    if-eqz v0, :cond_2

    .line 234
    invoke-virtual {v0}, Landroidx/media3/session/MediaSessionImpl;->isReleased()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 238
    :cond_1
    invoke-virtual {v0}, Landroidx/media3/session/MediaSessionImpl;->getApplicationHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Landroidx/media3/session/ConnectedControllersManager$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0, p1}, Landroidx/media3/session/ConnectedControllersManager$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/session/MediaSessionImpl;Landroidx/media3/session/MediaSession$ControllerInfo;)V

    .line 237
    invoke-static {v1, v2}, Landroidx/media3/common/util/Util;->postOrRun(Landroid/os/Handler;Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public removeController(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 217
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 218
    invoke-virtual {p0, p1}, Landroidx/media3/session/ConnectedControllersManager;->getController(Ljava/lang/Object;)Landroidx/media3/session/MediaSession$ControllerInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 220
    invoke-virtual {p0, p1}, Landroidx/media3/session/ConnectedControllersManager;->removeController(Landroidx/media3/session/MediaSession$ControllerInfo;)V

    :cond_0
    return-void
.end method

.method public resetPlaybackException(Landroidx/media3/session/MediaSession$ControllerInfo;)V
    .locals 1

    .line 158
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 159
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 161
    invoke-static {p1, v0}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$302(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/PlaybackException;)Landroidx/media3/common/PlaybackException;

    .line 162
    invoke-static {p1, v0}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$202(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    .line 163
    invoke-static {p1, v0}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$402(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/session/PlayerInfo;)Landroidx/media3/session/PlayerInfo;

    :cond_0
    return-void
.end method

.method public setPlaybackException(Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/common/PlaybackException;Landroidx/media3/common/Player$Commands;)V
    .locals 1

    .line 148
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 149
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 151
    invoke-static {p1, p2}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$302(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/PlaybackException;)Landroidx/media3/common/PlaybackException;

    .line 152
    invoke-static {p1, p3}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$202(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    const/4 p2, 0x0

    .line 153
    invoke-static {p1, p2}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$402(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/session/PlayerInfo;)Landroidx/media3/session/PlayerInfo;

    :cond_0
    return-void
.end method

.method public setPlayerInfoForPlaybackException(Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/session/PlayerInfo;)V
    .locals 1

    .line 178
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 179
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 181
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$300(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/common/PlaybackException;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    invoke-static {p1, p2}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$402(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/session/PlayerInfo;)Landroidx/media3/session/PlayerInfo;

    :cond_0
    return-void
.end method

.method public updateCommandsFromSession(Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;)V
    .locals 1

    .line 112
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 113
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_1

    .line 115
    invoke-static {p1, p2}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$002(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/session/SessionCommands;)Landroidx/media3/session/SessionCommands;

    .line 116
    invoke-static {p1}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$200(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;)Landroidx/media3/common/Player$Commands;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 117
    invoke-static {p1, p3}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$202(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    return-void

    .line 119
    :cond_0
    invoke-static {p1, p3}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$102(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    :cond_1
    return-void
.end method

.method public updateLastSentTimelineAndTracks(Landroidx/media3/session/MediaSession$ControllerInfo;Landroidx/media3/common/Timeline;Landroidx/media3/common/Tracks;)V
    .locals 1

    .line 338
    invoke-direct {p0}, Landroidx/media3/session/ConnectedControllersManager;->verifyApplicationThread()V

    .line 339
    iget-object v0, p0, Landroidx/media3/session/ConnectedControllersManager;->controllerRecords:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;

    if-eqz p1, :cond_0

    .line 341
    invoke-static {p1, p2}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$702(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/Timeline;)Landroidx/media3/common/Timeline;

    .line 342
    invoke-static {p1, p3}, Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;->access$802(Landroidx/media3/session/ConnectedControllersManager$ConnectedControllerRecord;Landroidx/media3/common/Tracks;)Landroidx/media3/common/Tracks;

    :cond_0
    return-void
.end method
