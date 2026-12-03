.class public final Landroidx/media3/common/video/SyncFenceWrapper;
.super Ljava/lang/Object;
.source "SyncFenceWrapper.java"


# instance fields
.field private final syncFence:Landroid/hardware/SyncFence;


# direct methods
.method private constructor <init>(Landroid/hardware/SyncFence;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    return-void
.end method

.method public static of(Landroid/hardware/SyncFence;)Landroidx/media3/common/video/SyncFenceWrapper;
    .locals 1

    .line 39
    new-instance v0, Landroidx/media3/common/video/SyncFenceWrapper;

    invoke-direct {v0, p0}, Landroidx/media3/common/video/SyncFenceWrapper;-><init>(Landroid/hardware/SyncFence;)V

    return-object v0
.end method


# virtual methods
.method public asSyncFence()Landroid/hardware/SyncFence;
    .locals 1

    .line 49
    iget-object v0, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    return-object v0
.end method

.method public await(Lj$/time/Duration;)Z
    .locals 2

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 56
    iget-object v0, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    invoke-static {v0, p1}, Landroidx/media3/common/video/SyncFenceWrapper$$ExternalSyntheticAPIConversion0;->m(Landroid/hardware/SyncFence;Lj$/time/Duration;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public awaitForever()V
    .locals 2

    .line 71
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 72
    iget-object v0, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    invoke-static {v0}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/SyncFence;)Z

    :cond_0
    return-void
.end method

.method public awaitMs(J)Z
    .locals 2

    .line 63
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 64
    iget-object v0, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    invoke-static {p1, p2}, Lj$/time/Duration;->ofMillis(J)Lj$/time/Duration;

    move-result-object p1

    invoke-static {v0, p1}, Landroidx/media3/common/video/SyncFenceWrapper$$ExternalSyntheticAPIConversion0;->m(Landroid/hardware/SyncFence;Lj$/time/Duration;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public close()V
    .locals 2

    .line 78
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 79
    iget-object v0, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    invoke-static {v0}, Landroidx/media3/effect/GainmapUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/SyncFence;)V

    :cond_0
    return-void
.end method
