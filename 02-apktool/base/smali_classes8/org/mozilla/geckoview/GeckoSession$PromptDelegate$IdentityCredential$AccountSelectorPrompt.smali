.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AccountSelectorPrompt"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;
    }
.end annotation


# instance fields
.field public final accounts:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

.field public final provider:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 1

    const/4 v0, 0x0

    .line 5611
    invoke-direct {p0, p1, v0, p4, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession-IA;)V

    .line 5612
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt;->accounts:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

    .line 5613
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt;->provider:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;

    return-void
.end method


# virtual methods
.method public confirm(I)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 5626
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string v1, "accountIndex"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 5627
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1
.end method
