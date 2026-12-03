.class final Landroidx/media3/session/QueueTimeline$QueuedMediaItem;
.super Ljava/lang/Object;
.source "QueueTimeline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/session/QueueTimeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "QueuedMediaItem"
.end annotation


# instance fields
.field private final durationMs:J

.field private final mediaItem:Landroidx/media3/common/MediaItem;

.field private final queueId:J

.field private final uid:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroidx/media3/common/MediaItem;JLjava/lang/String;J)V
    .locals 0

    .line 325
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 326
    iput-object p1, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 327
    iput-wide p2, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->queueId:J

    .line 328
    iput-object p4, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->uid:Ljava/lang/String;

    .line 329
    iput-wide p5, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->durationMs:J

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/common/MediaItem;JLjava/lang/String;JLandroidx/media3/session/QueueTimeline$1;)V
    .locals 0

    .line 318
    invoke-direct/range {p0 .. p6}, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;-><init>(Landroidx/media3/common/MediaItem;JLjava/lang/String;J)V

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/session/QueueTimeline$QueuedMediaItem;)J
    .locals 2

    .line 318
    iget-wide v0, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->queueId:J

    return-wide v0
.end method

.method static synthetic access$200(Landroidx/media3/session/QueueTimeline$QueuedMediaItem;)Ljava/lang/String;
    .locals 0

    .line 318
    iget-object p0, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->uid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Landroidx/media3/session/QueueTimeline$QueuedMediaItem;)Landroidx/media3/common/MediaItem;
    .locals 0

    .line 318
    iget-object p0, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->mediaItem:Landroidx/media3/common/MediaItem;

    return-object p0
.end method

.method static synthetic access$400(Landroidx/media3/session/QueueTimeline$QueuedMediaItem;)J
    .locals 2

    .line 318
    iget-wide v0, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->durationMs:J

    return-wide v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 337
    :cond_0
    instance-of v1, p1, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 340
    :cond_1
    check-cast p1, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;

    .line 341
    iget-wide v3, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->queueId:J

    iget-wide v5, p1, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->queueId:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_2

    iget-object v1, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-object v3, p1, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 342
    invoke-virtual {v1, v3}, Landroidx/media3/common/MediaItem;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->uid:Ljava/lang/String;

    iget-object v3, p1, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->uid:Ljava/lang/String;

    .line 343
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-wide v3, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->durationMs:J

    iget-wide v5, p1, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->durationMs:J

    cmp-long p1, v3, v5

    if-nez p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public hashCode()I
    .locals 7

    .line 350
    iget-wide v0, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->queueId:J

    const/16 v2, 0x20

    ushr-long v3, v0, v2

    xor-long/2addr v0, v3

    long-to-int v0, v0

    const/16 v1, 0xd9

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 351
    iget-object v0, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->mediaItem:Landroidx/media3/common/MediaItem;

    invoke-virtual {v0}, Landroidx/media3/common/MediaItem;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 352
    iget-object v0, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->uid:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 353
    iget-wide v3, p0, Landroidx/media3/session/QueueTimeline$QueuedMediaItem;->durationMs:J

    ushr-long v5, v3, v2

    xor-long v2, v3, v5

    long-to-int v0, v2

    add-int/2addr v1, v0

    return v1
.end method
