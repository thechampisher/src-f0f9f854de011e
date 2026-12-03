.class public final Lcom/gunes/tv/VodGridAdapter;
.super Landroidx/recyclerview/widget/ListAdapter;
.source "VodListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodGridAdapter$Companion;,
        Lcom/gunes/tv/VodGridAdapter$GridDiffCallback;,
        Lcom/gunes/tv/VodGridAdapter$GridViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/ListAdapter<",
        "Lcom/gunes/tv/VodListSummary;",
        "Lcom/gunes/tv/VodGridAdapter$GridViewHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodListFragment.kt\ncom/gunes/tv/VodGridAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1566:1\n1761#2,3:1567\n1878#2,3:1570\n*S KotlinDebug\n*F\n+ 1 VodListFragment.kt\ncom/gunes/tv/VodGridAdapter\n*L\n1378#1:1567,3\n1546#1:1570,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010!\n\u0002\u0010\u0000\n\u0002\u0008\u0007\u0008\u0007\u0018\u0000 \"2\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001:\u0003\"#$B1\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0014\u0008\u0002\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0018\u0010\u0015\u001a\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\rH\u0016J\u0018\u0010\u0019\u001a\u00020\u00062\u0006\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u001b\u001a\u00020\rH\u0016J&\u0010\u0019\u001a\u00020\u00062\u0006\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u001b\u001a\u00020\r2\u000c\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u001e0\u001dH\u0016J\u0010\u0010\u001f\u001a\u00020\u00062\u0006\u0010\u001a\u001a\u00020\u0003H\u0016J\u001a\u0010 \u001a\u00020\u00062\u0012\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000bR\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R(\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u000f\"\u0004\u0008\u0014\u0010\u0011\u00a8\u0006%"
    }
    d2 = {
        "Lcom/gunes/tv/VodGridAdapter;",
        "Landroidx/recyclerview/widget/ListAdapter;",
        "Lcom/gunes/tv/VodListSummary;",
        "Lcom/gunes/tv/VodGridAdapter$GridViewHolder;",
        "onItemClick",
        "Lkotlin/Function1;",
        "",
        "onItemLongClick",
        "<init>",
        "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V",
        "progressMap",
        "",
        "",
        "",
        "getProgressMap",
        "()Ljava/util/Map;",
        "setProgressMap",
        "(Ljava/util/Map;)V",
        "sourceNameMap",
        "getSourceNameMap",
        "setSourceNameMap",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "onBindViewHolder",
        "holder",
        "position",
        "payloads",
        "",
        "",
        "onViewRecycled",
        "updateProgressMap",
        "newProgressMap",
        "Companion",
        "GridViewHolder",
        "GridDiffCallback",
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

.field public static final Companion:Lcom/gunes/tv/VodGridAdapter$Companion;

.field private static final PAYLOAD_PROGRESS:Ljava/lang/Object;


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

.field private sourceNameMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$RihG4Vp2_7ZfXSRpubnQolefKIc(Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodGridAdapter;->_init_$lambda$0(Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/VodGridAdapter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/VodGridAdapter$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/VodGridAdapter;->Companion:Lcom/gunes/tv/VodGridAdapter$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/VodGridAdapter;->$stable:I

    .line 1359
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/gunes/tv/VodGridAdapter;->PAYLOAD_PROGRESS:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "onItemClick"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemLongClick"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1357
    new-instance v0, Lcom/gunes/tv/VodGridAdapter$GridDiffCallback;

    invoke-direct {v0}, Lcom/gunes/tv/VodGridAdapter$GridDiffCallback;-><init>()V

    check-cast v0, Landroidx/recyclerview/widget/DiffUtil$ItemCallback;

    .line 1354
    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/ListAdapter;-><init>(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V

    .line 1355
    iput-object p1, p0, Lcom/gunes/tv/VodGridAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    .line 1356
    iput-object p2, p0, Lcom/gunes/tv/VodGridAdapter;->onItemLongClick:Lkotlin/jvm/functions/Function1;

    .line 1363
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodGridAdapter;->progressMap:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 1356
    new-instance p2, Lcom/gunes/tv/VodGridAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/gunes/tv/VodGridAdapter$$ExternalSyntheticLambda0;-><init>()V

    .line 1354
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VodGridAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final _init_$lambda$0(Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1356
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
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

    .line 1363
    iget-object v0, p0, Lcom/gunes/tv/VodGridAdapter;->progressMap:Ljava/util/Map;

    return-object v0
.end method

.method public final getSourceNameMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1364
    iget-object v0, p0, Lcom/gunes/tv/VodGridAdapter;->sourceNameMap:Ljava/util/Map;

    return-object v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 1354
    check-cast p1, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodGridAdapter;->onBindViewHolder(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;I)V

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V
    .locals 0

    .line 1354
    check-cast p1, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;

    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/VodGridAdapter;->onBindViewHolder(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;ILjava/util/List;)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;I)V
    .locals 6

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1372
    invoke-virtual {p0, p2}, Lcom/gunes/tv/VodGridAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lcom/gunes/tv/VodListSummary;

    .line 1373
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/gunes/tv/VodGridAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    iget-object v3, p0, Lcom/gunes/tv/VodGridAdapter;->onItemLongClick:Lkotlin/jvm/functions/Function1;

    iget-object v4, p0, Lcom/gunes/tv/VodGridAdapter;->progressMap:Ljava/util/Map;

    iget-object v5, p0, Lcom/gunes/tv/VodGridAdapter;->sourceNameMap:Ljava/util/Map;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->bind(Lcom/gunes/tv/VodListSummary;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Ljava/util/Map;)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;ILjava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodGridAdapter$GridViewHolder;",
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

    .line 1377
    invoke-virtual {p0, p2}, Lcom/gunes/tv/VodGridAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lcom/gunes/tv/VodListSummary;

    .line 1378
    check-cast p3, Ljava/lang/Iterable;

    .line 1567
    instance-of p2, p3, Ljava/util/Collection;

    if-eqz p2, :cond_0

    move-object p2, p3

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 1568
    :cond_0
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 1378
    sget-object v0, Lcom/gunes/tv/VodGridAdapter;->PAYLOAD_PROGRESS:Ljava/lang/Object;

    if-ne p3, v0, :cond_1

    .line 1379
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/gunes/tv/VodGridAdapter;->progressMap:Ljava/util/Map;

    invoke-virtual {p1, v1, p2}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->bindProgress(Lcom/gunes/tv/VodListSummary;Ljava/util/Map;)V

    return-void

    .line 1382
    :cond_2
    :goto_0
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/gunes/tv/VodGridAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    iget-object v3, p0, Lcom/gunes/tv/VodGridAdapter;->onItemLongClick:Lkotlin/jvm/functions/Function1;

    iget-object v4, p0, Lcom/gunes/tv/VodGridAdapter;->progressMap:Ljava/util/Map;

    iget-object v5, p0, Lcom/gunes/tv/VodGridAdapter;->sourceNameMap:Ljava/util/Map;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->bind(Lcom/gunes/tv/VodListSummary;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Ljava/util/Map;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 1354
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodGridAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/VodGridAdapter$GridViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/VodGridAdapter$GridViewHolder;
    .locals 2

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1367
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/gunes/tv/R$layout;->item_vod_card:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 1368
    new-instance p2, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p2, p1}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 1354
    check-cast p1, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/VodGridAdapter;->onViewRecycled(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1386
    invoke-virtual {p1}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 1387
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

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

    .line 1363
    iput-object p1, p0, Lcom/gunes/tv/VodGridAdapter;->progressMap:Ljava/util/Map;

    return-void
.end method

.method public final setSourceNameMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1364
    iput-object p1, p0, Lcom/gunes/tv/VodGridAdapter;->sourceNameMap:Ljava/util/Map;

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

    .line 1542
    iget-object v0, p0, Lcom/gunes/tv/VodGridAdapter;->progressMap:Ljava/util/Map;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1543
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodGridAdapter;->progressMap:Ljava/util/Map;

    .line 1544
    iput-object p1, p0, Lcom/gunes/tv/VodGridAdapter;->progressMap:Ljava/util/Map;

    .line 1546
    invoke-virtual {p0}, Lcom/gunes/tv/VodGridAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v1

    const-string v2, "getCurrentList(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 1571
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
    check-cast v3, Lcom/gunes/tv/VodListSummary;

    .line 1547
    invoke-virtual {v3}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/gunes/tv/VodProgressLookupKt;->resolveProgressForStream(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    .line 1548
    invoke-virtual {v3}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/gunes/tv/VodProgressLookupKt;->resolveProgressForStream(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    .line 1549
    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 1550
    sget-object v3, Lcom/gunes/tv/VodGridAdapter;->PAYLOAD_PROGRESS:Ljava/lang/Object;

    invoke-virtual {p0, v2, v3}, Lcom/gunes/tv/VodGridAdapter;->notifyItemChanged(ILjava/lang/Object;)V

    :cond_2
    move v2, v4

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method
