.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/WebBrowserFragment;

.field public final synthetic f$1:Ljava/util/Map$Entry;

.field public final synthetic f$2:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda11;->f$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda11;->f$1:Ljava/util/Map$Entry;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda11;->f$2:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda11;->f$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda11;->f$1:Ljava/util/Map$Entry;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda11;->f$2:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

    check-cast p1, Landroid/view/View;

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->$r8$lambda$HLXTvi4yZkqJIMX5fPwKIxRBMRk(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;Landroid/view/View;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
