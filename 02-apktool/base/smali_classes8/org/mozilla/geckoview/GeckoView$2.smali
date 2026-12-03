.class Lorg/mozilla/geckoview/GeckoView$2;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$Owner;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoView;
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

    .line 516
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$2;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRelease()V
    .locals 2

    .line 521
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$2;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->releaseSession()Lorg/mozilla/geckoview/GeckoSession;

    .line 525
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$2;->this$0:Lorg/mozilla/geckoview/GeckoView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fputmIsSessionPoisoned(Lorg/mozilla/geckoview/GeckoView;Z)V

    return-void
.end method
