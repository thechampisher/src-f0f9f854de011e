.class final Lorg/mozilla/gecko/gfx/SurfaceAllocator;
.super Ljava/lang/Object;
.source "SurfaceAllocator.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "SurfaceAllocator"

.field private static sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

.field private static final sSurfaces:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lorg/mozilla/gecko/gfx/GeckoSurface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetsSurfaces()Landroid/util/LongSparseArray;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sSurfaces:Landroid/util/LongSparseArray;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsAllocator(Lorg/mozilla/gecko/gfx/ISurfaceAllocator;)V
    .locals 0

    sput-object p0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sSurfaces:Landroid/util/LongSparseArray;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized acquireSurface(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    monitor-enter v0

    const/4 v1, 0x0

    .line 73
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->ensureConnection()V

    .line 75
    sget-object v2, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    if-nez v2, :cond_0

    .line 76
    const-string p0, "SurfaceAllocator"

    const-string p1, "Failed to acquire GeckoSurface: not connected"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    monitor-exit v0

    return-object v1

    .line 80
    :cond_0
    :try_start_1
    invoke-interface {v2, p0, p1, p2}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;->acquireSurface(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;

    move-result-object p2

    if-nez p2, :cond_1

    .line 82
    const-string p0, "SurfaceAllocator"

    const-string p1, "Failed to acquire GeckoSurface: RemoteSurfaceAllocator returned null"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 83
    monitor-exit v0

    return-object v1

    .line 85
    :cond_1
    :try_start_2
    sget-object v2, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sSurfaces:Landroid/util/LongSparseArray;

    invoke-virtual {p2}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getHandle()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4, p2}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 87
    invoke-virtual {p2}, Lorg/mozilla/gecko/gfx/GeckoSurface;->inProcess()Z

    move-result v2

    if-nez v2, :cond_2

    .line 88
    invoke-virtual {p2, p0, p1}, Lorg/mozilla/gecko/gfx/GeckoSurface;->initSyncSurface(II)Lorg/mozilla/gecko/gfx/SyncConfig;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 90
    sget-object p1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    invoke-interface {p1, p0}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;->configureSync(Lorg/mozilla/gecko/gfx/SyncConfig;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 93
    :cond_2
    monitor-exit v0

    return-object p2

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 95
    :try_start_3
    const-string p1, "SurfaceAllocator"

    const-string p2, "Failed to acquire GeckoSurface"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 96
    monitor-exit v0

    return-object v1

    :goto_0
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method public static declared-synchronized disposeSurface(Lorg/mozilla/gecko/gfx/GeckoSurface;)V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    monitor-enter v0

    .line 104
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->isReleased()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 105
    monitor-exit v0

    return-void

    .line 108
    :cond_0
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sSurfaces:Landroid/util/LongSparseArray;

    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getHandle()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->remove(J)V

    .line 111
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->release()V

    .line 113
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    .line 114
    monitor-exit v0

    return-void

    :cond_1
    if-eqz v1, :cond_2

    .line 121
    :try_start_2
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getHandle()J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;->releaseSurface(J)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 124
    :try_start_3
    const-string v1, "SurfaceAllocator"

    const-string v2, "Failed to release surface texture"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 126
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method private static declared-synchronized ensureConnection()V
    .locals 4

    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    monitor-enter v0

    .line 28
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 29
    monitor-exit v0

    return-void

    .line 33
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isParentProcess()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 34
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->getInstance()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->getSurfaceAllocator()Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object v1

    sput-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    goto :goto_0

    .line 36
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->getSurfaceAllocator()Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object v1

    sput-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    .line 39
    :goto_0
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    if-nez v1, :cond_2

    .line 40
    const-string v1, "SurfaceAllocator"

    const-string v2, "Failed to connect to RemoteSurfaceAllocator"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    monitor-exit v0

    return-void

    .line 44
    :cond_2
    :try_start_2
    invoke-interface {v1}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    new-instance v2, Lorg/mozilla/gecko/gfx/SurfaceAllocator$1;

    invoke-direct {v2}, Lorg/mozilla/gecko/gfx/SurfaceAllocator$1;-><init>()V

    const/4 v3, 0x0

    .line 45
    invoke-interface {v1, v2, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 64
    :try_start_3
    const-string v2, "SurfaceAllocator"

    const-string v3, "Failed to connect to RemoteSurfaceAllocator"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    .line 65
    sput-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 67
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v1
.end method

.method public static declared-synchronized sync(J)V
    .locals 2

    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    monitor-enter v0

    .line 132
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    if-eqz v1, :cond_0

    .line 133
    invoke-interface {v1, p0, p1}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;->sync(J)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 136
    :try_start_1
    const-string p1, "SurfaceAllocator"

    const-string v1, "Failed to sync texture"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 138
    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method
