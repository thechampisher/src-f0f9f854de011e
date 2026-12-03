.class public final synthetic Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/exoplayer/video/VideoRendererEventListener;

.field public final synthetic f$1:Landroidx/media3/common/VideoSize;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/common/VideoSize;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/exoplayer/video/VideoRendererEventListener;

    iput-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/common/VideoSize;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/exoplayer/video/VideoRendererEventListener;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/common/VideoSize;

    invoke-static {v0, v1}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;->$r8$lambda$66h5hODFiACXdIgreKrUVbHBsuo(Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/common/VideoSize;)V

    return-void
.end method
