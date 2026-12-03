.class final Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "WebBrowserFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/WebBrowserFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DetectedVideosAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0014B)\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007\u00a2\u0006\u0004\u0008\t\u0010\nJ\u0018\u0010\u000b\u001a\u00020\u00022\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\u0018\u0010\u0010\u001a\u00020\u00082\u0006\u0010\u0011\u001a\u00020\u00022\u0006\u0010\u0012\u001a\u00020\u000fH\u0016J\u0008\u0010\u0013\u001a\u00020\u000fH\u0016R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;",
        "items",
        "",
        "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
        "onItemClick",
        "Lkotlin/Function1;",
        "",
        "<init>",
        "(Ljava/util/List;Lkotlin/jvm/functions/Function1;)V",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "",
        "onBindViewHolder",
        "holder",
        "position",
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


# instance fields
.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            ">;"
        }
    .end annotation
.end field

.field private final onItemClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$NVCHvKZoetec9YzyLaxTo8llzeI(Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;->onBindViewHolder$lambda$0(Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemClick"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3201
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 3202
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;->items:Ljava/util/List;

    .line 3203
    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method private static final onBindViewHolder$lambda$0(Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;Landroid/view/View;)V
    .locals 0

    .line 3256
    iget-object p0, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 3259
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 3201
    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;->onBindViewHolder(Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;I)V
    .locals 13

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3219
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    .line 3220
    iget-object v1, p1, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 3221
    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview()Z

    move-result v2

    const/16 v3, 0x8

    if-eqz v2, :cond_0

    .line 3222
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->getTvBadge()Landroid/widget/TextView;

    move-result-object p2

    sget v2, Lcom/gunes/tv/R$string;->ui_browser_video_ad_badge:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3223
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->getTvBadge()Landroid/widget/TextView;

    move-result-object p2

    const-string v2, "#4A4A5A"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 3224
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->getTvRecommended()Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 3226
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->getTvBadge()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getFormatType()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3227
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->getTvBadge()Landroid/widget/TextView;

    move-result-object v2

    const-string v4, "#00E5FF"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 3228
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->getTvRecommended()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isLikelyMainContent()Z

    move-result v4

    if-nez v4, :cond_1

    if-nez p2, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview()Z

    move-result p2

    if-nez p2, :cond_2

    :cond_1
    const/4 v3, 0x0

    :cond_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3231
    :goto_0
    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getDurationSec()I

    move-result p2

    if-lez p2, :cond_5

    .line 3232
    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getDurationSec()I

    move-result p2

    div-int/lit16 p2, p2, 0xe10

    .line 3233
    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getDurationSec()I

    move-result v2

    rem-int/lit16 v2, v2, 0xe10

    div-int/lit8 v2, v2, 0x3c

    .line 3234
    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getDurationSec()I

    move-result v3

    rem-int/lit8 v3, v3, 0x3c

    if-lez p2, :cond_3

    .line 3236
    sget v3, Lcom/gunes/tv/R$string;->ui_browser_duration_hm_format:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p2, v2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v1, v3, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_3
    if-lez v2, :cond_4

    .line 3237
    sget p2, Lcom/gunes/tv/R$string;->ui_browser_duration_ms_format:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p2, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 3238
    :cond_4
    sget p2, Lcom/gunes/tv/R$string;->ui_browser_duration_s_format:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p2, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 3241
    :cond_5
    const-string p2, ""

    .line 3231
    :goto_1
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 3244
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 3245
    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getResolution()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getResolution()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3246
    :cond_6
    move-object v3, p2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3247
    :cond_7
    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getDomain()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_8

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getDomain()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3249
    :cond_8
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->getTvTitle()Landroid/widget/TextView;

    move-result-object p2

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    .line 3250
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    const-string v1, " \u2022 "

    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    const/16 v11, 0x3e

    const/4 v12, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v4 .. v12}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    goto :goto_2

    .line 3252
    :cond_9
    sget v2, Lcom/gunes/tv/R$string;->ui_browser_video_stream_format:I

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getFormatType()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 3251
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/CharSequence;

    .line 3249
    :goto_2
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3255
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->getTvUrl()Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getUrl()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3256
    iget-object p1, p1, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;->itemView:Landroid/view/View;

    new-instance p2, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v0}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 3201
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;
    .locals 2

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3214
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/gunes/tv/R$layout;->item_browser_video_stream:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 3215
    new-instance p2, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p2, p1}, Lcom/gunes/tv/WebBrowserFragment$DetectedVideosAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method
