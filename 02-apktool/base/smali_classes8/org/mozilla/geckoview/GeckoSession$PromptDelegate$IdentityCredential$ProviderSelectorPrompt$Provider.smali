.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Provider"
.end annotation


# instance fields
.field public final domain:Ljava/lang/String;

.field public final icon:Ljava/lang/String;

.field public final id:I

.field public final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 5569
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5570
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;->id:I

    .line 5571
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;->icon:Ljava/lang/String;

    .line 5572
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;->name:Ljava/lang/String;

    .line 5573
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;->domain:Ljava/lang/String;

    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;
    .locals 4

    .line 5578
    const-string v0, "providerIndex"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 5579
    const-string v1, "icon"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 5580
    const-string v2, "name"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 5581
    const-string v3, "domain"

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 5582
    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;

    invoke-direct {v3, v0, v2, v1, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method
