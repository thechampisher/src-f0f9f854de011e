.class public final Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;
.super Landroidx/media3/exoplayer/dash/manifest/SegmentBase$MultiSegmentBase;
.source "SegmentBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/dash/manifest/SegmentBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SegmentList"
.end annotation


# instance fields
.field final mediaSegments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/dash/manifest/RangedUri;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/dash/manifest/RangedUri;JJJJLjava/util/List;JLjava/util/List;JJ)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/dash/manifest/RangedUri;",
            "JJJJ",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentTimelineElement;",
            ">;J",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/dash/manifest/RangedUri;",
            ">;JJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-object/from16 v10, p10

    move-wide/from16 v11, p11

    move-wide/from16 v13, p14

    move-wide/from16 v15, p16

    .line 351
    invoke-direct/range {v0 .. v16}, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$MultiSegmentBase;-><init>(Landroidx/media3/exoplayer/dash/manifest/RangedUri;JJJJLjava/util/List;JJJ)V

    move-object/from16 v1, p13

    .line 361
    iput-object v1, v0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->mediaSegments:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public copyWithPresentationTimeOffset(J)Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;
    .locals 19

    move-object/from16 v0, p0

    .line 381
    new-instance v1, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;

    iget-object v2, v0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->initialization:Landroidx/media3/exoplayer/dash/manifest/RangedUri;

    iget-wide v3, v0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->timescale:J

    iget-wide v7, v0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->startNumber:J

    iget-wide v9, v0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->duration:J

    iget-object v11, v0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->segmentTimeline:Ljava/util/List;

    iget-wide v12, v0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->availabilityTimeOffsetUs:J

    iget-object v14, v0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->mediaSegments:Ljava/util/List;

    iget-wide v5, v0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->timeShiftBufferDepthUs:J

    move-object v15, v1

    move-object/from16 v16, v2

    iget-wide v1, v0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->periodStartUnixTimeUs:J

    move-wide/from16 v17, v1

    move-object v1, v15

    move-object/from16 v2, v16

    move-wide v15, v5

    move-wide/from16 v5, p1

    invoke-direct/range {v1 .. v18}, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;-><init>(Landroidx/media3/exoplayer/dash/manifest/RangedUri;JJJJLjava/util/List;JLjava/util/List;JJ)V

    move-object v15, v1

    return-object v15
.end method

.method public bridge synthetic copyWithPresentationTimeOffset(J)Landroidx/media3/exoplayer/dash/manifest/SegmentBase;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 316
    invoke-virtual {p0, p1, p2}, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->copyWithPresentationTimeOffset(J)Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;

    move-result-object p1

    return-object p1
.end method

.method public getSegmentCount(J)J
    .locals 0

    .line 371
    iget-object p1, p0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->mediaSegments:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    int-to-long p1, p1

    return-wide p1
.end method

.method public getSegmentUrl(Landroidx/media3/exoplayer/dash/manifest/Representation;J)Landroidx/media3/exoplayer/dash/manifest/RangedUri;
    .locals 2

    .line 366
    iget-object p1, p0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->mediaSegments:Ljava/util/List;

    iget-wide v0, p0, Landroidx/media3/exoplayer/dash/manifest/SegmentBase$SegmentList;->startNumber:J

    sub-long/2addr p2, v0

    long-to-int p2, p2

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/exoplayer/dash/manifest/RangedUri;

    return-object p1
.end method

.method public isExplicit()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
