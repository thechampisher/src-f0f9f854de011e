.class public final Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;
.super Ljava/lang/Object;
.source "AudioSink.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final format:Landroidx/media3/common/Format;

.field private mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

.field private outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

.field private preferredBufferSizeOverride:I

.field private timeline:Landroidx/media3/common/Timeline;


# direct methods
.method public constructor <init>(Landroidx/media3/common/Format;)V
    .locals 1

    .line 273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 274
    iput-object p1, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->format:Landroidx/media3/common/Format;

    const/4 p1, 0x0

    .line 275
    iput p1, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->preferredBufferSizeOverride:I

    const/4 p1, 0x0

    .line 276
    iput-object p1, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    .line 277
    sget-object v0, Landroidx/media3/common/Timeline;->EMPTY:Landroidx/media3/common/Timeline;

    iput-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->timeline:Landroidx/media3/common/Timeline;

    .line 278
    iput-object p1, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    return-void
.end method

.method private constructor <init>(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;)V
    .locals 1

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 283
    iget-object v0, p1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->format:Landroidx/media3/common/Format;

    iput-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->format:Landroidx/media3/common/Format;

    .line 284
    iget v0, p1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->preferredBufferSizeOverride:I

    iput v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->preferredBufferSizeOverride:I

    .line 285
    iget-object v0, p1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    iput-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    .line 286
    iget-object v0, p1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->timeline:Landroidx/media3/common/Timeline;

    iput-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->timeline:Landroidx/media3/common/Timeline;

    .line 287
    iget-object p1, p1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    iput-object p1, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;Landroidx/media3/exoplayer/audio/AudioSink$1;)V
    .locals 0

    .line 261
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;-><init>(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;)V

    return-void
.end method

.method static synthetic access$000(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)Landroidx/media3/common/Format;
    .locals 0

    .line 261
    iget-object p0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->format:Landroidx/media3/common/Format;

    return-object p0
.end method

.method static synthetic access$100(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)I
    .locals 0

    .line 261
    iget p0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->preferredBufferSizeOverride:I

    return p0
.end method

.method static synthetic access$200(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)Lcom/google/common/primitives/ImmutableIntArray;
    .locals 0

    .line 261
    iget-object p0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    return-object p0
.end method

.method static synthetic access$300(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)Landroidx/media3/common/Timeline;
    .locals 0

    .line 261
    iget-object p0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->timeline:Landroidx/media3/common/Timeline;

    return-object p0
.end method

.method static synthetic access$400(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
    .locals 0

    .line 261
    iget-object p0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    return-object p0
.end method


# virtual methods
.method public build()Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;
    .locals 2

    .line 361
    iget-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    if-eqz v0, :cond_1

    .line 362
    iget-object v1, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->timeline:Landroidx/media3/common/Timeline;

    iget-object v0, v0, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v1, v0}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 364
    :cond_1
    new-instance v0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;-><init>(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;Landroidx/media3/exoplayer/audio/AudioSink$1;)V

    return-object v0
.end method

.method public setMediaPeriodId(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;)Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;
    .locals 0

    .line 355
    iput-object p1, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    return-object p0
.end method

.method public setOutputChannelMapping(Lcom/google/common/primitives/ImmutableIntArray;)Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;
    .locals 0

    .line 322
    iput-object p1, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    return-object p0
.end method

.method public setPreferredBufferSizeOverride(I)Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 305
    iput p1, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->preferredBufferSizeOverride:I

    return-object p0
.end method

.method public setTimeline(Landroidx/media3/common/Timeline;)Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;
    .locals 0

    .line 337
    iput-object p1, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->timeline:Landroidx/media3/common/Timeline;

    return-object p0
.end method
