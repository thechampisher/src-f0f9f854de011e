.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;
.super Ljava/lang/Object;
.source "HlsChunkSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsMediaPlaylistSegmentIterator;
    }
.end annotation


# static fields
.field private static final KEY_CACHE_SIZE:I = 0x4


# instance fields
.field private final encryptionDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private expectedPlaylistUrl:Landroid/net/Uri;

.field private final extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

.field private fatalError:Ljava/io/IOException;

.field private independentSegments:Z

.field private isTimestampMaster:Z

.field private final keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

.field private liveEdgeInPeriodTimeUs:J

.field private final mediaDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private final muxedCaptionFormats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field private final playlistFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

.field private final playlistUrls:[Landroid/net/Uri;

.field private scratchSpace:[B

.field private seenExpectedPlaylistError:Z

.field private final timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

.field private final trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

.field private trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;[Landroid/net/Uri;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;",
            "[",
            "Landroid/net/Uri;",
            "[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;)V"
        }
    .end annotation

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

    .line 138
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 139
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    .line 140
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 141
    iput-object p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

    .line 142
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->muxedCaptionFormats:Ljava/util/List;

    .line 143
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    const/4 p2, 0x4

    invoke-direct {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;-><init>(I)V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    .line 144
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->EMPTY_BYTE_ARRAY:[B

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->scratchSpace:[B

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 145
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    const/4 p1, 0x1

    .line 146
    invoke-interface {p5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;->createDataSource(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->mediaDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-eqz p6, :cond_0

    .line 148
    invoke-interface {p1, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    :cond_0
    const/4 p1, 0x3

    .line 150
    invoke-interface {p5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;->createDataSource(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->encryptionDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 151
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {p1, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 152
    array-length p1, p3

    new-array p1, p1, [I

    const/4 p2, 0x0

    .line 153
    :goto_0
    array-length p4, p3

    if-ge p2, p4, :cond_1

    .line 154
    aput p2, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 156
    :cond_1
    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;

    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {p2, p3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    return-void
.end method

.method private getChunkMediaSequence(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;JJ)J
    .locals 2

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    .line 492
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->getNextChunkIndex()J

    move-result-wide p1

    return-wide p1

    .line 475
    :cond_1
    :goto_0
    iget-wide v0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->durationUs:J

    add-long/2addr v0, p4

    if-eqz p1, :cond_3

    .line 477
    iget-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->independentSegments:Z

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    iget-wide p6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->startTimeUs:J

    .line 478
    :cond_3
    :goto_1
    iget-boolean p2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-nez p2, :cond_4

    cmp-long p2, p6, v0

    if-ltz p2, :cond_4

    .line 480
    iget-wide p1, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    iget-object p3, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    int-to-long p3, p3

    :goto_2
    add-long/2addr p1, p3

    return-wide p1

    :cond_4
    sub-long/2addr p6, p4

    .line 483
    iget-object p2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    .line 485
    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    iget-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 487
    invoke-interface {p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->isLive()Z

    move-result p5

    const/4 p6, 0x1

    if-eqz p5, :cond_6

    if-nez p1, :cond_5

    goto :goto_3

    :cond_5
    const/4 p1, 0x0

    goto :goto_4

    :cond_6
    :goto_3
    move p1, p6

    .line 483
    :goto_4
    invoke-static {p2, p4, p6, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->binarySearchFloor(Ljava/util/List;Ljava/lang/Comparable;ZZ)I

    move-result p1

    int-to-long p1, p1

    iget-wide p3, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    goto :goto_2
.end method

.method private static getFullEncryptionKeyUri(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;)Landroid/net/Uri;
    .locals 1

    if-eqz p1, :cond_1

    .line 535
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 538
    :cond_0
    iget-object p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private maybeCreateEncryptionChunkFor(Landroid/net/Uri;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .locals 10

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 515
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    invoke-virtual {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;->remove(Landroid/net/Uri;)[B

    move-result-object v1

    if-eqz v1, :cond_1

    .line 520
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    invoke-virtual {p2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;->put(Landroid/net/Uri;[B)[B

    return-object v0

    .line 523
    :cond_1
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-wide/16 v4, 0x0

    const-wide/16 v6, -0x1

    move-object v3, p1

    invoke-direct/range {v2 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJLjava/lang/String;I)V

    .line 524
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->encryptionDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aget-object v5, v0, p2

    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 528
    invoke-interface {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectionReason()I

    move-result v6

    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 529
    invoke-interface {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectionData()Ljava/lang/Object;

    move-result-object v7

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->scratchSpace:[B

    move-object v4, v2

    move-object v2, p1

    invoke-direct/range {v2 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;[B)V

    return-object v2
.end method

.method private resolveTimeToLiveEdgeUs(J)J
    .locals 5

    .line 496
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    sub-long/2addr v0, p1

    return-wide v0

    :cond_0
    return-wide v2
.end method

.method private updateLiveEdgeTimeUs(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;)V
    .locals 4

    .line 504
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-eqz v0, :cond_0

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_0

    .line 506
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->getEndTimeUs()J

    move-result-wide v0

    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v2

    sub-long/2addr v0, v2

    :goto_0
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    return-void
.end method


# virtual methods
.method public createMediaChunkIterators(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;J)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;
    .locals 15

    move-object/from16 v1, p1

    if-nez v1, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    .line 424
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v0

    :goto_0
    move v8, v0

    .line 425
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v9

    new-array v10, v9, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;

    const/4 v11, 0x0

    move v12, v11

    :goto_1
    if-ge v12, v9, :cond_4

    .line 427
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    invoke-interface {v0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getIndexInTrackGroup(I)I

    move-result v0

    .line 428
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    aget-object v2, v2, v0

    .line 429
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->isSnapshotValid(Landroid/net/Uri;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 430
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;

    aput-object v0, v10, v12

    goto :goto_3

    .line 433
    :cond_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 434
    invoke-interface {v3, v2, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;

    move-result-object v3

    .line 436
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    iget-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 438
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v6

    sub-long/2addr v4, v6

    if-eq v0, v8, :cond_2

    const/4 v0, 0x1

    move v2, v0

    move-wide/from16 v6, p2

    move-object v0, p0

    goto :goto_2

    :cond_2
    move v2, v11

    move-object v0, p0

    move-wide/from16 v6, p2

    .line 441
    :goto_2
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getChunkMediaSequence(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;JJ)J

    move-result-wide v13

    .line 443
    iget-wide v0, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    cmp-long v0, v13, v0

    if-gez v0, :cond_3

    .line 444
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;

    aput-object v0, v10, v12

    goto :goto_3

    .line 447
    :cond_3
    iget-wide v0, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    sub-long/2addr v13, v0

    long-to-int v0, v13

    .line 448
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsMediaPlaylistSegmentIterator;

    invoke-direct {v1, v3, v4, v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsMediaPlaylistSegmentIterator;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;JI)V

    aput-object v1, v10, v12

    :goto_3
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p1

    goto :goto_1

    :cond_4
    return-object v10
.end method

.method public getNextChunk(JJLjava/util/List;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;)V
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;",
            ">;Z",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v6, p3

    move-object/from16 v8, p7

    .line 237
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v10, 0x1

    if-eqz v1, :cond_0

    move-object/from16 v2, p5

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v10

    move-object/from16 v2, p5

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    :goto_0
    if-nez v1, :cond_1

    const/4 v3, -0x1

    goto :goto_1

    .line 238
    :cond_1
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v3

    :goto_1
    sub-long v4, v6, p1

    .line 240
    invoke-direct/range {p0 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->resolveTimeToLiveEdgeUs(J)J

    move-result-wide v11

    if-eqz v1, :cond_2

    .line 241
    iget-boolean v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->independentSegments:Z

    if-nez v13, :cond_2

    .line 248
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->getDurationUs()J

    move-result-wide v13

    sub-long/2addr v4, v13

    const-wide/16 v9, 0x0

    .line 249
    invoke-static {v9, v10, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v15, v11, v15

    if-eqz v15, :cond_2

    sub-long/2addr v11, v13

    .line 251
    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    :cond_2
    move-wide v14, v4

    move-wide/from16 v16, v11

    .line 256
    invoke-virtual {v0, v1, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->createMediaChunkIterators(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;J)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;

    move-result-object v19

    .line 257
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-wide/from16 v12, p1

    move-object/from16 v18, v2

    invoke-interface/range {v11 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->updateSelectedTrack(JJJLjava/util/List;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;)V

    .line 259
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectedIndexInTrackGroup()I

    move-result v9

    const/4 v10, 0x0

    if-eq v3, v9, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    move v2, v10

    .line 262
    :goto_2
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    aget-object v11, v4, v9

    .line 263
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v4, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->isSnapshotValid(Landroid/net/Uri;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 264
    iput-object v11, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->playlistUrl:Landroid/net/Uri;

    .line 265
    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    invoke-virtual {v11, v2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    and-int/2addr v1, v2

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    .line 266
    iput-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    return-void

    .line 270
    :cond_4
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    const/4 v5, 0x1

    .line 271
    invoke-interface {v4, v11, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;

    move-result-object v4

    .line 273
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    iget-boolean v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasIndependentSegments:Z

    iput-boolean v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->independentSegments:Z

    .line 276
    invoke-direct {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->updateLiveEdgeTimeUs(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;)V

    .line 279
    iget-wide v12, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 280
    invoke-interface {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v14

    sub-long/2addr v12, v14

    move-wide/from16 v27, v12

    move v12, v3

    move-object v3, v4

    move-wide/from16 v4, v27

    .line 282
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getChunkMediaSequence(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;JJ)J

    move-result-wide v6

    move-object/from16 v24, v1

    .line 284
    iget-wide v13, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    cmp-long v1, v6, v13

    if-gez v1, :cond_5

    if-eqz v24, :cond_5

    if-eqz v2, :cond_5

    .line 288
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    aget-object v11, v1, v12

    .line 289
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    const/4 v5, 0x1

    .line 290
    invoke-interface {v1, v11, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;

    move-result-object v4

    .line 293
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    iget-wide v1, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 295
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v5

    sub-long/2addr v1, v5

    .line 296
    invoke-virtual/range {v24 .. v24}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->getNextChunkIndex()J

    move-result-wide v6

    move-wide v14, v1

    move v3, v12

    goto :goto_3

    :cond_5
    move-wide v14, v4

    move-object v4, v3

    move v3, v9

    .line 299
    :goto_3
    iget-wide v1, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    cmp-long v1, v6, v1

    if-gez v1, :cond_6

    .line 300
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BehindLiveWindowException;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BehindLiveWindowException;-><init>()V

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    return-void

    .line 304
    :cond_6
    iget-wide v1, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    sub-long/2addr v6, v1

    long-to-int v1, v6

    .line 305
    iget-object v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_a

    .line 307
    iget-boolean v1, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-eqz v1, :cond_9

    if-nez p6, :cond_8

    if-nez v2, :cond_7

    goto :goto_4

    :cond_7
    const/4 v5, 0x1

    add-int/lit8 v1, v2, -0x1

    goto :goto_5

    :cond_8
    :goto_4
    const/4 v5, 0x1

    .line 309
    iput-boolean v5, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->endOfStream:Z

    return-void

    .line 314
    :cond_9
    iput-object v11, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->playlistUrl:Landroid/net/Uri;

    .line 315
    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    invoke-virtual {v11, v2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    and-int/2addr v1, v2

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    .line 316
    iput-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    return-void

    .line 321
    :cond_a
    :goto_5
    iput-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    const/4 v2, 0x0

    .line 322
    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    .line 325
    iget-object v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    .line 328
    iget-object v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->initializationSegment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getFullEncryptionKeyUri(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;)Landroid/net/Uri;

    move-result-object v5

    .line 329
    invoke-direct {v0, v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->maybeCreateEncryptionChunkFor(Landroid/net/Uri;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    move-result-object v6

    iput-object v6, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    .line 330
    iget-object v6, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    if-eqz v6, :cond_b

    goto :goto_6

    .line 333
    :cond_b
    invoke-static {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getFullEncryptionKeyUri(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;)Landroid/net/Uri;

    move-result-object v2

    .line 334
    invoke-direct {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->maybeCreateEncryptionChunkFor(Landroid/net/Uri;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    move-result-object v6

    iput-object v6, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    .line 335
    iget-object v6, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    if-eqz v6, :cond_c

    :goto_6
    return-void

    :cond_c
    move-object/from16 v18, v11

    .line 339
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->mediaDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aget-object v13, v6, v3

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->muxedCaptionFormats:Ljava/util/List;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 349
    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectionReason()I

    move-result v20

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 350
    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectionData()Ljava/lang/Object;

    move-result-object v21

    iget-boolean v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->isTimestampMaster:Z

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    .line 354
    invoke-virtual {v9, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;->get(Landroid/net/Uri;)[B

    move-result-object v25

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    .line 355
    invoke-virtual {v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;->get(Landroid/net/Uri;)[B

    move-result-object v26

    move/from16 v17, v1

    move-object/from16 v19, v3

    move-object/from16 v16, v4

    move/from16 v22, v6

    move-object/from16 v23, v7

    .line 340
    invoke-static/range {v11 .. v26}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->createInstance(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;ILandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;[B[B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    move-result-object v1

    iput-object v1, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    return-void
.end method

.method public getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .locals 1

    .line 178
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    return-object v0
.end method

.method public getTrackSelection()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .locals 1

    .line 192
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    return-object v0
.end method

.method public maybeBlacklistTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;J)Z
    .locals 2

    .line 383
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 384
    invoke-virtual {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result p1

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->indexOf(I)I

    move-result p1

    .line 383
    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->blacklist(IJ)Z

    move-result p1

    return p1
.end method

.method public maybeThrowError()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    if-nez v0, :cond_1

    .line 169
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    if-eqz v1, :cond_0

    .line 170
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->maybeThrowPlaylistRefreshError(Landroid/net/Uri;)V

    :cond_0
    return-void

    .line 167
    :cond_1
    throw v0
.end method

.method public onChunkLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;)V
    .locals 2

    .line 365
    instance-of v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;

    if-eqz v0, :cond_0

    .line 366
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;

    .line 367
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;->getDataHolder()[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->scratchSpace:[B

    .line 368
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    .line 369
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;->getResult()[B

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 368
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;->put(Landroid/net/Uri;[B)[B

    :cond_0
    return-void
.end method

.method public onPlaylistError(Landroid/net/Uri;J)Z
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 397
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    array-length v3, v2

    const/4 v4, -0x1

    if-ge v1, v3, :cond_1

    .line 398
    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v4

    :goto_1
    const/4 v2, 0x1

    if-ne v1, v4, :cond_2

    return v2

    .line 406
    :cond_2
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    invoke-interface {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->indexOf(I)I

    move-result v1

    if-ne v1, v4, :cond_3

    return v2

    .line 410
    :cond_3
    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    invoke-virtual {p1, v4}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p1

    or-int/2addr p1, v3

    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, p2, v3

    if-eqz p1, :cond_5

    .line 411
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 412
    invoke-interface {p1, v1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->blacklist(IJ)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    return v0

    :cond_5
    :goto_2
    return v2
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 199
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    return-void
.end method

.method public setIsTimestampMaster(Z)V
    .locals 0

    .line 209
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->isTimestampMaster:Z

    return-void
.end method

.method public setTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    return-void
.end method
