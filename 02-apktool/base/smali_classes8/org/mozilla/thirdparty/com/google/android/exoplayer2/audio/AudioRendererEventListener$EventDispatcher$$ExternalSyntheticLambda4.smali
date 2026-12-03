.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

.field public final synthetic f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda4;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda4;->f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda4;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda4;->f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->lambda$disabled$4$org-mozilla-thirdparty-com-google-android-exoplayer2-audio-AudioRendererEventListener$EventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    return-void
.end method
