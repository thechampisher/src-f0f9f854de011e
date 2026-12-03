.class public final Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;
.super Ljava/lang/Object;
.source "PlayerService.kt"

# interfaces
.implements Landroidx/media3/session/MediaSession$Callback;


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
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016\u00a8\u0006\n"
    }
    d2 = {
        "com/gunes/tv/PlayerService$mediaSessionCallback$1",
        "Landroidx/media3/session/MediaSession$Callback;",
        "onMediaButtonEvent",
        "",
        "session",
        "Landroidx/media3/session/MediaSession;",
        "controllerInfo",
        "Landroidx/media3/session/MediaSession$ControllerInfo;",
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
.field final synthetic this$0:Lcom/gunes/tv/PlayerService;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerService;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;->this$0:Lcom/gunes/tv/PlayerService;

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMediaButtonEvent(Landroidx/media3/session/MediaSession;Landroidx/media3/session/MediaSession$ControllerInfo;Landroid/content/Intent;)Z
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "controllerInfo"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "intent"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    invoke-virtual {p3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.MEDIA_BUTTON"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    return p2

    .line 148
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;->this$0:Lcom/gunes/tv/PlayerService;

    invoke-static {p1, p3}, Lcom/gunes/tv/PlayerService;->access$getKeyEventExtra(Lcom/gunes/tv/PlayerService;Landroid/content/Intent;)Landroid/view/KeyEvent;

    move-result-object p1

    if-nez p1, :cond_1

    return p2

    .line 149
    :cond_1
    iget-object p3, p0, Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;->this$0:Lcom/gunes/tv/PlayerService;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {p3, v0}, Lcom/gunes/tv/PlayerService;->access$isChannelNavigationKey(Lcom/gunes/tv/PlayerService;I)Z

    move-result p3

    if-nez p3, :cond_2

    return p2

    .line 151
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-nez p2, :cond_3

    .line 152
    iget-object p2, p0, Lcom/gunes/tv/PlayerService$mediaSessionCallback$1;->this$0:Lcom/gunes/tv/PlayerService;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-static {p2, p1}, Lcom/gunes/tv/PlayerService;->access$dispatchChannelNavigationForKey(Lcom/gunes/tv/PlayerService;I)V

    :cond_3
    const/4 p1, 0x1

    return p1
.end method
