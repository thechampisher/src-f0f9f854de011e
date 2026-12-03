.class public final Lcom/gunes/tv/VodSearchFragment$setupKeyboardRecyclerView$3;
.super Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
.source "VodSearchFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodSearchFragment;->setupKeyboardRecyclerView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\u0016\u00a8\u0006\u0005"
    }
    d2 = {
        "com/gunes/tv/VodSearchFragment$setupKeyboardRecyclerView$3",
        "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
        "getSpanSize",
        "",
        "position",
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
.field final synthetic this$0:Lcom/gunes/tv/VodSearchFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodSearchFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$setupKeyboardRecyclerView$3;->this$0:Lcom/gunes/tv/VodSearchFragment;

    .line 714
    invoke-direct {p0}, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public getSpanSize(I)I
    .locals 1

    .line 716
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$setupKeyboardRecyclerView$3;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodSearchFragment;->access$getKeyboardKeys$p(Lcom/gunes/tv/VodSearchFragment;)Ljava/util/ArrayList;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodSearchFragment$KeyModel;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getSpanSize()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x2

    return p1
.end method
