.class public final synthetic Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/IframeVideoExtractor;

.field public final synthetic f$1:Lcom/gunes/tv/ResolvedStreamCandidate;

.field public final synthetic f$2:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/ResolvedStreamCandidate;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/ResolvedStreamCandidate;

    iput-object p3, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/ResolvedStreamCandidate;

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$r8$lambda$zJ1Bb49nOdWYdsp6hSQtwiZTgjc(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/ResolvedStreamCandidate;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;)V

    return-void
.end method
