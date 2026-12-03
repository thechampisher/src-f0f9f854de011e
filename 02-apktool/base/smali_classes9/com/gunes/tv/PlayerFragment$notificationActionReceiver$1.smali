.class public final Lcom/gunes/tv/PlayerFragment$notificationActionReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source "PlayerFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragment;-><init>()V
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
        "com/gunes/tv/PlayerFragment$notificationActionReceiver$1",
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
.field final synthetic this$0:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$notificationActionReceiver$1;->this$0:Lcom/gunes/tv/PlayerFragment;

    .line 733
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    .line 737
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, p1

    :goto_0
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x588e00b0

    const/4 v2, 0x3

    const-string v3, "live"

    const/4 v4, 0x0

    if-eq v0, v1, :cond_3

    const v1, -0x588ce970

    if-eq v0, v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v0, "com.gunes.tv.BROADCAST_PREV"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_1

    .line 741
    :cond_2
    iget-object p2, p0, Lcom/gunes/tv/PlayerFragment$notificationActionReceiver$1;->this$0:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragment$notificationActionReceiver$1;->this$0:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p2, v4, v4, v2, p1}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->playPreviousChannel$default(Lcom/gunes/tv/PlayerFragment;ZZILjava/lang/Object;)V

    return-void

    .line 737
    :cond_3
    const-string v0, "com.gunes.tv.BROADCAST_NEXT"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    goto :goto_1

    .line 739
    :cond_4
    iget-object p2, p0, Lcom/gunes/tv/PlayerFragment$notificationActionReceiver$1;->this$0:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    iget-object p2, p0, Lcom/gunes/tv/PlayerFragment$notificationActionReceiver$1;->this$0:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p2, v4, v4, v2, p1}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->playNextChannel$default(Lcom/gunes/tv/PlayerFragment;ZZILjava/lang/Object;)V

    :cond_5
    :goto_1
    return-void
.end method
