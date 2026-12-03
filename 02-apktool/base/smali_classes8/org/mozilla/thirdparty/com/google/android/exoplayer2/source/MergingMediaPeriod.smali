.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;
.super Ljava/lang/Object;
.source "MergingMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;


# instance fields
.field private callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

.field private final childrenPendingPreparation:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;",
            ">;"
        }
    .end annotation
.end field

.field private compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

.field private final compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

.field private enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

.field public final periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

.field private final streamPeriodIndices:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;


# direct methods
.method public varargs constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

    .line 48
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 49
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    const/4 p2, 0x0

    .line 50
    new-array v0, p2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    .line 51
    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;->createCompositeSequenceableLoader([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    .line 52
    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->streamPeriodIndices:Ljava/util/IdentityHashMap;

    .line 53
    new-array p1, p2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    return-void
.end method


# virtual methods
.method public continueLoading(J)Z
    .locals 4

    .line 160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 162
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    .line 164
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v3, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->continueLoading(J)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v1

    .line 168
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->continueLoading(J)Z

    move-result p1

    return p1
.end method

.method public discardBuffer(JZ)V
    .locals 4

    .line 148
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 149
    invoke-interface {v3, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->discardBuffer(JZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J
    .locals 3

    .line 222
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v1, v0

    const/4 v2, 0x0

    if-lez v1, :cond_0

    aget-object v0, v0, v2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v0, v0, v2

    .line 223
    :goto_0
    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J

    move-result-wide p1

    return-wide p1
.end method

.method public getBufferedPositionUs()J
    .locals 2

    .line 205
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->getBufferedPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 179
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->getNextLoadPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 74
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public isLoading()Z
    .locals 1

    .line 174
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->isLoading()Z

    move-result v0

    return v0
.end method

.method public maybeThrowPrepareError()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 68
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->maybeThrowPrepareError()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 0

    .line 253
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    return-void
.end method

.method public bridge synthetic onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V
    .locals 0

    .line 32
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void
.end method

.method public onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 10

    .line 230
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 231
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 235
    :cond_0
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v4, p1, v2

    .line 236
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v4

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 238
    :cond_1
    new-array p1, v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 240
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v2, v0

    move v3, v1

    move v4, v3

    :goto_1
    if-ge v3, v2, :cond_3

    aget-object v5, v0, v3

    .line 241
    invoke-interface {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v5

    .line 242
    iget v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    move v7, v1

    :goto_2
    if-ge v7, v6, :cond_2

    add-int/lit8 v8, v4, 0x1

    .line 244
    invoke-virtual {v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v9

    aput-object v9, p1, v4

    add-int/lit8 v7, v7, 0x1

    move v4, v8

    goto :goto_2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 247
    :cond_3
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 248
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V
    .locals 3

    .line 58
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    .line 59
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {p1, v0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 60
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 61
    invoke-interface {v2, p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public readDiscontinuity()J
    .locals 8

    .line 184
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->readDiscontinuity()J

    move-result-wide v2

    const/4 v0, 0x1

    .line 186
    :goto_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v5, v4

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v0, v5, :cond_1

    .line 187
    aget-object v4, v4, v0

    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->readDiscontinuity()J

    move-result-wide v4

    cmp-long v4, v4, v6

    if-nez v4, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 188
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Child reported discontinuity."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    cmp-long v0, v2, v6

    if-eqz v0, :cond_4

    .line 193
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v4, v0

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_4

    aget-object v6, v0, v5

    .line 194
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v7, v7, v1

    if-eq v6, v7, :cond_3

    .line 195
    invoke-interface {v6, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->seekToUs(J)J

    move-result-wide v6

    cmp-long v6, v6, v2

    if-nez v6, :cond_2

    goto :goto_2

    .line 196
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unexpected child seekToUs result."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    return-wide v2
.end method

.method public reevaluateBuffer(J)V
    .locals 1

    .line 155
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->reevaluateBuffer(J)V

    return-void
.end method

.method public seekToUs(J)J
    .locals 3

    .line 210
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->seekToUs(J)J

    move-result-wide p1

    const/4 v0, 0x1

    .line 212
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 213
    aget-object v1, v1, v0

    invoke-interface {v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->seekToUs(J)J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 214
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Unexpected child seekToUs result."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-wide p1
.end method

.method public selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    .line 85
    array-length v3, v1

    new-array v3, v3, [I

    .line 86
    array-length v4, v1

    new-array v4, v4, [I

    const/4 v6, 0x0

    .line 87
    :goto_0
    array-length v7, v1

    if-ge v6, v7, :cond_3

    .line 88
    aget-object v7, v2, v6

    const/4 v8, -0x1

    if-nez v7, :cond_0

    move v7, v8

    goto :goto_1

    .line 89
    :cond_0
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->streamPeriodIndices:Ljava/util/IdentityHashMap;

    invoke-virtual {v9, v7}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :goto_1
    aput v7, v3, v6

    .line 90
    aput v8, v4, v6

    .line 91
    aget-object v7, v1, v6

    if-eqz v7, :cond_2

    .line 92
    invoke-interface {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v7

    const/4 v9, 0x0

    .line 93
    :goto_2
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v11, v10

    if-ge v9, v11, :cond_2

    .line 94
    aget-object v10, v10, v9

    invoke-interface {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v10

    invoke-virtual {v10, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)I

    move-result v10

    if-eq v10, v8, :cond_1

    .line 95
    aput v9, v4, v6

    goto :goto_3

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_2
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 101
    :cond_3
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->streamPeriodIndices:Ljava/util/IdentityHashMap;

    invoke-virtual {v6}, Ljava/util/IdentityHashMap;->clear()V

    .line 103
    array-length v6, v1

    new-array v7, v6, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 104
    array-length v8, v1

    new-array v12, v8, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 105
    array-length v8, v1

    new-array v10, v8, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 106
    new-instance v8, Ljava/util/ArrayList;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v9, v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    move-wide/from16 v14, p5

    const/4 v9, 0x0

    .line 107
    :goto_4
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v11, v11

    if-ge v9, v11, :cond_e

    const/4 v11, 0x0

    .line 108
    :goto_5
    array-length v13, v1

    if-ge v11, v13, :cond_6

    .line 109
    aget v13, v3, v11

    const/16 v16, 0x0

    if-ne v13, v9, :cond_4

    aget-object v13, v2, v11

    goto :goto_6

    :cond_4
    move-object/from16 v13, v16

    :goto_6
    aput-object v13, v12, v11

    .line 110
    aget v13, v4, v11

    if-ne v13, v9, :cond_5

    aget-object v16, v1, v11

    :cond_5
    aput-object v16, v10, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 112
    :cond_6
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v11, v11, v9

    move-object/from16 v13, p4

    move v5, v9

    move-object v9, v11

    move-object/from16 v11, p2

    invoke-interface/range {v9 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J

    move-result-wide v17

    if-nez v5, :cond_7

    move-wide/from16 v14, v17

    goto :goto_7

    :cond_7
    cmp-long v9, v17, v14

    if-nez v9, :cond_d

    :goto_7
    const/4 v9, 0x0

    const/4 v11, 0x0

    .line 120
    :goto_8
    array-length v13, v1

    if-ge v9, v13, :cond_b

    .line 121
    aget v13, v4, v9

    const/16 v17, 0x1

    if-ne v13, v5, :cond_8

    .line 123
    aget-object v11, v12, v9

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 124
    aget-object v13, v12, v9

    aput-object v13, v7, v9

    .line 126
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->streamPeriodIndices:Ljava/util/IdentityHashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v13, v11, v1}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v11, v17

    goto :goto_a

    .line 127
    :cond_8
    aget v1, v3, v9

    if-ne v1, v5, :cond_a

    .line 129
    aget-object v1, v12, v9

    if-nez v1, :cond_9

    goto :goto_9

    :cond_9
    const/16 v17, 0x0

    :goto_9
    invoke-static/range {v17 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    :cond_a
    :goto_a
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p1

    goto :goto_8

    :cond_b
    if-eqz v11, :cond_c

    .line 133
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v1, v1, v5

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c
    add-int/lit8 v9, v5, 0x1

    move-object/from16 v1, p1

    goto :goto_4

    .line 117
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Children enabled at different positions."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_e
    const/4 v1, 0x0

    .line 137
    invoke-static {v7, v1, v2, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 139
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 140
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 141
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 142
    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;->createCompositeSequenceableLoader([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    return-wide v14
.end method
