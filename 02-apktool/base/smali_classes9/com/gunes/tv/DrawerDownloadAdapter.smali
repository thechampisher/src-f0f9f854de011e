.class public final Lcom/gunes/tv/DrawerDownloadAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "DrawerDownloadAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;,
        Lcom/gunes/tv/DrawerDownloadAdapter$ActiveViewHolder;,
        Lcom/gunes/tv/DrawerDownloadAdapter$Companion;,
        Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDrawerDownloadAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DrawerDownloadAdapter.kt\ncom/gunes/tv/DrawerDownloadAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,231:1\n774#2:232\n865#2,2:233\n1056#2:235\n1563#2:236\n1634#2,3:237\n1740#2,3:240\n*S KotlinDebug\n*F\n+ 1 DrawerDownloadAdapter.kt\ncom/gunes/tv/DrawerDownloadAdapter\n*L\n50#1:232\n50#1:233,2\n55#1:235\n62#1:236\n62#1:237,3\n65#1:240,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010$\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010!\n\u0002\u0010\u0000\n\u0002\u0008\u0007\u0008\u0007\u0018\u0000 )2\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0004)*+,Ba\u0012\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u0012\u0014\u0008\u0002\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u0012\u001a\u0008\u0002\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u00060\n\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\u0006\u0010\u0013\u001a\u00020\u0014J\u0014\u0010\u0015\u001a\u00020\u00062\u000c\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0010J\u001a\u0010\u0017\u001a\u00020\u00062\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c0\u0019J\u000e\u0010\u001a\u001a\u00020\u00062\u0006\u0010\u001b\u001a\u00020\u001cJ\u0010\u0010\u001d\u001a\u00020\u001c2\u0006\u0010\u001b\u001a\u00020\u001cH\u0016J\u0018\u0010\u001e\u001a\u00020\u00022\u0006\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u001cH\u0016J\u0018\u0010\"\u001a\u00020\u00062\u0006\u0010#\u001a\u00020\u00022\u0006\u0010\u001b\u001a\u00020\u001cH\u0016J&\u0010\"\u001a\u00020\u00062\u0006\u0010#\u001a\u00020\u00022\u0006\u0010\u001b\u001a\u00020\u001c2\u000c\u0010$\u001a\u0008\u0012\u0004\u0012\u00020&0%H\u0016J\u0010\u0010\'\u001a\u00020\u00062\u0006\u0010#\u001a\u00020\u0002H\u0016J\u0008\u0010(\u001a\u00020\u001cH\u0016R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u00060\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006-"
    }
    d2 = {
        "Lcom/gunes/tv/DrawerDownloadAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "onItemClick",
        "Lkotlin/Function1;",
        "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
        "",
        "onDeleteClick",
        "onItemLongClick",
        "onCancelActiveClick",
        "Lkotlin/Function2;",
        "",
        "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;",
        "<init>",
        "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V",
        "activeRows",
        "",
        "Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;",
        "completedItems",
        "hasAnyItems",
        "",
        "submitList",
        "newList",
        "updateActiveDownloads",
        "stateMap",
        "",
        "removeAt",
        "position",
        "",
        "getItemViewType",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "onBindViewHolder",
        "holder",
        "payloads",
        "",
        "",
        "onViewRecycled",
        "getItemCount",
        "Companion",
        "ActiveRow",
        "ActiveViewHolder",
        "CompletedViewHolder",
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

.field public static final Companion:Lcom/gunes/tv/DrawerDownloadAdapter$Companion;

.field private static final PAYLOAD_ACTIVE_PROGRESS:Ljava/lang/String; = "payload_active_progress"

.field private static final VIEW_TYPE_ACTIVE:I = 0x0

.field private static final VIEW_TYPE_COMPLETED:I = 0x1


# instance fields
.field private activeRows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;",
            ">;"
        }
    .end annotation
.end field

.field private completedItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
            ">;"
        }
    .end annotation
.end field

