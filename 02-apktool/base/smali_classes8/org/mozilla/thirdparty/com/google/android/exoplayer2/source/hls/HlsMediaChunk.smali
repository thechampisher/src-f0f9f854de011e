.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;
.source "HlsMediaChunk.java"


# static fields
.field private static final DUMMY_POSITION_HOLDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

.field public static final PRIV_TIMESTAMP_FRAME_OWNER:Ljava/lang/String; = "com.apple.streaming.transportStreamTimestamp"

.field private static final uidSource:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field public final discontinuitySequenceNumber:I

.field private final drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

.field private extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

.field private final extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

.field private final hasGapTag:Z

.field private final id3Decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;

.field private initDataLoadRequired:Z

.field private final initDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private final initDataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

.field private final initSegmentEncrypted:Z

.field private isExtractorReusable:Z

.field private final isMasterTimestampSource:Z

.field private volatile loadCanceled:Z

.field private loadCompleted:Z

.field private final mediaSegmentEncrypted:Z

.field private final muxedCaptionFormats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field private nextLoadPosition:I

.field private output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

.field public final playlistUrl:Landroid/net/Uri;

.field private final previousExtractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

.field private final scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final shouldSpliceIn:Z

.field private final timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

.field public final uid:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 182
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->DUMMY_POSITION_HOLDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

    .line 184
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->uidSource:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;ZLandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;JJJIZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Z",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;",
            "Z",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;I",
            "Ljava/lang/Object;",
            "JJJIZZ",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            "Z)V"
        }
    .end annotation

    move-object/from16 v0, p7

    move-object v1, p0

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p11

    move-object/from16 v6, p12

    move-wide/from16 v7, p13

    move-wide/from16 v9, p15

    move-wide/from16 v11, p17

    .line 250
    invoke-direct/range {v1 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJ)V

    move/from16 p2, p5

    .line 259
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->mediaSegmentEncrypted:Z

    move/from16 p2, p19

    .line 260
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->discontinuitySequenceNumber:I

    .line 261
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initDataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-object/from16 p2, p6

    .line 262
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-eqz v0, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 263
    :goto_0
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initDataLoadRequired:Z

    move/from16 p2, p8

    .line 264
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initSegmentEncrypted:Z

    move-object/from16 p2, p9

    .line 265
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->playlistUrl:Landroid/net/Uri;

    move/from16 p2, p21

    .line 266
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->isMasterTimestampSource:Z

    move-object/from16 p2, p22

    .line 267
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    move/from16 p2, p20

    .line 268
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->hasGapTag:Z

    .line 269
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

    move-object/from16 p1, p10

    .line 270
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->muxedCaptionFormats:Ljava/util/List;

    move-object/from16 p1, p23

    .line 271
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-object/from16 p1, p24

    .line 272
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->previousExtractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    move-object/from16 p1, p25

    .line 273
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->id3Decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;

    move-object/from16 p1, p26

    .line 274
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move/from16 p1, p27

    .line 275
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->shouldSpliceIn:Z

    .line 276
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->uidSource:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result p1

    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->uid:I

    return-void
.end method

