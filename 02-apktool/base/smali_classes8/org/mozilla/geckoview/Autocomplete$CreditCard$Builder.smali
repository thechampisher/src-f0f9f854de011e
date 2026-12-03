.class public Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete$CreditCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final mBundle:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/Autocomplete$CreditCard;
    .locals 2

    .line 207
    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0
.end method

.method public expirationMonth(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 254
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "expMonth"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public expirationYear(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 266
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "expYear"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public guid(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 218
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "guid"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public name(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 230
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public number(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 242
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "number"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method
