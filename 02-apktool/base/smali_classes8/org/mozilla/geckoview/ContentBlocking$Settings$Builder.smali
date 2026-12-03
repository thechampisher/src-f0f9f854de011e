.class public Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
.super Lorg/mozilla/geckoview/RuntimeSettings$Builder;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking$Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/RuntimeSettings$Builder<",
        "Lorg/mozilla/geckoview/ContentBlocking$Settings;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 90
    invoke-direct {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public antiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 143
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAntiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public cookieBannerGlobalRulesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 254
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBannerGlobalRulesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public cookieBannerGlobalRulesSubFramesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 266
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBannerGlobalRulesSubFramesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public cookieBannerHandlingDetectOnlyMode(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 337
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBannerDetectOnlyMode(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public cookieBannerHandlingMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 243
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBannerMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public cookieBannerHandlingModePrivateBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 325
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBannerModePrivateBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public cookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 167
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public cookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 179
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public cookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 232
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public emailTrackerBlockingPrivateMode(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 204
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEmailTrackerBlockingPrivateBrowsing(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public enhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 192
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEnhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method protected newSettings(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 93
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    return-object v0
.end method

.method protected bridge synthetic newSettings(Lorg/mozilla/geckoview/RuntimeSettings;)Lorg/mozilla/geckoview/RuntimeSettings;
    .locals 0

    .line 89
    check-cast p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->newSettings(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    move-result-object p1

    return-object p1
.end method

.method public varargs queryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 301
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public queryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 278
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public queryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 290
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public varargs queryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 313
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public safeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 155
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public safeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 131
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public safeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 118
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public varargs safeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 105
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method

.method public strictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 218
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setStrictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p0
.end method
