.class Lorg/mozilla/geckoview/GeckoView$4;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoView;->onFocusChanged(ZILandroid/graphics/Rect;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    .line 810
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 813
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->isFocused()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 817
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/InputMethods;->getInputMethodManager(Landroid/content/Context;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    .line 829
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 832
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fputmIsResettingFocus(Lorg/mozilla/geckoview/GeckoView;Z)V

    .line 833
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->clearFocus()V

    .line 837
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->requestFocus()Z

    .line 838
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fputmIsResettingFocus(Lorg/mozilla/geckoview/GeckoView;Z)V

    :cond_1
    :goto_0
    return-void
.end method
