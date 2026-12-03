.class public final Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;
.super Ljava/lang/Object;
.source "PlaybackNetworkTracker.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/PlaybackNetworkTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0002\u0008\u0017\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\nH\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0003H\u00c6\u0003JY\u0010 \u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010!\u001a\u00020\"2\u0008\u0010#\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010$\u001a\u00020\nH\u00d6\u0001J\t\u0010%\u001a\u00020&H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000fR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u000fR\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u000b\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u000f\u00a8\u0006\'"
    }
    d2 = {
        "Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;",
        "",
        "lastAnyOpenAtMs",
        "",
        "lastAnyByteAtMs",
        "lastPlaylistOpenAtMs",
        "lastPlaylistByteAtMs",
        "lastSegmentOpenAtMs",
        "lastSegmentByteAtMs",
        "estimatedSegmentKbps",
        "",
        "totalSegmentBytes",
        "<init>",
        "(JJJJJJIJ)V",
        "getLastAnyOpenAtMs",
        "()J",
        "getLastAnyByteAtMs",
        "getLastPlaylistOpenAtMs",
        "getLastPlaylistByteAtMs",
        "getLastSegmentOpenAtMs",
        "getLastSegmentByteAtMs",
        "getEstimatedSegmentKbps",
        "()I",
        "getTotalSegmentBytes",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final estimatedSegmentKbps:I

.field private final lastAnyByteAtMs:J

.field private final lastAnyOpenAtMs:J

.field private final lastPlaylistByteAtMs:J

.field private final lastPlaylistOpenAtMs:J

.field private final lastSegmentByteAtMs:J

.field private final lastSegmentOpenAtMs:J

.field private final totalSegmentBytes:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JJJJJJIJ)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyOpenAtMs:J

    .line 11
    iput-wide p3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyByteAtMs:J

    .line 12
    iput-wide p5, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistOpenAtMs:J

    .line 13
    iput-wide p7, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistByteAtMs:J

    .line 14
    iput-wide p9, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentOpenAtMs:J

    .line 15
    iput-wide p11, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentByteAtMs:J

    .line 16
    iput p13, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->estimatedSegmentKbps:I

    .line 17
    iput-wide p14, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->totalSegmentBytes:J

    return-void
.end method

