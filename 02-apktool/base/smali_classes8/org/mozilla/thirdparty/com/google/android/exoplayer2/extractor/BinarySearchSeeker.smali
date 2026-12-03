.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;
.super Ljava/lang/Object;
.source "BinarySearchSeeker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekTimestampConverter;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$DefaultSeekTimestampConverter;
    }
.end annotation


# static fields
.field private static final MAX_SKIP_BYTES:J = 0x40000L


# instance fields
.field private final minimumSearchRange:I

.field protected final seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

.field protected seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

.field protected final timestampSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;


# direct methods
.method protected constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekTimestampConverter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;JJJJJJI)V
    .locals 14

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v0, p2

    .line 128
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->timestampSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;

    move/from16 v0, p15

    .line 129
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->minimumSearchRange:I

    .line 130
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    move-object v1, p1

    move-wide/from16 v2, p3

    move-wide/from16 v4, p5

    move-wide/from16 v6, p7

    move-wide/from16 v8, p9

    move-wide/from16 v10, p11

    move-wide/from16 v12, p13

    invoke-direct/range {v0 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekTimestampConverter;JJJJJJ)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    return-void
.end method


# virtual methods
.method protected createSeekParamsForTargetTimeUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;
    .locals 17

    move-object/from16 v0, p0

    .line 223
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    move-wide/from16 v3, p1

    .line 225
    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->timeUsToTargetTime(J)J

    move-result-wide v5

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 226
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->access$1000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;)J

    move-result-wide v7

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 227
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->access$1100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;)J

    move-result-wide v9

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 228
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->access$1200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;)J

    move-result-wide v11

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 229
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->access$1300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;)J

    move-result-wide v13

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 230
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->access$1400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;)J

    move-result-wide v15

    move-wide v2, v3

    move-wide v4, v5

    move-wide v6, v7

    move-wide v8, v9

    move-wide v10, v11

    move-wide v12, v13

    move-wide v14, v15

    invoke-direct/range {v1 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;-><init>(JJJJJJJ)V

    return-object v1
.end method

.method public final getSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    return-object v0
.end method

.method public handlePendingSeek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->timestampSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;

    .line 178
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    .line 179
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;)J

    move-result-wide v2

    .line 180
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;)J

    move-result-wide v4

    .line 181
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;)J

    move-result-wide v6

    sub-long/2addr v4, v2

    .line 183
    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->minimumSearchRange:I

    int-to-long v8, v8

    cmp-long v4, v4, v8

    const/4 v5, 0x0

    if-gtz v4, :cond_0

    .line 185
    invoke-virtual {p0, v5, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->markSeekOperationFinished(ZJ)V

    .line 186
    invoke-virtual {p0, p1, v2, v3, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekToPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result p1

    return p1

    .line 188
    :cond_0
    invoke-virtual {p0, p1, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->skipInputUntilPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z

    move-result v2

    if-nez v2, :cond_1

    .line 189
    invoke-virtual {p0, p1, v6, v7, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekToPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result p1

    return p1

    .line 192
    :cond_1
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 194
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;)J

    move-result-wide v2

    invoke-interface {v0, p1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;->searchForTimestamp(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;

    move-result-object v2

    .line 196
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)I

    move-result v3

    const/4 v4, -0x3

    if-eq v3, v4, :cond_5

    const/4 v4, -0x2

    if-eq v3, v4, :cond_4

    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    if-nez v3, :cond_2

    const/4 v0, 0x1

    .line 207
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v3

    .line 206
    invoke-virtual {p0, v0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->markSeekOperationFinished(ZJ)V

    .line 208
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->skipInputUntilPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z

    .line 210
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v0

    .line 209
    invoke-virtual {p0, p1, v0, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekToPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result p1

    return p1

    .line 217
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Invalid case"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 199
    :cond_3
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v3

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v5

    .line 198
    invoke-static {v1, v3, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;JJ)V

    goto :goto_0

    .line 203
    :cond_4
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v3

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v5

    .line 202
    invoke-static {v1, v3, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;JJ)V

    goto/16 :goto_0

    .line 214
    :cond_5
    invoke-virtual {p0, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->markSeekOperationFinished(ZJ)V

    .line 215
    invoke-virtual {p0, p1, v6, v7, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekToPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result p1

    return p1
.end method

.method public final isSeeking()Z
    .locals 1

    .line 160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected final markSeekOperationFinished(ZJ)V
    .locals 1

    const/4 v0, 0x0

    .line 234
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    .line 235
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->timestampSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;->onSeekFinished()V

    .line 236
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->onSeekOperationFinished(ZJ)V

    return-void
.end method

.method protected onSeekOperationFinished(ZJ)V
    .locals 0

    return-void
.end method

.method protected final seekToPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 2

    .line 255
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v0

    cmp-long p1, p2, v0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 258
    :cond_0
    iput-wide p2, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    const/4 p1, 0x1

    return p1
.end method

.method public final setSeekTargetUs(J)V
    .locals 2

    .line 152
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;)J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-nez v0, :cond_0

    return-void

    .line 155
    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->createSeekParamsForTargetTimeUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    return-void
.end method

.method protected final skipInputUntilPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 245
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v0

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0x40000

    cmp-long v0, p2, v0

    if-gtz v0, :cond_0

    long-to-int p2, p2

    .line 247
    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
