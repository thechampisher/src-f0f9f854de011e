.class final Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;
.super Ljava/lang/Object;
.source "GeckoRuntime.java"

# interfaces
.implements Landroidx/lifecycle/LifecycleObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LifecycleListener"
.end annotation


# instance fields
.field private mPaused:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 149
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    return-void
.end method

.method static synthetic lambda$onResume$0()V
    .locals 1

    .line 193
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/Clipboard;->updateSequenceNumber(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method onCreate()V
    .locals 2
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 155
    const-string v0, "GeckoRuntime"

    const-string v1, "Lifecycle: onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method onPause()V
    .locals 2
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_PAUSE:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 199
    const-string v0, "GeckoRuntime"

    const-string v1, "Lifecycle: onPause"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 200
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    .line 202
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->pauseLocation()V

    .line 204
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->stop()V

    .line 205
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->onPause()V

    .line 206
    invoke-static {}, Lorg/mozilla/gecko/Clipboard;->onPause()V

    return-void
.end method

.method onResume()V
    .locals 3
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_RESUME:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 165
    const-string v0, "GeckoRuntime"

    const-string v1, "Lifecycle: onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    if-eqz v0, :cond_0

    .line 169
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->onResume()V

    goto :goto_0

    .line 175
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:InitialForeground"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    :goto_0
    const/4 v0, 0x0

    .line 177
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    .line 179
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->resumeLocation()V

    .line 182
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object v0

    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/GeckoNetworkManager;->start(Landroid/content/Context;)V

    .line 186
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 185
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoAppShell;->setIs24HourFormat(Ljava/lang/Boolean;)V

    .line 191
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method onStart()V
    .locals 2
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_START:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 160
    const-string v0, "GeckoRuntime"

    const-string v1, "Lifecycle: onStart"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
