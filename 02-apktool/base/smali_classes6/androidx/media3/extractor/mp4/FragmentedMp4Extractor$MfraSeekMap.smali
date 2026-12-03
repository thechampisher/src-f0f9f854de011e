.class final Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;
.super Ljava/lang/Object;
.source "FragmentedMp4Extractor.java"

# interfaces
.implements Landroidx/media3/extractor/TrackAwareSeekMap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/extractor/mp4/FragmentedMp4Extractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MfraSeekMap"
.end annotation


# instance fields
.field private final durationUs:J

.field private final firstMediaDataPosition:J

.field private final primaryTrackId:I

.field private final trackOffsets:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "[J>;"
        }
    .end annotation
.end field

.field private final trackTimesUs:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "[J>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/util/SparseArray;Landroid/util/SparseArray;JJI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "[J>;",
            "Landroid/util/SparseArray<",
            "[J>;JJI)V"
        }
    .end annotation

    .line 2261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2262
    iput-object p1, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->trackTimesUs:Landroid/util/SparseArray;

    .line 2263
    iput-object p2, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->trackOffsets:Landroid/util/SparseArray;

    .line 2264
    iput-wide p3, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->durationUs:J

    .line 2265
    iput-wide p5, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->firstMediaDataPosition:J

    .line 2266
    iput p7, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->primaryTrackId:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/util/SparseArray;Landroid/util/SparseArray;JJILandroidx/media3/extractor/mp4/FragmentedMp4Extractor$1;)V
    .locals 0

    .line 2249
    invoke-direct/range {p0 .. p7}, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;-><init>(Landroid/util/SparseArray;Landroid/util/SparseArray;JJI)V

    return-void
.end method


# virtual methods
.method public getDurationUs()J
    .locals 2

    .line 2281
    iget-wide v0, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->durationUs:J

    return-wide v0
.end method

.method public getSeekPoints(J)Landroidx/media3/extractor/SeekMap$SeekPoints;
    .locals 1

    .line 2286
    iget v0, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->primaryTrackId:I

    invoke-virtual {p0, p1, p2, v0}, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->getSeekPoints(JI)Landroidx/media3/extractor/SeekMap$SeekPoints;

    move-result-object p1

    return-object p1
.end method

.method public getSeekPoints(JI)Landroidx/media3/extractor/SeekMap$SeekPoints;
    .locals 6

    .line 2291
    iget-object v0, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->trackTimesUs:Landroid/util/SparseArray;

    invoke-virtual {v0, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 2292
    iget-object v1, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->trackOffsets:Landroid/util/SparseArray;

    invoke-virtual {v1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [J

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-nez p3, :cond_2

    .line 2296
    :cond_0
    iget-object p3, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->trackTimesUs:Landroid/util/SparseArray;

    iget v0, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->primaryTrackId:I

    invoke-virtual {p3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    check-cast v0, [J

    .line 2297
    iget-object p3, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->trackOffsets:Landroid/util/SparseArray;

    iget v2, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->primaryTrackId:I

    invoke-virtual {p3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [J

    if-eqz v0, :cond_1

    if-nez p3, :cond_2

    .line 2299
    :cond_1
    iget-object p3, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->trackTimesUs:Landroid/util/SparseArray;

    invoke-virtual {p3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    check-cast v0, [J

    .line 2300
    iget-object p3, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->trackOffsets:Landroid/util/SparseArray;

    invoke-virtual {p3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [J

    .line 2306
    :cond_2
    array-length v2, v0

    if-eqz v2, :cond_4

    aget-wide v1, v0, v1

    cmp-long v1, p1, v1

    if-gez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    .line 2311
    invoke-static {v0, p1, p2, v1, v1}, Landroidx/media3/common/util/Util;->binarySearchFloor([JJZZ)I

    move-result p1

    .line 2312
    new-instance p2, Landroidx/media3/extractor/SeekMap$SeekPoints;

    new-instance v1, Landroidx/media3/extractor/SeekPoint;

    aget-wide v2, v0, p1

    aget-wide v4, p3, p1

    invoke-direct {v1, v2, v3, v4, v5}, Landroidx/media3/extractor/SeekPoint;-><init>(JJ)V

    invoke-direct {p2, v1}, Landroidx/media3/extractor/SeekMap$SeekPoints;-><init>(Landroidx/media3/extractor/SeekPoint;)V

    return-object p2

    .line 2307
    :cond_4
    :goto_0
    new-instance p1, Landroidx/media3/extractor/SeekMap$SeekPoints;

    new-instance p2, Landroidx/media3/extractor/SeekPoint;

    const-wide/16 v0, 0x0

    iget-wide v2, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->firstMediaDataPosition:J

    invoke-direct {p2, v0, v1, v2, v3}, Landroidx/media3/extractor/SeekPoint;-><init>(JJ)V

    invoke-direct {p1, p2}, Landroidx/media3/extractor/SeekMap$SeekPoints;-><init>(Landroidx/media3/extractor/SeekPoint;)V

    return-object p1
.end method

.method public isSeekable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isSeekable(I)Z
    .locals 1

    .line 2276
    iget-object v0, p0, Landroidx/media3/extractor/mp4/FragmentedMp4Extractor$MfraSeekMap;->trackTimesUs:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
