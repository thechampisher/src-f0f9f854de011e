.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;
.source "ExtractorMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListenerWrapper;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final DEFAULT_LOADING_CHECK_INTERVAL_BYTES:I = 0x100000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final progressiveMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;)V
    .locals 7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 257
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;-><init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;Ljava/lang/String;)V
    .locals 8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/high16 v7, 0x100000

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 280
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;-><init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;Ljava/lang/String;I)V
    .locals 8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 313
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;

    invoke-direct {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;-><init>()V

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p6

    move v6, p7

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;-><init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Ljava/lang/String;ILjava/lang/Object;)V

    if-eqz p5, :cond_0

    if-eqz p4, :cond_0

    .line 322
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListenerWrapper;

    invoke-direct {p1, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListenerWrapper;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;)V

    invoke-virtual {p0, p4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;->addEventListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    :cond_0
    return-void
.end method

.method private constructor <init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 9

    .line 333
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;-><init>()V

    .line 334
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;

    .line 339
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->getDummyDrmSessionManager()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    move-result-object v4

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move-object v6, p5

    move v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;-><init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Ljava/lang/String;ILjava/lang/Object;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;->progressiveMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Ljava/lang/String;ILjava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$1;)V
    .locals 0

    .line 39
    invoke-direct/range {p0 .. p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;-><init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 1

    .line 366
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;->progressiveMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    move-result-object p1

    return-object p1
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1

    .line 349
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;->progressiveMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->getTag()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic onChildSourceInfoRefreshed(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0

    .line 37
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;->onChildSourceInfoRefreshed(Ljava/lang/Void;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    return-void
.end method

.method protected onChildSourceInfoRefreshed(Ljava/lang/Void;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0

    .line 361
    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;->refreshSourceInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    return-void
.end method

.method protected prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 1

    .line 354
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    const/4 p1, 0x0

    .line 355
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;->progressiveMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;->prepareChildSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    return-void
.end method

.method public releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 1

    .line 371
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;->progressiveMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void
.end method
