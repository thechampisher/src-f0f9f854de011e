.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
.super Ljava/lang/Object;
.source "MediaPeriodHolder.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MediaPeriodHolder"


# instance fields
.field public hasEnabledTracks:Z

.field public info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

.field private final mayRetainStreamFlags:[Z

.field public final mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

.field private final mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

.field public prepared:Z

.field private final rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

.field private rendererPositionOffsetUs:J

.field public final sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

.field private trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

.field private final trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

.field private trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

.field public final uid:Ljava/lang/Object;


# direct methods
.method public constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    .line 87
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    .line 88
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    .line 89
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 90
    iget-object p2, p7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object p2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    .line 91
    iput-object p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 92
    sget-object p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 93
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 94
    array-length p2, p1

    new-array p2, p2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 95
    array-length p1, p1

    new-array p1, p1, [Z

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mayRetainStreamFlags:[Z

    .line 96
    iget-object p2, p7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-object p4, p5

    move-object p3, p6

    iget-wide p5, p7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide p7, p7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    .line 97
    invoke-static/range {p2 .. p8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->createMediaPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    return-void
.end method

.method private associateNoSampleRenderersWithEmptySampleStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V
    .locals 3

    const/4 v0, 0x0

    .line 390
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 391
    aget-object v1, v1, v0

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getTrackType()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 392
    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 393
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/EmptySampleStream;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/EmptySampleStream;-><init>()V

    aput-object v1, p1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static createMediaPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 0

    .line 409
    invoke-interface {p1, p0, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    move-result-object p1

    const-wide p2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p0, p5, p2

    if-eqz p0, :cond_0

    const-wide/high16 p2, -0x8000000000000000L

    cmp-long p0, p5, p2

    if-eqz p0, :cond_0

    .line 411
    new-instance p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    const/4 p2, 0x1

    const-wide/16 p3, 0x0

    invoke-direct/range {p0 .. p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;ZJJ)V

    return-object p0

    :cond_0
    return-object p1
.end method

.method private disableTrackSelectionsInResult()V
    .locals 3

    .line 359
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isLoadingMediaPeriod()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 362
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->length:I

    if-ge v0, v1, :cond_2

    .line 363
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v1

    .line 364
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v2

    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    .line 366
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->disable()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private disassociateNoSampleRenderersWithEmptySampleStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V
    .locals 3

    const/4 v0, 0x0

    .line 377
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 378
    aget-object v1, v1, v0

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getTrackType()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    .line 379
    aput-object v1, p1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private enableTrackSelectionsInResult()V
    .locals 3

    .line 346
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isLoadingMediaPeriod()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 349
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->length:I

    if-ge v0, v1, :cond_2

    .line 350
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v1

    .line 351
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v2

    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    .line 353
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->enable()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private isLoadingMediaPeriod()Z
    .locals 1

    .line 399
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static releaseMediaPeriod(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 2

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long p0, p0, v0

    if-eqz p0, :cond_0

    .line 423
    :try_start_0
    check-cast p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    iget-object p0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {p2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void

    .line 425
    :cond_0
    invoke-interface {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 429
    const-string p1, "MediaPeriodHolder"

    const-string p2, "Period release failed."

    invoke-static {p1, p2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public applyTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;JZ)J
    .locals 7

    .line 243
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    array-length v0, v0

    new-array v6, v0, [Z

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->applyTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;JZ[Z)J

    move-result-wide p1

    return-wide p1
.end method

.method public applyTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;JZ[Z)J
    .locals 11

    const/4 v0, 0x0

    move v1, v0

    .line 267
    :goto_0
    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->length:I

    const/4 v3, 0x1

    if-ge v1, v2, :cond_1

    .line 268
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mayRetainStreamFlags:[Z

    if-nez p4, :cond_0

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 269
    invoke-virtual {p1, v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isEquivalent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;I)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    move v3, v0

    :goto_1
    aput-boolean v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 274
    :cond_1
    iget-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-direct {p0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->disassociateNoSampleRenderersWithEmptySampleStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V

    .line 275
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->disableTrackSelectionsInResult()V

    .line 276
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 277
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->enableTrackSelectionsInResult()V

    .line 279
    iget-object p4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 280
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 282
    invoke-virtual {p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->getAll()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v5

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mayRetainStreamFlags:[Z

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    move-wide v9, p2

    move-object/from16 v8, p5

    .line 281
    invoke-interface/range {v4 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J

    move-result-wide p2

    .line 287
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->associateNoSampleRenderersWithEmptySampleStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V

    .line 290
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->hasEnabledTracks:Z

    move v1, v0

    .line 291
    :goto_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    array-length v4, v2

    if-ge v1, v4, :cond_5

    .line 292
    aget-object v2, v2, v1

    if-eqz v2, :cond_2

    .line 293
    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 295
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    aget-object v2, v2, v1

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getTrackType()I

    move-result v2

    const/4 v4, 0x6

    if-eq v2, v4, :cond_4

    .line 296
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->hasEnabledTracks:Z

    goto :goto_4

    .line 299
    :cond_2
    invoke-virtual {p4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v2

    if-nez v2, :cond_3

    move v2, v3

    goto :goto_3

    :cond_3
    move v2, v0

    :goto_3
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    :cond_4
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_5
    return-wide p2
.end method

.method public continueLoading(J)V
    .locals 1

    .line 203
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isLoadingMediaPeriod()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 204
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toPeriodTime(J)J

    move-result-wide p1

    .line 205
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->continueLoading(J)Z

    return-void
.end method

.method public getBufferedPositionUs()J
    .locals 5

    .line 149
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-nez v0, :cond_0

    .line 150
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    return-wide v0

    .line 153
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->hasEnabledTracks:Z

    const-wide/high16 v1, -0x8000000000000000L

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getBufferedPositionUs()J

    move-result-wide v3

    goto :goto_0

    :cond_1
    move-wide v3, v1

    :goto_0
    cmp-long v0, v3, v1

    if-nez v0, :cond_2

    .line 154
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    return-wide v0

    :cond_2
    return-wide v3
.end method

.method public getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 1

    .line 332
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 162
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getNextLoadPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getRendererOffset()J
    .locals 2

    .line 119
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    return-wide v0
.end method

.method public getStartPositionRendererTime()J
    .locals 4

    .line 133
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 337
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .locals 1

    .line 342
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    return-object v0
.end method

.method public handlePrepared(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 173
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    .line 174
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 175
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->selectTracks(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object p1

    .line 176
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    const/4 p2, 0x0

    .line 177
    invoke-virtual {p0, p1, v0, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->applyTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;JZ)J

    move-result-wide p1

    .line 179
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    sub-long/2addr v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    .line 180
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->copyWithStartPositionUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    return-void
.end method

.method public isFullyBuffered()Z
    .locals 4

    .line 138
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->hasEnabledTracks:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 139
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getBufferedPositionUs()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public reevaluateBuffer(J)V
    .locals 1

    .line 190
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isLoadingMediaPeriod()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 191
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-eqz v0, :cond_0

    .line 192
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toPeriodTime(J)J

    move-result-wide p1

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->reevaluateBuffer(J)V

    :cond_0
    return-void
.end method

.method public release()V
    .locals 4

    .line 307
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->disableTrackSelectionsInResult()V

    .line 308
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->releaseMediaPeriod(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void
.end method

.method public selectTracks(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 221
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    .line 222
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0, v1, v2, v3, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object p2

    .line 223
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->getAll()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    if-eqz v3, :cond_0

    .line 225
    invoke-interface {v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->onPlaybackSpeed(F)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object p2
.end method

.method public setNext(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)V
    .locals 1

    .line 318
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-ne p1, v0, :cond_0

    return-void

    .line 321
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->disableTrackSelectionsInResult()V

    .line 322
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 323
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->enableTrackSelectionsInResult()V

    return-void
.end method

.method public setRendererOffset(J)V
    .locals 0

    .line 128
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    return-void
.end method

.method public toPeriodTime(J)J
    .locals 2

    .line 114
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v0

    sub-long/2addr p1, v0

    return-wide p1
.end method

.method public toRendererTime(J)J
    .locals 2

    .line 106
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v0

    add-long/2addr p1, v0

    return-wide p1
.end method
