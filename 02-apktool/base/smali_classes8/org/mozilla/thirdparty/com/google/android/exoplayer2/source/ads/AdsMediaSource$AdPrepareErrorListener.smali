.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;
.super Ljava/lang/Object;
.source "AdsMediaSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod$PrepareErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AdPrepareErrorListener"
.end annotation


# instance fields
.field private final adGroupIndex:I

.field private final adIndexInAdGroup:I

.field private final adUri:Landroid/net/Uri;

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;Landroid/net/Uri;II)V
    .locals 0

    .line 416
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 417
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->adUri:Landroid/net/Uri;

    .line 418
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->adGroupIndex:I

    .line 419
    iput p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->adIndexInAdGroup:I

    return-void
.end method


# virtual methods
.method synthetic lambda$onPrepareError$0$org-mozilla-thirdparty-com-google-android-exoplayer2-source-ads-AdsMediaSource$AdPrepareErrorListener(Ljava/io/IOException;)V
    .locals 3

    .line 436
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->adGroupIndex:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->adIndexInAdGroup:I

    invoke-interface {v0, v1, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;->handlePrepareError(IILjava/io/IOException;)V

    return-void
.end method

.method public onPrepareError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Ljava/io/IOException;)V
    .locals 14

    .line 424
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v1

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->adUri:Landroid/net/Uri;

    invoke-direct {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;)V

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->adUri:Landroid/net/Uri;

    .line 428
    sget-object v4, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 433
    invoke-static/range {p2 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdLoadException;->createForAd(Ljava/lang/Exception;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdLoadException;

    move-result-object v12

    const/4 v13, 0x1

    const/4 v5, 0x6

    const-wide/16 v6, -0x1

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    .line 425
    invoke-virtual/range {v1 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IJJJLjava/io/IOException;Z)V

    .line 435
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener$$ExternalSyntheticLambda0;

    move-object/from16 v1, p2

    invoke-direct {v0, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;Ljava/io/IOException;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
