.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListenerWrapper;
.super Ljava/lang/Object;
.source "ExtractorMediaSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EventListenerWrapper"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;)V
    .locals 0

    .line 379
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 380
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListenerWrapper;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;

    return-void
.end method


# virtual methods
.method public onLoadError(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;Ljava/io/IOException;Z)V
    .locals 0

    .line 391
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListenerWrapper;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;

    invoke-interface {p1, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;->onLoadError(Ljava/io/IOException;)V

    return-void
.end method
