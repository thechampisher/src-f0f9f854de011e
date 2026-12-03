.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Lcom/gunes/tv/WebBrowserFragment;

.field public final synthetic f$2:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Lcom/gunes/tv/WebBrowserFragment;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda46;->f$0:Ljava/util/List;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda46;->f$1:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda46;->f$2:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda46;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda46;->f$0:Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda46;->f$1:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda46;->f$2:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda46;->f$3:Landroid/widget/TextView;

    move-object v4, p1

    check-cast v4, Lcom/gunes/tv/BrowserBookmarkManager$BookmarkItem;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/WebBrowserFragment;->$r8$lambda$BGHqM-JMBbKSpd9Q7QpvJhvEAjQ(Ljava/util/List;Lcom/gunes/tv/WebBrowserFragment;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Lcom/gunes/tv/BrowserBookmarkManager$BookmarkItem;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
