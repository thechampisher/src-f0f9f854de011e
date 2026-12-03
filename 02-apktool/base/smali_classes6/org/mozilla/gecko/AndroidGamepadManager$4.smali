.class Lorg/mozilla/gecko/AndroidGamepadManager$4;
.super Ljava/lang/Object;
.source "AndroidGamepadManager.java"

# interfaces
.implements Landroid/hardware/input/InputManager$InputDeviceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/AndroidGamepadManager;->addDeviceListener(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInputDeviceAdded(I)V
    .locals 2

    .line 381
    invoke-static {p1}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 385
    :cond_0
    invoke-virtual {p1}, Landroid/view/InputDevice;->getSources()I

    move-result v0

    const/16 v1, 0x401

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_1

    .line 386
    invoke-static {p1}, Lorg/mozilla/gecko/AndroidGamepadManager;->-$$Nest$smaddGamepad(Landroid/view/InputDevice;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onInputDeviceChanged(I)V
    .locals 0

    return-void
.end method

.method public onInputDeviceRemoved(I)V
    .locals 1

    .line 392
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager;->-$$Nest$sfgetsPendingGamepads()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 395
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager;->-$$Nest$sfgetsPendingGamepads()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    return-void

    .line 398
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager;->-$$Nest$sfgetsGamepads()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 399
    invoke-static {p1}, Lorg/mozilla/gecko/AndroidGamepadManager;->-$$Nest$smremoveGamepad(I)V

    :cond_1
    return-void
.end method
