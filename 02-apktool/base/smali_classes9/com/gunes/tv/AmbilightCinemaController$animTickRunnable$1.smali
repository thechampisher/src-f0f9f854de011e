.class public final Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;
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
        "com/gunes/tv/AmbilightCinemaController$animTickRunnable$1",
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

    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 168
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0}, Lcom/gunes/tv/AmbilightCinemaController;->access$isEnabled$p(Lcom/gunes/tv/AmbilightCinemaController;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0}, Lcom/gunes/tv/AmbilightCinemaController;->access$isResumed$p(Lcom/gunes/tv/AmbilightCinemaController;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 169
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0}, Lcom/gunes/tv/AmbilightCinemaController;->access$getHasRenderedInitialGlow$p(Lcom/gunes/tv/AmbilightCinemaController;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_3

    .line 171
    iget-object v3, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v3}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentR$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v3

    aget v3, v3, v2

    iget-object v4, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v4}, Lcom/gunes/tv/AmbilightCinemaController;->access$getTargetR$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v4

    aget v4, v4, v2

    iget-object v5, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v5}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentR$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v5

    aget v5, v5, v2

    sub-float/2addr v4, v5

    const v5, 0x3e23d70a    # 0.16f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 172
    iget-object v4, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v4}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentG$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v4

    aget v4, v4, v2

    iget-object v6, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v6}, Lcom/gunes/tv/AmbilightCinemaController;->access$getTargetG$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v6

    aget v6, v6, v2

    iget-object v7, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v7}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentG$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v7

    aget v7, v7, v2

    sub-float/2addr v6, v7

    mul-float/2addr v6, v5

    add-float/2addr v4, v6

    .line 173
    iget-object v6, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v6}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentB$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v6

    aget v6, v6, v2

    iget-object v7, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v7}, Lcom/gunes/tv/AmbilightCinemaController;->access$getTargetB$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v7

    aget v7, v7, v2

    iget-object v8, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v8}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentB$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v8

    aget v8, v8, v2

    sub-float/2addr v7, v8

    mul-float/2addr v7, v5

    add-float/2addr v6, v7

    .line 174
    iget-object v5, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v5}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentR$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v5

    aget v5, v5, v2

    sub-float v5, v3, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v7, 0x3f400000    # 0.75f

    cmpl-float v5, v5, v7

    if-gtz v5, :cond_1

    .line 175
    iget-object v5, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v5}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentG$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v5

    aget v5, v5, v2

    sub-float v5, v4, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v5, v5, v7

    if-gtz v5, :cond_1

    .line 176
    iget-object v5, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v5}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentB$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v5

    aget v5, v5, v2

    sub-float v5, v6, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v5, v5, v7

    if-lez v5, :cond_2

    :cond_1
    move v0, v1

    .line 180
    :cond_2
    iget-object v5, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v5}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentR$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v5

    aput v3, v5, v2

    .line 181
    iget-object v3, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v3}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentG$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v3

    aput v4, v3, v2

    .line 182
    iget-object v3, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v3}, Lcom/gunes/tv/AmbilightCinemaController;->access$getCurrentB$p(Lcom/gunes/tv/AmbilightCinemaController;)[F

    move-result-object v3

    aput v6, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_3
    if-eqz v0, :cond_4

    .line 185
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0, v1}, Lcom/gunes/tv/AmbilightCinemaController;->access$setHasRenderedInitialGlow$p(Lcom/gunes/tv/AmbilightCinemaController;Z)V

    .line 186
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0}, Lcom/gunes/tv/AmbilightCinemaController;->access$updateTiny4x4GlowGrid(Lcom/gunes/tv/AmbilightCinemaController;)V

    .line 187
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0}, Lcom/gunes/tv/AmbilightCinemaController;->access$getGlowView$p(Lcom/gunes/tv/AmbilightCinemaController;)Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;->invalidate()V

    .line 189
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;->this$0:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0}, Lcom/gunes/tv/AmbilightCinemaController;->access$getMainHandler$p(Lcom/gunes/tv/AmbilightCinemaController;)Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x42

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    :goto_1
    return-void
.end method
