.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Z

.field public final synthetic f$2:I

.field public final synthetic f$3:Z

.field public final synthetic f$4:I

.field public final synthetic f$5:Z

.field public final synthetic f$6:Z


# direct methods
.method public synthetic constructor <init>(ZZIZIZZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$0:Z

    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$1:Z

    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$2:I

    iput-boolean p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$3:Z

    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$4:I

    iput-boolean p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$5:Z

    iput-boolean p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$6:Z

    return-void
.end method


# virtual methods
.method public final invokeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 8

    .line 0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$0:Z

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$1:Z

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$2:I

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$3:Z

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$4:I

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$5:Z

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;->f$6:Z

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->lambda$setPlayWhenReady$0(ZZIZIZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    return-void
.end method
