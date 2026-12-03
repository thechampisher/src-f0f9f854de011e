.class public final Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;
.super Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;
.source "GunesVisionProEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GunesVisionProEngine;->createFastSdrMediaCodecVideoRenderer(Landroid/content/Context;Landroidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Factory;Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;JZLandroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;)Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Q\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001a\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u0002J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0014J\u001a\u0010\u0010\u001a\u00020\u00062\u0006\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u0014J\u001a\u0010\u0015\u001a\u00020\u00062\u0006\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0019H\u0016J\u0008\u0010\u001a\u001a\u00020\u0006H\u0014R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "com/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1",
        "Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;",
        "codecDecodedSize",
        "Landroidx/media3/common/VideoSize;",
        "lastReportedCustomSize",
        "dispatchSizeToExoPlayer",
        "",
        "size",
        "force",
        "",
        "createPlaybackVideoGraphWrapper",
        "Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper;",
        "ctx",
        "Landroid/content/Context;",
        "videoFrameReleaseControl",
        "Landroidx/media3/exoplayer/video/VideoFrameReleaseControl;",
        "onOutputFormatChanged",
        "format",
        "Landroidx/media3/common/Format;",
        "mediaFormat",
        "Landroid/media/MediaFormat;",
        "handleMessage",
        "messageType",
        "",
        "message",
        "",
        "onDisabled",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $eventHandler:Landroid/os/Handler;

.field final synthetic $eventListener:Landroidx/media3/exoplayer/video/VideoRendererEventListener;

.field private codecDecodedSize:Landroidx/media3/common/VideoSize;

.field private lastReportedCustomSize:Landroidx/media3/common/VideoSize;