.method public synthetic constructor <init>(JJJJJJIJILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 18

    move/from16 v0, p16

    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    move v15, v1

    goto :goto_0

    :cond_0
    move/from16 v15, p13

    :goto_0
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x0

    move-wide/from16 v16, v0

    goto :goto_1

    :cond_1
    move-wide/from16 v16, p14

    :goto_1
    move-object/from16 v2, p0

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    move-wide/from16 v11, p9

    move-wide/from16 v13, p11

    .line 9
    invoke-direct/range {v2 .. v17}, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;-><init>(JJJJJJIJ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;JJJJJJIJILjava/lang/Object;)Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p16

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-wide v2, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyOpenAtMs:J

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p1

    :goto_0
    and-int/lit8 v4, v1, 0x2

    if-eqz v4, :cond_1

    iget-wide v4, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyByteAtMs:J

    goto :goto_1

    :cond_1
    move-wide/from16 v4, p3

    :goto_1
    and-int/lit8 v6, v1, 0x4

    if-eqz v6, :cond_2

    iget-wide v6, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistOpenAtMs:J

    goto :goto_2

    :cond_2
    move-wide/from16 v6, p5

    :goto_2
    and-int/lit8 v8, v1, 0x8

    if-eqz v8, :cond_3

    iget-wide v8, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistByteAtMs:J

    goto :goto_3

    :cond_3
    move-wide/from16 v8, p7

    :goto_3
    and-int/lit8 v10, v1, 0x10

    if-eqz v10, :cond_4

    iget-wide v10, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentOpenAtMs:J

    goto :goto_4

    :cond_4
    move-wide/from16 v10, p9

    :goto_4
    and-int/lit8 v12, v1, 0x20

    if-eqz v12, :cond_5

    iget-wide v12, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentByteAtMs:J

    goto :goto_5

    :cond_5
    move-wide/from16 v12, p11

    :goto_5
    and-int/lit8 v14, v1, 0x40

    if-eqz v14, :cond_6

    iget v14, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->estimatedSegmentKbps:I

    goto :goto_6

    :cond_6
    move/from16 v14, p13

    :goto_6
    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_7

    move-wide v15, v2

    iget-wide v1, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->totalSegmentBytes:J

    move-wide/from16 p15, v1

    move-wide/from16 p2, v15

    goto :goto_7

    :cond_7
    move-wide/from16 p15, p14

    move-wide/from16 p2, v2

    :goto_7
    move-object/from16 p1, v0

    move-wide/from16 p4, v4

    move-wide/from16 p6, v6

    move-wide/from16 p8, v8

    move-wide/from16 p10, v10

    move-wide/from16 p12, v12

    move/from16 p14, v14

    invoke-virtual/range {p1 .. p16}, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->copy(JJJJJJIJ)Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyOpenAtMs:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyByteAtMs:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistOpenAtMs:J

    return-wide v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistByteAtMs:J

    return-wide v0
.end method

.method public final component5()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentOpenAtMs:J

    return-wide v0
.end method

.method public final component6()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentByteAtMs:J

    return-wide v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->estimatedSegmentKbps:I

    return v0
.end method

.method public final component8()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->totalSegmentBytes:J

    return-wide v0
.end method

.method public final copy(JJJJJJIJ)Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;
    .locals 16

    new-instance v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    move-wide/from16 v9, p9

    move-wide/from16 v11, p11

    move/from16 v13, p13

    move-wide/from16 v14, p14

    invoke-direct/range {v0 .. v15}, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;-><init>(JJJJJJIJ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;

    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyOpenAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyOpenAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyByteAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyByteAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistOpenAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistOpenAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistByteAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistByteAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentOpenAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentOpenAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentByteAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentByteAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->estimatedSegmentKbps:I

    iget v3, p1, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->estimatedSegmentKbps:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->totalSegmentBytes:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->totalSegmentBytes:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getEstimatedSegmentKbps()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->estimatedSegmentKbps:I

    return v0
.end method

.method public final getLastAnyByteAtMs()J
    .locals 2

    .line 11
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyByteAtMs:J

    return-wide v0
.end method

.method public final getLastAnyOpenAtMs()J
    .locals 2

    .line 10
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyOpenAtMs:J

    return-wide v0
.end method

.method public final getLastPlaylistByteAtMs()J
    .locals 2

    .line 13
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistByteAtMs:J

    return-wide v0
.end method

.method public final getLastPlaylistOpenAtMs()J
    .locals 2

    .line 12
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistOpenAtMs:J

    return-wide v0
.end method

.method public final getLastSegmentByteAtMs()J
    .locals 2

    .line 15
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentByteAtMs:J

    return-wide v0
.end method

.method public final getLastSegmentOpenAtMs()J
    .locals 2

    .line 14
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentOpenAtMs:J

    return-wide v0
.end method

.method public final getTotalSegmentBytes()J
    .locals 2

    .line 17
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->totalSegmentBytes:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyOpenAtMs:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyByteAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistOpenAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistByteAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentOpenAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentByteAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->estimatedSegmentKbps:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->totalSegmentBytes:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyOpenAtMs:J

    iget-wide v3, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastAnyByteAtMs:J

    iget-wide v5, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistOpenAtMs:J

    iget-wide v7, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastPlaylistByteAtMs:J

    iget-wide v9, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentOpenAtMs:J

    iget-wide v11, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->lastSegmentByteAtMs:J

    iget v13, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->estimatedSegmentKbps:I

    iget-wide v14, v0, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;->totalSegmentBytes:J

    new-instance v0, Ljava/lang/StringBuilder;

    move-wide/from16 v16, v14

    const-string v14, "Snapshot(lastAnyOpenAtMs="

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastAnyByteAtMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastPlaylistOpenAtMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastPlaylistByteAtMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastSegmentOpenAtMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastSegmentByteAtMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", estimatedSegmentKbps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", totalSegmentBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v1, v16

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
