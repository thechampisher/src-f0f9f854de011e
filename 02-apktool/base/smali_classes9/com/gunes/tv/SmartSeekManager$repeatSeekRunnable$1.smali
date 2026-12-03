.class public final Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;
.super Ljava/lang/Object;
.source "SmartSeekManager.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SmartSeekManager;-><init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/SeekThumbnailProvider;)V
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
        "com/gunes/tv/SmartSeekManager$repeatSeekRunnable$1",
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
.field final synthetic this$0:Lcom/gunes/tv/SmartSeekManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 128
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v0}, Lcom/gunes/tv/SmartSeekManager;->access$isKeyHeld$p(Lcom/gunes/tv/SmartSeekManager;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 130
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v2}, Lcom/gunes/tv/SmartSeekManager;->access$getSeekKeyDownTime$p(Lcom/gunes/tv/SmartSeekManager;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 131
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v2, v0, v1}, Lcom/gunes/tv/SmartSeekManager;->access$calculateSeekStep(Lcom/gunes/tv/SmartSeekManager;J)I

    move-result v2

    .line 133
    iget-object v3, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v3}, Lcom/gunes/tv/SmartSeekManager;->access$getCurrentSeekStep$p(Lcom/gunes/tv/SmartSeekManager;)I

    move-result v3

    if-eq v2, v3, :cond_1

    .line 134
    iget-object v3, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v3, v2}, Lcom/gunes/tv/SmartSeekManager;->access$setCurrentSeekStep$p(Lcom/gunes/tv/SmartSeekManager;I)V

    .line 135
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v2}, Lcom/gunes/tv/SmartSeekManager;->access$animateStepChange(Lcom/gunes/tv/SmartSeekManager;)V

    .line 136
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v2}, Lcom/gunes/tv/SmartSeekManager;->access$getCurrentSeekStep$p(Lcom/gunes/tv/SmartSeekManager;)I

    move-result v2

    invoke-static {}, Lcom/gunes/tv/SmartSeekManager;->access$getSEEK_STEPS_MS$cp()[J

    move-result-object v3

    iget-object v4, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v4}, Lcom/gunes/tv/SmartSeekManager;->access$getCurrentSeekStep$p(Lcom/gunes/tv/SmartSeekManager;)I

    move-result v4

    aget-wide v4, v3, v4

    const/16 v3, 0x3e8

    int-to-long v6, v3

    div-long/2addr v4, v6

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Kademe \u2192 "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "sn) ["

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms]"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmartSeekDebug"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    :cond_1
    invoke-static {}, Lcom/gunes/tv/SmartSeekManager;->access$getSEEK_STEPS_MS$cp()[J

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v1}, Lcom/gunes/tv/SmartSeekManager;->access$getCurrentSeekStep$p(Lcom/gunes/tv/SmartSeekManager;)I

    move-result v1

    aget-wide v1, v0, v1

    .line 140
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v0}, Lcom/gunes/tv/SmartSeekManager;->access$getSeekDirection$p(Lcom/gunes/tv/SmartSeekManager;)I

    move-result v3

    int-to-long v3, v3

    mul-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/SmartSeekManager;->access$accumulateSeek(Lcom/gunes/tv/SmartSeekManager;J)V

    .line 142
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;->this$0:Lcom/gunes/tv/SmartSeekManager;

    invoke-static {v0}, Lcom/gunes/tv/SmartSeekManager;->access$getHandler$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x104

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
