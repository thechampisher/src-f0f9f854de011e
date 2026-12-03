.class public final synthetic Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Lcom/gunes/tv/SubtitleManager;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;->f$2:Lcom/gunes/tv/SubtitleManager;

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;->f$2:Lcom/gunes/tv/SubtitleManager;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;->f$3:Ljava/lang/String;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/SubtitleManager;->$r8$lambda$Vr-C0J5l8fSwp07cVWzaEiKRng4(Landroid/widget/EditText;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
