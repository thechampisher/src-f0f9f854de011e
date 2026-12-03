.class public final Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "WebBrowserFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\r\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u000f\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000cR\u0011\u0010\u0011\u001a\u00020\u0012\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "view",
        "Landroid/view/View;",
        "<init>",
        "(Landroid/view/View;)V",
        "contentContainer",
        "getContentContainer",
        "()Landroid/view/View;",
        "tvTitle",
        "Landroid/widget/TextView;",
        "getTvTitle",
        "()Landroid/widget/TextView;",
        "tvUrl",
        "getTvUrl",
        "tvTime",
        "getTvTime",
        "btnDelete",
        "Landroid/widget/ImageButton;",
        "getBtnDelete",
        "()Landroid/widget/ImageButton;",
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
.field private final btnDelete:Landroid/widget/ImageButton;

.field private final contentContainer:Landroid/view/View;

.field private final tvTime:Landroid/widget/TextView;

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

    .line 5805
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 5806
    sget v0, Lcom/gunes/tv/R$id;->layoutHistoryItemContent:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->contentContainer:Landroid/view/View;

    .line 5807
    sget v0, Lcom/gunes/tv/R$id;->tvHistoryItemTitle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->tvTitle:Landroid/widget/TextView;

    .line 5808
    sget v0, Lcom/gunes/tv/R$id;->tvHistoryItemUrl:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->tvUrl:Landroid/widget/TextView;

    .line 5809
    sget v0, Lcom/gunes/tv/R$id;->tvHistoryItemTime:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->tvTime:Landroid/widget/TextView;

    .line 5810
    sget v0, Lcom/gunes/tv/R$id;->btnDeleteHistory:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->btnDelete:Landroid/widget/ImageButton;

    return-void
.end method


# virtual methods
.method public final getBtnDelete()Landroid/widget/ImageButton;
    .locals 1

    .line 5810
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->btnDelete:Landroid/widget/ImageButton;

    return-object v0
.end method

.method public final getContentContainer()Landroid/view/View;
    .locals 1

    .line 5806
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->contentContainer:Landroid/view/View;

    return-object v0
.end method

.method public final getTvTime()Landroid/widget/TextView;
    .locals 1

    .line 5809
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->tvTime:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTvTitle()Landroid/widget/TextView;
    .locals 1

    .line 5807
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->tvTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTvUrl()Landroid/widget/TextView;
    .locals 1

    .line 5808
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->tvUrl:Landroid/widget/TextView;

    return-object v0
.end method
