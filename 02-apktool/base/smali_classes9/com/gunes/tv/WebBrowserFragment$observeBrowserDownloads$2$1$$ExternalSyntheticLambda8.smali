.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/gunes/tv/WebBrowserFragment;

.field public final synthetic f$2:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda8;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda8;->f$1:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda8;->f$2:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda8;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda8;->f$1:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda8;->f$2:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->$r8$lambda$8YNBkXMsREP8p-9cBOlOxiUDKhE(Landroid/content/Context;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;Landroid/view/View;)V

    return-void
.end method
