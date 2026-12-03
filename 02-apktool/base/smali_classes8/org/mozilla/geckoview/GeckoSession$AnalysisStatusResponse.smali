.class public Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AnalysisStatusResponse"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;
    }
.end annotation


# instance fields
.field public final progress:Ljava/lang/Double;

.field public final status:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 4294
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4295
    const-string v0, "status"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;->status:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 4296
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-string v1, "progress"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getDoubleObject(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;->progress:Ljava/lang/Double;

    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;)V
    .locals 1

    .line 4304
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4305
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;->mStatus:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;->status:Ljava/lang/String;

    .line 4306
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse$Builder;->mProgress:Ljava/lang/Double;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$AnalysisStatusResponse;->progress:Ljava/lang/Double;

    return-void
.end method
