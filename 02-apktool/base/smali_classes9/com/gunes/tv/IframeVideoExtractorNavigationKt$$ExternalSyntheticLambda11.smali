.class public final synthetic Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/IframeVideoExtractor;

.field public final synthetic f$1:Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;

.field public final synthetic f$2:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda11;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda11;->f$1:Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;

    iput-object p3, p0, Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda11;->f$2:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda11;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda11;->f$1:Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda11;->f$2:Ljava/util/Map;

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->$r8$lambda$Xr3RNxSTcVJdNY2NTn2RKhYCEVg(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;Ljava/util/Map;)V

    return-void
.end method
