.class public Lorg/mozilla/geckoview/WebExtension$MetaData;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MetaData"
.end annotation


# instance fields
.field public final allowedInPrivateBrowsing:Z

.field public final amoListingUrl:Ljava/lang/String;

.field public final averageRating:D

.field public final baseUrl:Ljava/lang/String;

.field public final blocklistState:I

.field public final creatorName:Ljava/lang/String;

.field public final creatorUrl:Ljava/lang/String;

.field public final description:Ljava/lang/String;

.field public final disabledFlags:I

.field public final downloadUrl:Ljava/lang/String;

.field public final enabled:Z

.field public final fullDescription:Ljava/lang/String;

.field public final grantedOptionalOrigins:[Ljava/lang/String;

.field public final grantedOptionalPermissions:[Ljava/lang/String;

.field public final homepageUrl:Ljava/lang/String;

.field public final icon:Lorg/mozilla/geckoview/Image;

.field public final incognito:Ljava/lang/String;

.field public final isRecommended:Z

.field public final name:Ljava/lang/String;

.field public final openOptionsPageInTab:Z

.field public final optionalOrigins:[Ljava/lang/String;

.field public final optionalPermissions:[Ljava/lang/String;

.field public final optionsPageUrl:Ljava/lang/String;

.field public final requiredOrigins:[Ljava/lang/String;

.field public final requiredPermissions:[Ljava/lang/String;

.field public final reviewCount:I

.field public final reviewUrl:Ljava/lang/String;

.field public final signedState:I

.field public final temporary:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/WebExtension;

.field public final updateDate:Ljava/lang/String;

.field public final version:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 2083
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->this$0:Lorg/mozilla/geckoview/WebExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 2084
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->icon:Lorg/mozilla/geckoview/Image;

    .line 2085
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredPermissions:[Ljava/lang/String;

    .line 2086
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredOrigins:[Ljava/lang/String;

    .line 2087
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalPermissions:[Ljava/lang/String;

    .line 2088
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalOrigins:[Ljava/lang/String;

    .line 2089
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalPermissions:[Ljava/lang/String;

    .line 2090
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalOrigins:[Ljava/lang/String;

    .line 2091
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->name:Ljava/lang/String;

    .line 2092
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->description:Ljava/lang/String;

    .line 2093
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->version:Ljava/lang/String;

    .line 2094
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorName:Ljava/lang/String;

    .line 2095
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorUrl:Ljava/lang/String;

    .line 2096
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->homepageUrl:Ljava/lang/String;

    .line 2097
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionsPageUrl:Ljava/lang/String;

    const/4 v0, 0x0

    .line 2098
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->openOptionsPageInTab:Z

    .line 2099
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->isRecommended:Z

    .line 2100
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->blocklistState:I

    const/4 v1, -0x1

    .line 2101
    iput v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->signedState:I

    .line 2102
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->disabledFlags:I

    const/4 v1, 0x1

    .line 2103
    iput-boolean v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    .line 2104
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->temporary:Z

    .line 2105
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->baseUrl:Ljava/lang/String;

    .line 2106
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->allowedInPrivateBrowsing:Z

    .line 2107
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->fullDescription:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 2108
    iput-wide v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->averageRating:D

    .line 2109
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewCount:I

    .line 2110
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewUrl:Ljava/lang/String;

    .line 2111
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->updateDate:Ljava/lang/String;

    .line 2112
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->downloadUrl:Ljava/lang/String;

    .line 2113
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->amoListingUrl:Ljava/lang/String;

    .line 2114
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->incognito:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 7

    .line 2117
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->this$0:Lorg/mozilla/geckoview/WebExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2118
    const-string p1, "requiredPermissions"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredPermissions:[Ljava/lang/String;

    .line 2119
    const-string p1, "requiredOrigins"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredOrigins:[Ljava/lang/String;

    .line 2120
    const-string p1, "optionalPermissions"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalPermissions:[Ljava/lang/String;

    .line 2121
    const-string p1, "optionalOrigins"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalOrigins:[Ljava/lang/String;

    .line 2122
    const-string p1, "grantedOptionalPermissions"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalPermissions:[Ljava/lang/String;

    .line 2123
    const-string p1, "grantedOptionalOrigins"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalOrigins:[Ljava/lang/String;

    .line 2124
    const-string p1, "description"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->description:Ljava/lang/String;

    .line 2125
    const-string/jumbo p1, "version"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->version:Ljava/lang/String;

    .line 2126
    const-string p1, "creatorName"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorName:Ljava/lang/String;

    .line 2127
    const-string p1, "creatorURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorUrl:Ljava/lang/String;

    .line 2128
    const-string p1, "homepageURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->homepageUrl:Ljava/lang/String;

    .line 2129
    const-string p1, "name"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->name:Ljava/lang/String;

    .line 2130
    const-string p1, "optionsPageURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionsPageUrl:Ljava/lang/String;

    .line 2131
    const-string p1, "openOptionsPageInTab"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->openOptionsPageInTab:Z

    .line 2132
    const-string p1, "isRecommended"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->isRecommended:Z

    .line 2133
    const-string p1, "blocklistState"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->blocklistState:I

    .line 2134
    const-string p1, "enabled"

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    .line 2135
    const-string p1, "temporary"

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->temporary:Z

    .line 2136
    const-string p1, "baseURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->baseUrl:Ljava/lang/String;

    .line 2137
    const-string p1, "privateBrowsingAllowed"

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->allowedInPrivateBrowsing:Z

    .line 2138
    const-string p1, "fullDescription"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->fullDescription:Ljava/lang/String;

    .line 2139
    const-string p1, "averageRating"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->averageRating:D

    .line 2140
    const-string p1, "reviewCount"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewCount:I

    .line 2141
    const-string p1, "reviewURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewUrl:Ljava/lang/String;

    .line 2142
    const-string p1, "updateDate"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->updateDate:Ljava/lang/String;

    .line 2143
    const-string p1, "downloadUrl"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->downloadUrl:Ljava/lang/String;

    .line 2144
    const-string p1, "amoListingURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->amoListingUrl:Ljava/lang/String;

    .line 2145
    const-string p1, "incognito"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->incognito:Ljava/lang/String;

    .line 2147
    const-string p1, "signedState"

    const/4 v1, -0x1

    invoke-virtual {p2, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v2, 0x4

    .line 2148
    const-string v3, "WebExtension"

    if-gt p1, v2, :cond_0

    .line 2149
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->signedState:I

    goto :goto_0

    .line 2151
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Unrecognized signed state: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2152
    iput v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->signedState:I

    .line 2156
    :goto_0
    const-string p1, "disabledFlags"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 2158
    array-length v1, p1

    move v2, v0

    :goto_1
    if-ge v0, v1, :cond_7

    aget-object v4, p1, v0

    .line 2159
    const-string/jumbo v5, "userDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    or-int/lit8 v2, v2, 0x2

    goto :goto_2

    .line 2161
    :cond_1
    const-string v5, "blocklistDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    or-int/lit8 v2, v2, 0x4

    goto :goto_2

    .line 2163
    :cond_2
    const-string v5, "softBlocklistDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    or-int/lit8 v2, v2, 0x40

    goto :goto_2

    .line 2165
    :cond_3
    const-string v5, "appDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    or-int/lit8 v2, v2, 0x8

    goto :goto_2

    .line 2167
    :cond_4
    const-string v5, "signatureDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    or-int/lit8 v2, v2, 0x10

    goto :goto_2

    .line 2169
    :cond_5
    const-string v5, "appVersionDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    or-int/lit8 v2, v2, 0x20

    goto :goto_2

    .line 2172
    :cond_6
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unrecognized disabledFlag state: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2175
    :cond_7
    iput v2, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->disabledFlags:I

    .line 2177
    const-string p1, "icons"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2178
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/Image;->fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Image;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->icon:Lorg/mozilla/geckoview/Image;

    return-void

    :cond_8
    const/4 p1, 0x0

    .line 2180
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->icon:Lorg/mozilla/geckoview/Image;

    return-void
.end method
