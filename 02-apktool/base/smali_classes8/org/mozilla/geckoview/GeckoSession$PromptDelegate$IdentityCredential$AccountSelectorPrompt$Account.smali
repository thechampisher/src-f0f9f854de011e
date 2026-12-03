.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Account"
.end annotation


# instance fields
.field public final email:Ljava/lang/String;

.field public final icon:Ljava/lang/String;

.field public final id:I

.field public final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 5699
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5700
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;->email:Ljava/lang/String;

    .line 5701
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;->name:Ljava/lang/String;

    .line 5702
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;->icon:Ljava/lang/String;

    .line 5703
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;->id:I

    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;
    .locals 4

    .line 5708
    const-string v0, "id"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 5709
    const-string v1, "icon"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 5710
    const-string v2, "name"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 5711
    const-string v3, "email"

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 5712
    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

    invoke-direct {v3, v0, p0, v2, v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method
