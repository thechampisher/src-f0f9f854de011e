.class public Lorg/mozilla/geckoview/Autocomplete$LoginEntry;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LoginEntry"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$LoginEntry$Builder;
    }
.end annotation


# static fields
.field private static final FORM_ACTION_ORIGIN_KEY:Ljava/lang/String; = "formActionOrigin"

.field private static final GUID_KEY:Ljava/lang/String; = "guid"

.field private static final HTTP_REALM_KEY:Ljava/lang/String; = "httpRealm"

.field private static final ORIGIN_KEY:Ljava/lang/String; = "origin"

.field private static final PASSWORD_KEY:Ljava/lang/String; = "password"

.field private static final USERNAME_KEY:Ljava/lang/String; = "username"


# instance fields
.field public final formActionOrigin:Ljava/lang/String;

.field public final guid:Ljava/lang/String;

.field public final httpRealm:Ljava/lang/String;

.field public final origin:Ljava/lang/String;

.field public final password:Ljava/lang/String;

.field public final username:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 658
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 659
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    .line 660
    const-string v1, ""

    iput-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    .line 661
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    .line 662
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    .line 663
    iput-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    .line 664
    iput-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 668
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 669
    const-string v0, "guid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    .line 670
    const-string v0, "origin"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    .line 671
    const-string v0, "formActionOrigin"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    .line 672
    const-string v0, "httpRealm"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    .line 673
    const-string/jumbo v0, "username"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    .line 674
    const-string v0, "password"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 701
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 702
    const-string v1, "guid"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 703
    const-string v1, "origin"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 704
    const-string v1, "formActionOrigin"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 705
    const-string v1, "httpRealm"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 706
    const-string/jumbo v1, "username"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 707
    const-string v1, "password"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 680
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LoginEntry {guid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 682
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    .line 683
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", origin="

    .line 684
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    .line 685
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", formActionOrigin="

    .line 686
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    .line 687
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", httpRealm="

    .line 688
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    .line 689
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", username="

    .line 690
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    .line 691
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", password="

    .line 692
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    .line 693
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    .line 694
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 695
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
