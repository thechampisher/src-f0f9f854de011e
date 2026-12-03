.class public final Lcom/gunes/tv/VodAdapter;
.super Landroidx/recyclerview/widget/ListAdapter;
.source "VodAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodAdapter$Companion;,
        Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;,
        Lcom/gunes/tv/VodAdapter$VodListItemDiffCallback;,
        Lcom/gunes/tv/VodAdapter$VodViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/ListAdapter<",
        "Lcom/gunes/tv/VodListItem;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodAdapter.kt\ncom/gunes/tv/VodAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,329:1\n1761#2,3:330\n1878#2,3:333\n360#2,7:336\n1617#2,9:343\n1869#2:352\n1870#2:354\n1626#2:355\n1#3:353\n*S KotlinDebug\n*F\n+ 1 VodAdapter.kt\ncom/gunes/tv/VodAdapter\n*L\n84#1:330,3\n295#1:333,3\n307#1:336,7\n311#1:343,9\n311#1:352\n311#1:354\n311#1:355\n311#1:353\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000t\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010!\n\u0002\u0010\u0000\n\u0002\u0008\u000e\u0008\u0007\u0018\u0000 72\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001:\u0004789:B\u00ce\u0001\u0012\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\u0008\u0012\u0014\u0008\u0002\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\u0008\u0012\u0010\u0008\u0002\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u000c\u0012y\u0008\u0002\u0010\r\u001as\u0012\u0013\u0012\u00110\u000f\u00a2\u0006\u000c\u0008\u0010\u0012\u0008\u0008\u0011\u0012\u0004\u0008\u0008(\u0012\u0012\u0013\u0012\u00110\u0013\u00a2\u0006\u000c\u0008\u0010\u0012\u0008\u0008\u0011\u0012\u0004\u0008\u0008(\u0014\u0012\u0013\u0012\u00110\u0013\u00a2\u0006\u000c\u0008\u0010\u0012\u0008\u0008\u0011\u0012\u0004\u0008\u0008(\u0015\u0012\u0013\u0012\u00110\u0013\u00a2\u0006\u000c\u0008\u0010\u0012\u0008\u0008\u0011\u0012\u0004\u0008\u0008(\u0016\u0012\u0013\u0012\u00110\u0017\u00a2\u0006\u000c\u0008\u0010\u0012\u0008\u0008\u0011\u0012\u0004\u0008\u0008(\u0018\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u000e\u00a2\u0006\u0004\u0008\u001a\u0010\u001bJ\u0010\u0010#\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0013H\u0016J\u0018\u0010$\u001a\u00020\u00032\u0006\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020\u0013H\u0016J\u0010\u0010(\u001a\u00020\t2\u0006\u0010)\u001a\u00020\u0003H\u0016J\u0018\u0010*\u001a\u00020\t2\u0006\u0010)\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u0013H\u0016J&\u0010*\u001a\u00020\t2\u0006\u0010)\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u00132\u000c\u0010+\u001a\u0008\u0012\u0004\u0012\u00020-0,H\u0016J&\u0010.\u001a\u00020\t2\u000c\u0010/\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0010\u0008\u0002\u00100\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u000cJ\u0014\u00101\u001a\u00020\t2\u000c\u0010/\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005J\u001a\u00102\u001a\u00020\t2\u0012\u00103\u001a\u000e\u0012\u0004\u0012\u00020\u001e\u0012\u0004\u0012\u00020\u00130\u001dJ\u000e\u00104\u001a\u00020\u00132\u0006\u00105\u001a\u00020\u001eJ\u000c\u00106\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u007f\u0010\r\u001as\u0012\u0013\u0012\u00110\u000f\u00a2\u0006\u000c\u0008\u0010\u0012\u0008\u0008\u0011\u0012\u0004\u0008\u0008(\u0012\u0012\u0013\u0012\u00110\u0013\u00a2\u0006\u000c\u0008\u0010\u0012\u0008\u0008\u0011\u0012\u0004\u0008\u0008(\u0014\u0012\u0013\u0012\u00110\u0013\u00a2\u0006\u000c\u0008\u0010\u0012\u0008\u0008\u0011\u0012\u0004\u0008\u0008(\u0015\u0012\u0013\u0012\u00110\u0013\u00a2\u0006\u000c\u0008\u0010\u0012\u0008\u0008\u0011\u0012\u0004\u0008\u0008(\u0016\u0012\u0013\u0012\u00110\u0017\u00a2\u0006\u000c\u0008\u0010\u0012\u0008\u0008\u0011\u0012\u0004\u0008\u0008(\u0018\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u001e\u0012\u0004\u0012\u00020\u00130\u001dX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010 \"\u0004\u0008!\u0010\"\u00a8\u0006;"
    }
    d2 = {
        "Lcom/gunes/tv/VodAdapter;",
        "Landroidx/recyclerview/widget/ListAdapter;",
        "Lcom/gunes/tv/VodListItem;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "initialItems",
        "",
        "Lcom/gunes/tv/VodListSummary;",
        "onItemClick",
        "Lkotlin/Function1;",
        "",
        "onItemLongClick",
        "onSeeAllClick",
        "Lkotlin/Function0;",
        "onItemKeyDown",
        "Lkotlin/Function5;",
        "Landroid/view/View;",
        "Lkotlin/ParameterName;",
        "name",
        "itemView",
        "",
        "position",
        "itemCount",
        "keyCode",
        "Landroid/view/KeyEvent;",
        "event",
        "",
        "<init>",
        "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function5;)V",
        "progressMap",
        "",
        "",
        "getProgressMap",
        "()Ljava/util/Map;",
        "setProgressMap",
        "(Ljava/util/Map;)V",
        "getItemViewType",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "onViewRecycled",
        "holder",
        "onBindViewHolder",
        "payloads",
        "",
        "",
        "updateItems",
        "newItems",
        "onCommit",
        "addItems",
        "updateProgressMap",
        "newProgressMap",
        "indexOfStreamId",
        "streamId",
        "getItems",
        "Companion",
        "SeeAllViewHolder",
        "VodViewHolder",
        "VodListItemDiffCallback",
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
.field public static final $stable:I

.field public static final Companion:Lcom/gunes/tv/VodAdapter$Companion;

.field private static final PAYLOAD_PROGRESS:Ljava/lang/Object;

.field public static final PREVIEW_LIMIT:I = 0x3c

.field private static final VIEW_TYPE_ITEM:I = 0x0

.field private static final VIEW_TYPE_SEE_ALL:I = 0x1


# instance fields
.field private final onItemClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onItemKeyDown:Lkotlin/jvm/functions/Function5;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function5<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Landroid/view/KeyEvent;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final onItemLongClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onSeeAllClick:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private progressMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$0yQhIwCm8pI32V_F-SbU1cnt7lk(Lkotlin/jvm/functions/Function0;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodAdapter;->updateItems$lambda$0(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Mye3sRad6P1X5RC1qAEuO-PCKsg(Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodAdapter;->_init_$lambda$0(Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/VodAdapter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/VodAdapter$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/VodAdapter;->Companion:Lcom/gunes/tv/VodAdapter$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/VodAdapter;->$stable:I

    .line 40
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/gunes/tv/VodAdapter;->PAYLOAD_PROGRESS:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function5;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function5<",
            "-",
            "Landroid/view/View;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Landroid/view/KeyEvent;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "initialItems"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemClick"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemLongClick"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    new-instance v0, Lcom/gunes/tv/VodAdapter$VodListItemDiffCallback;

    invoke-direct {v0}, Lcom/gunes/tv/VodAdapter$VodListItemDiffCallback;-><init>()V

    check-cast v0, Landroidx/recyclerview/widget/DiffUtil$ItemCallback;

    .line 30
    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/ListAdapter;-><init>(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V

    .line 32
    iput-object p2, p0, Lcom/gunes/tv/VodAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    .line 33
    iput-object p3, p0, Lcom/gunes/tv/VodAdapter;->onItemLongClick:Lkotlin/jvm/functions/Function1;

    .line 34
    iput-object p4, p0, Lcom/gunes/tv/VodAdapter;->onSeeAllClick:Lkotlin/jvm/functions/Function0;

    .line 35
    iput-object p5, p0, Lcom/gunes/tv/VodAdapter;->onItemKeyDown:Lkotlin/jvm/functions/Function5;

    .line 45
    move-object p2, p1

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x2

    const/4 p3, 0x0

    .line 46
    invoke-static {p0, p1, p3, p2, p3}, Lcom/gunes/tv/VodAdapter;->updateItems$default(Lcom/gunes/tv/VodAdapter;Ljava/util/List;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 51
    :cond_0
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodAdapter;->progressMap:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function5;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    .line 31
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_0
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_1

    .line 33
    new-instance p3, Lcom/gunes/tv/VodAdapter$$ExternalSyntheticLambda1;

    invoke-direct {p3}, Lcom/gunes/tv/VodAdapter$$ExternalSyntheticLambda1;-><init>()V

    :cond_1
    and-int/lit8 p7, p6, 0x8

    const/4 v0, 0x0

    if-eqz p7, :cond_2

    move-object p4, v0

    :cond_2
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_3

    move-object p7, v0

    move-object p5, p3

    move-object p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    goto :goto_0

    :cond_3
    move-object p7, p5

    move-object p6, p4

    move-object p4, p2

    move-object p5, p3

    move-object p2, p0

    move-object p3, p1

    .line 30
    :goto_0
    invoke-direct/range {p2 .. p7}, Lcom/gunes/tv/VodAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function5;)V

    return-void
.end method

.method private static final _init_$lambda$0(Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$getOnItemClick$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/gunes/tv/VodAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnItemKeyDown$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function5;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/gunes/tv/VodAdapter;->onItemKeyDown:Lkotlin/jvm/functions/Function5;

    return-object p0
.end method

.method public static final synthetic access$getOnItemLongClick$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/gunes/tv/VodAdapter;->onItemLongClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnSeeAllClick$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function0;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/gunes/tv/VodAdapter;->onSeeAllClick:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public static synthetic updateItems$default(Lcom/gunes/tv/VodAdapter;Ljava/util/List;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 270
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodAdapter;->updateItems(Ljava/util/List;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final updateItems$lambda$0(Lkotlin/jvm/functions/Function0;)V
    .locals 0

    .line 278
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final addItems(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newItems"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 285
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 286
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/VodAdapter;->getItems()Ljava/util/List;

    move-result-object v0

    .line 287
    check-cast v0, Ljava/util/Collection;

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0, v1}, Lcom/gunes/tv/VodAdapter;->updateItems$default(Lcom/gunes/tv/VodAdapter;Ljava/util/List;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    return-void
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 54
    invoke-virtual {p0, p1}, Lcom/gunes/tv/VodAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodListItem;

    .line 55
    instance-of v0, p1, Lcom/gunes/tv/VodListItem$Content;

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 56
    :cond_0
    instance-of p1, p1, Lcom/gunes/tv/VodListItem$SeeAll;

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    .line 54
    :cond_1
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method

.method public final getItems()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;"
        }
    .end annotation

    .line 311
    invoke-virtual {p0}, Lcom/gunes/tv/VodAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v0

    const-string v1, "getCurrentList(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 343
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 352
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 351
    check-cast v2, Lcom/gunes/tv/VodListItem;

    .line 311
    instance-of v3, v2, Lcom/gunes/tv/VodListItem$Content;

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    check-cast v2, Lcom/gunes/tv/VodListItem$Content;

    goto :goto_1

    :cond_1
    move-object v2, v4

    :goto_1
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/gunes/tv/VodListItem$Content;->getSummary()Lcom/gunes/tv/VodListSummary;

    move-result-object v4

    :cond_2
    if-eqz v4, :cond_0

    .line 351
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 355
    :cond_3
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public final getProgressMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter;->progressMap:Ljava/util/Map;

    return-object v0
.end method

.method public final indexOfStreamId(Ljava/lang/String;)I
    .locals 4

    const-string/jumbo v0, "streamId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 307
    invoke-virtual {p0}, Lcom/gunes/tv/VodAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v0

    const-string v1, "getCurrentList(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 337
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 338
    check-cast v2, Lcom/gunes/tv/VodListItem;

    .line 307
    instance-of v3, v2, Lcom/gunes/tv/VodListItem$Content;

    if-eqz v3, :cond_0

    check-cast v2, Lcom/gunes/tv/VodListItem$Content;

    invoke-virtual {v2}, Lcom/gunes/tv/VodListItem$Content;->getSummary()Lcom/gunes/tv/VodListSummary;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    invoke-virtual {p0, p2}, Lcom/gunes/tv/VodAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/VodListItem;

    .line 78
    instance-of v0, p2, Lcom/gunes/tv/VodListItem$Content;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    instance-of v0, p1, Lcom/gunes/tv/VodAdapter$VodViewHolder;

    if-eqz v0, :cond_0

    move-object v1, p1

    check-cast v1, Lcom/gunes/tv/VodAdapter$VodViewHolder;

    :cond_0
    if-eqz v1, :cond_3

    check-cast p2, Lcom/gunes/tv/VodListItem$Content;

    invoke-virtual {p2}, Lcom/gunes/tv/VodListItem$Content;->getSummary()Lcom/gunes/tv/VodListSummary;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/gunes/tv/VodAdapter$VodViewHolder;->bind(Lcom/gunes/tv/VodListSummary;)V

    return-void

    .line 79
    :cond_1
    instance-of p2, p2, Lcom/gunes/tv/VodListItem$SeeAll;

    if-eqz p2, :cond_4

    instance-of p2, p1, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;

    if-eqz p2, :cond_2

    move-object v1, p1

    check-cast v1, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->bind()V

    :cond_3
    return-void

    .line 77
    :cond_4
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "payloads"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    move-object v0, p3

    check-cast v0, Ljava/lang/Iterable;

    .line 330
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 331
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 84
    sget-object v2, Lcom/gunes/tv/VodAdapter;->PAYLOAD_PROGRESS:Ljava/lang/Object;

    if-ne v1, v2, :cond_1

    instance-of v0, p1, Lcom/gunes/tv/VodAdapter$VodViewHolder;

    if-eqz v0, :cond_2

    .line 85
    invoke-virtual {p0, p2}, Lcom/gunes/tv/VodAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/VodListItem;

    .line 86
    instance-of v1, v0, Lcom/gunes/tv/VodListItem$Content;

    if-eqz v1, :cond_2

    .line 87
    check-cast p1, Lcom/gunes/tv/VodAdapter$VodViewHolder;

    check-cast v0, Lcom/gunes/tv/VodListItem$Content;

    invoke-virtual {v0}, Lcom/gunes/tv/VodListItem$Content;->getSummary()Lcom/gunes/tv/VodListSummary;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodAdapter$VodViewHolder;->bindProgress(Lcom/gunes/tv/VodListSummary;)V

    return-void

    .line 91
    :cond_2
    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/ListAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V

    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 2

    const-string v0, "parent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemVodCardBinding;

    move-result-object p1

    const-string v0, "inflate(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 63
    new-instance p2, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;-><init>(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/databinding/ItemVodCardBinding;)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p2

    .line 65
    :cond_0
    new-instance p2, Lcom/gunes/tv/VodAdapter$VodViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/VodAdapter$VodViewHolder;-><init>(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/databinding/ItemVodCardBinding;)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p2
.end method

.method public onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    instance-of v0, p1, Lcom/gunes/tv/VodAdapter$VodViewHolder;

    if-eqz v0, :cond_0

    .line 71
    move-object v0, p1

    check-cast v0, Lcom/gunes/tv/VodAdapter$VodViewHolder;

    invoke-virtual {v0}, Lcom/gunes/tv/VodAdapter$VodViewHolder;->getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 73
    :cond_0
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/ListAdapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    return-void
.end method

.method public final setProgressMap(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    iput-object p1, p0, Lcom/gunes/tv/VodAdapter;->progressMap:Ljava/util/Map;

    return-void
.end method

.method public final updateItems(Ljava/util/List;Lkotlin/jvm/functions/Function0;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newItems"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 271
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 272
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/VodListSummary;

    .line 273
    new-instance v3, Lcom/gunes/tv/VodListItem$Content;

    invoke-direct {v3, v2}, Lcom/gunes/tv/VodListItem$Content;-><init>(Lcom/gunes/tv/VodListSummary;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 275
    :cond_0
    iget-object v1, p0, Lcom/gunes/tv/VodAdapter;->onSeeAllClick:Lkotlin/jvm/functions/Function0;

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v1, 0x3c

    if-lt p1, v1, :cond_1

    .line 276
    sget-object p1, Lcom/gunes/tv/VodListItem$SeeAll;->INSTANCE:Lcom/gunes/tv/VodListItem$SeeAll;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 278
    :cond_1
    check-cast v0, Ljava/util/List;

    if-eqz p2, :cond_2

    new-instance p1, Lcom/gunes/tv/VodAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Lcom/gunes/tv/VodAdapter$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    invoke-virtual {p0, v0, p1}, Lcom/gunes/tv/VodAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final updateProgressMap(Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newProgressMap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 291
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter;->progressMap:Ljava/util/Map;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 292
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter;->progressMap:Ljava/util/Map;

    .line 293
    iput-object p1, p0, Lcom/gunes/tv/VodAdapter;->progressMap:Ljava/util/Map;

    .line 295
    invoke-virtual {p0}, Lcom/gunes/tv/VodAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v1

    const-string v2, "getCurrentList(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 334
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    if-gez v2, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    check-cast v3, Lcom/gunes/tv/VodListItem;

    .line 296
    instance-of v5, v3, Lcom/gunes/tv/VodListItem$Content;

    if-eqz v5, :cond_2

    .line 297
    check-cast v3, Lcom/gunes/tv/VodListItem$Content;

    invoke-virtual {v3}, Lcom/gunes/tv/VodListItem$Content;->getSummary()Lcom/gunes/tv/VodListSummary;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/gunes/tv/VodProgressLookupKt;->resolveProgressForStream(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    .line 298
    invoke-virtual {v3}, Lcom/gunes/tv/VodListItem$Content;->getSummary()Lcom/gunes/tv/VodListSummary;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/gunes/tv/VodProgressLookupKt;->resolveProgressForStream(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    .line 299
    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 300
    sget-object v3, Lcom/gunes/tv/VodAdapter;->PAYLOAD_PROGRESS:Ljava/lang/Object;

    invoke-virtual {p0, v2, v3}, Lcom/gunes/tv/VodAdapter;->notifyItemChanged(ILjava/lang/Object;)V

    :cond_2
    move v2, v4

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method
