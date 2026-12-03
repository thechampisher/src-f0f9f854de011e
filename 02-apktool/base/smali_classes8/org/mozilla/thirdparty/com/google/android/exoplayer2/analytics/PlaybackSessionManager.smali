.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;
.super Ljava/lang/Object;
.source "PlaybackSessionManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;
    }
.end annotation


# virtual methods
.method public abstract belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z
.end method

.method public abstract getSessionForMediaPeriodId(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Ljava/lang/String;
.end method

.method public abstract handlePositionDiscontinuity(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
.end method

.method public abstract handleTimelineUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
.end method

.method public abstract setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;)V
.end method

.method public abstract updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
.end method
