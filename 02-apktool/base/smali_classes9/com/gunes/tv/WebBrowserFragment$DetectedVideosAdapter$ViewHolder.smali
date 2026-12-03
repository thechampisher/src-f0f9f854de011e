.class public final Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "WebBrowserFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\t\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0011\u0010\u000c\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\tR\u0011\u0010\u000e\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\t\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "view",
        "Landroid/view/View;",
        "<init>",
        "(Landroid/view/View;)V",
        "tvBadge",
        "Landroid/widget/TextView;",
        "getTvBadge",
        "()Landroid/widget/TextView;",
        "tvRecommended",
        "getTvRecommended",
        "tvTitle",
        "getTvTitle",
        "tvUrl",
        "getTvUrl",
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


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final tvBadge:Landroid/widget/TextView;

.field private final tvRecommended:Landroid/widget/TextView;

.field private final tvTitle:Landroid/widget/TextView;

.field private final tvUrl:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3206
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 3207
    sget v0, Lcom/gunes/tv/R$id;->tv_stream_format_badge:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->tvBadge:Landroid/widget/TextView;

    .line 3208
    sget v0, Lcom/gunes/tv/R$id;->tv_stream_recommended_badge:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->tvRecommended:Landroid/widget/TextView;

    .line 3209
    sget v0, Lcom/gunes/tv/R$id;->tv_stream_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->tvTitle:Landroid/widget/TextView;

    .line 3210
    sget v0, Lcom/gunes/tv/R$id;->tv_stream_url_snippet:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->tvUrl:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final getTvBadge()Landroid/widget/TextView;
    .locals 1

    .line 3207
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->tvBadge:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTvRecommended()Landroid/widget/TextView;
    .locals 1

    .line 3208
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->tvRecommended:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTvTitle()Landroid/widget/TextView;
    .locals 1

    .line 3209
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->tvTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTvUrl()Landroid/widget/TextView;
    .locals 1

    .line 3210
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->tvUrl:Landroid/widget/TextView;

    return-object v0
.end method
