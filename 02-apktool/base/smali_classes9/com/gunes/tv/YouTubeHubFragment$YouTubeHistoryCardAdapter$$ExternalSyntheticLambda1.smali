.class public final synthetic Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;

.field public final synthetic f$1:Lcom/gunes/tv/YouTubeHistoryEntry;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Lcom/gunes/tv/YouTubeHistoryEntry;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/YouTubeHistoryEntry;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/YouTubeHistoryEntry;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->$r8$lambda$DlHJPpu5xjaUI31Veu0SVNmX40s(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Lcom/gunes/tv/YouTubeHistoryEntry;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
