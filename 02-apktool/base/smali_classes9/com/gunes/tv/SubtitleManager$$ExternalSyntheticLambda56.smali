.class public final synthetic Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/SubtitleManager;

.field public final synthetic f$1:Z

.field public final synthetic f$2:F

.field public final synthetic f$3:F


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/SubtitleManager;ZFF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;->f$0:Lcom/gunes/tv/SubtitleManager;

    iput-boolean p2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;->f$1:Z

    iput p3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;->f$2:F

    iput p4, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;->f$3:F

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;->f$0:Lcom/gunes/tv/SubtitleManager;

    iget-boolean v1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;->f$1:Z

    iget v2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;->f$2:F

    iget v3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;->f$3:F

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/SubtitleManager;->$r8$lambda$wBhC8bp1bJzQYNR4gdcmx7qaOfc(Lcom/gunes/tv/SubtitleManager;ZFFLandroid/view/View;Z)V

    return-void
.end method
