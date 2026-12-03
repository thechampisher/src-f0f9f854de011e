.class final Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;
.super Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GpuProcessConnection"
.end annotation


# static fields
.field private static sUniqueGpuProcessIdCounter:I


# instance fields
.field private mCompositorSurfaceManager:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

.field private mSurfaceAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

.field private final mUniqueGpuProcessId:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator;)V
    .locals 1

    .line 335
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 339
    sget p1, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->sUniqueGpuProcessIdCounter:I

    if-nez p1, :cond_0

    add-int/lit8 p1, p1, 0x1

    .line 340
    sput p1, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->sUniqueGpuProcessIdCounter:I

    .line 342
    :cond_0
    sget p1, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->sUniqueGpuProcessIdCounter:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->sUniqueGpuProcessIdCounter:I

    iput p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mUniqueGpuProcessId:I

    return-void
.end method


# virtual methods
.method public getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;
    .locals 2

    .line 346
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mCompositorSurfaceManager:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getChild()Lorg/mozilla/gecko/process/IChildProcess;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 348
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    .line 349
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getChild()Lorg/mozilla/gecko/process/IChildProcess;

    move-result-object v1

    invoke-interface {v1}, Lorg/mozilla/gecko/process/IChildProcess;->getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;-><init>(Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;)V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mCompositorSurfaceManager:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 353
    :catch_0
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mCompositorSurfaceManager:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    return-object v0
.end method

.method public getSurfaceAllocator()Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 2

    .line 357
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mSurfaceAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getChild()Lorg/mozilla/gecko/process/IChildProcess;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 359
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getChild()Lorg/mozilla/gecko/process/IChildProcess;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mUniqueGpuProcessId:I

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/process/IChildProcess;->getSurfaceAllocator(I)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mSurfaceAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 363
    :catch_0
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mSurfaceAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    return-object v0
.end method
