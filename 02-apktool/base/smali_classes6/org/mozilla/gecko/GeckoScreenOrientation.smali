.class public Lorg/mozilla/gecko/GeckoScreenOrientation;
.super Ljava/lang/Object;
.source "GeckoScreenOrientation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;,
        Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;
    }
.end annotation


# static fields
.field private static final DEFAULT_ROTATION:I = 0x0

.field private static final LOGTAG:Ljava/lang/String; = "GeckoScreenOrientation"

.field private static sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;


# instance fields
.field private final mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;


# direct methods
.method static bridge synthetic -$$Nest$fgetmListeners(Lorg/mozilla/gecko/GeckoScreenOrientation;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    return-object p0
.end method

.method private constructor <init>()V
    .locals 1

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    .line 85
    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update()Z

    return-void
.end method

.method public static getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;
    .locals 1

    .line 77
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation;->sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;

    if-nez v0, :cond_0

    .line 78
    new-instance v0, Lorg/mozilla/gecko/GeckoScreenOrientation;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation;->sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;

    .line 80
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation;->sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;

    return-object v0
.end method

.method private getRotation()I
    .locals 1

    .line 259
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getRotation()I

    move-result v0

    return v0
.end method

.method private getScreenOrientation(II)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;
    .locals 1

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move p2, v0

    :goto_1
    if-ne p1, v0, :cond_3

    if-eqz p2, :cond_2

    .line 208
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 210
    :cond_2
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    :cond_3
    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    if-eqz p2, :cond_4

    .line 216
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 218
    :cond_4
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 220
    :cond_5
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->NONE:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1
.end method

.method private getScreenOrientation(Landroid/view/Display;)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;
    .locals 2

    .line 230
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getScreenSizeIgnoreOverride()Landroid/graphics/Rect;

    move-result-object v0

    .line 232
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-lt v1, v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 233
    :goto_0
    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation(II)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object p1

    return-object p1
.end method

.method private notifyListeners(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)V
    .locals 1

    .line 170
    new-instance v0, Lorg/mozilla/gecko/GeckoScreenOrientation$1;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation$1;-><init>(Lorg/mozilla/gecko/GeckoScreenOrientation;Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)V

    .line 180
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnUiThread()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 181
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 183
    :cond_0
    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public addListener(Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;)V
    .locals 1

    .line 90
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 91
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getAngle()S
    .locals 3

    .line 240
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getRotation()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    .line 250
    const-string v0, "GeckoScreenOrientation"

    const-string v2, "getAngle: unexpected rotation value"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    const/16 v0, 0x10e

    return v0

    :cond_1
    const/16 v0, 0xb4

    return v0

    :cond_2
    const/16 v0, 0x5a

    return v0

    :cond_3
    return v1
.end method

.method public getScreenOrientation()Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;
    .locals 1

    .line 191
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object v0
.end method

.method public removeListener(Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;)V
    .locals 1

    .line 96
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 97
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public update()Z
    .locals 2

    .line 107
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 111
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getScreenSizeIgnoreOverride()Landroid/graphics/Rect;

    move-result-object v0

    .line 113
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-lt v1, v0, :cond_1

    const/4 v0, 0x2

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 114
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getRotation()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation(II)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)Z

    move-result v0

    return v0
.end method

.method public update(I)Z
    .locals 1

    .line 135
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getRotation()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation(II)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)Z

    move-result p1

    return p1
.end method

.method public update(Landroid/view/Display;)Z
    .locals 0

    .line 124
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation(Landroid/view/Display;)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized update(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)Z
    .locals 3

    const-string/jumbo v0, "updating to new orientation "

    monitor-enter p0

    .line 148
    :try_start_0
    iget-short v1, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v2, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v2, v2, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 149
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 150
    :cond_0
    iget-short v1, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v2, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v2, v2, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr v1, v2

    if-eqz v1, :cond_1

    .line 151
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 152
    :cond_1
    iget-short v1, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v2, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v2, v2, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr v1, v2

    if-eqz v1, :cond_2

    .line 153
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 154
    :cond_2
    iget-short p1, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v1, v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr p1, v1

    if-eqz p1, :cond_3

    .line 155
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 157
    :cond_3
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    .line 159
    :goto_0
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v1, p1, :cond_4

    .line 160
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 162
    :cond_4
    :try_start_1
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    .line 163
    const-string p1, "GeckoScreenOrientation"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->notifyListeners(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)V

    .line 165
    invoke-static {}, Lorg/mozilla/gecko/ScreenManagerHelper;->refreshScreenInfo()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 166
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
