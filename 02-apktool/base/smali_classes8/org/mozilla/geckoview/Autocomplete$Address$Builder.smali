.class public Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete$Address;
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

    .line 438
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 439
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 432
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 433
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method


# virtual methods
.method public additionalName(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 496
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "additionalName"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public addressLevel1(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 544
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "addressLevel1"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public addressLevel2(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 556
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "addressLevel2"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public addressLevel3(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 568
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "addressLevel3"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/Autocomplete$Address;
    .locals 2

    .line 449
    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$Address;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/Autocomplete$Address;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0
.end method

.method public country(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 592
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "country"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public email(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 616
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "email"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public familyName(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 508
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "familyName"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public givenName(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 484
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "givenName"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public guid(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 460
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "guid"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public name(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 472
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public organization(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 520
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "organization"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public postalCode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 580
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "postalCode"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public streetAddress(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 532
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "streetAddress"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public tel(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    .locals 2

    .line 604
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "tel"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method
