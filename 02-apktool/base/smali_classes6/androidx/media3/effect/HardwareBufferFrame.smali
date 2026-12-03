.class public final Landroidx/media3/effect/HardwareBufferFrame;
.super Ljava/lang/Object;
.source "HardwareBufferFrame.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/effect/HardwareBufferFrame$Builder;,
        Landroidx/media3/effect/HardwareBufferFrame$Metadata;,
        Landroidx/media3/effect/HardwareBufferFrame$SharedState;,
        Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;
    }
.end annotation


# static fields
.field public static final END_OF_STREAM_FRAME:Landroidx/media3/effect/HardwareBufferFrame;

.field private static final TAG:Ljava/lang/String; = "HardwareBufferFrame"


# instance fields
.field public final acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

.field public final format:Landroidx/media3/common/Format;

.field public final hardwareBuffer:Landroid/hardware/HardwareBuffer;

.field public final internalFrame:Ljava/lang/Object;

.field private isReleased:Z

.field private final metadata:Landroidx/media3/effect/HardwareBufferFrame$Metadata;

.field public final presentationTimeUs:J

.field public final releaseTimeNs:J

.field public final sequencePresentationTimeUs:J

.field private final sharedState:Landroidx/media3/effect/HardwareBufferFrame$SharedState;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 66
    new-instance v0, Landroidx/media3/effect/HardwareBufferFrame$Builder;

    .line 68
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Landroidx/media3/effect/HardwareBufferFrame$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroidx/media3/effect/HardwareBufferFrame$$ExternalSyntheticLambda0;-><init>()V

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroidx/media3/effect/HardwareBufferFrame$Builder;-><init>(Landroid/hardware/HardwareBuffer;Ljava/util/concurrent/Executor;Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;)V

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 69
    invoke-virtual {v0, v1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->setInternalFrame(Ljava/lang/Object;)Landroidx/media3/effect/HardwareBufferFrame$Builder;

    move-result-object v0

    .line 70
    invoke-virtual {v0}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->build()Landroidx/media3/effect/HardwareBufferFrame;

    move-result-object v0

    sput-object v0, Landroidx/media3/effect/HardwareBufferFrame;->END_OF_STREAM_FRAME:Landroidx/media3/effect/HardwareBufferFrame;

    return-void
.end method

.method private constructor <init>(Landroidx/media3/effect/HardwareBufferFrame$Builder;)V
    .locals 5

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 233
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$500(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Landroid/hardware/HardwareBuffer;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$600(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 234
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$500(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Landroid/hardware/HardwareBuffer;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 235
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$700(Landroidx/media3/effect/HardwareBufferFrame$Builder;)J

    move-result-wide v2

    iput-wide v2, p0, Landroidx/media3/effect/HardwareBufferFrame;->presentationTimeUs:J

    .line 236
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$800(Landroidx/media3/effect/HardwareBufferFrame$Builder;)J

    move-result-wide v2

    iput-wide v2, p0, Landroidx/media3/effect/HardwareBufferFrame;->sequencePresentationTimeUs:J

    .line 237
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$900(Landroidx/media3/effect/HardwareBufferFrame$Builder;)J

    move-result-wide v2

    iput-wide v2, p0, Landroidx/media3/effect/HardwareBufferFrame;->releaseTimeNs:J

    .line 238
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$1000(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Landroidx/media3/common/Format;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->format:Landroidx/media3/common/Format;

    .line 239
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$1100(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Landroidx/media3/effect/HardwareBufferFrame$Metadata;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->metadata:Landroidx/media3/effect/HardwareBufferFrame$Metadata;

    .line 240
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$1200(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Landroidx/media3/common/video/SyncFenceWrapper;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    .line 241
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$600(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->internalFrame:Ljava/lang/Object;

    .line 242
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$1300(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Landroidx/media3/effect/HardwareBufferFrame$SharedState;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 243
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$1300(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Landroidx/media3/effect/HardwareBufferFrame$SharedState;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/effect/HardwareBufferFrame;->sharedState:Landroidx/media3/effect/HardwareBufferFrame$SharedState;

    goto :goto_2

    .line 245
    :cond_2
    new-instance v0, Landroidx/media3/effect/HardwareBufferFrame$SharedState;

    .line 246
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$1400(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;

    move-result-object v2

    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$1500(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;->access$1200(Landroidx/media3/effect/HardwareBufferFrame$Builder;)Landroidx/media3/common/video/SyncFenceWrapper;

    move-result-object p1

    const/4 v4, 0x0

    invoke-direct {v0, v2, v3, p1, v4}, Landroidx/media3/effect/HardwareBufferFrame$SharedState;-><init>(Landroidx/media3/effect/HardwareBufferFrame$ReleaseCallback;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/SyncFenceWrapper;Landroidx/media3/effect/HardwareBufferFrame$1;)V

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->sharedState:Landroidx/media3/effect/HardwareBufferFrame$SharedState;

    .line 248
    :goto_2
    iput-boolean v1, p0, Landroidx/media3/effect/HardwareBufferFrame;->isReleased:Z

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/effect/HardwareBufferFrame$Builder;Landroidx/media3/effect/HardwareBufferFrame$1;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Landroidx/media3/effect/HardwareBufferFrame;-><init>(Landroidx/media3/effect/HardwareBufferFrame$Builder;)V

    return-void
.end method

.method private constructor <init>(Landroidx/media3/effect/HardwareBufferFrame;Landroidx/media3/effect/HardwareBufferFrame$SharedState;)V
    .locals 2

    .line 252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 253
    iget-object v0, p1, Landroidx/media3/effect/HardwareBufferFrame;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 254
    iget-wide v0, p1, Landroidx/media3/effect/HardwareBufferFrame;->presentationTimeUs:J

    iput-wide v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->presentationTimeUs:J

    .line 255
    iget-wide v0, p1, Landroidx/media3/effect/HardwareBufferFrame;->sequencePresentationTimeUs:J

    iput-wide v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->sequencePresentationTimeUs:J

    .line 256
    iget-wide v0, p1, Landroidx/media3/effect/HardwareBufferFrame;->releaseTimeNs:J

    iput-wide v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->releaseTimeNs:J

    .line 257
    iget-object v0, p1, Landroidx/media3/effect/HardwareBufferFrame;->format:Landroidx/media3/common/Format;

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->format:Landroidx/media3/common/Format;

    .line 258
    iget-object v0, p1, Landroidx/media3/effect/HardwareBufferFrame;->metadata:Landroidx/media3/effect/HardwareBufferFrame$Metadata;

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->metadata:Landroidx/media3/effect/HardwareBufferFrame$Metadata;

    .line 259
    iget-object v0, p1, Landroidx/media3/effect/HardwareBufferFrame;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    iput-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    .line 260
    iget-object p1, p1, Landroidx/media3/effect/HardwareBufferFrame;->internalFrame:Ljava/lang/Object;

    iput-object p1, p0, Landroidx/media3/effect/HardwareBufferFrame;->internalFrame:Ljava/lang/Object;

    .line 261
    iput-object p2, p0, Landroidx/media3/effect/HardwareBufferFrame;->sharedState:Landroidx/media3/effect/HardwareBufferFrame$SharedState;

    const/4 p1, 0x0

    .line 262
    iput-boolean p1, p0, Landroidx/media3/effect/HardwareBufferFrame;->isReleased:Z

    return-void
.end method

.method static synthetic access$000(Landroidx/media3/effect/HardwareBufferFrame;)Landroidx/media3/effect/HardwareBufferFrame$SharedState;
    .locals 0

    .line 45
    iget-object p0, p0, Landroidx/media3/effect/HardwareBufferFrame;->sharedState:Landroidx/media3/effect/HardwareBufferFrame$SharedState;

    return-object p0
.end method

.method static synthetic access$300(Landroidx/media3/effect/HardwareBufferFrame;)Landroidx/media3/effect/HardwareBufferFrame$Metadata;
    .locals 0

    .line 45
    iget-object p0, p0, Landroidx/media3/effect/HardwareBufferFrame;->metadata:Landroidx/media3/effect/HardwareBufferFrame$Metadata;

    return-object p0
.end method

.method private static closeFenceSilently(Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 322
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    return-void
.end method

.method static synthetic lambda$static$0(Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 0

    return-void
.end method


# virtual methods
.method public buildUpon()Landroidx/media3/effect/HardwareBufferFrame$Builder;
    .locals 2

    .line 274
    new-instance v0, Landroidx/media3/effect/HardwareBufferFrame$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/effect/HardwareBufferFrame$Builder;-><init>(Landroidx/media3/effect/HardwareBufferFrame;Landroidx/media3/effect/HardwareBufferFrame$1;)V

    return-object v0
.end method

.method public getMetadata()Landroidx/media3/effect/HardwareBufferFrame$Metadata;
    .locals 1

    .line 278
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->metadata:Landroidx/media3/effect/HardwareBufferFrame$Metadata;

    return-object v0
.end method

.method public release(Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 1

    .line 291
    monitor-enter p0

    .line 292
    :try_start_0
    iget-boolean v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->isReleased:Z

    if-eqz v0, :cond_0

    .line 293
    invoke-static {p1}, Landroidx/media3/effect/HardwareBufferFrame;->closeFenceSilently(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 294
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 296
    iput-boolean v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->isReleased:Z

    .line 297
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 299
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->sharedState:Landroidx/media3/effect/HardwareBufferFrame$SharedState;

    invoke-static {v0, p1}, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->access$1800(Landroidx/media3/effect/HardwareBufferFrame$SharedState;Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-void

    :catchall_0
    move-exception p1

    .line 297
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized retain()Landroidx/media3/effect/HardwareBufferFrame;
    .locals 2

    monitor-enter p0

    .line 311
    :try_start_0
    iget-boolean v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->isReleased:Z

    if-nez v0, :cond_0

    .line 314
    iget-object v0, p0, Landroidx/media3/effect/HardwareBufferFrame;->sharedState:Landroidx/media3/effect/HardwareBufferFrame$SharedState;

    invoke-static {v0}, Landroidx/media3/effect/HardwareBufferFrame$SharedState;->access$1900(Landroidx/media3/effect/HardwareBufferFrame$SharedState;)V

    .line 315
    new-instance v0, Landroidx/media3/effect/HardwareBufferFrame;

    iget-object v1, p0, Landroidx/media3/effect/HardwareBufferFrame;->sharedState:Landroidx/media3/effect/HardwareBufferFrame$SharedState;

    invoke-direct {v0, p0, v1}, Landroidx/media3/effect/HardwareBufferFrame;-><init>(Landroidx/media3/effect/HardwareBufferFrame;Landroidx/media3/effect/HardwareBufferFrame$SharedState;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 312
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot retain a frame that has already been released."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
