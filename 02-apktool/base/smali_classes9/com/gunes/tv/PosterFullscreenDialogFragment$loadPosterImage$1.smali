.class public final Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;
.super Ljava/lang/Object;
.source "PosterFullscreenDialogFragment.kt"

# interfaces
.implements Lcom/bumptech/glide/request/RequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PosterFullscreenDialogFragment;->loadPosterImage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bumptech/glide/request/RequestListener<",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J2\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0004H\u0016J8\u0010\u000c\u001a\u00020\u00042\u0006\u0010\r\u001a\u00020\u00022\u0006\u0010\u0007\u001a\u00020\u00082\u000e\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010\n2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u000b\u001a\u00020\u0004H\u0016\u00a8\u0006\u0010"
    }
    d2 = {
        "com/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1",
        "Lcom/bumptech/glide/request/RequestListener;",
        "Landroid/graphics/drawable/Drawable;",
        "onLoadFailed",
        "",
        "e",
        "Lcom/bumptech/glide/load/engine/GlideException;",
        "model",
        "",
        "target",
        "Lcom/bumptech/glide/request/target/Target;",
        "isFirstResource",
        "onResourceReady",
        "resource",
        "dataSource",
        "Lcom/bumptech/glide/load/DataSource;",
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
.field final synthetic this$0:Lcom/gunes/tv/PosterFullscreenDialogFragment;


# direct methods
.method public static synthetic $r8$lambda$w_THSBToeBqPuYcepzfgppjKyQc(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;->onResourceReady$lambda$0(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;->this$0:Lcom/gunes/tv/PosterFullscreenDialogFragment;

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onResourceReady$lambda$0(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V
    .locals 0

    .line 138
    invoke-static {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->access$getBinding(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->ivFullscreenPoster:Lcom/gunes/tv/ZoomableImageView;

    invoke-virtual {p0}, Lcom/gunes/tv/ZoomableImageView;->initBaseMatrix()V

    return-void
.end method


# virtual methods
.method public onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Z)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/engine/GlideException;",
            "Ljava/lang/Object;",
            "Lcom/bumptech/glide/request/target/Target<",
            "Landroid/graphics/drawable/Drawable;",
            ">;Z)Z"
        }
    .end annotation

    const-string/jumbo p1, "target"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    iget-object p1, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;->this$0:Lcom/gunes/tv/PosterFullscreenDialogFragment;

    invoke-static {p1}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->access$get_binding$p(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 122
    iget-object p1, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;->this$0:Lcom/gunes/tv/PosterFullscreenDialogFragment;

    invoke-static {p1}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->access$getBinding(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->loadingIndicator:Landroid/widget/ProgressBar;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 123
    iget-object p1, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;->this$0:Lcom/gunes/tv/PosterFullscreenDialogFragment;

    invoke-static {p1}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->access$getBinding(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->ivFullscreenPoster:Lcom/gunes/tv/ZoomableImageView;

    sget p2, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ZoomableImageView;->setImageResource(I)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onResourceReady(Landroid/graphics/drawable/Drawable;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/load/DataSource;Z)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/drawable/Drawable;",
            "Ljava/lang/Object;",
            "Lcom/bumptech/glide/request/target/Target<",
            "Landroid/graphics/drawable/Drawable;",
            ">;",
            "Lcom/bumptech/glide/load/DataSource;",
            "Z)Z"
        }
    .end annotation

    const-string/jumbo p3, "resource"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "model"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "dataSource"

    invoke-static {p4, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 135
    iget-object p1, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;->this$0:Lcom/gunes/tv/PosterFullscreenDialogFragment;

    invoke-static {p1}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->access$get_binding$p(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 136
    iget-object p1, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;->this$0:Lcom/gunes/tv/PosterFullscreenDialogFragment;

    invoke-static {p1}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->access$getBinding(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->loadingIndicator:Landroid/widget/ProgressBar;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 137
    iget-object p1, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;->this$0:Lcom/gunes/tv/PosterFullscreenDialogFragment;

    invoke-static {p1}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->access$getBinding(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->ivFullscreenPoster:Lcom/gunes/tv/ZoomableImageView;

    iget-object p2, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;->this$0:Lcom/gunes/tv/PosterFullscreenDialogFragment;

    new-instance p3, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1$$ExternalSyntheticLambda0;

    invoke-direct {p3, p2}, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V

    invoke-virtual {p1, p3}, Lcom/gunes/tv/ZoomableImageView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/load/DataSource;Z)Z
    .locals 0

    .line 114
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual/range {p0 .. p5}, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;->onResourceReady(Landroid/graphics/drawable/Drawable;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/load/DataSource;Z)Z

    move-result p1

    return p1
.end method
