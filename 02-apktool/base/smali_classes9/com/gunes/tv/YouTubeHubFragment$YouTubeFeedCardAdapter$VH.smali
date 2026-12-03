.class public final Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "YouTubeHubFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "VH"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u000e\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0012\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\rR\u0011\u0010\u0014\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\r\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "view",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;Landroid/view/View;)V",
        "thumb",
        "Landroid/widget/ImageView;",
        "getThumb",
        "()Landroid/widget/ImageView;",
        "badge",
        "Landroid/widget/TextView;",
        "getBadge",
        "()Landroid/widget/TextView;",
        "progress",
        "Landroid/widget/ProgressBar;",
        "getProgress",
        "()Landroid/widget/ProgressBar;",
        "title",
        "getTitle",
        "subtitle",
        "getSubtitle",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final badge:Landroid/widget/TextView;

.field private final progress:Landroid/widget/ProgressBar;

.field private final subtitle:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;

.field private final thumb:Landroid/widget/ImageView;

.field private final title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    const-string/jumbo v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 989
    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->this$0:Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 990
    sget p1, Lcom/gunes/tv/R$id;->iv_yt_card_thumb:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->thumb:Landroid/widget/ImageView;

    .line 991
    sget p1, Lcom/gunes/tv/R$id;->tv_yt_card_badge:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->badge:Landroid/widget/TextView;

    .line 992
    sget p1, Lcom/gunes/tv/R$id;->progress_yt_card:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->progress:Landroid/widget/ProgressBar;

    .line 993
    sget p1, Lcom/gunes/tv/R$id;->tv_yt_card_title:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->title:Landroid/widget/TextView;

    .line 994
    sget p1, Lcom/gunes/tv/R$id;->tv_yt_card_subtitle:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->subtitle:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final getBadge()Landroid/widget/TextView;
    .locals 1

    .line 991
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->badge:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getProgress()Landroid/widget/ProgressBar;
    .locals 1

    .line 992
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->progress:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method public final getSubtitle()Landroid/widget/TextView;
    .locals 1

    .line 994
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->subtitle:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getThumb()Landroid/widget/ImageView;
    .locals 1

    .line 990
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->thumb:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getTitle()Landroid/widget/TextView;
    .locals 1

    .line 993
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->title:Landroid/widget/TextView;

    return-object v0
.end method
