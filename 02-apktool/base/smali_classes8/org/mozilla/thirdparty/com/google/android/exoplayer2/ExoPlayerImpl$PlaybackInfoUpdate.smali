.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;
.super Ljava/lang/Object;
.source "ExoPlayerImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PlaybackInfoUpdate"
.end annotation


# instance fields
.field private final isLoadingChanged:Z

.field private final isPlayingChanged:Z

.field private final listenerSnapshot:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;",
            ">;"
        }
    .end annotation
.end field

.field private final playWhenReady:Z

.field private final playbackErrorChanged:Z

.field private final playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

.field private final playbackStateChanged:Z

.field private final positionDiscontinuity:Z

.field private final positionDiscontinuityReason:I

.field private final seekProcessed:Z

.field private final timelineChangeReason:I

.field private final timelineChanged:Z

.field private final trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

.field private final trackSelectorResultChanged:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;ZIIZZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "ZIIZZZ)V"
        }
    .end annotation

    .line 779
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 780
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 781
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0, p3}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->listenerSnapshot:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 782
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    .line 783
    iput-boolean p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->positionDiscontinuity:Z

    .line 784
    iput p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->positionDiscontinuityReason:I

    .line 785
    iput p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->timelineChangeReason:I

    .line 786
    iput-boolean p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->seekProcessed:Z

    .line 787
    iput-boolean p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playWhenReady:Z

    .line 788
    iput-boolean p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->isPlayingChanged:Z

    .line 789
    iget p3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    iget p4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 p5, 0x1

    const/4 p6, 0x0

    if-eq p3, p4, :cond_0

    move p3, p5

    goto :goto_0

    :cond_0
    move p3, p6

    :goto_0
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackStateChanged:Z

    .line 790
    iget-object p3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    iget-object p4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    if-eq p3, p4, :cond_1

    iget-object p3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    if-eqz p3, :cond_1

    move p3, p5

    goto :goto_1

    :cond_1
    move p3, p6

    :goto_1
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackErrorChanged:Z

    .line 793
    iget-object p3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object p4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    if-eq p3, p4, :cond_2

    move p3, p5

    goto :goto_2

    :cond_2
    move p3, p6

    :goto_2
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->timelineChanged:Z

    .line 794
    iget-boolean p3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    iget-boolean p4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    if-eq p3, p4, :cond_3

    move p3, p5

    goto :goto_3

    :cond_3
    move p3, p6

    :goto_3
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->isLoadingChanged:Z

    .line 795
    iget-object p2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    if-eq p2, p1, :cond_4

    goto :goto_4

    :cond_4
    move p5, p6

    :goto_4
    iput-boolean p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->trackSelectorResultChanged:Z

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$org-mozilla-thirdparty-com-google-android-exoplayer2-ExoPlayerImpl$PlaybackInfoUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 2

    .line 804
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->timelineChangeReason:I

    invoke-interface {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;I)V

    return-void
.end method

.method synthetic lambda$run$1$org-mozilla-thirdparty-com-google-android-exoplayer2-ExoPlayerImpl$PlaybackInfoUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 1

    .line 809
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->positionDiscontinuityReason:I

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPositionDiscontinuity(I)V

    return-void
.end method

.method synthetic lambda$run$2$org-mozilla-thirdparty-com-google-android-exoplayer2-ExoPlayerImpl$PlaybackInfoUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 1

    .line 812
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPlayerError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)V

    return-void
.end method

.method synthetic lambda$run$3$org-mozilla-thirdparty-com-google-android-exoplayer2-ExoPlayerImpl$PlaybackInfoUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 2

    .line 819
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-interface {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onTracksChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V

    return-void
.end method

.method synthetic lambda$run$4$org-mozilla-thirdparty-com-google-android-exoplayer2-ExoPlayerImpl$PlaybackInfoUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 1

    .line 823
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onLoadingChanged(Z)V

    return-void
.end method

.method synthetic lambda$run$5$org-mozilla-thirdparty-com-google-android-exoplayer2-ExoPlayerImpl$PlaybackInfoUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 2

    .line 828
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playWhenReady:Z

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    invoke-interface {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPlayerStateChanged(ZI)V

    return-void
.end method

.method synthetic lambda$run$6$org-mozilla-thirdparty-com-google-android-exoplayer2-ExoPlayerImpl$PlaybackInfoUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 2

    .line 834
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onIsPlayingChanged(Z)V

    return-void
.end method

.method public run()V
    .locals 2

    .line 801
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->timelineChanged:Z

    if-nez v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->timelineChangeReason:I

    if-nez v0, :cond_1

    .line 802
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->listenerSnapshot:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;)V

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->access$000(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 806
    :cond_1
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->positionDiscontinuity:Z

    if-eqz v0, :cond_2

    .line 807
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->listenerSnapshot:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;)V

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->access$000(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 811
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackErrorChanged:Z

    if-eqz v0, :cond_3

    .line 812
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->listenerSnapshot:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;)V

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->access$000(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 814
    :cond_3
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->trackSelectorResultChanged:Z

    if-eqz v0, :cond_4

    .line 815
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->info:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;->onSelectionActivated(Ljava/lang/Object;)V

    .line 816
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->listenerSnapshot:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;)V

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->access$000(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 822
    :cond_4
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->isLoadingChanged:Z

    if-eqz v0, :cond_5

    .line 823
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->listenerSnapshot:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;)V

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->access$000(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 825
    :cond_5
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->playbackStateChanged:Z

    if-eqz v0, :cond_6

    .line 826
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->listenerSnapshot:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;)V

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->access$000(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 830
    :cond_6
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->isPlayingChanged:Z

    if-eqz v0, :cond_7

    .line 831
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->listenerSnapshot:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;)V

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->access$000(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 836
    :cond_7
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->seekProcessed:Z

    if-eqz v0, :cond_8

    .line 837
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;->listenerSnapshot:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate$$ExternalSyntheticLambda7;-><init>()V

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->access$000(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    :cond_8
    return-void
.end method
