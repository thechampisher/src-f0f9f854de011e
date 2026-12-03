.class Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;
.super Ljava/lang/Object;
.source "BasicSelectionActionDelegate.java"

# interfaces
.implements Landroid/view/ActionMode$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/BasicSelectionActionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClipboardPermissionCallback"
.end annotation


# instance fields
.field private mResult:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;)V"
        }
    .end annotation

    .line 530
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 531
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 1

    .line 547
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    const/4 p2, 0x0

    .line 548
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 549
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    const/4 p1, 0x1

    return p1
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 1

    .line 536
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onCreateActionModeForClipboardPermission(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .locals 2

    .line 555
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->mResult:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v0, :cond_0

    .line 556
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 558
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;->this$0:Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onDestroyActionModeForClipboardPermission(Landroid/view/ActionMode;)V

    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
