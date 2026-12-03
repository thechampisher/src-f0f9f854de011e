.class public Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DetectedLanguages"
.end annotation


# instance fields
.field public final docLangTag:Ljava/lang/String;

.field public final isDocLangTagSupported:Ljava/lang/Boolean;

.field public final userLangTag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V
    .locals 0

    .line 1042
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1043
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->userLangTag:Ljava/lang/String;

    .line 1044
    iput-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->isDocLangTagSupported:Ljava/lang/Boolean;

    .line 1045
    iput-object p3, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->docLangTag:Ljava/lang/String;

    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1073
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    const-string/jumbo v1, "userLangTag"

    .line 1074
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "isDocLangTagSupported"

    const/4 v3, 0x0

    .line 1075
    invoke-virtual {p0, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "docLangTag"

    .line 1076
    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1050
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DetectedLanguages {userLangTag=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->userLangTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', isDocLangTagSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->isDocLangTagSupported:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", docLangTag=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->docLangTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
