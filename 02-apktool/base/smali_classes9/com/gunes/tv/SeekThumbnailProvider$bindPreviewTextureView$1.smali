.class public final Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;
.super Ljava/lang/Object;
.source "SeekThumbnailProvider.kt"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SeekThumbnailProvider;->bindPreviewTextureView(Landroid/view/TextureView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016J \u0010\t\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u000c\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\r"
    }
    d2 = {
        "com/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1",
        "Landroid/view/TextureView$SurfaceTextureListener;",
        "onSurfaceTextureAvailable",
        "",
        "surface",
        "Landroid/graphics/SurfaceTexture;",
        "width",
        "",
        "height",
        "onSurfaceTextureSizeChanged",
        "onSurfaceTextureDestroyed",
        "",
        "onSurfaceTextureUpdated",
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
.field final synthetic $textureView:Landroid/view/TextureView;

.field final synthetic this$0:Lcom/gunes/tv/SeekThumbnailProvider;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/view/TextureView;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->$textureView:Landroid/view/TextureView;

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    const-string/jumbo p2, "surface"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 269
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getPreviewPlayer$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->$textureView:Landroid/view/TextureView;

    invoke-interface {p1, p2}, Landroidx/media3/exoplayer/ExoPlayer;->setVideoTextureView(Landroid/view/TextureView;)V

    .line 270
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 271
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getMainHandler$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getCaptureFrameRunnable$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 1

    const-string/jumbo v0, "surface"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    const-string/jumbo p2, "surface"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    const-string/jumbo v0, "surface"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 283
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getHasCurrentSeekDispatchedFrame$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 284
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getMainHandler$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getCaptureFrameRunnable$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 285
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$captureCurrentExtractorFrame(Lcom/gunes/tv/SeekThumbnailProvider;)V

    :cond_0
    return-void
.end method
