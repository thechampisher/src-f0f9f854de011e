.class public final Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "DrawerDownloadAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/DrawerDownloadAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "CompletedViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\u00020\u0011X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "itemView",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/DrawerDownloadAdapter;Landroid/view/View;)V",
        "poster",
        "Landroid/widget/ImageView;",
        "playIcon",
        "name",
        "Landroid/widget/TextView;",
        "subTitle",
        "sizeBadge",
        "qualityBadge",
        "btnDelete",
        "Landroid/widget/ImageButton;",
        "remoteLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "getRemoteLongPressHandler$app_release",
        "()Lcom/gunes/tv/RemoteLongPressHandler;",
        "bind",
        "",
        "item",
        "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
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
.field private final btnDelete:Landroid/widget/ImageButton;

.field private final name:Landroid/widget/TextView;

.field private final playIcon:Landroid/widget/ImageView;

.field private final poster:Landroid/widget/ImageView;

.field private final qualityBadge:Landroid/widget/TextView;

.field private final remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field private final sizeBadge:Landroid/widget/TextView;

.field private final subTitle:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/gunes/tv/DrawerDownloadAdapter;


# direct methods
.method public static synthetic $r8$lambda$2l3HrcApf0C2bE8KyWVc_n3zUhU(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->bind$lambda$1(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6V7VZfgO_tzNVjpD9YP8kRsnTUY(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->bind$lambda$2(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$906FgPdqv25ksKBD-nfCIMP0vv8(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->bind$lambda$0(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$V-iqYPx2D_2v1y7tLlrb3nuOk5A(Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->bind$lambda$3(Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lcom/gunes/tv/DrawerDownloadAdapter;Landroid/view/View;)V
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

    .line 182
    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->this$0:Lcom/gunes/tv/DrawerDownloadAdapter;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 183
    sget p1, Lcom/gunes/tv/R$id;->iv_drawer_download_poster:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->poster:Landroid/widget/ImageView;

    .line 184
    sget p1, Lcom/gunes/tv/R$id;->iv_drawer_download_icon:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->playIcon:Landroid/widget/ImageView;

    .line 185
    sget p1, Lcom/gunes/tv/R$id;->tv_drawer_download_name:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->name:Landroid/widget/TextView;

    .line 186
    sget p1, Lcom/gunes/tv/R$id;->tv_drawer_download_subtitle:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->subTitle:Landroid/widget/TextView;

    .line 187
    sget p1, Lcom/gunes/tv/R$id;->tv_drawer_download_size:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->sizeBadge:Landroid/widget/TextView;

    .line 188
    sget p1, Lcom/gunes/tv/R$id;->tv_drawer_download_quality:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->qualityBadge:Landroid/widget/TextView;

    .line 189
    sget p1, Lcom/gunes/tv/R$id;->btn_drawer_download_delete:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->btnDelete:Landroid/widget/ImageButton;

    const/4 p1, 0x0

    const/4 v0, 0x3

    .line 190
    invoke-static {p2, p1, p1, v0, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method

.method private static final bind$lambda$0(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Landroid/view/View;)V
    .locals 0

    .line 218
    invoke-static {p0}, Lcom/gunes/tv/DrawerDownloadAdapter;->access$getOnItemClick$p(Lcom/gunes/tv/DrawerDownloadAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Landroid/view/View;)V
    .locals 0

    .line 219
    invoke-static {p0}, Lcom/gunes/tv/DrawerDownloadAdapter;->access$getOnDeleteClick$p(Lcom/gunes/tv/DrawerDownloadAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$2(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 222
    invoke-static {p0}, Lcom/gunes/tv/DrawerDownloadAdapter;->access$getOnItemLongClick$p(Lcom/gunes/tv/DrawerDownloadAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$3(Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 226
    iget-object p0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p3}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;)V
    .locals 4

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 194
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->name:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->getDisplayTitle()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 196
    invoke-virtual {p1}, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->getSubTitle()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 197
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->subTitle:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->getSubTitle()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->subTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 200
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->subTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 203
    :goto_1
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->sizeBadge:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->getFileSizeFormatted()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->qualityBadge:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->getQuality()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    const-string v3, "HD"

    :goto_2
    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    invoke-virtual {p1}, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_4

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_3

    .line 207
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->playIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 208
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 209
    invoke-virtual {p1}, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 210
    sget v1, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 211
    sget v1, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 212
    iget-object v1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->poster:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    move-result-object v0

    .line 209
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_4

    .line 214
    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->poster:Landroid/widget/ImageView;

    sget v2, Lcom/gunes/tv/R$drawable;->bg_zap_banner:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 215
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->playIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 218
    :goto_4
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->this$0:Lcom/gunes/tv/DrawerDownloadAdapter;

    new-instance v2, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->btnDelete:Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->this$0:Lcom/gunes/tv/DrawerDownloadAdapter;

    new-instance v2, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->itemView:Landroid/view/View;

    const-string v1, "itemView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->this$0:Lcom/gunes/tv/DrawerDownloadAdapter;

    new-instance v2, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/DrawerDownloadAdapter;Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;)V

    invoke-static {v0, v2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 225
    iget-object p1, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->itemView:Landroid/view/View;

    new-instance v0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public final getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-object v0
.end method
