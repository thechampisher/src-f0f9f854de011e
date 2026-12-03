.class final Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;
.super Landroidx/media3/extractor/ConstantBitrateSeekMap;
.source "ConstantBitrateSeeker.java"

# interfaces
.implements Landroidx/media3/extractor/mp3/Seeker;


# instance fields
.field private final dataEndPosition:J

.field private final durationUs:J


# direct methods
.method public constructor <init>(JJIIZJ)V
    .locals 11

    const/4 v8, 0x1

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-wide/from16 v9, p8

    .line 75
    invoke-direct/range {v0 .. v10}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;-><init>(JJIIZZJ)V

    return-void
.end method

.method private constructor <init>(JJIIZZJ)V
    .locals 0

    .line 93
    invoke-direct/range {p0 .. p8}, Landroidx/media3/extractor/ConstantBitrateSeekMap;-><init>(JJIIZZ)V

    move-wide p2, p1

    move-object p1, p0

    .line 100
    iput-wide p9, p1, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->durationUs:J

    const-wide/16 p4, -0x1

    cmp-long p6, p2, p4

    if-eqz p6, :cond_0

    goto :goto_0

    :cond_0
    move-wide p2, p4

    .line 101
    :goto_0
    iput-wide p2, p1, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->dataEndPosition:J

    return-void
.end method

.method public constructor <init>(JJLandroidx/media3/extractor/MpegAudioUtil$Header;Z)V
    .locals 10

    .line 53
    iget v5, p5, Landroidx/media3/extractor/MpegAudioUtil$Header;->bitrate:I

    iget v6, p5, Landroidx/media3/extractor/MpegAudioUtil$Header;->frameSize:I

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move/from16 v7, p6

    invoke-direct/range {v0 .. v9}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;-><init>(JJIIZJ)V

    return-void
.end method


# virtual methods
.method public copyWithNewDataEndPosition(J)Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;
    .locals 11

    .line 141
    new-instance v0, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;

    .line 143
    invoke-virtual {p0}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getFirstFramePosition()J

    move-result-wide v3

    .line 144
    invoke-virtual {p0}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getAverageBitrate()I

    move-result v5

    .line 145
    invoke-virtual {p0}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getFrameSize()I

    move-result v6

    .line 146
    invoke-virtual {p0}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->shouldAllowSeeksIfLengthUnknown()Z

    move-result v7

    const/4 v8, 0x0

    iget-wide v9, p0, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->durationUs:J

    move-wide v1, p1

    invoke-direct/range {v0 .. v10}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;-><init>(JJIIZZJ)V

    return-object v0
.end method

.method public getAverageBitrate()I
    .locals 1

    .line 137
    invoke-virtual {p0}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getBitrate()I

    move-result v0

    return v0
.end method

.method public getDataEndPosition()J
    .locals 2

    .line 127
    iget-wide v0, p0, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->dataEndPosition:J

    return-wide v0
.end method

.method public getDataStartPosition()J
    .locals 2

    .line 122
    invoke-virtual {p0}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getFirstFramePosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDurationUs()J
    .locals 4

    .line 132
    iget-wide v0, p0, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->durationUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    return-wide v0

    :cond_0
    invoke-super {p0}, Landroidx/media3/extractor/ConstantBitrateSeekMap;->getDurationUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSeekPoints(J)Landroidx/media3/extractor/SeekMap$SeekPoints;
    .locals 6

    .line 111
    iget-wide v0, p0, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->durationUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    iget-wide v0, p0, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->dataEndPosition:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 112
    invoke-virtual {p0}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getFirstFramePosition()J

    move-result-wide p1

    iget-wide v0, p0, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->dataEndPosition:J

    invoke-virtual {p0}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getFrameSize()I

    move-result v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    .line 113
    invoke-virtual {p0}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getFirstFramePosition()J

    move-result-wide v0

    invoke-virtual {p0}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getFrameSize()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getTimeUsAtPosition(J)J

    move-result-wide v0

    .line 114
    new-instance v2, Landroidx/media3/extractor/SeekMap$SeekPoints;

    new-instance v3, Landroidx/media3/extractor/SeekPoint;

    iget-wide v4, p0, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->durationUs:J

    sub-long/2addr v4, v0

    const-wide/16 v0, 0x0

    .line 115
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-direct {v3, v0, v1, p1, p2}, Landroidx/media3/extractor/SeekPoint;-><init>(JJ)V

    invoke-direct {v2, v3}, Landroidx/media3/extractor/SeekMap$SeekPoints;-><init>(Landroidx/media3/extractor/SeekPoint;)V

    return-object v2

    .line 117
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/media3/extractor/ConstantBitrateSeekMap;->getSeekPoints(J)Landroidx/media3/extractor/SeekMap$SeekPoints;

    move-result-object p1

    return-object p1
.end method

.method public getTimeUs(J)J
    .locals 0

    .line 106
    invoke-virtual {p0, p1, p2}, Landroidx/media3/extractor/mp3/ConstantBitrateSeeker;->getTimeUsAtPosition(J)J

    move-result-wide p1

    return-wide p1
.end method
