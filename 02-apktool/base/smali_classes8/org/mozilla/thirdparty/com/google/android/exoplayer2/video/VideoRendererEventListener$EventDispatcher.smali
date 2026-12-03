.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;
.super Ljava/lang/Object;
.source "VideoRendererEventListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "EventDispatcher"
.end annotation


# instance fields
.field private final handler:Landroid/os/Handler;

.field private final listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;


# direct methods
.method public constructor <init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;)V
    .locals 0

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    .line 125
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    .line 126
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    return-void
.end method


# virtual methods
.method public decoderInitialized(Ljava/lang/String;JJ)V
    .locals 8

    .line 139
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 140
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda3;

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;Ljava/lang/String;JJ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 2

    .line 186
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->ensureUpdated()V

    .line 187
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 188
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public droppedFrames(IJ)V
    .locals 2

    .line 157
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 158
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;IJ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public enabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 2

    .line 131
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 132
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public inputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 2

    .line 150
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 151
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$decoderInitialized$1$org-mozilla-thirdparty-com-google-android-exoplayer2-video-VideoRendererEventListener$EventDispatcher(Ljava/lang/String;JJ)V
    .locals 7

    .line 142
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 143
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onVideoDecoderInitialized(Ljava/lang/String;JJ)V

    return-void
.end method

.method synthetic lambda$disabled$6$org-mozilla-thirdparty-com-google-android-exoplayer2-video-VideoRendererEventListener$EventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 1

    .line 190
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->ensureUpdated()V

    .line 191
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onVideoDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    return-void
.end method

.method synthetic lambda$droppedFrames$3$org-mozilla-thirdparty-com-google-android-exoplayer2-video-VideoRendererEventListener$EventDispatcher(IJ)V
    .locals 1

    .line 158
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onDroppedFrames(IJ)V

    return-void
.end method

.method synthetic lambda$enabled$0$org-mozilla-thirdparty-com-google-android-exoplayer2-video-VideoRendererEventListener$EventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 1

    .line 132
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onVideoEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    return-void
.end method

.method synthetic lambda$inputFormatChanged$2$org-mozilla-thirdparty-com-google-android-exoplayer2-video-VideoRendererEventListener$EventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 1

    .line 151
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onVideoInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method

.method synthetic lambda$renderedFirstFrame$5$org-mozilla-thirdparty-com-google-android-exoplayer2-video-VideoRendererEventListener$EventDispatcher(Landroid/view/Surface;)V
    .locals 1

    .line 180
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onRenderedFirstFrame(Landroid/view/Surface;)V

    return-void
.end method

.method synthetic lambda$videoSizeChanged$4$org-mozilla-thirdparty-com-google-android-exoplayer2-video-VideoRendererEventListener$EventDispatcher(IIIF)V
    .locals 1

    .line 171
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    .line 172
    invoke-interface {v0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onVideoSizeChanged(IIIF)V

    return-void
.end method

.method public renderedFirstFrame(Landroid/view/Surface;)V
    .locals 2

    .line 179
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 180
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;Landroid/view/Surface;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public videoSizeChanged(IIIF)V
    .locals 7

    .line 168
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 169
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda4;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;IIIF)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
