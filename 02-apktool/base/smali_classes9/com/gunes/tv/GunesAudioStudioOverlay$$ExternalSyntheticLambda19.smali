.class public final synthetic Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/GunesAudioStudioOverlay;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/TextView;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda19;->f$0:Lcom/gunes/tv/GunesAudioStudioOverlay;

    iput-object p2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda19;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda19;->f$2:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda19;->f$0:Lcom/gunes/tv/GunesAudioStudioOverlay;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda19;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda19;->f$2:Lkotlin/jvm/functions/Function1;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->$r8$lambda$rGM9qnnSCV-ts6QVUzmhRR5Bd2E(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/TextView;Lkotlin/jvm/functions/Function1;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
