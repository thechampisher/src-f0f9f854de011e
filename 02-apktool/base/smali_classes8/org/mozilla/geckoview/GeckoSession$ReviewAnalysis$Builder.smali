.class public Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field mAdjustedRating:Ljava/lang/Double;

.field mAnalysisUrl:Ljava/lang/String;

.field mDeletedProduct:Ljava/lang/Boolean;

.field mDeletedProductReported:Ljava/lang/Boolean;

.field mGrade:Ljava/lang/String;

.field mHighlights:Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;

.field mLastAnalysisTime:J

.field mNeedsAnalysis:Ljava/lang/Boolean;

.field mNotEnoughReviews:Ljava/lang/Boolean;

.field mPageNotSupported:Ljava/lang/Boolean;

.field mProductId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 3885
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3868
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mAnalysisUrl:Ljava/lang/String;

    .line 3869
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mProductId:Ljava/lang/String;

    const/4 v0, 0x0

    .line 3870
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mGrade:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 3871
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mAdjustedRating:Ljava/lang/Double;

    const/4 v0, 0x0

    .line 3872
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mNeedsAnalysis:Ljava/lang/Boolean;

    .line 3873
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mPageNotSupported:Ljava/lang/Boolean;

    .line 3874
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mNotEnoughReviews:Ljava/lang/Boolean;

    .line 3875
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;-><init>()V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mHighlights:Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;

    const-wide/16 v1, 0x0

    .line 3876
    iput-wide v1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mLastAnalysisTime:J

    .line 3877
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mDeletedProductReported:Ljava/lang/Boolean;

    .line 3878
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mDeletedProduct:Ljava/lang/Boolean;

    .line 3886
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->productId(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;

    return-void
.end method


# virtual methods
.method public adjustedRating(Ljava/lang/Double;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 3933
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mAdjustedRating:Ljava/lang/Double;

    return-object p0
.end method

.method public analysisUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 3897
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mAnalysisUrl:Ljava/lang/String;

    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;
    .locals 1

    .line 4029
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;-><init>(Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;)V

    return-object v0
.end method

.method public deletedProduct(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 4020
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mDeletedProduct:Ljava/lang/Boolean;

    return-object p0
.end method

.method public deletedProductReported(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 4008
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mDeletedProductReported:Ljava/lang/Boolean;

    return-object p0
.end method

.method public grade(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 3921
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mGrade:Ljava/lang/String;

    return-object p0
.end method

.method public highlights(Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 3983
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mHighlights:Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;

    return-object p0
.end method

.method public lastAnalysisTime(J)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 3995
    iput-wide p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mLastAnalysisTime:J

    return-object p0
.end method

.method public needsAnalysis(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 3945
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mNeedsAnalysis:Ljava/lang/Boolean;

    return-object p0
.end method

.method public notEnoughReviews(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 3971
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mNotEnoughReviews:Ljava/lang/Boolean;

    return-object p0
.end method

.method public pageNotSupported(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 3958
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mPageNotSupported:Ljava/lang/Boolean;

    return-object p0
.end method

.method public productId(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    .locals 0

    .line 3909
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mProductId:Ljava/lang/String;

    return-object p0
.end method
