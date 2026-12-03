.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
.source "WebvttCue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_POSITION:F = 0.5f


# instance fields
.field public final endTime:J

.field public final startTime:J


# direct methods
.method private constructor <init>(JJLjava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIF)V
    .locals 9

    move-object v0, p0

    move-object v1, p5

    move-object v2, p6

    move/from16 v3, p7

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    move/from16 v7, p11

    move/from16 v8, p12

    .line 48
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIF)V

    .line 49
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;->startTime:J

    .line 50
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;->endTime:J

    return-void
.end method

.method synthetic constructor <init>(JJLjava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIFLorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$1;)V
    .locals 0

    .line 30
    invoke-direct/range {p0 .. p12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;-><init>(JJLjava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIF)V

    return-void
.end method


# virtual methods
.method public isNormalCue()Z
    .locals 2

    .line 60
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;->line:F

    const v1, -0x800001

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;->position:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
