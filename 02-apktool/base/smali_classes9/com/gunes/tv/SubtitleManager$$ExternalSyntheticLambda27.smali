.class public final synthetic Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lcom/gunes/tv/SubtitleManager;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;ZLcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;->f$0:Landroid/app/AlertDialog;

    iput-boolean p2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;->f$1:Z

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;->f$2:Lcom/gunes/tv/SubtitleManager;

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;->f$4:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;->f$0:Landroid/app/AlertDialog;

    iget-boolean v1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;->f$1:Z

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;->f$2:Lcom/gunes/tv/SubtitleManager;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;->f$4:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/SubtitleManager;->$r8$lambda$W6JM1l32iNI70-n_KkbiNzoS32M(Landroid/app/AlertDialog;ZLcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Landroid/view/View;)V

    return-void
.end method
