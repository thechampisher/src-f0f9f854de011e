.class public Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TranslationState"
.end annotation


# instance fields
.field public final detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

.field public final error:Ljava/lang/String;

.field public final hasVisibleChange:Ljava/lang/Boolean;

.field public final isEngineReady:Ljava/lang/Boolean;

.field public final requestedTranslationPair:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;Ljava/lang/String;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .locals 0

    .line 1111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1112
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->requestedTranslationPair:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;

    .line 1113
    iput-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->error:Ljava/lang/String;

    .line 1114
    iput-object p3, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    .line 1115
    iput-object p4, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->isEngineReady:Ljava/lang/Boolean;

    .line 1116
    iput-object p5, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->hasVisibleChange:Ljava/lang/Boolean;

    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;
    .locals 7

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1147
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;

    const-string v1, "requestedLanguagePair"

    .line 1148
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;

    move-result-object v1

    const-string v2, "error"

    .line 1149
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "detectedLanguages"

    .line 1150
    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    move-result-object v3

    const-string v4, "isEngineReady"

    const/4 v5, 0x0

    .line 1151
    invoke-virtual {p0, v4, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string v6, "hasVisibleChange"

    .line 1152
    invoke-virtual {p0, v6, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;-><init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;Ljava/lang/String;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;Ljava/lang/Boolean;Ljava/lang/Boolean;)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1121
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TranslationState {requestedTranslationPair="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->requestedTranslationPair:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", error=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', detectedLanguages="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isEngineReady="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->isEngineReady:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", hasVisibleChange="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->hasVisibleChange:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
