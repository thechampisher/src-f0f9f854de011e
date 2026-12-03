.class public final Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;
.super Ljava/lang/Object;
.source "IframeVideoExtractor.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/IframeVideoExtractor;->startFunMessages$app_release()V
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
        "com/gunes/tv/IframeVideoExtractor$startFunMessages$1",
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
.field final synthetic this$0:Lcom/gunes/tv/IframeVideoExtractor;


# direct methods
.method constructor <init>(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    .line 410
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 412
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor;->isExtracted$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 413
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor;->getFunLoadingMessages$app_release()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getFunMessageIndex$app_release()I

    move-result v1

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor;->getFunLoadingMessages$app_release()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 414
    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor;->getProgressCallback$app_release()Lkotlin/jvm/functions/Function1;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor;->getFunMessageIndex$app_release()I

    move-result v0

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lcom/gunes/tv/IframeVideoExtractor;->setFunMessageIndex$app_release(I)V

    .line 416
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor$startFunMessages$1;->this$0:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor;->getMainHandler$app_release()Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
