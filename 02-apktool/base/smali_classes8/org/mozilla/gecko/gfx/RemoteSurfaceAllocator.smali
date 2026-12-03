.class public final Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;
.super Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;
.source "RemoteSurfaceAllocator.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "RemoteSurfaceAllocator"

.field private static mInstance:Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;

.field private static sNextHandle:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private final mAllocatorId:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->sNextHandle:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>(I)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;-><init>()V

    .line 35
    iput p1, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mAllocatorId:I

    return-void
.end method

.method public static declared-synchronized getInstance(I)Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;
    .locals 2

    const-class v0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;

    monitor-enter v0

    .line 28
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mInstance:Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;

    if-nez v1, :cond_0

    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 29
    new-instance v1, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;-><init>(I)V

    sput-object v1, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mInstance:Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;

    .line 31
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mInstance:Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public acquireSurface(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;
    .locals 4

    .line 41
    iget v0, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mAllocatorId:I

    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    sget-object v2, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->sNextHandle:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v2

    int-to-long v2, v2

    or-long/2addr v0, v2

    .line 42
    invoke-static {p3, v0, v1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->acquire(ZJ)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    move-result-object p3

    if-nez p3, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    if-lez p1, :cond_1

    if-lez p2, :cond_1

    .line 49
    invoke-virtual {p3, p1, p2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->setDefaultBufferSize(II)V

    .line 52
    :cond_1
    new-instance p1, Lorg/mozilla/gecko/gfx/GeckoSurface;

    invoke-direct {p1, p3}, Lorg/mozilla/gecko/gfx/GeckoSurface;-><init>(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;)V

    return-object p1
.end method

.method public configureSync(Lorg/mozilla/gecko/gfx/SyncConfig;)V
    .locals 3

    .line 65
    iget-wide v0, p1, Lorg/mozilla/gecko/gfx/SyncConfig;->sourceTextureHandle:J

    invoke-static {v0, v1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 67
    iget-object v1, p1, Lorg/mozilla/gecko/gfx/SyncConfig;->targetSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    iget v2, p1, Lorg/mozilla/gecko/gfx/SyncConfig;->width:I

    iget p1, p1, Lorg/mozilla/gecko/gfx/SyncConfig;->height:I

    invoke-virtual {v0, v1, v2, p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->configureSnapshot(Lorg/mozilla/gecko/gfx/GeckoSurface;II)V

    :cond_0
    return-void
.end method

.method public releaseSurface(J)V
    .locals 0

    .line 57
    invoke-static {p1, p2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 59
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->decrementUse()V

    :cond_0
    return-void
.end method

.method public sync(J)V
    .locals 0

    .line 73
    invoke-static {p1, p2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 75
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->takeSnapshot()V

    :cond_0
    return-void
.end method
