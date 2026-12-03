.class public Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field mProgress:Ljava/lang/Double;

.field mStatus:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 4319
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4311
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;->mStatus:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 4312
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;->mProgress:Ljava/lang/Double;

    .line 4320
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;->status(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;

    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;
    .locals 1

    .line 4353
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;-><init>(Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;)V

    return-object v0
.end method

.method public progress(Ljava/lang/Double;)Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;
    .locals 0

    .line 4343
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;->mProgress:Ljava/lang/Double;

    return-object p0
.end method

.method public status(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;
    .locals 0

    .line 4331
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;->mStatus:Ljava/lang/String;

    return-object p0
.end method
