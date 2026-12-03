.class public final synthetic Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/PlayerFragment;

.field public final synthetic f$1:Lcom/gunes/tv/PlayerFragment;

.field public final synthetic f$2:Lkotlin/jvm/internal/Ref$ObjectRef;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/PlayerFragment;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda2;->f$1:Lcom/gunes/tv/PlayerFragment;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda2;->f$2:Lkotlin/jvm/internal/Ref$ObjectRef;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda2;->f$1:Lcom/gunes/tv/PlayerFragment;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$$ExternalSyntheticLambda2;->f$2:Lkotlin/jvm/internal/Ref$ObjectRef;

    check-cast p1, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->$r8$lambda$FK9k2pDTSS6Vd_i2pgorwPWDtdA(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/PlayerFragment;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
