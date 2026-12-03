.class public final Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "DrawerWatchlistAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/DrawerWatchlistAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u00020\u000cX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "itemView",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/DrawerWatchlistAdapter;Landroid/view/View;)V",
        "poster",
        "Landroid/widget/ImageView;",
        "name",
        "Landroid/widget/TextView;",
        "typeBadge",
        "remoteLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "getRemoteLongPressHandler$app_release",
        "()Lcom/gunes/tv/RemoteLongPressHandler;",
        "bind",
        "",
        "item",
        "Lcom/gunes/tv/WatchlistItem;",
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
.field private final name:Landroid/widget/TextView;

.field private final poster:Landroid/widget/ImageView;

.field private final remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field final synthetic this$0:Lcom/gunes/tv/DrawerWatchlistAdapter;

.field private final typeBadge:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$LWrz-2E8llS3726WtbUVLwkh7l4(Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->bind$lambda$2(Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$VtFaksiUgjq6hUDD6PofZ0K1N14(Lcom/gunes/tv/DrawerWatchlistAdapter;Lcom/gunes/tv/WatchlistItem;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->bind$lambda$1(Lcom/gunes/tv/DrawerWatchlistAdapter;Lcom/gunes/tv/WatchlistItem;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$hWxmBlNVJxsW_yg_ful-0Kmzevs(Lcom/gunes/tv/DrawerWatchlistAdapter;Lcom/gunes/tv/WatchlistItem;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->bind$lambda$0(Lcom/gunes/tv/DrawerWatchlistAdapter;Lcom/gunes/tv/WatchlistItem;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/DrawerWatchlistAdapter;Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    const-string v0, "itemView"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    iput-object p1, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerWatchlistAdapter;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 46
    sget p1, Lcom/gunes/tv/R$id;->iv_drawer_watchlist_poster:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->poster:Landroid/widget/ImageView;

    .line 47
    sget p1, Lcom/gunes/tv/R$id;->tv_drawer_watchlist_name:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->name:Landroid/widget/TextView;

    .line 48
    sget p1, Lcom/gunes/tv/R$id;->tv_drawer_watchlist_type:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->typeBadge:Landroid/widget/TextView;

    const/4 p1, 0x0

    const/4 v0, 0x3

    .line 49
    invoke-static {p2, p1, p1, v0, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method

.method private static final bind$lambda$0(Lcom/gunes/tv/DrawerWatchlistAdapter;Lcom/gunes/tv/WatchlistItem;Landroid/view/View;)V
    .locals 0

    .line 65
    invoke-static {p0}, Lcom/gunes/tv/DrawerWatchlistAdapter;->access$getOnItemClick$p(Lcom/gunes/tv/DrawerWatchlistAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/DrawerWatchlistAdapter;Lcom/gunes/tv/WatchlistItem;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    invoke-static {p0}, Lcom/gunes/tv/DrawerWatchlistAdapter;->access$getOnItemLongClick$p(Lcom/gunes/tv/DrawerWatchlistAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$2(Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p3}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/WatchlistItem;)V
    .locals 3

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    iget-object v0, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 53
    iget-object v0, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->name:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    iget-object v0, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->typeBadge:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "movie"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Film"

    goto :goto_0

    :cond_0
    const-string v1, "Dizi"

    :goto_0
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 57
    sget v1, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/RequestOptions;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/request/RequestOptions;

    .line 58
    sget v1, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/RequestOptions;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    const-string v1, "error(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/bumptech/glide/request/RequestOptions;

    .line 60
    iget-object v1, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    .line 61
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    .line 62
    check-cast v0, Lcom/bumptech/glide/request/BaseRequestOptions;

    invoke-virtual {v1, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 63
    iget-object v1, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->poster:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 65
    iget-object v0, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerWatchlistAdapter;

    new-instance v2, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/DrawerWatchlistAdapter;Lcom/gunes/tv/WatchlistItem;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    iget-object v0, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->itemView:Landroid/view/View;

    const-string v1, "itemView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerWatchlistAdapter;

    new-instance v2, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/DrawerWatchlistAdapter;Lcom/gunes/tv/WatchlistItem;)V

    invoke-static {v0, v2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 70
    iget-object p1, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->itemView:Landroid/view/View;

    new-instance v0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public final getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-object v0
.end method
