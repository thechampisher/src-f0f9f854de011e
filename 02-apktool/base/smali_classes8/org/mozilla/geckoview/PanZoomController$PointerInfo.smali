.class Lorg/mozilla/geckoview/PanZoomController$PointerInfo;
.super Ljava/lang/Object;
.source "PanZoomController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PointerInfo"
.end annotation


# static fields
.field public static final RESERVED_MOUSE_POINTER_ID:I = 0x186a0


# instance fields
.field public buttonState:I

.field public orientation:I

.field public pointerId:I

.field public pressure:D

.field public source:I

.field public surfaceX:I

.field public surfaceY:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 675
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/PanZoomController-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;-><init>()V

    return-void
.end method


# virtual methods
.method public getCoords()Landroid/view/MotionEvent$PointerCoords;
    .locals 3

    .line 691
    new-instance v0, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v0}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 692
    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->orientation:I

    int-to-float v1, v1

    iput v1, v0, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    .line 693
    iget-wide v1, p0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pressure:D

    double-to-float v1, v1

    iput v1, v0, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    .line 694
    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->surfaceX:I

    int-to-float v1, v1

    iput v1, v0, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 695
    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->surfaceY:I

    int-to-float v1, v1

    iput v1, v0, Landroid/view/MotionEvent$PointerCoords;->y:F

    return-object v0
.end method
