.class public Lorg/mozilla/gecko/GeckoScreenChangeListener;
.super Ljava/lang/Object;
.source "GeckoScreenChangeListener.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "ScreenChangeListener"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getDisplayManager()Landroid/hardware/display/DisplayManager;
    .locals 2

    .line 55
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "display"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    return-object v0
.end method


# virtual methods
.method public disable()V
    .locals 1

    .line 67
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenChangeListener;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 71
    :cond_0
    invoke-virtual {v0, p0}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    return-void
.end method

.method public enable()V
    .locals 2

    .line 59
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenChangeListener;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 63
    invoke-virtual {v0, p0, v1}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    return-void
.end method

.method public onDisplayAdded(I)V
    .locals 0

    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 2

    if-eqz p1, :cond_0

    goto :goto_0

    .line 40
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenChangeListener;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 45
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v1

    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update(Landroid/view/Display;)Z

    move-result p1

    if-eqz p1, :cond_2

    :goto_0
    return-void

    .line 50
    :cond_2
    invoke-static {}, Lorg/mozilla/gecko/ScreenManagerHelper;->refreshScreenInfo()V

    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    return-void
.end method
