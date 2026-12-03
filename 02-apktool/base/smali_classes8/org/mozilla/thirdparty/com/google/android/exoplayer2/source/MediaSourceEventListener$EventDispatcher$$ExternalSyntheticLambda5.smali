.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

.field public final synthetic f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;

.field public final synthetic f$2:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;

.field public final synthetic f$3:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher$$ExternalSyntheticLambda5;->f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;

    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher$$ExternalSyntheticLambda5;->f$2:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;

    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher$$ExternalSyntheticLambda5;->f$3:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher$$ExternalSyntheticLambda5;->f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher$$ExternalSyntheticLambda5;->f$2:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher$$ExternalSyntheticLambda5;->f$3:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->lambda$loadCompleted$3$org-mozilla-thirdparty-com-google-android-exoplayer2-source-MediaSourceEventListener$EventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V

    return-void
.end method
