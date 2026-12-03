.class public Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RuntimeTranslation"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;,
        Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;,
        Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;,
        Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageSetting;,
        Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$OperationLevel;,
        Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelOperation;
    }
.end annotation


# static fields
.field public static final ALL:Ljava/lang/String; = "all"

.field public static final ALWAYS:Ljava/lang/String; = "always"

.field public static final CACHE:Ljava/lang/String; = "cache"

.field public static final DELETE:Ljava/lang/String; = "delete"

.field public static final DOWNLOAD:Ljava/lang/String; = "download"

.field private static final ENGINE_SUPPORTED_EVENT:Ljava/lang/String; = "GeckoView:Translations:IsTranslationEngineSupported"

.field private static final GET_LANGUAGE_SETTINGS_EVENT:Ljava/lang/String; = "GeckoView:Translations:GetLanguageSettings"

.field private static final GET_LANGUAGE_SETTING_EVENT:Ljava/lang/String; = "GeckoView:Translations:GetLanguageSetting"

.field private static final GET_SPECIFIED_SITES_SETTINGS_EVENT:Ljava/lang/String; = "GeckoView:Translations:GetNeverTranslateSpecifiedSites"

.field private static final GET_TRANSLATE_PAIR_DOWNLOAD_SIZE:Ljava/lang/String; = "GeckoView:Translations:GetTranslateDownloadSize"

.field public static final LANGUAGE:Ljava/lang/String; = "language"

.field private static final MANAGE_MODEL_EVENT:Ljava/lang/String; = "GeckoView:Translations:ManageModel"

.field private static final MODEL_INFORMATION_EVENT:Ljava/lang/String; = "GeckoView:Translations:ModelInformation"

.field public static final NEVER:Ljava/lang/String; = "never"

.field public static final OFFER:Ljava/lang/String; = "offer"

.field private static final PREFERRED_LANGUAGES_EVENT:Ljava/lang/String; = "GeckoView:Translations:PreferredLanguages"

.field private static final SET_LANGUAGE_SETTINGS_EVENT:Ljava/lang/String; = "GeckoView:Translations:SetLanguageSettings"

.field private static final SET_SPECIFIED_SITE_SETTINGS_EVENT:Ljava/lang/String; = "GeckoView:Translations:SetNeverTranslateSpecifiedSite"

