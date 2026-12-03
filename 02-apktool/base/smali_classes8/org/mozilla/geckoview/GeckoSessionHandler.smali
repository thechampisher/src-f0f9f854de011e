.class abstract Lorg/mozilla/geckoview/GeckoSessionHandler;
.super Ljava/lang/Object;
.source "GeckoSessionHandler.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Delegate:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/mozilla/gecko/util/BundleEventListener;"
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoSessionHandler"


# instance fields
.field private mDelegate:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TDelegate;"
        }
    .end annotation
.end field

.field private final mEvents:[Ljava/lang/String;

.field private final mModuleName:Ljava/lang/String;

.field private mRegisteredListeners:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    new-array v0, v0, [Ljava/lang/String;

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iget v0, p2, Lorg/mozilla/geckoview/GeckoSession;->handlersCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p2, Lorg/mozilla/geckoview/GeckoSession;->handlersCount:I

    .line 37
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mModuleName:Ljava/lang/String;

    .line 38
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mEvents:[Ljava/lang/String;

    .line 41
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    invoke-virtual {p1, p0, p4}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getDelegate()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TDelegate;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mDelegate:Ljava/lang/Object;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mModuleName:Ljava/lang/String;

    return-object v0
.end method

.method protected handleDefaultMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    if-eqz p3, :cond_0

    .line 103
    const-string p1, "No delegate registered"

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method protected abstract handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDelegate;",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/EventCallback;",
            ")V"
        }
    .end annotation
.end method

.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 87
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mDelegate:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSessionHandler;->handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void

    .line 90
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSessionHandler;->handleDefaultMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public isEnabled()Z
    .locals 1

    .line 76
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mDelegate:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDelegate;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ")V"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mDelegate:Ljava/lang/Object;

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mDelegate:Ljava/lang/Object;

    .line 55
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mRegisteredListeners:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    .line 56
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mEvents:[Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 57
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mRegisteredListeners:Z

    .line 61
    :cond_1
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result p1

    if-nez p1, :cond_2

    :goto_0
    return-void

    .line 65
    :cond_2
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 66
    const-string v0, "module"

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionHandler;->mModuleName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    const-string v0, "enabled"

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->isEnabled()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 68
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p2

    const-string v0, "GeckoView:UpdateModuleState"

    invoke-virtual {p2, v0, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method
