.class public final Lcom/gunes/tv/VodAdapter$VodViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "VodAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "VodViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rJ\u000e\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/gunes/tv/VodAdapter$VodViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "binding",
        "Lcom/gunes/tv/databinding/ItemVodCardBinding;",
        "<init>",
        "(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/databinding/ItemVodCardBinding;)V",
        "remoteLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "getRemoteLongPressHandler$app_release",
        "()Lcom/gunes/tv/RemoteLongPressHandler;",
        "bind",
        "",
        "item",
        "Lcom/gunes/tv/VodListSummary;",
        "bindProgress",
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

.field private final remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field final synthetic this$0:Lcom/gunes/tv/VodAdapter;


# direct methods
.method public static synthetic $r8$lambda$BZXURWEHjcelMv1A1uZL6v-rLRM(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodAdapter$VodViewHolder;->bind$lambda$0(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Jg6u4IQHBD5DKahaImdIaMSfYdM(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodAdapter$VodViewHolder;->bind$lambda$1(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$s9iRWfWXcIgGWZ9nBvO25kuENpo(Lcom/gunes/tv/VodAdapter$VodViewHolder;Lcom/gunes/tv/VodAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodAdapter$VodViewHolder;->bind$lambda$2(Lcom/gunes/tv/VodAdapter$VodViewHolder;Lcom/gunes/tv/VodAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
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

    .line 139
    iput-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->this$0:Lcom/gunes/tv/VodAdapter;

    .line 140
    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 139
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    .line 141
    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object p1

    const-string p2, "getRoot(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    const/4 p2, 0x0

    const/4 v0, 0x3

    invoke-static {p1, p2, p2, v0, p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method

.method private static final bind$lambda$0(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)V
    .locals 0

    .line 230
    invoke-static {p0}, Lcom/gunes/tv/VodAdapter;->access$getOnItemClick$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    invoke-static {p0}, Lcom/gunes/tv/VodAdapter;->access$getOnItemLongClick$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$2(Lcom/gunes/tv/VodAdapter$VodViewHolder;Lcom/gunes/tv/VodAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 8

    .line 237
    invoke-virtual {p0}, Lcom/gunes/tv/VodAdapter$VodViewHolder;->getBindingAdapterPosition()I

    move-result p2

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_0

    .line 239
    invoke-static {p1}, Lcom/gunes/tv/VodAdapter;->access$getOnItemKeyDown$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function5;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 240
    invoke-static {p1}, Lcom/gunes/tv/VodAdapter;->access$getOnItemKeyDown$p(Lcom/gunes/tv/VodAdapter;)Lkotlin/jvm/functions/Function5;

    move-result-object v2

    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v3

    const-string v0, "getRoot(...)"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1}, Lcom/gunes/tv/VodAdapter;->getItemCount()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, p4

    invoke-interface/range {v2 .. v7}, Lkotlin/jvm/functions/Function5;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_0

    :cond_0
    move-object v7, p4

    move p1, v1

    :goto_0
    if-nez p1, :cond_2

    .line 244
    iget-object p0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p3, v7}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    return v1

    :cond_2
    :goto_1
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/VodListSummary;)V
    .locals 11

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 145
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/cardview/widget/CardView;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 147
    sget-object v0, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v1, "list_card_bg"

    invoke-virtual {v0, v2, v1}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 148
    sget-object v0, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v1, "list_card_border"

    invoke-virtual {v0, v2, v1}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 149
    sget-object v0, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v1, "list_card_text"

    invoke-virtual {v0, v2, v1}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 173
    :cond_0
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    sget v1, Lcom/gunes/tv/R$attr;->backgroundColor:I

    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v3, v2}, Lcom/gunes/tv/AppColors;->background(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v0, v2, v1, v3}, Lcom/gunes/tv/AppColors;->resolve(Landroid/content/Context;II)I

    move-result v0

    .line 175
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    sget v3, Lcom/gunes/tv/R$attr;->textColor:I

    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/gunes/tv/AppColors;->resolve(Landroid/content/Context;II)I

    move-result v1

    .line 176
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v3}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$drawable;->vod_card_selector:I

    invoke-virtual {v2, v4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/cardview/widget/CardView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 177
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodTitle:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 178
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodTitle:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    iget-object v3, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeTitle:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 180
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 181
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeBadge:Landroid/widget/TextView;

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 182
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodImdbBadge:Landroid/widget/TextView;

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 183
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodYearBadge:Landroid/widget/TextView;

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 184
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodProgressBar:Landroid/widget/ProgressBar;

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_1

    .line 152
    :cond_1
    :goto_0
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AppColors;->listCardBackground(Landroid/content/Context;)I

    move-result v0

    .line 153
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->listCardBorder(Landroid/content/Context;)I

    move-result v3

    .line 154
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->listCardText(Landroid/content/Context;)I

    move-result v9

    .line 156
    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V

    .line 157
    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v10

    sget-object v1, Lcom/gunes/tv/UiColorDrawables;->INSTANCE:Lcom/gunes/tv/UiColorDrawables;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x3

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/UiColorDrawables;->buildCardOverlaySelector$default(Lcom/gunes/tv/UiColorDrawables;Landroid/content/Context;IFIIILjava/lang/Object;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v10, v1}, Landroidx/cardview/widget/CardView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 163
    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 164
    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 165
    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 166
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 168
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodImdbBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodYearBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 170
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodProgressBar:Landroid/widget/ProgressBar;

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 187
    :goto_1
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/cardview/widget/CardView;->setTag(Ljava/lang/Object;)V

    .line 188
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodTitle:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodPoster:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 190
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodPoster:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 192
    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getType()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "series"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getContainerExtension()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    move-object v0, v1

    .line 193
    :goto_2
    check-cast v0, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz v0, :cond_4

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_3

    .line 194
    :cond_3
    iget-object v4, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v4, v4, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeBadge:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    iget-object v4, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v4, v4, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeBadge:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 196
    iget-object v4, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v4, v4, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeTitle:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4

    .line 199
    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 200
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 203
    :goto_4
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodPoster:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 204
    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getPosterUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 205
    sget v4, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v4}, Lcom/bumptech/glide/RequestBuilder;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 206
    sget v4, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v4}, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 207
    iget-object v4, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v4, v4, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodPoster:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 210
    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getImdb()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 211
    :cond_5
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_7

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_5

    :cond_6
    const-string/jumbo v0, "tt"

    const/4 v4, 0x1

    invoke-static {v1, v0, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "0"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "0.0"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "null"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 212
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodImdbBadge:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u2605 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodImdbBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6

    .line 215
    :cond_7
    :goto_5
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodImdbBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 219
    :goto_6
    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getYear()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_9

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_7

    .line 220
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodYearBadge:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getYear()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodYearBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_8

    .line 223
    :cond_9
    :goto_7
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodYearBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 227
    :goto_8
    invoke-virtual {p0, p1}, Lcom/gunes/tv/VodAdapter$VodViewHolder;->bindProgress(Lcom/gunes/tv/VodListSummary;)V

    .line 229
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->this$0:Lcom/gunes/tv/VodAdapter;

    new-instance v2, Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/VodListSummary;)V

    invoke-virtual {v0, v2}, Landroidx/cardview/widget/CardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 232
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    const-string v1, "getRoot(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    iget-object v2, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->this$0:Lcom/gunes/tv/VodAdapter;

    new-instance v3, Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v3, v2, p1}, Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/VodListSummary;)V

    invoke-static {v0, v3}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 236
    iget-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->this$0:Lcom/gunes/tv/VodAdapter;

    new-instance v2, Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/VodAdapter$VodViewHolder;Lcom/gunes/tv/VodAdapter;)V

    invoke-virtual {p1, v2}, Landroidx/cardview/widget/CardView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 247
    iget-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, p1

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

.method public final bindProgress(Lcom/gunes/tv/VodListSummary;)V
    .locals 4

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 251
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->this$0:Lcom/gunes/tv/VodAdapter;

    invoke-virtual {v0}, Lcom/gunes/tv/VodAdapter;->getProgressMap()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/gunes/tv/VodProgressLookupKt;->resolveProgressForStream(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_0

    .line 252
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x62

    if-lt v2, v3, :cond_0

    .line 253
    iget-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 254
    iget-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodWatchedBadge:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 255
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lez v2, :cond_1

    .line 256
    iget-object v2, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v2, v2, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodProgressBar:Landroid/widget/ProgressBar;

    const/16 v3, 0x64

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 257
    iget-object v2, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object v2, v2, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 258
    iget-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 259
    iget-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodWatchedBadge:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 261
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 262
    iget-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodCardBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodWatchedBadge:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public final getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-object v0
.end method