.field private final onCancelActiveClick:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onDeleteClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onItemClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onItemLongClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$XxXni6eh-XxUpufEdA_YlnF9y34(Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/DrawerDownloadAdapter;->_init_$lambda$0(Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ztlOJG22GduPBRmeRMeplwKItRU(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/DrawerDownloadAdapter;->_init_$lambda$1(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/DrawerDownloadAdapter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/DrawerDownloadAdapter$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/DrawerDownloadAdapter;->Companion:Lcom/gunes/tv/DrawerDownloadAdapter$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/DrawerDownloadAdapter;->$stable:I

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/String;",
            "-",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "onItemClick"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDeleteClick"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemLongClick"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onCancelActiveClick"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    .line 22
    iput-object p2, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->onDeleteClick:Lkotlin/jvm/functions/Function1;

    .line 23
    iput-object p3, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->onItemLongClick:Lkotlin/jvm/functions/Function1;

    .line 24
    iput-object p4, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->onCancelActiveClick:Lkotlin/jvm/functions/Function2;

    .line 38
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    .line 39
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->completedItems:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    .line 23
    new-instance p3, Lcom/gunes/tv/DrawerDownloadAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p3}, Lcom/gunes/tv/DrawerDownloadAdapter$$ExternalSyntheticLambda0;-><init>()V

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    .line 24
    new-instance p4, Lcom/gunes/tv/DrawerDownloadAdapter$$ExternalSyntheticLambda1;

    invoke-direct {p4}, Lcom/gunes/tv/DrawerDownloadAdapter$$ExternalSyntheticLambda1;-><init>()V

    .line 20
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/DrawerDownloadAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method private static final _init_$lambda$0(Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$1(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)Lkotlin/Unit;
    .locals 1

    const-string v0, "<unused var>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$getOnCancelActiveClick$p(Lcom/gunes/tv/DrawerDownloadAdapter;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->onCancelActiveClick:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$getOnDeleteClick$p(Lcom/gunes/tv/DrawerDownloadAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->onDeleteClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnItemClick$p(Lcom/gunes/tv/DrawerDownloadAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnItemLongClick$p(Lcom/gunes/tv/DrawerDownloadAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->onItemLongClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 2

    .line 125
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->completedItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public final hasAnyItems()Z
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->completedItems:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 101
    instance-of v0, p1, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveViewHolder;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveViewHolder;

    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveViewHolder;->bind(Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;)V

    return-void

    .line 102
    :cond_0
    instance-of v0, p1, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;

    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->completedItems:Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->bind(Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;)V

    :cond_1
    return-void
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V
    .locals 1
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

    .line 111
    instance-of v0, p1, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveViewHolder;

    if-eqz v0, :cond_0

    const-string v0, "payload_active_progress"

    invoke-interface {p3, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 112
    check-cast p1, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveViewHolder;

    iget-object p3, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveViewHolder;->bindProgressOnly(Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;)V

    return-void

    .line 114
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V

    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 4

    const-string v0, "parent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 92
    const-string v1, "inflate(...)"

    const/4 v2, 0x0

    if-nez p2, :cond_0

    .line 93
    new-instance p2, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveViewHolder;

    sget v3, Lcom/gunes/tv/R$layout;->item_drawer_download_active:I

    invoke-virtual {v0, v3, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveViewHolder;-><init>(Lcom/gunes/tv/DrawerDownloadAdapter;Landroid/view/View;)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p2

    .line 95
    :cond_0
    new-instance p2, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;

    sget v3, Lcom/gunes/tv/R$layout;->item_drawer_download:I

    invoke-virtual {v0, v3, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;-><init>(Lcom/gunes/tv/DrawerDownloadAdapter;Landroid/view/View;)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p2
.end method

.method public onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    instance-of v0, p1, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;

    if-eqz v0, :cond_0

    .line 120
    move-object v0, p1

    check-cast v0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;

    invoke-virtual {v0}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 122
    :cond_0
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    return-void
.end method

.method public final removeAt(I)V
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int v0, p1, v0

    if-ltz v0, :cond_0

    .line 79
    iget-object v1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->completedItems:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 80
    iget-object v1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->completedItems:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    .line 81
    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 82
    iput-object v1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->completedItems:Ljava/util/List;

    .line 83
    invoke-virtual {p0, p1}, Lcom/gunes/tv/DrawerDownloadAdapter;->notifyItemRemoved(I)V

    :cond_0
    return-void
.end method

.method public final submitList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newList"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->completedItems:Ljava/util/List;

    .line 45
    invoke-virtual {p0}, Lcom/gunes/tv/DrawerDownloadAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public final updateActiveDownloads(Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "stateMap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 232
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 233
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/util/Map$Entry;

    .line 51
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    if-nez v3, :cond_1

    .line 52
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;

    if-nez v3, :cond_1

    .line 53
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;

    if-eqz v2, :cond_0

    .line 233
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 234
    :cond_2
    check-cast v0, Ljava/util/List;

    .line 232
    check-cast v0, Ljava/lang/Iterable;

    .line 235
    new-instance p1, Lcom/gunes/tv/DrawerDownloadAdapter$updateActiveDownloads$$inlined$sortedBy$1;

    invoke-direct {p1}, Lcom/gunes/tv/DrawerDownloadAdapter$updateActiveDownloads$$inlined$sortedBy$1;-><init>()V

    check-cast p1, Ljava/util/Comparator;

    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 236
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 237
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 238
    check-cast v1, Ljava/util/Map$Entry;

    .line 62
    new-instance v2, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    invoke-direct {v2, v3, v1}, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;-><init>(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)V

    .line 238
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 239
    :cond_3
    check-cast v0, Ljava/util/List;

    .line 64
    iget-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-ne p1, v1, :cond_7

    .line 65
    iget-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->getIndices(Ljava/util/Collection;)Lkotlin/ranges/IntRange;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 240
    instance-of v1, p1, Ljava/util/Collection;

    if-eqz v1, :cond_4

    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_2

    .line 241
    :cond_4
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    move-object v1, p1

    check-cast v1, Lkotlin/collections/IntIterator;

    invoke-virtual {v1}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v1

    .line 65
    iget-object v3, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;

    invoke-virtual {v3}, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;

    invoke-virtual {v1}, Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_3

    :cond_6
    :goto_2
    const/4 p1, 0x1

    goto :goto_4

    :cond_7
    :goto_3
    move p1, v2

    .line 67
    :goto_4
    iput-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter;->activeRows:Ljava/util/List;

    if-eqz p1, :cond_9

    .line 69
    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result p1

    :goto_5
    if-ge v2, p1, :cond_8

    .line 70
    const-string v0, "payload_active_progress"

    invoke-virtual {p0, v2, v0}, Lcom/gunes/tv/DrawerDownloadAdapter;->notifyItemChanged(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_8
    return-void

    .line 73
    :cond_9
    invoke-virtual {p0}, Lcom/gunes/tv/DrawerDownloadAdapter;->notifyDataSetChanged()V

    return-void
.end method
