.class public final synthetic Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/GunesVisionStudioOverlay;IILandroid/widget/TextView;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;->f$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    iput p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;->f$1:I

    iput p3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;->f$2:I

    iput-object p4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;->f$4:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;->f$0:Lcom/gunes/tv/GunesVisionStudioOverlay;

    iget v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;->f$1:I

    iget v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;->f$2:I

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;->f$4:Lkotlin/jvm/functions/Function1;

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/GunesVisionStudioOverlay;->$r8$lambda$UV33SS_kufOvLKnwtzS7wXO_OEs(Lcom/gunes/tv/GunesVisionStudioOverlay;IILandroid/widget/TextView;Lkotlin/jvm/functions/Function1;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
