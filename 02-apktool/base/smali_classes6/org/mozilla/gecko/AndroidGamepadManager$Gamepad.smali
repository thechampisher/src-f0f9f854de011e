.class Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;
.super Ljava/lang/Object;
.source "AndroidGamepadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/AndroidGamepadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Gamepad"
.end annotation


# instance fields
.field public axes:[F

.field public dpad:[Z

.field public handle:[B

.field public triggerAxes:[I

.field public triggers:[F


# direct methods
.method public constructor <init>([BI)V
    .locals 2

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput-object p1, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->handle:[B

    .line 106
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager$Axis;->values()[Lorg/mozilla/gecko/AndroidGamepadManager$Axis;

    move-result-object p1

    array-length p1, p1

    new-array p1, p1, [F

    iput-object p1, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->axes:[F

    const/4 p1, 0x4

    .line 107
    new-array p1, p1, [Z

    iput-object p1, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->dpad:[Z

    const/4 p1, 0x2

    .line 108
    new-array p1, p1, [F

    iput-object p1, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->triggers:[F

    .line 110
    invoke-static {p2}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object p1

    if-eqz p1, :cond_2

    const/16 p2, 0x11

    .line 114
    invoke-virtual {p1, p2}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    .line 115
    invoke-virtual {p1, v0}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 116
    filled-new-array {p2, v0}, [I

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->triggerAxes:[I

    return-void

    :cond_0
    const/16 p2, 0x17

    .line 117
    invoke-virtual {p1, p2}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    move-result-object v0

    if-eqz v0, :cond_1

    const/16 v0, 0x16

    .line 118
    invoke-virtual {p1, v0}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 119
    filled-new-array {p2, v0}, [I

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->triggerAxes:[I

    return-void

    :cond_1
    const/4 p1, 0x0

    .line 121
    iput-object p1, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->triggerAxes:[I

    :cond_2
    return-void
.end method
