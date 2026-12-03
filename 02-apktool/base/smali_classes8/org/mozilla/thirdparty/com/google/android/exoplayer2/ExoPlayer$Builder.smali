.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;
.super Ljava/lang/Object;
.source "ExoPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

.field private bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

.field private buildCalled:Z

.field private clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

.field private loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

.field private looper:Landroid/os/Looper;

.field private final renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

.field private trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

.field private useLazyPreparation:Z


# direct methods
.method public varargs constructor <init>(Landroid/content/Context;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V
    .locals 9

    .line 167
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    invoke-direct {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Landroid/content/Context;)V

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;

    invoke-direct {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;-><init>()V

    .line 171
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->getSingletonInstance(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    move-result-object v4

    .line 172
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getLooper()Landroid/os/Looper;

    move-result-object v5

    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    invoke-direct {v6, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    const/4 v7, 0x1

    sget-object v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    move-object v0, p0

    move-object v1, p2

    .line 167
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    return-void
.end method

.method public constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V
    .locals 1

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 203
    array-length v0, p1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 204
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 205
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    .line 206
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    .line 207
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    .line 208
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->looper:Landroid/os/Looper;

    .line 209
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    .line 210
    iput-boolean p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->useLazyPreparation:Z

    .line 211
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;
    .locals 9

    .line 318
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->buildCalled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 319
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->buildCalled:Z

    .line 320
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->looper:Landroid/os/Looper;

    invoke-direct/range {v2 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Landroid/os/Looper;)V

    return-object v2
.end method

.method public setAnalyticsCollector(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;
    .locals 1

    .line 275
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 276
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    return-object p0
.end method

.method public setBandwidthMeter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;
    .locals 1

    .line 248
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 249
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    return-object p0
.end method

.method public setClock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;
    .locals 1

    .line 307
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 308
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    return-object p0
.end method

.method public setLoadControl(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;
    .locals 1

    .line 235
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 236
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    return-object p0
.end method

.method public setLooper(Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;
    .locals 1

    .line 262
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 263
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->looper:Landroid/os/Looper;

    return-object p0
.end method

.method public setTrackSelector(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;
    .locals 1

    .line 222
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 223
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    return-object p0
.end method

.method public setUseLazyPreparation(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;
    .locals 1

    .line 292
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 293
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->useLazyPreparation:Z

    return-object p0
.end method
