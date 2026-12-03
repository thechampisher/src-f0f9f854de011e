.class public final Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;
.super Ljava/lang/Object;
.source "SeekThumbnailProvider.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SeekThumbnailProvider;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/datasource/DataSource$Factory;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00060\u0001j\u0002`\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0016\u00a8\u0006\u0005"
    }
    d2 = {
        "com/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1",
        "Ljava/lang/Runnable;",
        "Lkotlinx/coroutines/Runnable;",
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
.field final synthetic this$0:Lcom/gunes/tv/SeekThumbnailProvider;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 186
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$isLiveStream$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getCurrentMediaUrl$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x9c4

    .line 188
    :try_start_0
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$runBackgroundSpiderTick(Lcom/gunes/tv/SeekThumbnailProvider;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$isLiveStream$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getCurrentMediaUrl$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 191
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getMainHandler$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/os/Handler;

    move-result-object v2

    move-object v3, p0

    check-cast v3, Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_0
    move-exception v2

    .line 190
    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v3}, Lcom/gunes/tv/SeekThumbnailProvider;->access$isLiveStream$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v3}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getCurrentMediaUrl$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 191
    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v3}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getMainHandler$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/os/Handler;

    move-result-object v3

    move-object v4, p0

    check-cast v4, Ljava/lang/Runnable;

    invoke-virtual {v3, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    throw v2

    :cond_2
    :goto_0
    return-void
.end method
