.class public final Lcom/gunes/tv/CategorySortAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "CategorySortAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/CategorySortAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/CategorySortAdapter$ViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0011\u0008\u0007\u0018\u00002\u000c\u0012\u0008\u0012\u00060\u0002R\u00020\u00000\u0001:\u0001+Bs\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u0018\u0010\t\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00050\n\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u0016\u0008\u0002\u0010\u000b\u001a\u0010\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007\u0012\u0016\u0008\u0002\u0010\r\u001a\u0010\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\u000f\u0010\u0010J\u0010\u0010\u0017\u001a\u00020\u00152\u0006\u0010\u0018\u001a\u00020\u000eH\u0016J\u001c\u0010\u0019\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u000eH\u0016J\u0014\u0010\u001d\u001a\u00020\u00082\n\u0010\u001e\u001a\u00060\u0002R\u00020\u0000H\u0016J\u001c\u0010\u001f\u001a\u00020\u00082\n\u0010\u001e\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u0018\u001a\u00020\u000eH\u0016J\u001c\u0010 \u001a\u00020\u00082\n\u0010\u001e\u001a\u00060\u0002R\u00020\u00002\u0006\u0010!\u001a\u00020\u0013H\u0002J\u001c\u0010\"\u001a\u00020\u00082\n\u0010\u001e\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u0018\u001a\u00020\u000eH\u0002J\u0006\u0010#\u001a\u00020\u0008J\u0018\u0010$\u001a\u00020\u00082\u0006\u0010%\u001a\u00020\u000e2\u0006\u0010&\u001a\u00020\u000eH\u0002J\u0008\u0010\'\u001a\u00020\u000eH\u0016J\u0016\u0010(\u001a\u00020\u00132\u0006\u0010)\u001a\u00020\u000e2\u0006\u0010*\u001a\u00020\u000eR\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\t\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00050\n\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u000b\u001a\u0010\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\r\u001a\u0010\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0016\u00a8\u0006,"
    }
    d2 = {
        "Lcom/gunes/tv/CategorySortAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/CategorySortAdapter$ViewHolder;",
        "items",
        "",
        "",
        "onItemClick",
        "Lkotlin/Function1;",
        "",
        "onOrderChanged",
        "",
        "onStartDrag",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "onScrollRequest",
        "",
        "<init>",
        "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V",
        "selectedPosition",
        "isTvRemoteInput",
        "",
        "suppressNextClickItemId",
        "",
        "Ljava/lang/Long;",
        "getItemId",
        "position",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "onViewRecycled",
        "holder",
        "onBindViewHolder",
        "updateViewStyle",
        "isSelected",
        "startSelection",
        "stopSelection",
        "moveItemManually",
        "fromPos",
        "toPos",
        "getItemCount",
        "onItemMove",
        "from",
        "to",
        "ViewHolder",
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
.field private isTvRemoteInput:Z

.field private items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final onItemClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onOrderChanged:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onScrollRequest:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onStartDrag:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private selectedPosition:I

.field private suppressNextClickItemId:Ljava/lang/Long;


# direct methods
.method public static synthetic $r8$lambda$8GV_nGQY4ymaJA_92ABV43SiMKA(Lcom/gunes/tv/CategorySortAdapter;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/CategorySortAdapter;->onBindViewHolder$lambda$2$0(Lcom/gunes/tv/CategorySortAdapter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Q0huEabcsTOPbwHpXPbA9I-mEss(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Lcom/gunes/tv/CategorySortAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/CategorySortAdapter;->onBindViewHolder$lambda$2(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Lcom/gunes/tv/CategorySortAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$a3FDZcwlkdS2mpsvXSex7GqGTEk(Lcom/gunes/tv/CategorySortAdapter;Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/CategorySortAdapter;->onBindViewHolder$lambda$0(Lcom/gunes/tv/CategorySortAdapter;Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fTO7Rvs2FPAXCoi1cvEmnOMAz8U(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Lcom/gunes/tv/CategorySortAdapter;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/CategorySortAdapter;->onBindViewHolder$lambda$1(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Lcom/gunes/tv/CategorySortAdapter;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemClick"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onOrderChanged"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/gunes/tv/CategorySortAdapter;->items:Ljava/util/List;

    .line 15
    iput-object p2, p0, Lcom/gunes/tv/CategorySortAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    .line 16
    iput-object p3, p0, Lcom/gunes/tv/CategorySortAdapter;->onOrderChanged:Lkotlin/jvm/functions/Function1;

    .line 17
    iput-object p4, p0, Lcom/gunes/tv/CategorySortAdapter;->onStartDrag:Lkotlin/jvm/functions/Function1;

    .line 18
    iput-object p5, p0, Lcom/gunes/tv/CategorySortAdapter;->onScrollRequest:Lkotlin/jvm/functions/Function1;

    const/4 p1, -0x1

    .line 21
    iput p1, p0, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    const/4 p1, 0x1

    .line 28
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CategorySortAdapter;->setHasStableIds(Z)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p7, p6, 0x8

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move-object p4, v0

    :cond_0
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_1

    move-object p6, v0

    goto :goto_0

    :cond_1
    move-object p6, p5

    :goto_0
    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    .line 13
    invoke-direct/range {p1 .. p6}, Lcom/gunes/tv/CategorySortAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private final moveItemManually(II)V
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter;->items:Ljava/util/List;

    invoke-static {v0, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 194
    iput p2, p0, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    .line 195
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/CategorySortAdapter;->notifyItemMoved(II)V

    .line 196
    iget-object p1, p0, Lcom/gunes/tv/CategorySortAdapter;->onScrollRequest:Lkotlin/jvm/functions/Function1;

    if-eqz p1, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static final onBindViewHolder$lambda$0(Lcom/gunes/tv/CategorySortAdapter;Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Ljava/lang/String;Landroid/view/View;)V
    .locals 4

    .line 66
    iget-object p3, p0, Lcom/gunes/tv/CategorySortAdapter;->suppressNextClickItemId:Ljava/lang/Long;

    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getItemId()J

    move-result-wide v0

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long p1, v2, v0

    if-nez p1, :cond_1

    const/4 p1, 0x0

    .line 67
    iput-object p1, p0, Lcom/gunes/tv/CategorySortAdapter;->suppressNextClickItemId:Ljava/lang/Long;

    return-void

    .line 70
    :cond_1
    :goto_0
    iget p1, p0, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    const/4 p3, -0x1

    if-eq p1, p3, :cond_2

    .line 71
    invoke-virtual {p0}, Lcom/gunes/tv/CategorySortAdapter;->stopSelection()V

    return-void

    .line 73
    :cond_2
    iget-object p0, p0, Lcom/gunes/tv/CategorySortAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Lcom/gunes/tv/CategorySortAdapter;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-virtual {p0}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getBindingAdapterPosition()I

    move-result p2

    if-lez p2, :cond_1

    iget p2, p1, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1

    .line 81
    invoke-virtual {p0}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getBindingAdapterPosition()I

    move-result p2

    invoke-direct {p1, p0, p2}, Lcom/gunes/tv/CategorySortAdapter;->startSelection(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;I)V

    .line 85
    iget-boolean p2, p1, Lcom/gunes/tv/CategorySortAdapter;->isTvRemoteInput:Z

    if-nez p2, :cond_0

    .line 86
    iget-object p1, p1, Lcom/gunes/tv/CategorySortAdapter;->onStartDrag:Lkotlin/jvm/functions/Function1;

    if-eqz p1, :cond_0

    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static final onBindViewHolder$lambda$2(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Lcom/gunes/tv/CategorySortAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 5

    .line 95
    invoke-virtual {p0}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getBindingAdapterPosition()I

    move-result p2

    .line 98
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 99
    iput-boolean v1, p1, Lcom/gunes/tv/CategorySortAdapter;->isTvRemoteInput:Z

    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 102
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    new-instance v2, Lcom/gunes/tv/CategorySortAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v2, p1}, Lcom/gunes/tv/CategorySortAdapter$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/CategorySortAdapter;)V

    const-wide/16 v3, 0xc8

    invoke-virtual {v0, v2, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 105
    :cond_1
    :goto_0
    iget v0, p1, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_2

    .line 106
    invoke-static {p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p3, p4}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->handleRemoteLongPress(ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    .line 115
    :cond_2
    iget p0, p1, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    if-eq p0, v2, :cond_8

    if-ne p2, p0, :cond_8

    .line 116
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x4

    if-eq p3, p0, :cond_7

    const/16 p0, 0x6f

    if-eq p3, p0, :cond_7

    const/16 p0, 0x13

    if-eq p3, p0, :cond_5

    const/16 p0, 0x14

    if-eq p3, p0, :cond_3

    goto :goto_1

    .line 123
    :cond_3
    iget-object p0, p1, Lcom/gunes/tv/CategorySortAdapter;->items:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, v1

    if-ge p2, p0, :cond_4

    add-int/lit8 p0, p2, 0x1

    invoke-direct {p1, p2, p0}, Lcom/gunes/tv/CategorySortAdapter;->moveItemManually(II)V

    :cond_4
    return v1

    :cond_5
    if-le p2, v1, :cond_6

    add-int/lit8 p0, p2, -0x1

    .line 119
    invoke-direct {p1, p2, p0}, Lcom/gunes/tv/CategorySortAdapter;->moveItemManually(II)V

    :cond_6
    return v1

    .line 127
    :cond_7
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter;->stopSelection()V

    return v1

    :cond_8
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method private static final onBindViewHolder$lambda$2$0(Lcom/gunes/tv/CategorySortAdapter;)V
    .locals 1

    const/4 v0, 0x0

    .line 102
    iput-boolean v0, p0, Lcom/gunes/tv/CategorySortAdapter;->isTvRemoteInput:Z

    return-void
.end method

.method private final startSelection(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;I)V
    .locals 2

    .line 178
    iput p2, p0, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    .line 179
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getItemId()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/CategorySortAdapter;->suppressNextClickItemId:Ljava/lang/Long;

    const/4 v0, 0x1

    .line 180
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/CategorySortAdapter;->updateViewStyle(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Z)V

    .line 181
    iget-object p1, p0, Lcom/gunes/tv/CategorySortAdapter;->onScrollRequest:Lkotlin/jvm/functions/Function1;

    if-eqz p1, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private final updateViewStyle(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Z)V
    .locals 6

    .line 138
    iget-object v0, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 140
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v2, "category_action_active_bg"

    invoke-virtual {v1, v0, v2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    const v2, 0x3f8a3d71    # 1.08f

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v1, :cond_2

    .line 141
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v4, "category_action_inactive_bg"

    invoke-virtual {v1, v0, v4}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 142
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v4, "category_action_text"

    invoke-virtual {v1, v0, v4}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 160
    iget-object p2, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppColors;->success(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 161
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getTvName()Landroid/widget/TextView;

    move-result-object p2

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 162
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getIvDrag()Landroid/widget/ImageView;

    move-result-object p2

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 163
    iget-object p2, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2, v2}, Landroid/view/View;->setScaleX(F)V

    .line 164
    iget-object p1, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleY(F)V

    return-void

    .line 166
    :cond_1
    iget-object p2, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    const v1, 0x1080062

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 167
    new-instance p2, Landroid/util/TypedValue;

    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    .line 168
    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$attr;->textColor:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p2, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 169
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getTvName()Landroid/widget/TextView;

    move-result-object v0

    iget v1, p2, Landroid/util/TypedValue;->data:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 170
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getIvDrag()Landroid/widget/ImageView;

    move-result-object v0

    iget p2, p2, Landroid/util/TypedValue;->data:I

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 171
    iget-object p2, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2, v3}, Landroid/view/View;->setScaleX(F)V

    .line 172
    iget-object p1, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->setScaleY(F)V

    return-void

    .line 145
    :cond_2
    :goto_0
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/AppColors;->categoryActionActiveBackground(Landroid/content/Context;)I

    move-result v1

    .line 146
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v0}, Lcom/gunes/tv/AppColors;->categoryActionInactiveBackground(Landroid/content/Context;)I

    move-result v4

    .line 147
    sget-object v5, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v5, v0}, Lcom/gunes/tv/AppColors;->categoryActionText(Landroid/content/Context;)I

    move-result v0

    .line 148
    iget-object v5, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    move v1, v4

    :goto_1
    invoke-virtual {v5, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 149
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getTvName()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getIvDrag()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    if-eqz p2, :cond_4

    .line 152
    iget-object p2, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2, v2}, Landroid/view/View;->setScaleX(F)V

    .line 153
    iget-object p1, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleY(F)V

    return-void

    .line 155
    :cond_4
    iget-object p2, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2, v3}, Landroid/view/View;->setScaleX(F)V

    .line 156
    iget-object p1, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemId(I)J
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 13
    check-cast p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/CategorySortAdapter;->onBindViewHolder(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;I)V
    .locals 3

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 59
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->cancelRemoteLongPress()V

    .line 60
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->getTvName()Landroid/widget/TextView;

    move-result-object v1

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    iget v1, p0, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    if-ne p2, v1, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/CategorySortAdapter;->updateViewStyle(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Z)V

    .line 65
    iget-object p2, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    new-instance v1, Lcom/gunes/tv/CategorySortAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, v0}, Lcom/gunes/tv/CategorySortAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/CategorySortAdapter;Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    iget-object p2, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    const-string v0, "itemView"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/CategorySortAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p0}, Lcom/gunes/tv/CategorySortAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Lcom/gunes/tv/CategorySortAdapter;)V

    invoke-static {p2, v0}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 94
    iget-object p2, p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->itemView:Landroid/view/View;

    new-instance v0, Lcom/gunes/tv/CategorySortAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1, p0}, Lcom/gunes/tv/CategorySortAdapter$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;Lcom/gunes/tv/CategorySortAdapter;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 13
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/CategorySortAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/CategorySortAdapter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/CategorySortAdapter$ViewHolder;
    .locals 2

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/gunes/tv/R$layout;->item_category_sort:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 49
    new-instance p2, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;-><init>(Lcom/gunes/tv/CategorySortAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public final onItemMove(II)Z
    .locals 1

    if-eqz p2, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 204
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter;->items:Ljava/util/List;

    invoke-static {v0, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 206
    iput p2, p0, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    .line 207
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/CategorySortAdapter;->notifyItemMoved(II)V

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 13
    check-cast p1, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/CategorySortAdapter;->onViewRecycled(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/gunes/tv/CategorySortAdapter$ViewHolder;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-virtual {p1}, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->cancelRemoteLongPress()V

    .line 54
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    return-void
.end method

.method public final stopSelection()V
    .locals 3

    .line 185
    iget v0, p0, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    const/4 v1, -0x1

    .line 186
    iput v1, p0, Lcom/gunes/tv/CategorySortAdapter;->selectedPosition:I

    const/4 v2, 0x0

    .line 187
    iput-object v2, p0, Lcom/gunes/tv/CategorySortAdapter;->suppressNextClickItemId:Ljava/lang/Long;

    if-eq v0, v1, :cond_0

    .line 188
    invoke-virtual {p0, v0}, Lcom/gunes/tv/CategorySortAdapter;->notifyItemChanged(I)V

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter;->onOrderChanged:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/gunes/tv/CategorySortAdapter;->items:Ljava/util/List;

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
