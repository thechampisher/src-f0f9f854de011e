.class public final synthetic Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/IframeVideoExtractor;

.field public final synthetic f$1:Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractorNavigationKt$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;

    invoke-static {v0, v1}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->$r8$lambda$flnGv_6TOXw4aOX6f_dOak3q1Ro(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$FollowUpPage;)V

    return-void
.end method
