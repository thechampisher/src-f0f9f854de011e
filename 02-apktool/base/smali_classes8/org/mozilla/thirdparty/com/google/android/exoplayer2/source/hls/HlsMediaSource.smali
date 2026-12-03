.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;
.source "HlsMediaSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker$PrimaryPlaylistListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource$MetadataType;
    }
.end annotation


# static fields
.field public static final METADATA_TYPE_EMSG:I = 0x3

.field public static final METADATA_TYPE_ID3:I = 0x1


# instance fields
.field private final allowChunklessPreparation:Z

.field private final compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

.field private final dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;

.field private final drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;"
        }
    .end annotation
.end field

.field private final extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

.field private final loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field private final manifestUri:Landroid/net/Uri;

.field private mediaTransferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

.field private final metadataType:I

.field private final playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

.field private final tag:Ljava/lang/Object;

.field private final useSessionKeys:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 62
    const-string v0, "goog.exo.hls"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerLibraryInfo;->registerModule(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;ZIZLjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;",
            "ZIZ",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 396
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;-><init>()V

    .line 397
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->manifestUri:Landroid/net/Uri;

    .line 398
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;

    .line 399
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

    .line 400
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

    .line 401
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 402
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 403
    iput-object p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 404
    iput-boolean p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->allowChunklessPreparation:Z

    .line 405
    iput p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->metadataType:I

    .line 406
    iput-boolean p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->useSessionKeys:Z

    .line 407
    iput-object p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->tag:Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;ZIZLjava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource$1;)V
    .locals 0

    .line 58
    invoke-direct/range {p0 .. p11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;-><init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;ZIZLjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 13

    .line 431
    invoke-virtual/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->createEventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v7

    .line 432
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->mediaTransferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

    iget-boolean v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->allowChunklessPreparation:Z

    iget v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->metadataType:I

    iget-boolean v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->useSessionKeys:Z

    move-object v8, p2

    invoke-direct/range {v0 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;ZIZ)V

    return-object v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1

    .line 413
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->tag:Ljava/lang/Object;

    return-object v0
.end method

.method public maybeThrowSourceInfoRefreshError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 426
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->maybeThrowPrimaryPlaylistRefreshError()V

    return-void
.end method

.method public onPrimaryPlaylistRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 461
    iget-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasProgramDateTime:Z

    if-eqz v2, :cond_0

    iget-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    invoke-static {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v5

    move-wide v10, v5

    goto :goto_0

    :cond_0
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 467
    :goto_0
    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->playlistType:I

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v2, v5, :cond_2

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->playlistType:I

    if-ne v2, v6, :cond_1

    goto :goto_1

    :cond_1
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_2

    :cond_2
    :goto_1
    move-wide v8, v10

    .line 470
    :goto_2
    iget-wide v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->startOffsetUs:J

    .line 472
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsManifest;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 473
    invoke-interface {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getMasterPlaylist()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;

    move-result-object v5

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;

    invoke-direct {v2, v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsManifest;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;)V

    .line 474
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->isLive()Z

    move-result v5

    const-wide/16 v14, 0x0

    if-eqz v5, :cond_7

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 475
    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 476
    invoke-interface {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v18

    sub-long v3, v3, v18

    .line 478
    iget-boolean v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-eqz v5, :cond_3

    move v5, v6

    iget-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->durationUs:J

    add-long/2addr v6, v3

    move/from16 v18, v5

    goto :goto_3

    :cond_3
    move/from16 v18, v6

    move-wide/from16 v6, v16

    .line 479
    :goto_3
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    cmp-long v16, v12, v16

    if-nez v16, :cond_6

    .line 482
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_5

    .line 483
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v12

    add-int/lit8 v12, v12, -0x3

    const/4 v13, 0x0

    invoke-static {v13, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 486
    iget-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->durationUs:J

    move-object/from16 v23, v2

    move-wide/from16 v19, v3

    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->targetDurationUs:J

    const-wide/16 v15, 0x2

    mul-long/2addr v2, v15

    sub-long/2addr v13, v2

    :goto_4
    if-lez v12, :cond_4

    .line 488
    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    cmp-long v2, v2, v13

    if-lez v2, :cond_4

    add-int/lit8 v12, v12, -0x1

    goto :goto_4

    .line 491
    :cond_4
    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    iget-wide v12, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    goto :goto_5

    :cond_5
    move-object/from16 v23, v2

    move-wide/from16 v19, v3

    move-wide/from16 v16, v6

    move-wide v12, v14

    goto :goto_6

    :cond_6
    move-object/from16 v23, v2

    move-wide/from16 v19, v3

    :goto_5
    move-wide/from16 v16, v6

    .line 494
    :goto_6
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;

    iget-wide v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->durationUs:J

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    xor-int/lit8 v21, v1, 0x1

    const/16 v22, 0x1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->tag:Ljava/lang/Object;

    move-wide/from16 v3, v19

    const/16 v20, 0x1

    move-object/from16 v24, v1

    move-wide/from16 v18, v12

    move-wide/from16 v12, v16

    move-wide/from16 v16, v3

    invoke-direct/range {v7 .. v24}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;-><init>(JJJJJJZZZLjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_8

    :cond_7
    move-object/from16 v23, v2

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v12, v16

    if-nez v2, :cond_8

    move-wide/from16 v18, v14

    goto :goto_7

    :cond_8
    move-wide/from16 v18, v12

    .line 511
    :goto_7
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;

    iget-wide v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->durationUs:J

    iget-wide v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->durationUs:J

    const/16 v22, 0x0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->tag:Ljava/lang/Object;

    const-wide/16 v16, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    move-object/from16 v24, v1

    invoke-direct/range {v7 .. v24}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;-><init>(JJJJJJZZZLjava/lang/Object;Ljava/lang/Object;)V

    .line 525
    :goto_8
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->refreshSourceInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    return-void
.end method

.method protected prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 2

    .line 418
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->mediaTransferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 419
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->prepare()V

    const/4 p1, 0x0

    .line 420
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->createEventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-result-object p1

    .line 421
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->manifestUri:Landroid/net/Uri;

    invoke-interface {v0, v1, p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->start(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker$PrimaryPlaylistListener;)V

    return-void
.end method

.method public releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 0

    .line 449
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->release()V

    return-void
.end method

.method protected releaseSourceInternal()V
    .locals 1

    .line 454
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->stop()V

    .line 455
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->release()V

    return-void
.end method
