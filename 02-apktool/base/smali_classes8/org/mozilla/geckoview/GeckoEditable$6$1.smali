.class Lorg/mozilla/geckoview/GeckoEditable$6$1;
.super Ljava/lang/Object;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/mozilla/geckoview/GeckoEditable$6;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoEditable$6;)V
    .locals 0

    .line 1834
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1837
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$fgetmIMEState(Lorg/mozilla/geckoview/GeckoEditable;)I

    move-result v0

    .line 1838
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->val$reason:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-nez v1, :cond_0

    move v0, v3

    .line 1844
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-virtual {v1, v3, v0}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    return-void
.end method
