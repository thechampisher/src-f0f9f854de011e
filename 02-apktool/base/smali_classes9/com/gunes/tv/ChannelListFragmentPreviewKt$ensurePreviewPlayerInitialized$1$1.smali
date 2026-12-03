.class public final Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;
.super Ljava/lang/Object;
.source "ChannelListFragmentPreview.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelListFragmentPreviewKt;->ensurePreviewPlayerInitialized(Lcom/gunes/tv/ChannelListFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1",
        "Landroidx/media3/common/Player$Listener;",
        "onPlaybackStateChanged",
        "",
        "state",
        "",
        "onPlayerError",
        "error",
        "Landroidx/media3/common/PlaybackException;",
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
.field final synthetic $this_apply:Landroidx/media3/exoplayer/ExoPlayer;

.field final synthetic $this_ensurePreviewPlayerInitialized:Lcom/gunes/tv/ChannelListFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/ChannelListFragment;Landroidx/media3/exoplayer/ExoPlayer;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_ensurePreviewPlayerInitialized:Lcom/gunes/tv/ChannelListFragment;

    iput-object p2, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_apply:Landroidx/media3/exoplayer/ExoPlayer;

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlaybackStateChanged(I)V
    .locals 3

    const/4 v0, 0x1

    const/16 v1, 0x8

    if-eq p1, v0, :cond_5

    const/4 v0, 0x2

    const/4 v2, 0x0

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 v0, 0x4

    if-eq p1, v0, :cond_5

    goto/16 :goto_0

    .line 253
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_ensurePreviewPlayerInitialized:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 254
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_ensurePreviewPlayerInitialized:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewBadgeLive:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 255
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_apply:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getVideoSize()Landroidx/media3/common/VideoSize;

    move-result-object p1

    iget p1, p1, Landroidx/media3/common/VideoSize;->height:I

    if-lez p1, :cond_3

    .line 257
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_ensurePreviewPlayerInitialized:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewStreamInfo:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "p \u00b7 CANLI"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 259
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_ensurePreviewPlayerInitialized:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewStreamInfo:Landroid/widget/TextView;

    if-eqz p1, :cond_6

    const-string v0, "CANLI"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 263
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_ensurePreviewPlayerInitialized:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_6

    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void

    .line 266
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_ensurePreviewPlayerInitialized:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_6

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_6
    :goto_0
    return-void
.end method

.method public onPlayerError(Landroidx/media3/common/PlaybackException;)V
    .locals 2

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 272
    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u00d6nizleme ak\u0131\u015f hatas\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ChannelPreview"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_ensurePreviewPlayerInitialized:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 274
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1;->$this_ensurePreviewPlayerInitialized:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewStreamInfo:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const-string v0, "T\u0131kla ve \u0130zle"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method
