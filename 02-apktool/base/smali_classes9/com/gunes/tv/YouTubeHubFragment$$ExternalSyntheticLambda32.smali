.class public final synthetic Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/gunes/tv/YouTubeSavedChannel;

.field public final synthetic f$2:Lcom/gunes/tv/YouTubeHubFragment;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeHubFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda32;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda32;->f$1:Lcom/gunes/tv/YouTubeSavedChannel;

    iput-object p3, p0, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda32;->f$2:Lcom/gunes/tv/YouTubeHubFragment;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda32;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda32;->f$1:Lcom/gunes/tv/YouTubeSavedChannel;

    iget-object v2, p0, Lcom/gunes/tv/YouTubeHubFragment$$ExternalSyntheticLambda32;->f$2:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/YouTubeHubFragment;->$r8$lambda$6ON3bPgUe6-yfuQyE2KKL4txcBc(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeHubFragment;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