# direct methods
.method public static synthetic $r8$lambda$66h5hODFiACXdIgreKrUVbHBsuo(Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/common/VideoSize;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->dispatchSizeToExoPlayer$lambda$0(Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/common/VideoSize;)V

    return-void
.end method

.method constructor <init>(Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;)V
    .locals 0

    iput-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->$eventHandler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->$eventListener:Landroidx/media3/exoplayer/video/VideoRendererEventListener;

    .line 429
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;-><init>(Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;)V

    .line 430
    sget-object p1, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    const-string p2, "UNKNOWN"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->codecDecodedSize:Landroidx/media3/common/VideoSize;

    .line 431
    sget-object p1, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->lastReportedCustomSize:Landroidx/media3/common/VideoSize;

    return-void
.end method

.method public static final synthetic access$getCodecDecodedSize$p(Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;)Landroidx/media3/common/VideoSize;
    .locals 0

    .line 429
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->codecDecodedSize:Landroidx/media3/common/VideoSize;

    return-object p0
.end method

.method private final dispatchSizeToExoPlayer(Landroidx/media3/common/VideoSize;Z)V
    .locals 2

    .line 434
    sget-object v0, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p1, Landroidx/media3/common/VideoSize;->width:I

    if-lez v0, :cond_2

    iget v0, p1, Landroidx/media3/common/VideoSize;->height:I

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    .line 435
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->lastReportedCustomSize:Landroidx/media3/common/VideoSize;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 436
    :cond_1
    iput-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->lastReportedCustomSize:Landroidx/media3/common/VideoSize;

    .line 437
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->$eventHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->$eventListener:Landroidx/media3/exoplayer/video/VideoRendererEventListener;

    new-instance v1, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/common/VideoSize;)V

    invoke-virtual {p2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic dispatchSizeToExoPlayer$default(Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;Landroidx/media3/common/VideoSize;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 433
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->dispatchSizeToExoPlayer(Landroidx/media3/common/VideoSize;Z)V

    return-void
.end method

.method private static final dispatchSizeToExoPlayer$lambda$0(Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/common/VideoSize;)V
    .locals 0

    .line 438
    invoke-interface {p0, p1}, Landroidx/media3/exoplayer/video/VideoRendererEventListener;->onVideoSizeChanged(Landroidx/media3/common/VideoSize;)V

    return-void
.end method


# virtual methods
.method protected createPlaybackVideoGraphWrapper(Landroid/content/Context;Landroidx/media3/exoplayer/video/VideoFrameReleaseControl;)Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper;
    .locals 4

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "videoFrameReleaseControl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 446
    new-instance v0, Landroidx/media3/effect/DefaultVideoFrameProcessor$Factory$Builder;

    invoke-direct {v0}, Landroidx/media3/effect/DefaultVideoFrameProcessor$Factory$Builder;-><init>()V

    const/4 v1, 0x1

    .line 447
    invoke-virtual {v0, v1}, Landroidx/media3/effect/DefaultVideoFrameProcessor$Factory$Builder;->setSdrWorkingColorSpace(I)Landroidx/media3/effect/DefaultVideoFrameProcessor$Factory$Builder;

    move-result-object v0

    .line 448
    invoke-virtual {v0}, Landroidx/media3/effect/DefaultVideoFrameProcessor$Factory$Builder;->build()Landroidx/media3/effect/DefaultVideoFrameProcessor$Factory;

    move-result-object v0

    const-string v2, "build(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 449
    new-instance v3, Landroidx/media3/effect/SingleInputVideoGraph$Factory;

    check-cast v0, Landroidx/media3/common/VideoFrameProcessor$Factory;

    invoke-direct {v3, v0}, Landroidx/media3/effect/SingleInputVideoGraph$Factory;-><init>(Landroidx/media3/common/VideoFrameProcessor$Factory;)V

    .line 450
    new-instance v0, Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Builder;

    invoke-direct {v0, p1, p2}, Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Builder;-><init>(Landroid/content/Context;Landroidx/media3/exoplayer/video/VideoFrameReleaseControl;)V

    .line 451
    check-cast v3, Landroidx/media3/common/VideoGraph$Factory;

    invoke-virtual {v0, v3}, Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Builder;->setVideoGraphFactory(Landroidx/media3/common/VideoGraph$Factory;)Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Builder;

    move-result-object p1

    .line 452
    invoke-virtual {p1, v1}, Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Builder;->setEnablePlaylistMode(Z)Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Builder;

    move-result-object p1

    .line 453
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->getClock()Landroidx/media3/common/util/Clock;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Builder;->setClock(Landroidx/media3/common/util/Clock;)Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Builder;

    move-result-object p1

    .line 454
    invoke-virtual {p1}, Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Builder;->build()Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper;

    move-result-object p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 456
    new-instance p2, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$createPlaybackVideoGraphWrapper$1$1;

    invoke-direct {p2, p0}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$createPlaybackVideoGraphWrapper$1$1;-><init>(Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;)V

    check-cast p2, Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Listener;

    invoke-virtual {p1, p2}, Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper;->addListener(Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Listener;)V

    return-object p1
.end method

.method public handleMessage(ILjava/lang/Object;)V
    .locals 1

    .line 476
    invoke-super {p0, p1, p2}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;->handleMessage(ILjava/lang/Object;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    if-eqz p2, :cond_1

    .line 478
    iget-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->codecDecodedSize:Landroidx/media3/common/VideoSize;

    sget-object p2, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->codecDecodedSize:Landroidx/media3/common/VideoSize;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->lastReportedCustomSize:Landroidx/media3/common/VideoSize;

    .line 479
    :goto_0
    sget-object p2, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 480
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->dispatchSizeToExoPlayer(Landroidx/media3/common/VideoSize;Z)V

    :cond_1
    return-void
.end method

.method protected onDisabled()V
    .locals 2

    .line 486
    sget-object v0, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    const-string v1, "UNKNOWN"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->codecDecodedSize:Landroidx/media3/common/VideoSize;

    .line 487
    sget-object v0, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->lastReportedCustomSize:Landroidx/media3/common/VideoSize;

    .line 488
    invoke-super {p0}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;->onDisabled()V

    return-void
.end method

.method protected onOutputFormatChanged(Landroidx/media3/common/Format;Landroid/media/MediaFormat;)V
    .locals 2

    const-string v0, "format"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 467
    invoke-super {p0, p1, p2}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;->onOutputFormatChanged(Landroidx/media3/common/Format;Landroid/media/MediaFormat;)V

    .line 468
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/GunesVisionProEngine;->computeCodecDecodedVideoSize$app_release(Landroidx/media3/common/Format;Landroid/media/MediaFormat;)Landroidx/media3/common/VideoSize;

    move-result-object p1

    .line 469
    sget-object p2, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 470
    iput-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->codecDecodedSize:Landroidx/media3/common/VideoSize;

    const/4 p2, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 471
    invoke-static {p0, p1, v1, p2, v0}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->dispatchSizeToExoPlayer$default(Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;Landroidx/media3/common/VideoSize;ZILjava/lang/Object;)V

    :cond_0
    return-void
.end method
