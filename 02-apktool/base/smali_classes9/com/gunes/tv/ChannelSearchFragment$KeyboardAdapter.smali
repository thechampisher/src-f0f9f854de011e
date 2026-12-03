.class public final Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ChannelSearchFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/ChannelSearchFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "KeyboardAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\u0008\u0086\u0004\u0018\u00002\u0010\u0012\u000c\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u0018BC\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\u0008\u0012\u0018\u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\t0\u000b\u00a2\u0006\u0004\u0008\r\u0010\u000eJ \u0010\u000f\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J \u0010\u0014\u001a\u00020\t2\u000e\u0010\u0015\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u0013H\u0016J\u0008\u0010\u0017\u001a\u00020\u0013H\u0016R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\t0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;",
        "Lcom/gunes/tv/ChannelSearchFragment;",
        "keys",
        "",
        "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;",
        "onKeyClick",
        "Lkotlin/Function1;",
        "",
        "onKeyLongClick",
        "Lkotlin/Function2;",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/ChannelSearchFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "",
        "onBindViewHolder",
        "holder",
        "position",
        "getItemCount",
        "KeyViewHolder",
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
.field private final keys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;",
            ">;"
        }
    .end annotation
.end field

.field private final onKeyClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onKeyLongClick:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;",
            "Landroid/view/View;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/gunes/tv/ChannelSearchFragment;


# direct methods
.method public constructor <init>(Lcom/gunes/tv/ChannelSearchFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;",
            "-",
            "Landroid/view/View;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "keys"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onKeyClick"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onKeyLongClick"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1473
    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 1474
    iput-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->keys:Ljava/util/List;

    .line 1475
    iput-object p3, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->onKeyClick:Lkotlin/jvm/functions/Function1;

    .line 1476
    iput-object p4, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->onKeyLongClick:Lkotlin/jvm/functions/Function2;

    return-void
.end method

.method public static final synthetic access$getOnKeyClick$p(Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 1473
    iget-object p0, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->onKeyClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnKeyLongClick$p(Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 1473
    iget-object p0, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->onKeyLongClick:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 1488
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->keys:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 1473
    check-cast p1, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->onBindViewHolder(Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;I)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1485
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->keys:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;->bind(Lcom/gunes/tv/ChannelSearchFragment$KeyModel;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 1473
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;
    .locals 2

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1480
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/gunes/tv/R$layout;->item_keyboard_key:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 1481
    new-instance p2, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;-><init>(Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;Landroid/view/View;)V

    return-object p2
.end method
