.class public final Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;
.super Ljava/lang/Object;
.source "PlayerFragmentSetup.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentSetupKt;->setupPlayerListener(Lcom/gunes/tv/PlayerFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0018\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0005H\u0016\u00a8\u0006\n"
    }
    d2 = {
        "com/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3",
        "Landroidx/media3/common/Player$Listener;",
        "onPlaybackStateChanged",
        "",
        "playbackState",
        "",
        "onPlayWhenReadyChanged",
        "playWhenReady",
        "",
        "reason",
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
.field final synthetic $this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    .line 1023
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlayWhenReadyChanged(ZI)V
    .locals 0

    .line 1039
    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p2

    invoke-interface {p2, p1}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    return-void
.end method

.method public onPlaybackStateChanged(I)V
    .locals 5

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 1026
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentMp4Index$app_release()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerFragment;->getActiveAnimationFiles$app_release()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v0, v2

    invoke-virtual {p1, v0}, Lcom/gunes/tv/PlayerFragment;->setCurrentMp4Index$app_release(I)V

    .line 1027
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    .line 1029
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerFragment;->getActiveAnimationFiles$app_release()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->getCurrentMp4Index$app_release()I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "android.resource://"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1028
    invoke-static {v0}, Landroidx/media3/common/MediaItem;->fromUri(Landroid/net/Uri;)Landroidx/media3/common/MediaItem;

    move-result-object v0

    .line 1027
    invoke-interface {p1, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setMediaItem(Landroidx/media3/common/MediaItem;)V

    .line 1032
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->prepare()V

    .line 1033
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 1034
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$3;->$this_setupPlayerListener:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/Player;

    invoke-virtual {p1, v0}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    :cond_0
    return-void
.end method
