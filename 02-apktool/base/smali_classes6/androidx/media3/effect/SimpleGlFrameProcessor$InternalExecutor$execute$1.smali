.class public final Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$execute$1;
.super Ljava/lang/Object;
.source "SimpleGlFrameProcessor.kt"

# interfaces
.implements Lcom/google/common/util/concurrent/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;->execute(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/common/util/concurrent/FutureCallback<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0003\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0002H\u0016J\u0010\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "androidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$execute$1",
        "Lcom/google/common/util/concurrent/FutureCallback;",
        "",
        "onSuccess",
        "",
        "result",
        "onFailure",
        "t",
        "",
        "lib-effect"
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
.field final synthetic this$0:Landroidx/media3/effect/SimpleGlFrameProcessor;


# direct methods
.method constructor <init>(Landroidx/media3/effect/SimpleGlFrameProcessor;)V
    .locals 0

    iput-object p1, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$execute$1;->this$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

    .line 593
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .locals 2

    const-string/jumbo v0, "t"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 597
    iget-object v0, p0, Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor$execute$1;->this$0:Landroidx/media3/effect/SimpleGlFrameProcessor;

    invoke-static {v0}, Landroidx/media3/effect/SimpleGlFrameProcessor;->access$getListener$p(Landroidx/media3/effect/SimpleGlFrameProcessor;)Landroidx/media3/common/video/FrameProcessor$Listener;

    move-result-object v0

    new-instance v1, Landroidx/media3/common/VideoFrameProcessingException;

    invoke-direct {v1, p1}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {v0, v1}, Landroidx/media3/common/video/FrameProcessor$Listener;->onError(Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method
