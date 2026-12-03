.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
.source "SinglePeriodTimeline.java"


# static fields
.field private static final UID:Ljava/lang/Object;


# instance fields
.field private final isDynamic:Z

.field private final isLive:Z

.field private final isSeekable:Z

.field private final manifest:Ljava/lang/Object;

.field private final periodDurationUs:J

.field private final presentationStartTimeMs:J

.field private final tag:Ljava/lang/Object;

.field private final windowDefaultStartPositionUs:J

.field private final windowDurationUs:J

.field private final windowPositionInPeriodUs:J

.field private final windowStartTimeMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->UID:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(JJJJJJZZZLjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 154
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;-><init>()V

    .line 155
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->presentationStartTimeMs:J

    .line 156
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowStartTimeMs:J

    .line 157
    iput-wide p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->periodDurationUs:J

    .line 158
    iput-wide p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDurationUs:J

    .line 159
    iput-wide p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowPositionInPeriodUs:J

    .line 160
    iput-wide p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDefaultStartPositionUs:J

    .line 161
    iput-boolean p13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isSeekable:Z

    .line 162
    iput-boolean p14, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isDynamic:Z

    .line 163
    iput-boolean p15, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isLive:Z

    move-object/from16 p1, p16

    .line 164
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->manifest:Ljava/lang/Object;

    move-object/from16 p1, p17

    .line 165
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->tag:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(JJJJZZZLjava/lang/Object;Ljava/lang/Object;)V
    .locals 18

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v0, p0

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    move-wide/from16 v11, p7

    move/from16 v13, p9

    move/from16 v14, p10

    move/from16 v15, p11

    move-object/from16 v16, p12

    move-object/from16 v17, p13

    .line 110
    invoke-direct/range {v0 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;-><init>(JJJJJJZZZLjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(JZZZ)V
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    .line 52
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;-><init>(JZZZLjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(JZZZLjava/lang/Object;Ljava/lang/Object;)V
    .locals 14

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    move-wide v3, p1

    move-object v0, p0

    move-wide v1, p1

    move/from16 v9, p3

    move/from16 v10, p4

    move/from16 v11, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    .line 72
    invoke-direct/range {v0 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;-><init>(JJJJZZZLjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getIndexOfPeriod(Ljava/lang/Object;)I
    .locals 1

    .line 219
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->UID:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 212
    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    if-eqz p3, :cond_0

    .line 213
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->UID:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    move-object v2, p1

    .line 214
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->periodDurationUs:J

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowPositionInPeriodUs:J

    neg-long v6, v0

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->set(Ljava/lang/Object;Ljava/lang/Object;IJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object p1

    return-object p1
.end method

.method public getPeriodCount()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getUidOfPeriod(I)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 224
    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    .line 225
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->UID:Ljava/lang/Object;

    return-object p1
.end method

.method public getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 26

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    move/from16 v3, p1

    .line 175
    invoke-static {v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    .line 176
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDefaultStartPositionUs:J

    .line 177
    iget-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isDynamic:Z

    if-eqz v3, :cond_1

    const-wide/16 v3, 0x0

    cmp-long v3, p3, v3

    if-eqz v3, :cond_1

    .line 178
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDurationUs:J

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v7, v3, v5

    if-nez v7, :cond_0

    :goto_0
    move-wide/from16 v18, v5

    goto :goto_1

    :cond_0
    add-long v1, v1, p3

    cmp-long v3, v1, v3

    if-lez v3, :cond_1

    goto :goto_0

    :cond_1
    move-wide/from16 v18, v1

    .line 189
    :goto_1
    sget-object v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->SINGLE_WINDOW_UID:Ljava/lang/Object;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->tag:Ljava/lang/Object;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->manifest:Ljava/lang/Object;

    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->presentationStartTimeMs:J

    iget-wide v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowStartTimeMs:J

    iget-boolean v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isSeekable:Z

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isDynamic:Z

    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isLive:Z

    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDurationUs:J

    const/16 v23, 0x0

    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowPositionInPeriodUs:J

    const/16 v22, 0x0

    move-object/from16 v7, p2

    move/from16 v16, v1

    move/from16 v17, v2

    move-wide/from16 v20, v3

    move-wide/from16 v24, v5

    invoke-virtual/range {v7 .. v25}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->set(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JJZZZJJIIJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v1

    return-object v1
.end method

.method public getWindowCount()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
