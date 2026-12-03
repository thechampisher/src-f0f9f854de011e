.class final Landroidx/media3/effect/HardwareBufferFrame$SharedState;
.super Ljava/lang/Object;
.source "HardwareBufferFrame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/HardwareBufferFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SharedState"
.end annotation


# instance fields
.field private final acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

.field private final callback:Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;

.field private final executor:Ljava/util/concurrent/Executor;

.field private refCount:I

.field private final releaseFences:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/common/video/SyncFenceWrapper;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 1

    .line 344
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 337
    iput v0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->refCount:I

    .line 340
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->releaseFences:Ljava/util/List;

    .line 345
    iput-object p1, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->callback:Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;

    .line 346
    iput-object p2, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->executor:Ljava/util/concurrent/Executor;

    .line 347
    iput-object p3, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/SyncFenceWrapper;Landroidx/media3/effect/HardwareBufferFrame$1;)V
    .locals 0

    .line 331
    invoke-direct {p0, p1, p2, p3}, Landroidx/media3/effect/HardwareBufferFrame$SharedState;-><init>(Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/effect/HardwareBufferFrame$SharedState;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 331
    iget-object p0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->executor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static synthetic access$1800(Landroidx/media3/effect/HardwareBufferFrame$SharedState;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 0

    .line 331
    invoke-direct {p0, p1}, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method

.method static synthetic access$1900(Landroidx/media3/effect/HardwareBufferFrame$SharedState;)V
    .locals 0

    .line 331
    invoke-direct {p0}, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->retain()V

    return-void
.end method

.method static synthetic access$200(Landroidx/media3/effect/HardwareBufferFrame$SharedState;)Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;
    .locals 0

    .line 331
    iget-object p0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->callback:Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;

    return-object p0
.end method

.method private release(Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 2

    .line 360
    monitor-enter p0

    if-eqz p1, :cond_0

    .line 362
    :try_start_0
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->releaseFences:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 364
    :cond_0
    iget p1, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->refCount:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->refCount:I

    if-eqz p1, :cond_1

    .line 367
    monitor-exit p0

    return-void

    .line 373
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->releaseFences:Ljava/util/List;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 374
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    if-eqz v0, :cond_2

    .line 375
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 377
    :cond_2
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->releaseFences:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 378
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 381
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->executor:Ljava/util/concurrent/Executor;

    new-instance v1, Landroidx/media3/effect/HardwareBufferFrame$SharedState$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Landroidx/media3/effect/HardwareBufferFrame$SharedState$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/effect/HardwareBufferFrame$SharedState;Ljava/util/List;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception p1

    .line 378
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private declared-synchronized retain()V
    .locals 2

    monitor-enter p0

    .line 351
    :try_start_0
    iget v0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->refCount:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 354
    iput v0, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->refCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 355
    monitor-exit p0

    return-void

    .line 352
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "retain() called on a released HardwareBufferFrame."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method synthetic lambda$release$0$androidx-media3-effect-HardwareBufferFrame$SharedState(Ljava/util/List;)V
    .locals 1

    .line 383
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/video/SyncFenceWrapper;

    .line 384
    invoke-virtual {v0}, Landroidx/media3/common/video/SyncFenceWrapper;->awaitForever()V

    .line 385
    invoke-virtual {v0}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    goto :goto_0

    .line 387
    :cond_0
    iget-object p1, p0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->callback:Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;->release(Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void
.end method
