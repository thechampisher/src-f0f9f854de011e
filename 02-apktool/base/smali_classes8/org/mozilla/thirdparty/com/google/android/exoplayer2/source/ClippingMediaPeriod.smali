.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;
.super Ljava/lang/Object;
.source "ClippingMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;
    }
.end annotation


# instance fields
.field private callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

.field endUs:J

.field public final mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

.field private pendingInitialDiscontinuityPositionUs:J

.field private sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

.field startUs:J


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;ZJJ)V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    const/4 p1, 0x0

    .line 65
    new-array p1, p1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    if-eqz p2, :cond_0

    move-wide p1, p3

    goto :goto_0

    :cond_0
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 66
    :goto_0
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    .line 67
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    .line 68
    iput-wide p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    return-void
.end method

.method private clipSeekParameters(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;
    .locals 8

    .line 236
    iget-wide v0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->toleranceBeforeUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    sub-long v4, p1, v2

    const-wide/16 v2, 0x0

    .line 237
    invoke-static/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(JJJ)J

    move-result-wide v0

    .line 239
    iget-wide v2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->toleranceAfterUs:J

    .line 243
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v6, v4, v6

    if-nez v6, :cond_0

    const-wide p1, 0x7fffffffffffffffL

    goto :goto_0

    :cond_0
    sub-long p1, v4, p1

    :goto_0
    move-wide v6, p1

    const-wide/16 v4, 0x0

    .line 240
    invoke-static/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(JJJ)J

    move-result-wide p1

    .line 244
    iget-wide v2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->toleranceBeforeUs:J

    cmp-long v2, v0, v2

    if-nez v2, :cond_1

    iget-wide v2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->toleranceAfterUs:J

    cmp-long v2, p1, v2

    if-nez v2, :cond_1

    return-object p3

    .line 248
    :cond_1
    new-instance p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    invoke-direct {p3, v0, v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;-><init>(JJ)V

    return-object p3
.end method

.method private static shouldKeepInitialDiscontinuity(J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)Z
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    .line 264
    array-length p0, p2

    move v0, p1

    :goto_0
    if-ge v0, p0, :cond_1

    aget-object v1, p2, v0

    if-eqz v1, :cond_0

    .line 266
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectedFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    .line 267
    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return p1
.end method


# virtual methods
.method public continueLoading(J)Z
    .locals 1

    .line 211
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->continueLoading(J)Z

    move-result p1

    return p1
.end method

.method public discardBuffer(JZ)V
    .locals 1

    .line 138
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->discardBuffer(JZ)V

    return-void
.end method

.method public getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J
    .locals 3

    .line 191
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    return-wide v0

    .line 195
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->clipSeekParameters(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    move-result-object p3

    .line 196
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J

    move-result-wide p1

    return-wide p1
.end method

.method public getBufferedPositionUs()J
    .locals 7

    .line 166
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getBufferedPositionUs()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 167
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v6, v4, v2

    if-eqz v6, :cond_0

    cmp-long v4, v0, v4

    if-ltz v4, :cond_0

    goto :goto_0

    :cond_0
    return-wide v0

    :cond_1
    :goto_0
    return-wide v2
.end method

.method public getNextLoadPositionUs()J
    .locals 7

    .line 201
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getNextLoadPositionUs()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 202
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v6, v4, v2

    if-eqz v6, :cond_0

    cmp-long v4, v0, v4

    if-ltz v4, :cond_0

    goto :goto_0

    :cond_0
    return-wide v0

    :cond_1
    :goto_0
    return-wide v2
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 96
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    return-object v0
.end method

.method public isLoading()Z
    .locals 1

    .line 216
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->isLoading()Z

    move-result v0

    return v0
.end method

.method isPendingInitialDiscontinuity()Z
    .locals 4

    .line 232
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public maybeThrowPrepareError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->maybeThrowPrepareError()V

    return-void
.end method

.method public onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 0

    .line 228
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    return-void
.end method

.method public bridge synthetic onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V
    .locals 0

    .line 35
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void
.end method

.method public onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 0

    .line 223
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V
    .locals 0

    .line 85
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    .line 86
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {p1, p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V

    return-void
.end method

.method public readDiscontinuity()J
    .locals 9

    .line 148
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->isPendingInitialDiscontinuity()Z

    move-result v0

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_1

    .line 149
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    .line 150
    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    .line 152
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->readDiscontinuity()J

    move-result-wide v5

    cmp-long v0, v5, v1

    if-eqz v0, :cond_0

    return-wide v5

    :cond_0
    return-wide v3

    .line 155
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->readDiscontinuity()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_2

    return-wide v1

    .line 159
    :cond_2
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    cmp-long v0, v3, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    move v0, v2

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 160
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    const-wide/high16 v7, -0x8000000000000000L

    cmp-long v0, v5, v7

    if-eqz v0, :cond_5

    cmp-long v0, v3, v5

    if-gtz v0, :cond_4

    goto :goto_1

    :cond_4
    move v1, v2

    :cond_5
    :goto_1
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    return-wide v3
.end method

.method public reevaluateBuffer(J)V
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->reevaluateBuffer(J)V

    return-void
.end method

.method public seekToUs(J)J
    .locals 5

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 176
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    .line 177
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    if-eqz v4, :cond_0

    .line 179
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->clearSentEos()V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 182
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->seekToUs(J)J

    move-result-wide v0

    cmp-long p1, v0, p1

    if-eqz p1, :cond_2

    .line 183
    iget-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    cmp-long p1, v0, p1

    if-ltz p1, :cond_3

    iget-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v3, p1, v3

    if-eqz v3, :cond_2

    cmp-long p1, v0, p1

    if-gtz p1, :cond_3

    :cond_2
    const/4 v2, 0x1

    :cond_3
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    return-wide v0
.end method

.method public selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J
    .locals 9

    .line 106
    array-length v0, p3

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    .line 107
    array-length v0, p3

    new-array v4, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    const/4 v0, 0x0

    move v1, v0

    .line 108
    :goto_0
    array-length v2, p3

    const/4 v8, 0x0

    if-ge v1, v2, :cond_1

    .line 109
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aget-object v3, p3, v1

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aput-object v3, v2, v1

    if-eqz v3, :cond_0

    .line 110
    iget-object v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->childStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    :cond_0
    aput-object v8, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 112
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    move-object v2, p1

    move-object v3, p2

    move-object v5, p4

    move-wide v6, p5

    .line 113
    invoke-interface/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J

    move-result-wide p1

    .line 116
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->isPendingInitialDiscontinuity()Z

    move-result p4

    if-eqz p4, :cond_2

    iget-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    cmp-long p6, v6, p4

    if-nez p6, :cond_2

    .line 118
    invoke-static {p4, p5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->shouldKeepInitialDiscontinuity(J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)Z

    move-result p4

    if-eqz p4, :cond_2

    move-wide p4, p1

    goto :goto_1

    :cond_2
    const-wide p4, -0x7fffffffffffffffL    # -4.9E-324

    .line 120
    :goto_1
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    cmp-long p4, p1, v6

    if-eqz p4, :cond_4

    .line 121
    iget-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    cmp-long p4, p1, p4

    if-ltz p4, :cond_3

    iget-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    const-wide/high16 v1, -0x8000000000000000L

    cmp-long p6, p4, v1

    if-eqz p6, :cond_4

    cmp-long p4, p1, p4

    if-gtz p4, :cond_3

    goto :goto_2

    :cond_3
    move p4, v0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 p4, 0x1

    :goto_3
    invoke-static {p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 125
    :goto_4
    array-length p4, p3

    if-ge v0, p4, :cond_8

    .line 126
    aget-object p4, v4, v0

    if-nez p4, :cond_5

    .line 127
    iget-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aput-object v8, p4, v0

    goto :goto_5

    .line 128
    :cond_5
    iget-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aget-object p4, p4, v0

    if-eqz p4, :cond_6

    iget-object p4, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->childStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object p5, v4, v0

    if-eq p4, p5, :cond_7

    .line 129
    :cond_6
    iget-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    new-instance p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aget-object p6, v4, v0

    invoke-direct {p5, p0, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V

    aput-object p5, p4, v0

    .line 131
    :cond_7
    :goto_5
    iget-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aget-object p4, p4, v0

    aput-object p4, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_8
    return-wide p1
.end method

.method public updateClipping(JJ)V
    .locals 0

    .line 79
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    .line 80
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    return-void
.end method
