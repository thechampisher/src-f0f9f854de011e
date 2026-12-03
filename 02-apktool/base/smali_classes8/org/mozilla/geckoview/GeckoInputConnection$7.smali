.class Lorg/mozilla/geckoview/GeckoInputConnection$7;
.super Ljava/lang/Object;
.source "GeckoInputConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoInputConnection;->updateCompositionRectsOnUi(Landroid/view/View;[Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/CharSequence;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

.field final synthetic val$info:Landroid/view/inputmethod/CursorAnchorInfo;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/inputmethod/CursorAnchorInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 454
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$7;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$7;->val$info:Landroid/view/inputmethod/CursorAnchorInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 457
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$7;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getInputDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$7;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoInputConnection;->-$$Nest$fgetmSession(Lorg/mozilla/geckoview/GeckoInputConnection;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$7;->val$info:Landroid/view/inputmethod/CursorAnchorInfo;

    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->updateCursorAnchorInfo(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/inputmethod/CursorAnchorInfo;)V

    return-void
.end method
