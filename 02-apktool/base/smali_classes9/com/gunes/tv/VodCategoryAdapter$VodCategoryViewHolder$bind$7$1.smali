.class public final Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$7$1;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "VodCategoryAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind(Lcom/gunes/tv/VodCategory;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$7$1",
        "Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;",
        "onScrolled",
        "",
        "recyclerView",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "dx",
        "",
        "dy",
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
.field final synthetic this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

.field final synthetic this$1:Lcom/gunes/tv/VodCategoryAdapter;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Lcom/gunes/tv/VodCategoryAdapter;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$7$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    iput-object p2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$7$1;->this$1:Lcom/gunes/tv/VodCategoryAdapter;

    .line 249
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 1

    const-string/jumbo v0, "recyclerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 251
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V

    if-eqz p2, :cond_1

    .line 253
    iget-object p2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$7$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-static {p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->access$getLastBoundKey$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p3, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$7$1;->this$1:Lcom/gunes/tv/VodCategoryAdapter;

    .line 254
    invoke-static {p3}, Lcom/gunes/tv/VodCategoryAdapter;->access$getScrollStates$p(Lcom/gunes/tv/VodCategoryAdapter;)Ljava/util/Map;

    move-result-object p3

    .line 255
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 254
    :goto_0
    invoke-interface {p3, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method
