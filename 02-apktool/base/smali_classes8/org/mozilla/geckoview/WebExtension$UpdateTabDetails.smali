.class public Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UpdateTabDetails"
.end annotation


# instance fields
.field public final active:Ljava/lang/Boolean;

.field public final autoDiscardable:Ljava/lang/Boolean;

.field public final highlighted:Ljava/lang/Boolean;

.field public final muted:Ljava/lang/Boolean;

.field public final pinned:Ljava/lang/Boolean;

.field public final url:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 648
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 649
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->active:Ljava/lang/Boolean;

    .line 650
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->autoDiscardable:Ljava/lang/Boolean;

    .line 651
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->highlighted:Ljava/lang/Boolean;

    .line 652
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->muted:Ljava/lang/Boolean;

    .line 653
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->pinned:Ljava/lang/Boolean;

    .line 654
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->url:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 657
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 658
    const-string v0, "active"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->active:Ljava/lang/Boolean;

    .line 659
    const-string v0, "autoDiscardable"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->autoDiscardable:Ljava/lang/Boolean;

    .line 660
    const-string v0, "highlighted"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->highlighted:Ljava/lang/Boolean;

    .line 661
    const-string v0, "muted"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->muted:Ljava/lang/Boolean;

    .line 662
    const-string v0, "pinned"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->pinned:Ljava/lang/Boolean;

    .line 663
    const-string/jumbo v0, "url"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->url:Ljava/lang/String;

    return-void
.end method
