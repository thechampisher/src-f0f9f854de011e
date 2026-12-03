.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;
.super Ljava/lang/Object;
.source "DefaultAudioSink.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PlaybackParametersCheckpoint"
.end annotation


# instance fields
.field private final mediaTimeUs:J

.field private final playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

.field private final positionUs:J


# direct methods
.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;JJ)V
    .locals 0

    .line 1246
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1247
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 1248
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->mediaTimeUs:J

    .line 1249
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->positionUs:J

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$1;)V
    .locals 0

    .line 1239
    invoke-direct/range {p0 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;JJ)V

    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 0

    .line 1239
    iget-object p0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    return-object p0
.end method

.method static synthetic access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;)J
    .locals 2

    .line 1239
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->positionUs:J

    return-wide v0
.end method

.method static synthetic access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;)J
    .locals 2

    .line 1239
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->mediaTimeUs:J

    return-wide v0
.end method
