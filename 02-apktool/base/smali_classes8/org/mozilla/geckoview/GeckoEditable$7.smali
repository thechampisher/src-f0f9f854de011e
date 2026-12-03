.class Lorg/mozilla/geckoview/GeckoEditable$7;
.super Ljava/lang/Object;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$flags:I

.field final synthetic val$force:Z

.field final synthetic val$state:I


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;IZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2008
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iput p2, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$flags:I

    iput-boolean p3, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$force:Z

    iput p4, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$state:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 2012
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 2019
    :goto_0
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v3, v3, Lorg/mozilla/geckoview/GeckoEditable;->mSession:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/GeckoSession;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_2

    .line 2069
    :cond_1
    :goto_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    return-void

    .line 2025
    :cond_2
    :try_start_1
    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v4

    invoke-virtual {v4}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 2026
    invoke-virtual {v4}, Landroid/view/View;->hasFocus()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    move v4, v1

    goto :goto_3

    :cond_4
    :goto_2
    move v4, v2

    .line 2028
    :goto_3
    iget v5, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$flags:I

    and-int/lit8 v5, v5, 0x2

    if-eqz v5, :cond_5

    move v1, v2

    .line 2031
    :cond_5
    iget-boolean v5, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$force:Z

    if-nez v5, :cond_6

    if-nez v0, :cond_1

    if-eqz v4, :cond_1

    if-nez v1, :cond_6

    goto :goto_1

    .line 2045
    :cond_6
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$fgetmHideSoftInputTask(Lorg/mozilla/geckoview/GeckoEditable;)Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 2046
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$fgetmHideSoftInputTask(Lorg/mozilla/geckoview/GeckoEditable;)Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->cancel()V

    .line 2047
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$fputmHideSoftInputTask(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;)V

    .line 2050
    :cond_7
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$state:I

    if-nez v0, :cond_8

    .line 2051
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    invoke-direct {v1, v3}, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$fputmHideSoftInputTask(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;)V

    .line 2052
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$fgetmHideSoftInputTask(Lorg/mozilla/geckoview/GeckoEditable;)Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    move-result-object v0

    const-wide/16 v1, 0x64

    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThreadDelayed(Ljava/lang/Runnable;J)V

    goto :goto_1

    .line 2056
    :cond_8
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 2064
    const-string v1, "force"

    iget-boolean v4, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$force:Z

    xor-int/2addr v2, v4

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2065
    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v2, "GeckoView:ZoomToInput"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2067
    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    move-result-object v0

    invoke-interface {v0, v3}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->showSoftInput(Lorg/mozilla/geckoview/GeckoSession;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    .line 2069
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable;->mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 2070
    throw v0
.end method
