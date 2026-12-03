.class abstract Lorg/mozilla/gecko/media/JellyBeanAsyncCodec$CancelableHandler;
.super Landroid/os/Handler;
.source "JellyBeanAsyncCodec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/JellyBeanAsyncCodec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "CancelableHandler"
.end annotation


# static fields
.field private static final MSG_CANCELLATION:I = 0x434e434c


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/JellyBeanAsyncCodec;


# direct methods
.method protected constructor <init>(Lorg/mozilla/gecko/media/JellyBeanAsyncCodec;Landroid/os/Looper;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lorg/mozilla/gecko/media/JellyBeanAsyncCodec$CancelableHandler;->this$0:Lorg/mozilla/gecko/media/JellyBeanAsyncCodec;

    .line 35
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method protected cancel()V
    .locals 1

    const/4 v0, 0x0

    .line 39
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/JellyBeanAsyncCodec$CancelableHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const v0, 0x434e434c

    .line 40
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/JellyBeanAsyncCodec$CancelableHandler;->sendEmptyMessage(I)Z

    .line 42
    monitor-enter p0

    .line 43
    :try_start_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public final handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 56
    monitor-enter p0

    .line 57
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/JellyBeanAsyncCodec$CancelableHandler;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/JellyBeanAsyncCodec$CancelableHandler;->handleMessageLocked(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x434e434c

    if-eq v0, v1, :cond_1

    .line 72
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    :cond_1
    return-void

    .line 58
    :cond_2
    :goto_0
    :try_start_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 60
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected abstract handleMessageLocked(Landroid/os/Message;)Z
.end method

.method protected isCanceled()Z
    .locals 1

    const v0, 0x434e434c

    .line 47
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/JellyBeanAsyncCodec$CancelableHandler;->hasMessages(I)Z

    move-result v0

    return v0
.end method
