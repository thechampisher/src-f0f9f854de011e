.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListenerWrapper;
.super Ljava/lang/Object;
.source "SingleSampleMediaSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EventListenerWrapper"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListener;

.field private final eventSourceId:I


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListener;I)V
    .locals 0

    .line 355
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 356
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListener;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListenerWrapper;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListener;

    .line 357
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListenerWrapper;->eventSourceId:I

    return-void
.end method


# virtual methods
.method public onLoadError(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;Ljava/io/IOException;Z)V
    .locals 0

    .line 368
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListenerWrapper;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListener;

    iget p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListenerWrapper;->eventSourceId:I

    invoke-interface {p1, p2, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$EventListener;->onLoadError(ILjava/io/IOException;)V

    return-void
.end method
