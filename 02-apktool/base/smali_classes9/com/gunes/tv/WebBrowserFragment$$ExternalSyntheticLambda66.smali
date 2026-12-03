.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Lcom/gunes/tv/WebBrowserFragment;

.field public final synthetic f$2:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/widget/Button;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Lcom/gunes/tv/WebBrowserFragment;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/Button;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;->f$0:Ljava/util/List;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;->f$1:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;->f$2:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;->f$4:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;->f$0:Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;->f$1:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;->f$2:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda66;->f$4:Landroid/widget/Button;

    move-object v5, p1

    check-cast v5, Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/WebBrowserFragment;->$r8$lambda$rPis2vdsyto9uVBH1JnNvI3NSLU(Ljava/util/List;Lcom/gunes/tv/WebBrowserFragment;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/Button;Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
