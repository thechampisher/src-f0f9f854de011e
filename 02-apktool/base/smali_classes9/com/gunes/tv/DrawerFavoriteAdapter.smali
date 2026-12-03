.class public final Lcom/gunes/tv/DrawerFavoriteAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "DrawerFavoriteAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0005\n\u0002\u0010!\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0013\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0007\u0018\u00002\u000c\u0012\u0008\u0012\u00060\u0002R\u00020\u00000\u0001:\u00010Bo\u0012\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u0012\u001a\u0008\u0002\u0010\u0007\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00060\u0008\u0012\u001a\u0008\u0002\u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00060\u0008\u0012\u001a\u0008\u0002\u0010\u000c\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00050\r\u0012\u0004\u0012\u00020\u00060\u0004\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ\u0014\u0010\u001e\u001a\u00020\u00062\u000c\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\u00050\rJ\u000c\u0010 \u001a\u0008\u0012\u0004\u0012\u00020\u00050\rJ\u000e\u0010!\u001a\u00020\u00062\u0006\u0010\"\u001a\u00020\u000bJ\u0016\u0010#\u001a\u00020\u00062\u0006\u0010$\u001a\u00020\u000b2\u0006\u0010%\u001a\u00020\u000bJ\u0006\u0010&\u001a\u00020\u0006J\u001c\u0010\'\u001a\u00060\u0002R\u00020\u00002\u0006\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020\u000bH\u0016J\u001c\u0010+\u001a\u00020\u00062\n\u0010,\u001a\u00060\u0002R\u00020\u00002\u0006\u0010-\u001a\u00020\u000bH\u0016J\u0014\u0010.\u001a\u00020\u00062\n\u0010,\u001a\u00060\u0002R\u00020\u0000H\u0016J\u0008\u0010/\u001a\u00020\u000bH\u0016R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u0007\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00060\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00060\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R#\u0010\u000c\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00050\r\u0012\u0004\u0012\u00020\u00060\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0014\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u0010\u0017\u001a\u00020\t2\u0006\u0010\u0016\u001a\u00020\t@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u001e\u0010\u001b\u001a\u00020\u000b2\u0006\u0010\u0016\u001a\u00020\u000b@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001d\u00a8\u00061"
    }
    d2 = {
        "Lcom/gunes/tv/DrawerFavoriteAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;",
        "onChannelClick",
        "Lkotlin/Function1;",
        "Lcom/gunes/tv/Channel;",
        "",
        "onFavoriteToggle",
        "Lkotlin/Function2;",
        "",
        "onLongClick",
        "",
        "onOrderChanged",
        "",
        "<init>",
        "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V",
        "getOnOrderChanged",
        "()Lkotlin/jvm/functions/Function1;",
        "channels",
        "",
        "suppressNextClickChannelId",
        "",
        "value",
        "isEditMode",
        "()Z",
        "setEditMode",
        "(Z)V",
        "grabbedPosition",
        "getGrabbedPosition",
        "()I",
        "submitList",
        "newList",
        "getChannels",
        "removeAt",
        "pos",
        "onItemMoved",
        "from",
        "to",
        "onDragComplete",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "onBindViewHolder",
        "holder",
        "position",
        "onViewRecycled",
        "getItemCount",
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
.field private final channels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private grabbedPosition:I

.field private isEditMode:Z

.field private final onChannelClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onFavoriteToggle:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/gunes/tv/Channel;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onLongClick:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/gunes/tv/Channel;",
            "Ljava/lang/Integer;",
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
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private suppressNextClickChannelId:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$8QUCTFXQySPN3SIw2V7whTJUvYU(Lcom/gunes/tv/Channel;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->_init_$lambda$1(Lcom/gunes/tv/Channel;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$H-PaLaV29yBCzFYTOnqAAsBmcwU(Ljava/util/List;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->_init_$lambda$2(Ljava/util/List;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mSxWTykfdVn-q96CzKAwqPKeta4(Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->_init_$lambda$0(Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "onChannelClick"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onFavoriteToggle"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onLongClick"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onOrderChanged"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->onChannelClick:Lkotlin/jvm/functions/Function1;

    .line 18
    iput-object p2, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->onFavoriteToggle:Lkotlin/jvm/functions/Function2;

    .line 19
    iput-object p3, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->onLongClick:Lkotlin/jvm/functions/Function2;

    .line 20
    iput-object p4, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->onOrderChanged:Lkotlin/jvm/functions/Function1;

    .line 23
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    const/4 p1, -0x1

    .line 33
    iput p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->grabbedPosition:I

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    .line 18
    new-instance p2, Lcom/gunes/tv/DrawerFavoriteAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/gunes/tv/DrawerFavoriteAdapter$$ExternalSyntheticLambda0;-><init>()V

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    .line 19
    new-instance p3, Lcom/gunes/tv/DrawerFavoriteAdapter$$ExternalSyntheticLambda1;

    invoke-direct {p3}, Lcom/gunes/tv/DrawerFavoriteAdapter$$ExternalSyntheticLambda1;-><init>()V

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    .line 20
    new-instance p4, Lcom/gunes/tv/DrawerFavoriteAdapter$$ExternalSyntheticLambda2;

    invoke-direct {p4}, Lcom/gunes/tv/DrawerFavoriteAdapter$$ExternalSyntheticLambda2;-><init>()V

    .line 16
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/DrawerFavoriteAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final _init_$lambda$0(Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    const-string p1, "<unused var>"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$1(Lcom/gunes/tv/Channel;I)Lkotlin/Unit;
    .locals 0

    const-string p1, "<unused var>"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$2(Ljava/util/List;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$getChannels$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Ljava/util/List;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getOnChannelClick$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->onChannelClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnFavoriteToggle$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->onFavoriteToggle:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$getOnLongClick$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->onLongClick:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$getSuppressNextClickChannelId$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Ljava/lang/String;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->suppressNextClickChannelId:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$setGrabbedPosition$p(Lcom/gunes/tv/DrawerFavoriteAdapter;I)V
    .locals 0

    .line 16
    iput p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->grabbedPosition:I

    return-void
.end method

.method public static final synthetic access$setSuppressNextClickChannelId$p(Lcom/gunes/tv/DrawerFavoriteAdapter;Ljava/lang/String;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->suppressNextClickChannelId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getChannels()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final getGrabbedPosition()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->grabbedPosition:I

    return v0
.end method

.method public getItemCount()I
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final getOnOrderChanged()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->onOrderChanged:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final isEditMode()Z
    .locals 1

    .line 26
    iget-boolean v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->isEditMode:Z

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 16
    check-cast p1, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter;->onBindViewHolder(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;I)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/Channel;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->bind(Lcom/gunes/tv/Channel;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 16
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;
    .locals 2

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    .line 65
    sget v0, Lcom/gunes/tv/R$layout;->item_channel_card:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 66
    new-instance p2, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;-><init>(Lcom/gunes/tv/DrawerFavoriteAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public final onDragComplete()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->onOrderChanged:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final onItemMoved(II)V
    .locals 2

    if-ltz p1, :cond_0

    .line 52
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    if-ltz p2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 53
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Channel;

    .line 54
    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    invoke-interface {v1, p2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 55
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter;->notifyItemMoved(II)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 16
    check-cast p1, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->onViewRecycled(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    invoke-virtual {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 75
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    return-void
.end method

.method public final removeAt(I)V
    .locals 1

    if-ltz p1, :cond_0

    .line 45
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 46
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 47
    invoke-virtual {p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->notifyItemRemoved(I)V

    :cond_0
    return-void
.end method

.method public final setEditMode(Z)V
    .locals 0

    .line 28
    iput-boolean p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->isEditMode:Z

    if-nez p1, :cond_0

    const/4 p1, -0x1

    .line 29
    iput p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->grabbedPosition:I

    .line 30
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public final submitList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newList"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 38
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter;->channels:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 39
    invoke-virtual {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->notifyDataSetChanged()V

    return-void
.end method
