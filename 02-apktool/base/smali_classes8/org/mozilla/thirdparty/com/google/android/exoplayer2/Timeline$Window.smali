.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
.super Ljava/lang/Object;
.source "Timeline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Window"
.end annotation


# static fields
.field public static final SINGLE_WINDOW_UID:Ljava/lang/Object;


# instance fields
.field public defaultPositionUs:J

.field public durationUs:J

.field public firstPeriodIndex:I

.field public isDynamic:Z

.field public isLive:Z

.field public isSeekable:Z

.field public lastPeriodIndex:I

.field public manifest:Ljava/lang/Object;

.field public positionInFirstPeriodUs:J

.field public presentationStartTimeMs:J

.field public tag:Ljava/lang/Object;

.field public uid:Ljava/lang/Object;

.field public windowStartTimeMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 122
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->SINGLE_WINDOW_UID:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->SINGLE_WINDOW_UID:Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->uid:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getDefaultPositionMs()J
    .locals 2

    .line 238
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getDefaultPositionUs()J
    .locals 2

    .line 248
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    return-wide v0
.end method

.method public getDurationMs()J
    .locals 2

    .line 255
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getDurationUs()J
    .locals 2

    .line 262
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    return-wide v0
.end method

.method public getPositionInFirstPeriodMs()J
    .locals 2

    .line 270
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->positionInFirstPeriodUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPositionInFirstPeriodUs()J
    .locals 2

    .line 278
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->positionInFirstPeriodUs:J

    return-wide v0
.end method

.method public set(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JJZZZJJIIJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 0

    .line 215
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->uid:Ljava/lang/Object;

    .line 216
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->tag:Ljava/lang/Object;

    .line 217
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->manifest:Ljava/lang/Object;

    .line 218
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->presentationStartTimeMs:J

    .line 219
    iput-wide p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->windowStartTimeMs:J

    .line 220
    iput-boolean p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isSeekable:Z

    .line 221
    iput-boolean p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isDynamic:Z

    .line 222
    iput-boolean p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isLive:Z

    .line 223
    iput-wide p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    .line 224
    iput-wide p13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    .line 225
    iput p15, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->firstPeriodIndex:I

    move/from16 p1, p16

    .line 226
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->lastPeriodIndex:I

    move-wide/from16 p1, p17

    .line 227
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->positionInFirstPeriodUs:J

    return-object p0
.end method
