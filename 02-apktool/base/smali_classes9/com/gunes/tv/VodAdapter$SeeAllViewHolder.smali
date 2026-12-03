.class public final Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "VodAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "SeeAllViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u0006\u001a\u00020\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "binding",
        "Lcom/gunes/tv/databinding/ItemVodCardBinding;",
        "<init>",
        "(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/databinding/ItemVodCardBinding;)V",
        "bind",
        "",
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
.field private final binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

.field final synthetic this$0:Lcom/gunes/tv/VodAdapter;


# direct methods
.method public static synthetic $r8$lambda$PVk2FSYyVf0Qg8Nq2nF1P59x6Bg(Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;Lcom/gunes/tv/VodAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->bind$lambda$1(Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;Lcom/gunes/tv/VodAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$gn-tKuJm0xnnEGwm4ahWcL_xTV0(Lcom/gunes/tv/VodAdapter;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->bind$lambda$0(Lcom/gunes/tv/VodAdapter;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/databinding/ItemVodCardBinding;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/databinding/ItemVodCardBinding;",
            ")V"
        }
    .end annotation

    const-string v0, "binding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    iput-object p1, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->this$0:Lcom/gunes/tv/VodAdapter;

    .line 95
    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 94
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    return-void
.end method

.method private static final bind$lambda$0(Lcom/gunes/tv/VodAdapter;Landroid/view/View;)V
    .locals 0

    .line 123
    invoke-static {p0}, Lcom/gunes/tv/VodAdapter;->access$getOnSeeAllClick$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function0;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;Lcom/gunes/tv/VodAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 7

    .line 126
    invoke-virtual {p0}, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->getBindingAdapterPosition()I

    move-result p2

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 128
    invoke-static {p1}, Lcom/gunes/tv/VodAdapter;->access$getOnItemKeyDown$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function5;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 129
    invoke-static {p1}, Lcom/gunes/tv/VodAdapter;->access$getOnItemKeyDown$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function5;

    move-result-object v1

    iget-object p0, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {p0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v2

    const-string p0, "getRoot(...)"

    invoke-static {v2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/VodAdapter;->getItemCount()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v6, p4

    invoke-interface/range {v1 .. v6}, Lkotlin/jvm/functions/Function5;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final bind()V
    .locals 11

    .line 98
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/cardview/widget/CardView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 100
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget v2, Lcom/gunes/tv/R$attr;->backgroundColor:I

    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v3, v0}, Lcom/gunes/tv/AppColors;->background(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/gunes/tv/AppColors;->resolve(Landroid/content/Context;II)I

    move-result v1

    .line 102
    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    sget v3, Lcom/gunes/tv/R$attr;->textColor:I

    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v0}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v2, v0, v3, v4}, Lcom/gunes/tv/AppColors;->resolve(Landroid/content/Context;II)I

    move-result v2

    .line 104
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v3}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$drawable;->vod_card_selector:I

    invoke-virtual {v0, v4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/cardview/widget/CardView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 105
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v3}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V

    .line 107
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodPoster:Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 108
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodPoster:Landroid/widget/ImageView;

    sget v4, Lcom/gunes/tv/R$drawable;->ic_arrow_forward_24:I

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 109
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodPoster:Landroid/widget/ImageView;

    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v0}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 111
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodImdbBadge:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 112
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodYearBadge:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 113
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 114
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodWatchedBadge:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 115
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeBadge:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 116
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeTitle:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 118
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodTitle:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 119
    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodTitle:Landroid/widget/TextView;

    sget v2, Lcom/gunes/tv/R$string;->ui_show_all:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->this$0:Lcom/gunes/tv/VodAdapter;

    new-instance v2, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodAdapter;)V

    invoke-virtual {v0, v2}, Landroidx/cardview/widget/CardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->this$0:Lcom/gunes/tv/VodAdapter;

    new-instance v2, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1}, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;Lcom/gunes/tv/VodAdapter;)V

    invoke-virtual {v0, v2}, Landroidx/cardview/widget/CardView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 135
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    const-string v1, "getRoot(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    const/16 v9, 0x3f

    const/4 v10, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v10}, Lcom/gunes/tv/ViewExtensionsKt;->setupCardFocusPulse$default(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;FFLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    return-void
.end method
