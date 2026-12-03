.class public Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;
.super Lorg/mozilla/geckoview/Autocomplete$SelectOption;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CreditCardSelectOption"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption$Hint;,
        Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption$CreditCardSelectHint;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/Autocomplete$SelectOption<",
        "Lorg/mozilla/geckoview/Autocomplete$CreditCard;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/Autocomplete$CreditCard;)V
    .locals 1

    const/4 v0, 0x0

    .line 1198
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;-><init>(Lorg/mozilla/geckoview/Autocomplete$CreditCard;I)V

    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/Autocomplete$CreditCard;I)V
    .locals 0

    .line 1189
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/Autocomplete$SelectOption;-><init>(Ljava/lang/Object;I)V

    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;
    .locals 3

    .line 1203
    const-string v0, "hint"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 1204
    new-instance v1, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    const-string/jumbo v2, "value"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1206
    new-instance p0, Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;-><init>(Lorg/mozilla/geckoview/Autocomplete$CreditCard;I)V

    return-object p0
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 1212
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1213
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;->value:Ljava/lang/Object;

    check-cast v1, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    const-string/jumbo v2, "value"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1214
    const-string v1, "hint"

    iget v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;->hint:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
