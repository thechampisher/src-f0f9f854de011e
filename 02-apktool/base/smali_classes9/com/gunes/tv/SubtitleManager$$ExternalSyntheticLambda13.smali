.class public final synthetic Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

.field public final synthetic f$1:Lcom/gunes/tv/SubtitleManager;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;Lcom/gunes/tv/SubtitleManager;Ljava/util/List;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;->f$0:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;->f$1:Lcom/gunes/tv/SubtitleManager;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;->f$2:Ljava/util/List;

    iput p4, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;->f$3:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;->f$0:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;->f$1:Lcom/gunes/tv/SubtitleManager;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;->f$2:Ljava/util/List;

    iget v3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;->f$3:I

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/gunes/tv/SubtitleManager;->$r8$lambda$7u4hHd-2nrmZPWim2id5_Thz4pE(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;Lcom/gunes/tv/SubtitleManager;Ljava/util/List;ILjava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
