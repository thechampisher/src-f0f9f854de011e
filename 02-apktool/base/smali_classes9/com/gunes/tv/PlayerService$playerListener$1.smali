.class public final Lcom/gunes/tv/PlayerService$playerListener$1;
.super Ljava/lang/Object;
.source "PlayerService.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/gunes/tv/PlayerService$playerListener$1",
        "Landroidx/media3/common/Player$Listener;",
        "onPlaybackStateChanged",
        "",
        "playbackState",
        "",
        "onIsPlayingChanged",
        "isPlaying",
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
.field final synthetic this$0:Lcom/gunes/tv/PlayerService;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerService;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerService$playerListener$1;->this$0:Lcom/gunes/tv/PlayerService;

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIsPlayingChanged(Z)V
    .locals 3

    .line 131
    iget-object p1, p0, Lcom/gunes/tv/PlayerService$playerListener$1;->this$0:Lcom/gunes/tv/PlayerService;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/gunes/tv/PlayerService;->updateNotificationState$default(Lcom/gunes/tv/PlayerService;ZILjava/lang/Object;)V

    return-void
.end method

.method public onPlaybackStateChanged(I)V
    .locals 3

    .line 127
    iget-object p1, p0, Lcom/gunes/tv/PlayerService$playerListener$1;->this$0:Lcom/gunes/tv/PlayerService;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/gunes/tv/PlayerService;->updateNotificationState$default(Lcom/gunes/tv/PlayerService;ZILjava/lang/Object;)V

    return-void
.end method

.method public onPlayerError(Landroidx/media3/common/PlaybackException;)V
    .locals 3

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 135
    iget-object p1, p0, Lcom/gunes/tv/PlayerService$playerListener$1;->this$0:Lcom/gunes/tv/PlayerService;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/gunes/tv/PlayerService;->updateNotificationState$default(Lcom/gunes/tv/PlayerService;ZILjava/lang/Object;)V

    return-void
.end method