.field private static final TRANSLATION_INFORMATION_EVENT:Ljava/lang/String; = "GeckoView:Translations:TranslationInformation"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkPairDownloadSize(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 205
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 206
    const-string v1, "fromLanguage"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    const-string p0, "toLanguage"

    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    const-string p1, "GeckoView:Translations:GetTranslateDownloadSize"

    .line 210
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda2;-><init>()V

    .line 211
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static checkPairDownloadSize(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 227
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;->fromLanguage:Ljava/lang/String;

    iget-object p0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;->toLanguage:Ljava/lang/String;

    invoke-static {v0, p0}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;->checkPairDownloadSize(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static getLanguageSetting(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 278
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 279
    const-string v1, "language"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    const-string v1, "GeckoView:Translations:GetLanguageSetting"

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static getLanguageSettings()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 294
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:Translations:GetLanguageSettings"

    .line 295
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda11;-><init>()V

    .line 296
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public static getNeverTranslateSiteList()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 356
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:Translations:GetNeverTranslateSpecifiedSites"

    .line 357
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda3;-><init>()V

    .line 358
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public static isTranslationsEngineSupported()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 88
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:Translations:IsTranslationEngineSupported"

    .line 89
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda5;-><init>()V

    new-instance v2, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda6;-><init>()V

    .line 90
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$checkPairDownloadSize$8(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Long;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 213
    const-string v0, "bytes"

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getLanguageSettings$11(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 298
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 300
    :try_start_0
    const-string v1, "settings"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 301
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 302
    const-string v4, "langTag"

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 303
    const-string v5, "setting"

    const-string v6, "offer"

    invoke-virtual {v3, v5, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v4, :cond_0

    .line 305
    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :catch_0
    move-exception p0

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "An issue occurred while deserializing translation language settings: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TranslationsController"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$getNeverTranslateSiteList$12(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    .line 361
    :try_start_0
    const-string v1, "sites"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 363
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :cond_0
    return-object v0

    .line 366
    :catch_0
    const-string p0, "TranslationsController"

    const-string v1, "Could not deserialize the sites."

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method static synthetic lambda$isTranslationsEngineSupported$0(Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-object p0
.end method

.method static synthetic lambda$isTranslationsEngineSupported$1(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 93
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/4 v0, -0x2

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    return-object p0
.end method

.method static synthetic lambda$listModelDownloadStates$10(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 262
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/4 v0, -0x7

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    return-object p0
.end method

.method static synthetic lambda$listModelDownloadStates$9(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    .line 247
    :try_start_0
    const-string v1, "models"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 249
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 250
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p0, v3

    .line 251
    invoke-static {v4}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v1

    :cond_1
    return-object v0

    .line 256
    :catch_0
    const-string p0, "TranslationsController"

    const-string v1, "Could not deserialize the model states."

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method static synthetic lambda$listSupportedLanguages$6(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 181
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$listSupportedLanguages$7(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 183
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/4 v0, -0x5

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    return-object p0
.end method

.method static synthetic lambda$manageLanguageModel$4(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-object p0
.end method

.method static synthetic lambda$manageLanguageModel$5(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 151
    check-cast p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    .line 152
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 153
    const-string v0, "COULD_NOT_DELETE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 154
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/4 v0, -0x8

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    return-object p0

    .line 156
    :cond_0
    const-string v0, "LANGUAGE_REQUIRED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 157
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/16 v0, -0xa

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    return-object p0

    .line 159
    :cond_1
    const-string v0, "COULD_NOT_DOWNLOAD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 160
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/16 v0, -0x9

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    return-object p0

    .line 163
    :cond_2
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    return-object p0
.end method

.method static synthetic lambda$preferredLanguages$2(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    .line 119
    :try_start_0
    const-string v1, "preferredLanguages"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 121
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :cond_0
    return-object v0

    :catch_0
    move-exception p0

    .line 124
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not deserialize preferredLanguages: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TranslationsController"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method static synthetic lambda$preferredLanguages$3(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 130
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/4 v0, -0x5

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    return-object p0
.end method

.method public static listModelDownloadStates()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;",
            ">;>;"
        }
    .end annotation

    .line 242
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:Translations:ModelInformation"

    .line 243
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda4;-><init>()V

    .line 244
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public static listSupportedLanguages()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;",
            ">;"
        }
    .end annotation

    .line 178
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:Translations:TranslationInformation"

    .line 179
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda12;

    invoke-direct {v1}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda12;-><init>()V

    new-instance v2, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda1;-><init>()V

    .line 180
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public static manageLanguageModel(Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 146
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:Translations:ManageModel"

    .line 147
    invoke-virtual {p0}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda9;-><init>()V

    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda10;-><init>()V

    .line 148
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static preferredLanguages()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 114
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:Translations:PreferredLanguages"

    .line 115
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda7;-><init>()V

    new-instance v2, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$$ExternalSyntheticLambda8;-><init>()V

    .line 116
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public static setLanguageSettings(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 336
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 337
    const-string v1, "language"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    const-string p0, "languageSetting"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    const-string p1, "GeckoView:Translations:SetLanguageSettings"

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static setNeverTranslateSpecifiedSite(Ljava/lang/Boolean;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Boolean;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 394
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 395
    const-string v1, "neverTranslate"

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 396
    const-string p0, "origin"

    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    const-string p1, "GeckoView:Translations:SetNeverTranslateSpecifiedSite"

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method
