.class public Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$Recommendation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field mAdjustedRating:Ljava/lang/Double;

.field mAid:Ljava/lang/String;

.field mAnalysisUrl:Ljava/lang/String;

.field mCurrency:Ljava/lang/String;

.field mGrade:Ljava/lang/String;

.field mImageUrl:Ljava/lang/String;

.field mName:Ljava/lang/String;

.field mPrice:Ljava/lang/String;

.field mSponsored:Ljava/lang/Boolean;

.field mUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 4151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4135
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mAnalysisUrl:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 4136
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mAdjustedRating:Ljava/lang/Double;

    const/4 v1, 0x0

    .line 4137
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mSponsored:Ljava/lang/Boolean;

    .line 4138
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mImageUrl:Ljava/lang/String;

    .line 4139
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mAid:Ljava/lang/String;

    .line 4140
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mUrl:Ljava/lang/String;

    .line 4141
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mName:Ljava/lang/String;

    .line 4142
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mGrade:Ljava/lang/String;

    .line 4143
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mPrice:Ljava/lang/String;

    .line 4144
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mCurrency:Ljava/lang/String;

    .line 4152
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->url(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;

    return-void
.end method


# virtual methods
.method public adjustedRating(Ljava/lang/Double;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    .locals 0

    .line 4175
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mAdjustedRating:Ljava/lang/Double;

    return-object p0
.end method

.method public aid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    .locals 0

    .line 4211
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mAid:Ljava/lang/String;

    return-object p0
.end method

.method public analysisUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    .locals 0

    .line 4163
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mAnalysisUrl:Ljava/lang/String;

    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/GeckoSession$Recommendation;
    .locals 1

    .line 4280
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$Recommendation;-><init>(Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;)V

    return-object v0
.end method

.method public currency(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    .locals 0

    .line 4271
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mCurrency:Ljava/lang/String;

    return-object p0
.end method

.method public grade(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    .locals 0

    .line 4247
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mGrade:Ljava/lang/String;

    return-object p0
.end method

.method public imageUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    .locals 0

    .line 4199
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mImageUrl:Ljava/lang/String;

    return-object p0
.end method

.method public name(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    .locals 0

    .line 4235
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public price(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    .locals 0

    .line 4259
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mPrice:Ljava/lang/String;

    return-object p0
.end method

.method public sponsored(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    .locals 0

    .line 4187
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mSponsored:Ljava/lang/Boolean;

    return-object p0
.end method

.method public url(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    .locals 0

    .line 4223
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mUrl:Ljava/lang/String;

    return-object p0
.end method
