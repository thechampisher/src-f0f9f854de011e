.class public final Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$createPlaybackVideoGraphWrapper$1$1;
.super Ljava/lang/Object;
.source "GunesVisionProEngine.kt"

# interfaces
.implements Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->createPlaybackVideoGraphWrapper(Landroid/content/Context;Landroidx/media3/exoplayer/video/VideoFrameReleaseControl;)Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$createPlaybackVideoGraphWrapper$1$1",
        "Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper$Listener;",
        "onVideoSizeChanged",
        "",
        "videoSize",
        "Landroidx/media3/common/VideoSize;",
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
.field final synthetic this$0:Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;


# direct methods
.method constructor <init>(Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$createPlaybackVideoGraphWrapper$1$1;->this$0:Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;

    .line 456
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroidx/media3/common/VideoSize;)V
    .locals 4

    const-string/jumbo v0, "videoSize"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 458
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$createPlaybackVideoGraphWrapper$1$1;->this$0:Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;

    invoke-static {v0}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->access$getCodecDecodedSize$p(Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;)Landroidx/media3/common/VideoSize;

    move-result-object v0

    sget-object v1, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 459
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$createPlaybackVideoGraphWrapper$1$1;->this$0:Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, p1, v3, v1, v2}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->dispatchSizeToExoPlayer$default(Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;Landroidx/media3/common/VideoSize;ZILjava/lang/Object;)V

    :cond_0
    return-void
.end method
