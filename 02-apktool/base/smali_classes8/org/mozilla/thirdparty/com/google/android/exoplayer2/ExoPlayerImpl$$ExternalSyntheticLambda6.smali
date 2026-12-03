.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda6;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    return-void
.end method


# virtual methods
.method public final invokeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda6;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->lambda$handlePlaybackParameters$5(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    return-void
.end method
