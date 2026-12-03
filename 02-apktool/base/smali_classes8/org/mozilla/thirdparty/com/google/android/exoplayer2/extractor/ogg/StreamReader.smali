.class abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;
.super Ljava/lang/Object;
.source "StreamReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$UnseekableOggSeeker;
    }
.end annotation


# static fields
.field private static final STATE_END_OF_INPUT:I = 0x3

.field private static final STATE_READ_HEADERS:I = 0x0

.field private static final STATE_READ_PAYLOAD:I = 0x2

.field private static final STATE_SKIP_HEADERS:I = 0x1


# instance fields
.field private currentGranule:J

.field private extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private formatSet:Z

.field private lengthOfReadPacket:J

.field private final oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

.field private oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

.field private payloadStartPosition:J

.field private sampleRate:I

.field private seekMapSet:Z

.field private setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

.field private state:I

.field private targetGranule:J

.field private trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    return-void
.end method

.method private readHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x1

    move v2, v0

    :cond_0
    :goto_0
    if-eqz v2, :cond_2

    .line 124
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    move-object/from16 v3, p1

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->populate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v0, 0x3

    .line 125
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    const/4 v0, -0x1

    return v0

    .line 128
    :cond_1
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    sub-long/2addr v4, v6

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->lengthOfReadPacket:J

    .line 130
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->getPayload()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move-result-object v2

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    invoke-virtual {p0, v2, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->readHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 132
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    goto :goto_0

    :cond_2
    move-object/from16 v3, p1

    .line 136
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->sampleRate:I

    .line 137
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->formatSet:Z

    if-nez v2, :cond_3

    .line 138
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 139
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->formatSet:Z

    .line 142
    :cond_3
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    const/4 v11, 0x0

    const/4 v12, 0x0

    if-eqz v2, :cond_4

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    goto :goto_2

    .line 144
    :cond_4
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v2, v4, v6

    if-nez v2, :cond_5

    .line 145
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$UnseekableOggSeeker;

    invoke-direct {v0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$UnseekableOggSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$1;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    goto :goto_2

    .line 147
    :cond_5
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->getPageHeader()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    move-result-object v2

    .line 148
    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->type:I

    and-int/lit8 v4, v4, 0x4

    if-eqz v4, :cond_6

    move v10, v0

    goto :goto_1

    :cond_6
    move v10, v11

    .line 149
    :goto_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    .line 153
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v6

    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->headerSize:I

    iget v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->bodySize:I

    add-int/2addr v3, v8

    int-to-long v8, v3

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->granulePosition:J

    move-wide v13, v8

    move-wide v8, v2

    move-wide v2, v4

    move-wide v4, v6

    move-wide v6, v13

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;JJJJZ)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    .line 159
    :goto_2
    iput-object v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    const/4 v0, 0x2

    .line 160
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    .line 162
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->trimPayload()V

    return v11
.end method

.method private readPayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 168
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    invoke-interface {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;->read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    const/4 v7, 0x1

    if-ltz v6, :cond_0

    move-object/from16 v6, p2

    .line 170
    iput-wide v2, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    return v7

    :cond_0
    const-wide/16 v8, -0x1

    cmp-long v6, v2, v8

    if-gez v6, :cond_1

    const-wide/16 v10, 0x2

    add-long/2addr v2, v10

    neg-long v2, v2

    .line 173
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->onSeekEnd(J)V

    .line 175
    :cond_1
    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->seekMapSet:Z

    if-nez v2, :cond_2

    .line 176
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;->createSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    move-result-object v2

    .line 177
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-interface {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 178
    iput-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->seekMapSet:Z

    .line 181
    :cond_2
    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->lengthOfReadPacket:J

    cmp-long v2, v2, v4

    if-gtz v2, :cond_4

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->populate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x3

    .line 194
    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    const/4 v1, -0x1

    return v1

    .line 182
    :cond_4
    :goto_0
    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->lengthOfReadPacket:J

    .line 183
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->getPayload()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move-result-object v1

    .line 184
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->preparePayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J

    move-result-wide v2

    cmp-long v4, v2, v4

    if-ltz v4, :cond_5

    .line 185
    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    add-long v6, v4, v2

    iget-wide v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->targetGranule:J

    cmp-long v6, v6, v10

    if-ltz v6, :cond_5

    .line 187
    invoke-virtual {v0, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->convertGranuleToTime(J)J

    move-result-wide v11

    .line 188
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v5

    invoke-interface {v4, v1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 189
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v13, 0x1

    invoke-interface/range {v10 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 190
    iput-wide v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->targetGranule:J

    .line 192
    :cond_5
    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    add-long/2addr v4, v2

    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    const/4 v1, 0x0

    return v1
.end method


# virtual methods
.method protected convertGranuleToTime(J)J
    .locals 2

    const-wide/32 v0, 0xf4240

    mul-long/2addr p1, v0

    .line 207
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->sampleRate:I

    int-to-long v0, v0

    div-long/2addr p1, v0

    return-wide p1
.end method

.method protected convertTimeToGranule(J)J
    .locals 2

    .line 217
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->sampleRate:I

    int-to-long v0, v0

    mul-long/2addr v0, p1

    const-wide/32 p1, 0xf4240

    div-long/2addr v0, p1

    return-wide v0
.end method

.method init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 64
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    const/4 p1, 0x1

    .line 65
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->reset(Z)V

    return-void
.end method

.method protected onSeekEnd(J)V
    .locals 0

    .line 246
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    return-void
.end method

.method protected abstract preparePayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
.end method

.method final read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 106
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v1, :cond_1

    if-ne v0, v2, :cond_0

    .line 114
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->readPayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result p1

    return p1

    .line 117
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 110
    :cond_1
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    long-to-int p2, v0

    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 111
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    const/4 p1, 0x0

    return p1

    .line 108
    :cond_2
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->readHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result p1

    return p1
.end method

.method protected abstract readHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method

.method protected reset(Z)V
    .locals 4

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_0

    .line 75
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    invoke-direct {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    .line 76
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    const/4 p1, 0x0

    .line 77
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 79
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    :goto_0
    const-wide/16 v2, -0x1

    .line 81
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->targetGranule:J

    .line 82
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    return-void
.end method

.method final seek(JJ)V
    .locals 2

    .line 89
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->reset()V

    const-wide/16 v0, 0x0

    cmp-long p1, p1, v0

    if-nez p1, :cond_0

    .line 91
    iget-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->seekMapSet:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->reset(Z)V

    return-void

    .line 93
    :cond_0
    iget p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    if-eqz p1, :cond_1

    .line 94
    invoke-virtual {p0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->convertTimeToGranule(J)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->targetGranule:J

    .line 95
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    invoke-interface {p3, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;->startSeek(J)V

    const/4 p1, 0x2

    .line 96
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    :cond_1
    return-void
.end method
