.class public final synthetic Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/IframeVideoExtractor;

.field public final synthetic f$1:Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda12;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda12;->f$1:Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda12;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractorResultKt$$ExternalSyntheticLambda12;->f$1:Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/IframeVideoExtractorResultKt;->$r8$lambda$hsDz2mw79Nbwo7MH1W96cLGq4xU(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$CapturedUrl;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
