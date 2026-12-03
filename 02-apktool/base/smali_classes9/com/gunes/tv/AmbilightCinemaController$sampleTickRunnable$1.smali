.class public final Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;
.super Ljava/lang/Object;
.source "AmbilightCinemaController.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AmbilightCinemaController;-><init>(Landroid/view/ViewGroup;Landroidx/media3/ui/PlayerView;)V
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
        "com/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1",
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
.field final synthetic this$0:Lcom/gunes/tv/AmbilightCinemaController;


# direct methods
.method constructor <init>(Lcom/gunes/tv/AmbilightCinemaController;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 159
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0}, Lcom/gunes/tv/AmbilightCinemaController;->access$isEnabled$p(Lcom/gunes/tv/AmbilightCinemaController;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0}, Lcom/gunes/tv/AmbilightCinemaController;->access$isResumed$p(Lcom/gunes/tv/AmbilightCinemaController;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 160
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0}, Lcom/gunes/tv/AmbilightCinemaController;->access$captureTinyEdgeSample(Lcom/gunes/tv/AmbilightCinemaController;)V

    .line 161
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0}, Lcom/gunes/tv/AmbilightCinemaController;->access$getMainHandler$p(Lcom/gunes/tv/AmbilightCinemaController;)Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x208

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method
