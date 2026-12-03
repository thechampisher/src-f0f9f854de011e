.class Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;
.super Ljava/lang/Object;
.source "GeckoAppShell.java"

# interfaces
.implements Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoAppShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AndroidSScreenCompat"
.end annotation


# static fields
.field private static sWindowContext:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1531
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/GeckoAppShell-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;-><init>()V

    return-void
.end method

.method private static getWindowContext()Landroid/content/Context;
    .locals 4

    .line 1536
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->sWindowContext:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 1538
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "display"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    .line 1539
    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 1541
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 1542
    invoke-static {v1, v0, v2, v3}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->sWindowContext:Landroid/content/Context;

    .line 1544
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->sWindowContext:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method public getRotation()I
    .locals 2

    .line 1553
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->getWindowContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 1554
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    return v0
.end method

.method public getScreenSize()Landroid/graphics/Rect;
    .locals 2

    .line 1548
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->getWindowContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 1549
    invoke-static {v0}, Landroidx/core/content/ContextCompat$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-static {v0}, Landroidx/core/content/ContextCompat$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method
