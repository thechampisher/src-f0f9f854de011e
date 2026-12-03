.class final Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;
.super Ljava/lang/Object;
.source "PlaybackNetworkTracker.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/PlaybackNetworkTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MutableSnapshot"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0002\u0008&\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001Bk\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ\t\u0010(\u001a\u00020\u0003H\u00c6\u0003J\t\u0010)\u001a\u00020\u0003H\u00c6\u0003J\t\u0010*\u001a\u00020\u0003H\u00c6\u0003J\t\u0010+\u001a\u00020\u0003H\u00c6\u0003J\t\u0010,\u001a\u00020\u0003H\u00c6\u0003J\t\u0010-\u001a\u00020\u0003H\u00c6\u0003J\t\u0010.\u001a\u00020\u0003H\u00c6\u0003J\t\u0010/\u001a\u00020\u0003H\u00c6\u0003J\t\u00100\u001a\u00020\u0003H\u00c6\u0003J\t\u00101\u001a\u00020\rH\u00c6\u0003Jm\u00102\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\rH\u00c6\u0001J\u0013\u00103\u001a\u0002042\u0008\u00105\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00106\u001a\u00020\rH\u00d6\u0001J\t\u00107\u001a\u000208H\u00d6\u0001R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0011\"\u0004\u0008\u0015\u0010\u0013R\u001a\u0010\u0005\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0011\"\u0004\u0008\u0017\u0010\u0013R\u001a\u0010\u0006\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u0011\"\u0004\u0008\u0019\u0010\u0013R\u001a\u0010\u0007\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u0011\"\u0004\u0008\u001b\u0010\u0013R\u001a\u0010\u0008\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u0011\"\u0004\u0008\u001d\u0010\u0013R\u001a\u0010\t\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010\u0011\"\u0004\u0008\u001f\u0010\u0013R\u001a\u0010\n\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008 \u0010\u0011\"\u0004\u0008!\u0010\u0013R\u001a\u0010\u000b\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\"\u0010\u0011\"\u0004\u0008#\u0010\u0013R\u001a\u0010\u000c\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008$\u0010%\"\u0004\u0008&\u0010\'\u00a8\u00069"
    }
    d2 = {
        "Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;",
        "",
        "lastAnyOpenAtMs",
        "",
        "lastAnyByteAtMs",
        "lastPlaylistOpenAtMs",
        "lastPlaylistByteAtMs",
        "lastSegmentOpenAtMs",
        "lastSegmentByteAtMs",
        "totalSegmentBytes",
        "windowStartMs",
        "windowBytes",
        "lastEstimatedSegmentKbps",
        "",
        "<init>",
        "(JJJJJJJJJI)V",
        "getLastAnyOpenAtMs",
        "()J",
        "setLastAnyOpenAtMs",
        "(J)V",
        "getLastAnyByteAtMs",
        "setLastAnyByteAtMs",
        "getLastPlaylistOpenAtMs",
        "setLastPlaylistOpenAtMs",
        "getLastPlaylistByteAtMs",
        "setLastPlaylistByteAtMs",
        "getLastSegmentOpenAtMs",
        "setLastSegmentOpenAtMs",
        "getLastSegmentByteAtMs",
        "setLastSegmentByteAtMs",
        "getTotalSegmentBytes",
        "setTotalSegmentBytes",
        "getWindowStartMs",
        "setWindowStartMs",
        "getWindowBytes",
        "setWindowBytes",
        "getLastEstimatedSegmentKbps",
        "()I",
        "setLastEstimatedSegmentKbps",
        "(I)V",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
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


# instance fields
.field private lastAnyByteAtMs:J

.field private lastAnyOpenAtMs:J

.field private lastEstimatedSegmentKbps:I

.field private lastPlaylistByteAtMs:J

.field private lastPlaylistOpenAtMs:J

.field private lastSegmentByteAtMs:J

.field private lastSegmentOpenAtMs:J

.field private totalSegmentBytes:J

.field private windowBytes:J

.field private windowStartMs:J


# direct methods
.method public constructor <init>()V
    .locals 22

    const/16 v20, 0x3ff

    const/16 v21, 0x0

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v21}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;-><init>(JJJJJJJJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(JJJJJJJJJI)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyOpenAtMs:J

    .line 28
    iput-wide p3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyByteAtMs:J

    .line 29
    iput-wide p5, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistOpenAtMs:J

    .line 30
    iput-wide p7, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistByteAtMs:J

    .line 31
    iput-wide p9, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentOpenAtMs:J

    .line 32
    iput-wide p11, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentByteAtMs:J

    .line 33
    iput-wide p13, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->totalSegmentBytes:J

    move-wide p1, p15

    .line 34
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowStartMs:J

    move-wide/from16 p1, p17

    .line 35
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowBytes:J

    move/from16 p1, p19

    .line 36
    iput p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastEstimatedSegmentKbps:I

    return-void
.end method

.method public synthetic constructor <init>(JJJJJJJJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 20

    move/from16 v0, p20

    and-int/lit8 v1, v0, 0x1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    move-wide v4, v2

    goto :goto_0

    :cond_0
    move-wide/from16 v4, p1

    :goto_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    move-wide v6, v2

    goto :goto_1

    :cond_1
    move-wide/from16 v6, p3

    :goto_1
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_2

    move-wide v8, v2

    goto :goto_2

    :cond_2
    move-wide/from16 v8, p5

    :goto_2
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_3

    move-wide v10, v2

    goto :goto_3

    :cond_3
    move-wide/from16 v10, p7

    :goto_3
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_4

    move-wide v12, v2

    goto :goto_4

    :cond_4
    move-wide/from16 v12, p9

    :goto_4
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_5

    move-wide v14, v2

    goto :goto_5

    :cond_5
    move-wide/from16 v14, p11

    :goto_5
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_6

    move-wide/from16 v16, v2

    goto :goto_6

    :cond_6
    move-wide/from16 v16, p13

    :goto_6
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_7

    move-wide/from16 v18, v2

    goto :goto_7

    :cond_7
    move-wide/from16 v18, p15

    :goto_7
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_8

    goto :goto_8

    :cond_8
    move-wide/from16 v2, p17

    :goto_8
    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_9

    const/4 v0, -0x1

    move/from16 p20, v0

    goto :goto_9

    :cond_9
    move/from16 p20, p19

    :goto_9
    move-object/from16 p1, p0

    move-wide/from16 p18, v2

    move-wide/from16 p2, v4

    move-wide/from16 p4, v6

    move-wide/from16 p6, v8

    move-wide/from16 p8, v10

    move-wide/from16 p10, v12

    move-wide/from16 p12, v14

    move-wide/from16 p14, v16

    move-wide/from16 p16, v18

    .line 26
    invoke-direct/range {p1 .. p20}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;-><init>(JJJJJJJJJI)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;JJJJJJJJJIILjava/lang/Object;)Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p20

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-wide v2, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyOpenAtMs:J

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p1

    :goto_0
    and-int/lit8 v4, v1, 0x2

    if-eqz v4, :cond_1

    iget-wide v4, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyByteAtMs:J

    goto :goto_1

    :cond_1
    move-wide/from16 v4, p3

    :goto_1
    and-int/lit8 v6, v1, 0x4

    if-eqz v6, :cond_2

    iget-wide v6, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistOpenAtMs:J

    goto :goto_2

    :cond_2
    move-wide/from16 v6, p5

    :goto_2
    and-int/lit8 v8, v1, 0x8

    if-eqz v8, :cond_3

    iget-wide v8, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistByteAtMs:J

    goto :goto_3

    :cond_3
    move-wide/from16 v8, p7

    :goto_3
    and-int/lit8 v10, v1, 0x10

    if-eqz v10, :cond_4

    iget-wide v10, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentOpenAtMs:J

    goto :goto_4

    :cond_4
    move-wide/from16 v10, p9

    :goto_4
    and-int/lit8 v12, v1, 0x20

    if-eqz v12, :cond_5

    iget-wide v12, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentByteAtMs:J

    goto :goto_5

    :cond_5
    move-wide/from16 v12, p11

    :goto_5
    and-int/lit8 v14, v1, 0x40

    if-eqz v14, :cond_6

    iget-wide v14, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->totalSegmentBytes:J

    goto :goto_6

    :cond_6
    move-wide/from16 v14, p13

    :goto_6
    move-wide/from16 v16, v2

    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_7

    iget-wide v2, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowStartMs:J

    goto :goto_7

    :cond_7
    move-wide/from16 v2, p15

    :goto_7
    move-wide/from16 p1, v2

    and-int/lit16 v2, v1, 0x100

    if-eqz v2, :cond_8

    iget-wide v2, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowBytes:J

    goto :goto_8

    :cond_8
    move-wide/from16 v2, p17

    :goto_8
    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_9

    iget v1, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastEstimatedSegmentKbps:I

    move/from16 p20, v1

    goto :goto_9

    :cond_9
    move/from16 p20, p19

    :goto_9
    move-wide/from16 p16, p1

    move-object/from16 p1, v0

    move-wide/from16 p18, v2

    move-wide/from16 p4, v4

    move-wide/from16 p6, v6

    move-wide/from16 p8, v8

    move-wide/from16 p10, v10

    move-wide/from16 p12, v12

    move-wide/from16 p14, v14

    move-wide/from16 p2, v16

    invoke-virtual/range {p1 .. p20}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->copy(JJJJJJJJJI)Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyOpenAtMs:J

    return-wide v0
.end method

.method public final component10()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastEstimatedSegmentKbps:I

    return v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyByteAtMs:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistOpenAtMs:J

    return-wide v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistByteAtMs:J

    return-wide v0
.end method

.method public final component5()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentOpenAtMs:J

    return-wide v0
.end method

.method public final component6()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentByteAtMs:J

    return-wide v0
.end method

.method public final component7()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->totalSegmentBytes:J

    return-wide v0
.end method

.method public final component8()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowStartMs:J

    return-wide v0
.end method

.method public final component9()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowBytes:J

    return-wide v0
.end method

.method public final copy(JJJJJJJJJI)Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;
    .locals 20

    new-instance v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    move-wide/from16 v9, p9

    move-wide/from16 v11, p11

    move-wide/from16 v13, p13

    move-wide/from16 v15, p15

    move-wide/from16 v17, p17

    move/from16 v19, p19

    invoke-direct/range {v0 .. v19}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;-><init>(JJJJJJJJJI)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;

    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyOpenAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyOpenAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyByteAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyByteAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistOpenAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistOpenAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistByteAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistByteAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentOpenAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentOpenAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentByteAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentByteAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_7

    return v2

    :cond_7
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->totalSegmentBytes:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->totalSegmentBytes:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_8

    return v2

    :cond_8
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowStartMs:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowStartMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_9

    return v2

    :cond_9
    iget-wide v3, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowBytes:J

    iget-wide v5, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowBytes:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastEstimatedSegmentKbps:I

    iget p1, p1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastEstimatedSegmentKbps:I

    if-eq v1, p1, :cond_b

    return v2

    :cond_b
    return v0
.end method

.method public final getLastAnyByteAtMs()J
    .locals 2

    .line 28
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyByteAtMs:J

    return-wide v0
.end method

.method public final getLastAnyOpenAtMs()J
    .locals 2

    .line 27
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyOpenAtMs:J

    return-wide v0
.end method

.method public final getLastEstimatedSegmentKbps()I
    .locals 1

    .line 36
    iget v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastEstimatedSegmentKbps:I

    return v0
.end method

.method public final getLastPlaylistByteAtMs()J
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistByteAtMs:J

    return-wide v0
.end method

.method public final getLastPlaylistOpenAtMs()J
    .locals 2

    .line 29
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistOpenAtMs:J

    return-wide v0
.end method

.method public final getLastSegmentByteAtMs()J
    .locals 2

    .line 32
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentByteAtMs:J

    return-wide v0
.end method

.method public final getLastSegmentOpenAtMs()J
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentOpenAtMs:J

    return-wide v0
.end method

.method public final getTotalSegmentBytes()J
    .locals 2

    .line 33
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->totalSegmentBytes:J

    return-wide v0
.end method

.method public final getWindowBytes()J
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowBytes:J

    return-wide v0
.end method

.method public final getWindowStartMs()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowStartMs:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyOpenAtMs:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyByteAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistOpenAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistByteAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentOpenAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentByteAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->totalSegmentBytes:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowStartMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowBytes:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastEstimatedSegmentKbps:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final setLastAnyByteAtMs(J)V
    .locals 0

    .line 28
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyByteAtMs:J

    return-void
.end method

.method public final setLastAnyOpenAtMs(J)V
    .locals 0

    .line 27
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyOpenAtMs:J

    return-void
.end method

.method public final setLastEstimatedSegmentKbps(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastEstimatedSegmentKbps:I

    return-void
.end method

.method public final setLastPlaylistByteAtMs(J)V
    .locals 0

    .line 30
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistByteAtMs:J

    return-void
.end method

.method public final setLastPlaylistOpenAtMs(J)V
    .locals 0

    .line 29
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistOpenAtMs:J

    return-void
.end method

.method public final setLastSegmentByteAtMs(J)V
    .locals 0

    .line 32
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentByteAtMs:J

    return-void
.end method

.method public final setLastSegmentOpenAtMs(J)V
    .locals 0

    .line 31
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentOpenAtMs:J

    return-void
.end method

.method public final setTotalSegmentBytes(J)V
    .locals 0

    .line 33
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->totalSegmentBytes:J

    return-void
.end method

.method public final setWindowBytes(J)V
    .locals 0

    .line 35
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowBytes:J

    return-void
.end method

.method public final setWindowStartMs(J)V
    .locals 0

    .line 34
    iput-wide p1, p0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowStartMs:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 21

    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyOpenAtMs:J

    iget-wide v3, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastAnyByteAtMs:J

    iget-wide v5, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistOpenAtMs:J

    iget-wide v7, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastPlaylistByteAtMs:J

    iget-wide v9, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentOpenAtMs:J

    iget-wide v11, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastSegmentByteAtMs:J

    iget-wide v13, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->totalSegmentBytes:J

    move-wide v15, v13

    iget-wide v13, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowStartMs:J

    move-wide/from16 v17, v13

    iget-wide v13, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->windowBytes:J

    move-wide/from16 v19, v15

    iget v15, v0, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->lastEstimatedSegmentKbps:I

    new-instance v0, Ljava/lang/StringBuilder;

    move/from16 v16, v15

    const-string v15, "MutableSnapshot(lastAnyOpenAtMs="

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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

    const-string v1, ", totalSegmentBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v1, v19

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", windowStartMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v1, v17

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", windowBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastEstimatedSegmentKbps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
