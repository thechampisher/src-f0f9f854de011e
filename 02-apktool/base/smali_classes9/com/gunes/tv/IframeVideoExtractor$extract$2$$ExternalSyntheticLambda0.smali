.class public final synthetic Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/IframeVideoExtractor;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractor$extract$2$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    check-cast p1, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;

    invoke-static {v0, p1}, Lcom/gunes/tv/IframeVideoExtractor$extract$2;->$r8$lambda$-_gFD1_c7KHMDcuywbkcVottkjE(Lcom/gunes/tv/IframeVideoExtractor;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
