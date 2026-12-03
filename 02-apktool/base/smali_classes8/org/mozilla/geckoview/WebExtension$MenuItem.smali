.class Lorg/mozilla/geckoview/WebExtension$MenuItem;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MenuItem"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$MenuItem$MenuType;,
        Lorg/mozilla/geckoview/WebExtension$MenuItem$Type;
    }
.end annotation


# instance fields
.field final checked:Z

.field final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension$MenuItem;",
            ">;"
        }
    .end annotation
.end field

.field final contexts:I

.field final icon:Lorg/mozilla/geckoview/Image;

.field final id:Ljava/lang/String;

.field final mExtension:Lorg/mozilla/geckoview/WebExtension;

.field final title:Ljava/lang/String;

.field final type:I

.field final visible:Z


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 2385
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2386
    const-string v0, "title"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->title:Ljava/lang/String;

    .line 2387
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 2388
    const-string p1, "checked"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->checked:Z

    .line 2389
    const-string/jumbo p1, "visible"

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->visible:Z

    .line 2390
    const-string p1, "id"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->id:Ljava/lang/String;

    .line 2391
    const-string p1, "contexts"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->contexts:I

    .line 2392
    const-string p1, "type"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->type:I

    .line 2393
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->children:Ljava/util/List;

    .line 2395
    const-string p1, "icon"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2396
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/Image;->fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Image;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->icon:Lorg/mozilla/geckoview/Image;

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 2398
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->icon:Lorg/mozilla/geckoview/Image;

    return-void
.end method


# virtual methods
.method click()V
    .locals 3

    .line 2404
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2405
    const-string v1, "menuId"

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2406
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, v1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    const-string v2, "extensionId"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2408
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v2, "GeckoView:WebExtension:MenuClick"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method
