.class public final Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;
.super Ljava/lang/Object;
.source "SubtitleManager.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager;-><init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000A\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0016\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u0016J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH\u0016J \u0010\u000c\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0010\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0014H\u0016\u00a8\u0006\u0015"
    }
    d2 = {
        "com/gunes/tv/SubtitleManager$subtitleCueListener$1",
        "Landroidx/media3/common/Player$Listener;",
        "onCues",
        "",
        "cues",
        "",
        "Landroidx/media3/common/text/Cue;",
        "cueGroup",
        "Landroidx/media3/common/text/CueGroup;",
        "onIsPlayingChanged",
        "isPlaying",
        "",
        "onPositionDiscontinuity",
        "oldPosition",
        "Landroidx/media3/common/Player$PositionInfo;",
        "newPosition",
        "reason",
        "",
        "onPlaybackParametersChanged",
        "playbackParameters",
        "Landroidx/media3/common/PlaybackParameters;",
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
.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SubtitleManager;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCues(Landroidx/media3/common/text/CueGroup;)V
    .locals 2

    const-string v0, "cueGroup"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 234
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager;->access$getActiveExternalCues$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    .line 235
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object p1, p1, Landroidx/media3/common/text/CueGroup;->cues:Lcom/google/common/collect/ImmutableList;

    const-string v1, "cues"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/util/List;

    invoke-static {v0, p1}, Lcom/gunes/tv/SubtitleManager;->access$handlePlayerCues(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public onCues(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/text/Cue;",
            ">;)V"
        }
    .end annotation

    const-string v0, "cues"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager;->access$getActiveExternalCues$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    .line 229
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v0, p1}, Lcom/gunes/tv/SubtitleManager;->access$handlePlayerCues(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public onIsPlayingChanged(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 240
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getActiveExternalCues$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 241
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$startExternalCueTicker(Lcom/gunes/tv/SubtitleManager;)V

    return-void

    .line 242
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getActiveExternalCues$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 243
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager;->updateExternalCuesAtCurrentPosition()V

    :cond_1
    return-void
.end method

.method public onPlaybackParametersChanged(Landroidx/media3/common/PlaybackParameters;)V
    .locals 1

    const-string v0, "playbackParameters"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 258
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getActiveExternalCues$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 259
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager;->updateExternalCuesAtCurrentPosition()V

    .line 260
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getPlayer$p(Lcom/gunes/tv/SubtitleManager;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 261
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$startExternalCueTicker(Lcom/gunes/tv/SubtitleManager;)V

    :cond_0
    return-void
.end method

.method public onPositionDiscontinuity(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;I)V
    .locals 0

    const-string p3, "oldPosition"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "newPosition"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 252
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getActiveExternalCues$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 253
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager;->updateExternalCuesAtCurrentPosition()V

    :cond_0
    return-void
.end method
