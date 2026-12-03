.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    invoke-static {v0, v1, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->$r8$lambda$_gn3tpn_87nQgKzvv6fz0gKvfgU(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;Landroid/content/DialogInterface;I)V

    return-void
.end method
