.class public Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReviewAnalysis"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;,
        Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;
    }
.end annotation


# instance fields
.field public final adjustedRating:Ljava/lang/Double;

.field public final analysisURL:Ljava/lang/String;

.field public final deletedProduct:Z

.field public final deletedProductReported:Z

.field public final grade:Ljava/lang/String;

.field public final highlights:Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;

.field public final lastAnalysisTime:J

.field public final needsAnalysis:Z

.field public final notEnoughReviews:Z

.field public final pageNotSupported:Z

.field public final productId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 3829
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3830
    const-string v0, "analysis_url"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->analysisURL:Ljava/lang/String;

    .line 3831
    const-string v0, "product_id"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->productId:Ljava/lang/String;

    .line 3832
    const-string v0, "grade"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->grade:Ljava/lang/String;

    .line 3833
    const-string v0, "adjusted_rating"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getDoubleObject(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->adjustedRating:Ljava/lang/Double;

    .line 3834
    const-string v0, "needs_analysis"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->needsAnalysis:Z

    .line 3835
    const-string v0, "page_not_supported"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->pageNotSupported:Z

    .line 3836
    const-string v0, "not_enough_reviews"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->notEnoughReviews:Z

    .line 3837
    const-string v0, "highlights"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    .line 3838
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->highlights:Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;

    goto :goto_0

    .line 3840
    :cond_0
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->highlights:Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;

    .line 3842
    :goto_0
    const-string v0, "last_analysis_time"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->lastAnalysisTime:J

    .line 3843
    const-string v0, "deleted_product_reported"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->deletedProductReported:Z

    .line 3844
    const-string v0, "deleted_product"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->deletedProduct:Z

    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;)V
    .locals 2

    .line 3852
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3853
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mAnalysisUrl:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->analysisURL:Ljava/lang/String;

    .line 3854
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mProductId:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->productId:Ljava/lang/String;

    .line 3855
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mGrade:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->grade:Ljava/lang/String;

    .line 3856
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mAdjustedRating:Ljava/lang/Double;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->adjustedRating:Ljava/lang/Double;

    .line 3857
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mNeedsAnalysis:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->needsAnalysis:Z

    .line 3858
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mPageNotSupported:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->pageNotSupported:Z

    .line 3859
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mNotEnoughReviews:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->notEnoughReviews:Z

    .line 3860
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mHighlights:Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->highlights:Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;

    .line 3861
    iget-wide v0, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mLastAnalysisTime:J

    iput-wide v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->lastAnalysisTime:J

    .line 3862
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mDeletedProduct:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->deletedProduct:Z

    .line 3863
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Builder;->mDeletedProductReported:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;->deletedProductReported:Z

    return-void
.end method
