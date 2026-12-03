.class public final Lcom/gunes/tv/YouTubePlayerFragment$pipControlReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source "YouTubePlayerFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/YouTubePlayerFragment;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/gunes/tv/YouTubePlayerFragment$pipControlReceiver$1",
        "Landroid/content/BroadcastReceiver;",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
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
.field final synthetic this$0:Lcom/gunes/tv/YouTubePlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/YouTubePlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$pipControlReceiver$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    .line 134
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 136
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string v0, "com.gunes.tv.action.YT_PIP_CONTROL"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 137
    :cond_1
    const-string p1, "control_type"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_4

    const/4 p2, 0x2

    if-eq p1, p2, :cond_3

    const/4 p2, 0x3

    if-eq p1, p2, :cond_2

    :goto_1
    return-void

    .line 140
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$pipControlReceiver$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$seekRelative(Lcom/gunes/tv/YouTubePlayerFragment;F)V

    return-void

    .line 139
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$pipControlReceiver$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    const/high16 p2, -0x3ee00000    # -10.0f

    invoke-static {p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->access$seekRelative(Lcom/gunes/tv/YouTubePlayerFragment;F)V

    return-void

    .line 138
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$pipControlReceiver$1;->this$0:Lcom/gunes/tv/YouTubePlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubePlayerFragment;->access$togglePlayPause(Lcom/gunes/tv/YouTubePlayerFragment;)V

    return-void
.end method
