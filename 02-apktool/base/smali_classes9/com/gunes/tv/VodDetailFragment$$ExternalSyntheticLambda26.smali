.class public final synthetic Lcom/gunes/tv/VodDetailFragment$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

.field public final synthetic f$2:Lcom/gunes/tv/VodDetailFragment;

.field public final synthetic f$3:Lcom/gunes/tv/Episode;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$$ExternalSyntheticLambda26;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$$ExternalSyntheticLambda26;->f$1:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

    iput-object p3, p0, Lcom/gunes/tv/VodDetailFragment$$ExternalSyntheticLambda26;->f$2:Lcom/gunes/tv/VodDetailFragment;

    iput-object p4, p0, Lcom/gunes/tv/VodDetailFragment$$ExternalSyntheticLambda26;->f$3:Lcom/gunes/tv/Episode;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$$ExternalSyntheticLambda26;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$$ExternalSyntheticLambda26;->f$1:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$$ExternalSyntheticLambda26;->f$2:Lcom/gunes/tv/VodDetailFragment;

    iget-object v3, p0, Lcom/gunes/tv/VodDetailFragment$$ExternalSyntheticLambda26;->f$3:Lcom/gunes/tv/Episode;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/VodDetailFragment;->$r8$lambda$ZgLGHfPGtrtlgrMOpIev2wTxwUk(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;Landroid/content/DialogInterface;I)V

    return-void
.end method
