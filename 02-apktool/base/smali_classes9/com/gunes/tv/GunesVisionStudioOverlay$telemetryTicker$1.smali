.class public final Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;
.super Ljava/lang/Object;
.source "GunesVisionStudioOverlay.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GunesVisionStudioOverlay;-><init>(Landroid/view/ViewGroup;Landroidx/media3/ui/PlayerView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AmbilightCinemaController;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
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
.field final synthetic this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;


# direct methods
.method constructor <init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 115
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$isDrawerOpen$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 118
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$refreshTelemetryAndBadges(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    .line 119
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;->this$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    invoke-static {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->access$getMainHandler$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
