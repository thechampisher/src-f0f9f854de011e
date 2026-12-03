.class public final synthetic Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/DrawerDownloadAdapter;

.field public final synthetic f$1:Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/DrawerDownloadAdapter;

    iput-object p2, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/DrawerDownloadAdapter;

    iget-object v1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->$r8$lambda$906FgPdqv25ksKBD-nfCIMP0vv8(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Landroid/view/View;)V

    return-void
.end method