.method private static buildDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;[B[B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .locals 1

    if-eqz p1, :cond_0

    .line 513
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 514
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/Aes128DataSource;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/Aes128DataSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;[B[B)V

    return-object v0

    :cond_0
    return-object p0
.end method

.method public static createInstance(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;ILandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;[B[B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "J",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;",
            "I",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;I",
            "Ljava/lang/Object;",
            "Z",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;",
            "[B[B)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p5

    move/from16 v2, p6

    move-object/from16 v3, p13

    move-object/from16 v4, p14

    move-object/from16 v5, p15

    .line 92
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    .line 93
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    iget-object v9, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->url:Ljava/lang/String;

    .line 95
    invoke-static {v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    iget-wide v9, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->byterangeOffset:J

    iget-wide v11, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->byterangeLength:J

    const/4 v13, 0x0

    invoke-direct/range {v7 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJLjava/lang/String;)V

    if-eqz v4, :cond_0

    const/4 v12, 0x1

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    :goto_0
    if-eqz v12, :cond_1

    .line 102
    iget-object v11, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->encryptionIV:Ljava/lang/String;

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->getEncryptionIvArray(Ljava/lang/String;)[B

    move-result-object v11

    goto :goto_1

    :cond_1
    const/4 v11, 0x0

    .line 104
    :goto_1
    invoke-static {v0, v4, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->buildDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;[B[B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v4

    .line 107
    iget-object v11, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->initializationSegment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    if-eqz v11, :cond_4

    if-eqz v5, :cond_2

    const/4 v13, 0x1

    goto :goto_2

    :cond_2
    const/4 v13, 0x0

    :goto_2
    if-eqz v13, :cond_3

    .line 115
    iget-object v14, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->encryptionIV:Ljava/lang/String;

    invoke-static {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->getEncryptionIvArray(Ljava/lang/String;)[B

    move-result-object v14

    goto :goto_3

    :cond_3
    const/4 v14, 0x0

    .line 117
    :goto_3
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    iget-object v8, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->url:Ljava/lang/String;

    invoke-static {v15, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v18

    .line 118
    new-instance v17, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v9, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->byterangeOffset:J

    move-wide/from16 v19, v9

    iget-wide v8, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->byterangeLength:J

    const/16 v23, 0x0

    move-wide/from16 v21, v8

    invoke-direct/range {v17 .. v23}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJLjava/lang/String;)V

    .line 124
    invoke-static {v0, v5, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->buildDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;[B[B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v0

    move v15, v13

    move-object/from16 v14, v17

    move-object v13, v0

    goto :goto_4

    :cond_4
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_4
    const/4 v0, 0x0

    .line 127
    iget-wide v8, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    add-long v20, p3, v8

    .line 128
    iget-wide v8, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->durationUs:J

    add-long v22, v20, v8

    .line 129
    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->discontinuitySequence:I

    iget v8, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->relativeDiscontinuitySequence:I

    add-int/2addr v5, v8

    if-eqz v3, :cond_8

    .line 137
    iget-object v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->id3Decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;

    .line 138
    iget-object v9, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 139
    iget-object v10, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->playlistUrl:Landroid/net/Uri;

    move-object/from16 v11, p7

    .line 140
    invoke-virtual {v11, v10}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    iget-boolean v10, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->loadCompleted:Z

    if-nez v10, :cond_5

    goto :goto_5

    :cond_5
    const/16 v16, 0x0

    goto :goto_6

    :cond_6
    :goto_5
    const/16 v16, 0x1

    .line 144
    :goto_6
    iget-boolean v10, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->isExtractorReusable:Z

    if-eqz v10, :cond_7

    iget v10, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->discontinuitySequenceNumber:I

    if-ne v10, v5, :cond_7

    if-nez v16, :cond_7

    .line 145
    iget-object v0, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    :cond_7
    move-object v10, v0

    move-object/from16 v31, v10

    move/from16 v34, v16

    move-object/from16 v32, v8

    move-object/from16 v33, v9

    move-object v10, v7

    goto :goto_7

    :cond_8
    move-object/from16 v11, p7

    .line 148
    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;

    invoke-direct {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;-><init>()V

    .line 149
    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v3, 0xa

    invoke-direct {v9, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    move-object/from16 v31, v0

    const/16 v34, 0x0

    move-object v10, v7

    move-object/from16 v32, v8

    move-object/from16 v33, v9

    .line 153
    :goto_7
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    iget-wide v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    int-to-long v2, v2

    add-long v24, v0, v2

    iget-boolean v0, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->hasGapTag:Z

    move-object/from16 v1, p12

    .line 172
    invoke-virtual {v1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;->getAdjuster(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    move-result-object v29

    iget-object v1, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-object/from16 v8, p0

    move-object/from16 v17, p8

    move/from16 v18, p9

    move-object/from16 v19, p10

    move/from16 v28, p11

    move/from16 v27, v0

    move-object/from16 v30, v1

    move-object v9, v4

    move/from16 v26, v5

    move-object/from16 v16, v11

    move-object/from16 v11, p2

    invoke-direct/range {v7 .. v34}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;ZLandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;JJJIZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)V

    return-object v7
.end method

.method private feedDataToExtractor(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p3, :cond_1

    .line 363
    iget p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->nextLoadPosition:I

    if-eqz p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    move p3, v0

    :goto_0
    move v1, p3

    move-object p3, p2

    goto :goto_1

    .line 365
    :cond_1
    iget p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->nextLoadPosition:I

    int-to-long v1, p3

    invoke-virtual {p2, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->subrange(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object p3

    move v1, v0

    .line 369
    :goto_1
    :try_start_0
    invoke-direct {p0, p1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->prepareExtraction(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;

    move-result-object p3

    if-eqz v1, :cond_2

    .line 371
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->nextLoadPosition:I

    invoke-interface {p3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_2
    :goto_2
    if-nez v0, :cond_3

    .line 375
    :try_start_1
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->loadCanceled:Z

    if-nez v0, :cond_3

    .line 376
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->DUMMY_POSITION_HOLDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

    invoke-interface {v0, p3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 379
    :try_start_2
    invoke-interface {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v1

    iget-wide p2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    sub-long/2addr v1, p2

    long-to-int p2, v1

    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->nextLoadPosition:I

    .line 380
    throw v0

    .line 379
    :cond_3
    invoke-interface {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v0

    iget-wide p2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    sub-long/2addr v0, p2

    long-to-int p2, v0

    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->nextLoadPosition:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 382
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    return-void

    :catchall_1
    move-exception p2

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 383
    throw p2
.end method

.method private static getEncryptionIvArray(Ljava/lang/String;)[B
    .locals 4

    .line 484
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLowerInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0x"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 485
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 490
    :cond_0
    new-instance v0, Ljava/math/BigInteger;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p0

    .line 491
    new-array v0, v1, [B

    .line 492
    array-length v2, p0

    if-le v2, v1, :cond_1

    array-length v2, p0

    sub-int/2addr v2, v1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 493
    :goto_0
    array-length v3, p0

    sub-int/2addr v1, v3

    add-int/2addr v1, v2

    array-length v3, p0

    sub-int/2addr v3, v2

    invoke-static {p0, v2, v0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private loadMedia()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    .line 337
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->isMasterTimestampSource:Z

    if-nez v0, :cond_0

    .line 338
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->waitUntilInitialized()V

    goto :goto_0

    .line 339
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->getFirstSampleTimestampUs()J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 341
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->startTimeUs:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->setFirstSampleTimestampUs(J)V

    .line 343
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->mediaSegmentEncrypted:Z

    invoke-direct {p0, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->feedDataToExtractor(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Z)V

    return-void
.end method

.method private maybeLoadInitData()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    .line 324
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initDataLoadRequired:Z

    if-nez v0, :cond_0

    return-void

    .line 328
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initDataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initDataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initSegmentEncrypted:Z

    invoke-direct {p0, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->feedDataToExtractor(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Z)V

    const/4 v0, 0x0

    .line 331
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->nextLoadPosition:I

    .line 332
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initDataLoadRequired:Z

    return-void
.end method

.method private peekId3PrivTimestamp(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 437
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 439
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/16 v3, 0xa

    const/4 v4, 0x0

    invoke-interface {p1, v2, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 444
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 445
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v2

    const v5, 0x494433

    if-eq v2, v5, :cond_0

    return-wide v0

    .line 449
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v5, 0x3

    invoke-virtual {v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 450
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readSynchSafeInt()I

    move-result v2

    add-int/lit8 v5, v2, 0xa

    .line 452
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->capacity()I

    move-result v6

    if-le v5, v6, :cond_1

    .line 453
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 454
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v7, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 455
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v6, v4, v5, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 457
    :cond_1
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {p1, v5, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 458
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->id3Decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-virtual {p1, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decode([BI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object p1

    if-nez p1, :cond_2

    return-wide v0

    .line 462
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->length()I

    move-result v2

    move v3, v4

    :goto_0
    if-ge v3, v2, :cond_4

    .line 464
    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    move-result-object v5

    .line 465
    instance-of v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;

    if-eqz v6, :cond_3

    .line 466
    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;

    .line 467
    const-string v6, "com.apple.streaming.transportStreamTimestamp"

    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;->owner:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 468
    iget-object p1, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;->privateData:[B

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/16 v1, 0x8

    invoke-static {p1, v4, v0, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 470
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 473
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->scratchId3Data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v0

    const-wide v2, 0x1ffffffffL

    and-long/2addr v0, v2

    return-wide v0

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    :cond_4
    return-wide v0
.end method

.method private prepareExtraction(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "extractor"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 390
    invoke-interface/range {p1 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J

    move-result-wide v6

    .line 391
    new-instance v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    move-object/from16 v3, p1

    move-object v2, v15

    invoke-direct/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;JJ)V

    .line 394
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    if-nez v2, :cond_2

    .line 395
    invoke-direct {v0, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->peekId3PrivTimestamp(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J

    move-result-wide v2

    .line 396
    invoke-virtual {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;->resetPeekPosition()V

    .line 398
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->previousExtractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    iget-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->muxedCaptionFormats:Ljava/util/List;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 405
    invoke-interface/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->getResponseHeaders()Ljava/util/Map;

    move-result-object v14

    .line 399
    invoke-interface/range {v8 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;->createExtractor(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Ljava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v1

    .line 407
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    iput-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 408
    iget-boolean v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;->isReusable:Z

    iput-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->isExtractorReusable:Z

    .line 409
    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;->isPackedAudioExtractor:Z

    if-eqz v1, :cond_1

    .line 410
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v2, v4

    if-eqz v4, :cond_0

    .line 412
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-virtual {v4, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->adjustTsTimestamp(J)J

    move-result-wide v2

    goto :goto_0

    .line 413
    :cond_0
    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->startTimeUs:J

    .line 410
    :goto_0
    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->setSampleOffsetUs(J)V

    goto :goto_1

    .line 417
    :cond_1
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->setSampleOffsetUs(J)V

    .line 419
    :goto_1
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->onNewExtractor()V

    .line 420
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V

    .line 422
    :cond_2
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->setDrmInitData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)V

    return-object v15
.end method


# virtual methods
.method public cancelLoad()V
    .locals 1

    const/4 v0, 0x1

    .line 299
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->loadCanceled:Z

    return-void
.end method

.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;)V
    .locals 2

    .line 286
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 287
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->uid:I

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->shouldSpliceIn:Z

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->init(IZ)V

    return-void
.end method

.method public isLoadCompleted()Z
    .locals 1

    .line 292
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->loadCompleted:Z

    return v0
.end method

.method public load()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 305
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->previousExtractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    if-eqz v0, :cond_0

    .line 307
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 308
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->isExtractorReusable:Z

    const/4 v0, 0x0

    .line 309
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->initDataLoadRequired:Z

    .line 311
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->maybeLoadInitData()V

    .line 312
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->loadCanceled:Z

    if-nez v0, :cond_2

    .line 313
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->hasGapTag:Z

    if-nez v0, :cond_1

    .line 314
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->loadMedia()V

    .line 316
    :cond_1
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->loadCompleted:Z

    :cond_2
    return-void
.end method
