.class public final Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;
.super Ljava/lang/Object;
.source "PlayerFragmentPlaybackState.kt"

# interfaces
.implements Lcom/google/android/gms/cast/framework/SessionManagerListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->setupCastPlayer(Lcom/gunes/tv/PlayerFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/cast/framework/SessionManagerListener<",
        "Lcom/google/android/gms/cast/framework/CastSession;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentPlaybackState.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentPlaybackState.kt\ncom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,278:1\n1#2:279\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0008*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0018\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00022\u0006\u0010\t\u001a\u00020\nH\u0016J\u0018\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00022\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0002H\u0016J\u0018\u0010\u000f\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00022\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u0010\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0002H\u0016J\u0018\u0010\u0011\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00022\u0006\u0010\t\u001a\u00020\nH\u0016J\u0018\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\nH\u0016\u00a8\u0006\u0015"
    }
    d2 = {
        "com/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1",
        "Lcom/google/android/gms/cast/framework/SessionManagerListener;",
        "Lcom/google/android/gms/cast/framework/CastSession;",
        "onSessionStarted",
        "",
        "session",
        "sessionId",
        "",
        "onSessionEnded",
        "error",
        "",
        "onSessionResumed",
        "wasSuspended",
        "",
        "onSessionStarting",
        "onSessionStartFailed",
        "onSessionEnding",
        "onSessionResuming",
        "onSessionResumeFailed",
        "onSessionSuspended",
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
.field final synthetic $cp:Landroidx/media3/cast/CastPlayer;

.field final synthetic $this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/cast/CastPlayer;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$cp:Landroidx/media3/cast/CastPlayer;

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSessionEnded(Lcom/google/android/gms/cast/framework/CastSession;I)V
    .locals 6

    const-string/jumbo p2, "session"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 229
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 230
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Cast session bitti, local player\'a d\u00c3\u00b6n\u00c3\u00bcl\u00c3\u00bcyor"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p2

    check-cast p2, Landroidx/media3/common/Player;

    invoke-virtual {p1, p2}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 232
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p2

    check-cast p2, Landroidx/media3/common/Player;

    invoke-virtual {p1, p2}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 233
    sget-object p1, Lcom/gunes/tv/PlayerService;->Companion:Lcom/gunes/tv/PlayerService$Companion;

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p2

    check-cast p2, Landroidx/media3/common/Player;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerService$Companion;->setPlayer(Landroidx/media3/common/Player;)V

    .line 234
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/PlayerFragmentSetupKt;->setupPlayer$default(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Landroid/net/Uri;Ljava/util/List;ILjava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onSessionEnded(Lcom/google/android/gms/cast/framework/Session;I)V
    .locals 0

    .line 207
    check-cast p1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->onSessionEnded(Lcom/google/android/gms/cast/framework/CastSession;I)V

    return-void
.end method

.method public onSessionEnding(Lcom/google/android/gms/cast/framework/CastSession;)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onSessionEnding(Lcom/google/android/gms/cast/framework/Session;)V
    .locals 0

    .line 207
    check-cast p1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->onSessionEnding(Lcom/google/android/gms/cast/framework/CastSession;)V

    return-void
.end method

.method public onSessionResumeFailed(Lcom/google/android/gms/cast/framework/CastSession;I)V
    .locals 0

    const-string/jumbo p2, "session"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onSessionResumeFailed(Lcom/google/android/gms/cast/framework/Session;I)V
    .locals 0

    .line 207
    check-cast p1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->onSessionResumeFailed(Lcom/google/android/gms/cast/framework/CastSession;I)V

    return-void
.end method

.method public onSessionResumed(Lcom/google/android/gms/cast/framework/CastSession;Z)V
    .locals 1

    const-string/jumbo p2, "session"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 238
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 239
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Cast session resumed"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$cp:Landroidx/media3/cast/CastPlayer;

    check-cast p2, Landroidx/media3/common/Player;

    invoke-virtual {p1, p2}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 241
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$cp:Landroidx/media3/cast/CastPlayer;

    check-cast p2, Landroidx/media3/common/Player;

    invoke-virtual {p1, p2}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 242
    sget-object p1, Lcom/gunes/tv/PlayerService;->Companion:Lcom/gunes/tv/PlayerService$Companion;

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$cp:Landroidx/media3/cast/CastPlayer;

    check-cast p2, Landroidx/media3/common/Player;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerService$Companion;->setPlayer(Landroidx/media3/common/Player;)V

    .line 243
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    const/4 p2, 0x1

    const/4 v0, 0x0

    invoke-static {p1, v0, p2, v0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->syncRemoteTrackSelectionParameters$default(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/TrackSelectionParameters;ILjava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onSessionResumed(Lcom/google/android/gms/cast/framework/Session;Z)V
    .locals 0

    .line 207
    check-cast p1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->onSessionResumed(Lcom/google/android/gms/cast/framework/CastSession;Z)V

    return-void
.end method

.method public onSessionResuming(Lcom/google/android/gms/cast/framework/CastSession;Ljava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "sessionId"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onSessionResuming(Lcom/google/android/gms/cast/framework/Session;Ljava/lang/String;)V
    .locals 0

    .line 207
    check-cast p1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->onSessionResuming(Lcom/google/android/gms/cast/framework/CastSession;Ljava/lang/String;)V

    return-void
.end method

.method public onSessionStartFailed(Lcom/google/android/gms/cast/framework/CastSession;I)V
    .locals 2

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 248
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cast session ba\u00c5\u0178lat\u00c4\u00b1lamad\u00c4\u00b1, hata: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bridge synthetic onSessionStartFailed(Lcom/google/android/gms/cast/framework/Session;I)V
    .locals 0

    .line 207
    check-cast p1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->onSessionStartFailed(Lcom/google/android/gms/cast/framework/CastSession;I)V

    return-void
.end method

.method public onSessionStarted(Lcom/google/android/gms/cast/framework/CastSession;Ljava/lang/String;)V
    .locals 4

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "sessionId"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 210
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cast session ba\u00c5\u0178lad\u00c4\u00b1: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->stop()V

    .line 212
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 213
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$cp:Landroidx/media3/cast/CastPlayer;

    check-cast p2, Landroidx/media3/common/Player;

    invoke-virtual {p1, p2}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 214
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$cp:Landroidx/media3/cast/CastPlayer;

    check-cast p2, Landroidx/media3/common/Player;

    invoke-virtual {p1, p2}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 215
    sget-object p1, Lcom/gunes/tv/PlayerService;->Companion:Lcom/gunes/tv/PlayerService$Companion;

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$cp:Landroidx/media3/cast/CastPlayer;

    check-cast p2, Landroidx/media3/common/Player;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerService$Companion;->setPlayer(Landroidx/media3/common/Player;)V

    .line 216
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-static {p1, p2, v0, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->syncRemoteTrackSelectionParameters$default(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/TrackSelectionParameters;ILjava/lang/Object;)V

    .line 217
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$cp:Landroidx/media3/cast/CastPlayer;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->$this_setupCastPlayer:Lcom/gunes/tv/PlayerFragment;

    .line 219
    invoke-static {p1}, Landroidx/media3/common/MediaItem;->fromUri(Ljava/lang/String;)Landroidx/media3/common/MediaItem;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/media3/common/MediaItem;->buildUpon()Landroidx/media3/common/MediaItem$Builder;

    move-result-object v3

    invoke-static {v2, p1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->determineMimeType(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroidx/media3/common/MediaItem$Builder;->setMimeType(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 218
    invoke-virtual {v1, p1, v0}, Landroidx/media3/cast/CastPlayer;->setMediaItems(Ljava/util/List;Z)V

    .line 222
    invoke-virtual {v1}, Landroidx/media3/cast/CastPlayer;->prepare()V

    .line 223
    invoke-static {v2, p2, v0, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->syncRemoteTrackSelectionParameters$default(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/common/TrackSelectionParameters;ILjava/lang/Object;)V

    .line 224
    invoke-virtual {v1, v0}, Landroidx/media3/cast/CastPlayer;->setPlayWhenReady(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onSessionStarted(Lcom/google/android/gms/cast/framework/Session;Ljava/lang/String;)V
    .locals 0

    .line 207
    check-cast p1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->onSessionStarted(Lcom/google/android/gms/cast/framework/CastSession;Ljava/lang/String;)V

    return-void
.end method

.method public onSessionStarting(Lcom/google/android/gms/cast/framework/CastSession;)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onSessionStarting(Lcom/google/android/gms/cast/framework/Session;)V
    .locals 0

    .line 207
    check-cast p1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->onSessionStarting(Lcom/google/android/gms/cast/framework/CastSession;)V

    return-void
.end method

.method public onSessionSuspended(Lcom/google/android/gms/cast/framework/CastSession;I)V
    .locals 0

    const-string/jumbo p2, "session"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onSessionSuspended(Lcom/google/android/gms/cast/framework/Session;I)V
    .locals 0

    .line 207
    check-cast p1, Lcom/google/android/gms/cast/framework/CastSession;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1;->onSessionSuspended(Lcom/google/android/gms/cast/framework/CastSession;I)V

    return-void
.end method
