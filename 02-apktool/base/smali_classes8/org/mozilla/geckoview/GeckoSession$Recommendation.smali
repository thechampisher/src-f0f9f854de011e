.class public Lorg/mozilla/geckoview/GeckoSession$Recommendation;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Recommendation"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;
    }
.end annotation


# instance fields
.field public final adjustedRating:Ljava/lang/Double;

.field public final aid:Ljava/lang/String;

.field public final analysisUrl:Ljava/lang/String;

.field public final currency:Ljava/lang/String;

.field public final grade:Ljava/lang/String;

.field public final imageUrl:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final price:Ljava/lang/String;

.field public final sponsored:Ljava/lang/Boolean;

.field public final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 4102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4103
    const-string v0, "analysis_url"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->analysisUrl:Ljava/lang/String;

    .line 4104
    const-string v0, "adjusted_rating"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->adjustedRating:Ljava/lang/Double;

    .line 4105
    const-string v0, "sponsored"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->sponsored:Ljava/lang/Boolean;

    .line 4106
    const-string v0, "image_url"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->imageUrl:Ljava/lang/String;

    .line 4107
    const-string v0, "aid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->aid:Ljava/lang/String;

    .line 4108
    const-string/jumbo v0, "url"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->url:Ljava/lang/String;

    .line 4109
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->name:Ljava/lang/String;

    .line 4110
    const-string v0, "grade"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->grade:Ljava/lang/String;

    .line 4111
    const-string v0, "price"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->price:Ljava/lang/String;

    .line 4112
    const-string v0, "currency"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->currency:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;)V
    .locals 1

    .line 4120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4121
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mUrl:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->url:Ljava/lang/String;

    .line 4122
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mAnalysisUrl:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->analysisUrl:Ljava/lang/String;

    .line 4123
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mAdjustedRating:Ljava/lang/Double;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->adjustedRating:Ljava/lang/Double;

    .line 4124
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mSponsored:Ljava/lang/Boolean;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->sponsored:Ljava/lang/Boolean;

    .line 4125
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mImageUrl:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->imageUrl:Ljava/lang/String;

    .line 4126
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mAid:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->aid:Ljava/lang/String;

    .line 4127
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mName:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->name:Ljava/lang/String;

    .line 4128
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mGrade:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->grade:Ljava/lang/String;

    .line 4129
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mPrice:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->price:Ljava/lang/String;

    .line 4130
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$Recommendation$Builder;->mCurrency:Ljava/lang/String;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Recommendation;->currency:Ljava/lang/String;

    return-void
.end method
