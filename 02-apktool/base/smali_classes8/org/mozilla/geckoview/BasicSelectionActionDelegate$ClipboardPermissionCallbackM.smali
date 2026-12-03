.class Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;
.super Landroid/view/ActionMode$Callback2;
.source "BasicSelectionActionDelegate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/BasicSelectionActionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClipboardPermissionCallbackM"
.end annotation


# instance fields
.field private final mPoint:Landroid/graphics/Point;

.field private mResult:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation
.end field

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field final synthetic this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/GeckoSession;Landroid/graphics/Point;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Landroid/graphics/Point;",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;)V"
        }
    .end annotation

    .line 572
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    invoke-direct {p0}, Landroid/view/ActionMode$Callback2;-><init>()V

    .line 573
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 574
    iput-object p3, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mPoint:Landroid/graphics/Point;

    .line 575
    iput-object p4, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 1

    .line 591
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    const/4 p2, 0x0

    .line 592
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 593
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    const/4 p1, 0x1

    return p1
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 1

    .line 580
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onCreateActionModeForClipboardPermission(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .locals 2

    .line 599
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v0, :cond_0

    .line 600
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 602
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onDestroyActionModeForClipboardPermission(Landroid/view/ActionMode;)V

    return-void
.end method

.method public onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 2

    .line 607
    invoke-super {p0, p1, p2, p3}, Landroid/view/ActionMode$Callback2;->onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V

    .line 609
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mPoint:Landroid/graphics/Point;

    if-nez p1, :cond_0

    return-void

    .line 613
    :cond_0
    iget p1, p1, Landroid/graphics/Point;->x:I

    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mPoint:Landroid/graphics/Point;

    iget p2, p2, Landroid/graphics/Point;->y:I

    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mPoint:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;->mPoint:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p3, p1, p2, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
