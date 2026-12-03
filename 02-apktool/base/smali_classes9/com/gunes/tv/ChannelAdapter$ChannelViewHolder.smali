.class public final Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ChannelAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/ChannelAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ChannelViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0016\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\u000e\u0010\u0012\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\u000e\u0010\u0013\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0014\u0010\u0008\u001a\u00020\tX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "binding",
        "Lcom/gunes/tv/databinding/ItemChannelCardBinding;",
        "<init>",
        "(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/databinding/ItemChannelCardBinding;)V",
        "getBinding",
        "()Lcom/gunes/tv/databinding/ItemChannelCardBinding;",
        "remoteLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "getRemoteLongPressHandler$app_release",
        "()Lcom/gunes/tv/RemoteLongPressHandler;",
        "bind",
        "",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "position",
        "",
        "updateFavoriteIcon",
        "updateEpgText",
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
.field private final binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

.field private final remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field final synthetic this$0:Lcom/gunes/tv/ChannelAdapter;


# direct methods
.method public static synthetic $r8$lambda$6jKPSRRhBlSTksC8l7AmwrA3TE0(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->bind$lambda$3(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ATkI2QtHcNRkX9op5en_YStW1d0(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->bind$lambda$4(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Cr-GGNYHBxHRncvL-sDu5XzJBaA(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->bind$lambda$0(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cdyvwNkX2tn1rLF-Hk9QdY3kCbA(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->bind$lambda$1(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tjsif8vZzpt9m-KA9dsxVz01UQY(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->bind$lambda$2(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/databinding/ItemChannelCardBinding;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/databinding/ItemChannelCardBinding;",
            ")V"
        }
    .end annotation

    const-string v0, "binding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iput-object p1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/ChannelAdapter;

    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    .line 40
    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    const-string p2, "getRoot(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    const/4 p2, 0x0

    const/4 v0, 0x3

    invoke-static {p1, p2, p2, v0, p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method

.method private static final bind$lambda$0(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;Landroid/view/View;)V
    .locals 1

    .line 118
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelAdapter;->getFavoriteChannelIds$app_release()Ljava/util/Set;

    move-result-object p3

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    xor-int/lit8 v0, p3, 0x1

    .line 120
    invoke-static {p0}, Lcom/gunes/tv/ChannelAdapter;->access$getOnFavoriteToggle$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function2;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    iget-object p0, p2, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->favoriteIcon:Landroid/widget/ImageView;

    if-nez p3, :cond_0

    .line 122
    sget p1, Lcom/gunes/tv/R$drawable;->ic_heart_filled:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/gunes/tv/R$drawable;->ic_heart_empty:I

    .line 121
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 1

    .line 128
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelAdapter;->getDragPosition()I

    move-result p2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 129
    invoke-static {p0}, Lcom/gunes/tv/ChannelAdapter;->access$getOnChannelClick$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static final bind$lambda$2(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    invoke-static {p0}, Lcom/gunes/tv/ChannelAdapter;->access$getOnChannelLongClick$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$3(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4

    .line 140
    iget-object p3, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-static {p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p3, p4, p5}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p3

    const/4 v0, 0x1

    if-eqz p3, :cond_0

    return v0

    .line 143
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->getBindingAdapterPosition()I

    move-result p3

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne p3, v1, :cond_1

    return v2

    .line 147
    :cond_1
    invoke-static {p1}, Lcom/gunes/tv/ChannelAdapter;->access$getOnKeyListener$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function3;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-static {p1}, Lcom/gunes/tv/ChannelAdapter;->access$getOnKeyListener$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function3;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, p3, v3, p5}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_2

    return v0

    .line 152
    :cond_2
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-nez p3, :cond_5

    const/16 p3, 0x52

    if-eq p4, p3, :cond_3

    const/16 p3, 0xb7

    if-ne p4, p3, :cond_5

    .line 155
    :cond_3
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelAdapter;->getFavoriteChannelIds$app_release()Ljava/util/Set;

    move-result-object p3

    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    .line 156
    invoke-static {p1}, Lcom/gunes/tv/ChannelAdapter;->access$getOnFavoriteToggle$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function2;

    move-result-object p1

    xor-int/lit8 p4, p3, 0x1

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    invoke-interface {p1, p2, p4}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p3, :cond_4

    .line 158
    iget-object p1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->toast_favorites_added:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 160
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/gunes/tv/R$string;->toast_favorites_removed:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 157
    :goto_0
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 162
    iget-object p0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    invoke-virtual {p0}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v0

    :cond_5
    return v2
.end method

.method private static final bind$lambda$4(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    if-eqz p2, :cond_0

    .line 177
    invoke-static {p0}, Lcom/gunes/tv/ChannelAdapter;->access$getOnChannelFocus$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/Channel;I)V
    .locals 13

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    return-void

    .line 44
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 46
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/ChannelAdapter;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getFavoriteChannelIds$app_release()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 47
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->channelName:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 50
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v2, "channel_card_bg"

    invoke-virtual {v1, v3, v2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    const/4 v11, 0x0

    if-nez v1, :cond_2

    .line 51
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v2, "channel_card_border"

    invoke-virtual {v1, v3, v2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 52
    sget-object v1, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v2, "channel_card_text"

    invoke-virtual {v1, v3, v2}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v11

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_3

    .line 55
    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2, v3}, Lcom/gunes/tv/AppColors;->channelCardBorder(Landroid/content/Context;)I

    move-result v2

    goto :goto_2

    .line 57
    :cond_3
    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2, v3}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v2

    :goto_2
    move v12, v2

    if-eqz v1, :cond_4

    .line 61
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->channelCardContent:Landroidx/constraintlayout/widget/ConstraintLayout;

    sget-object v2, Lcom/gunes/tv/UiColorDrawables;->INSTANCE:Lcom/gunes/tv/UiColorDrawables;

    .line 63
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v3}, Lcom/gunes/tv/AppColors;->channelCardBackground(Landroid/content/Context;)I

    move-result v4

    .line 64
    sget-object v5, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v5, v3}, Lcom/gunes/tv/AppColors;->channelCardBorder(Landroid/content/Context;)I

    move-result v5

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x2

    .line 61
    invoke-static/range {v2 .. v10}, Lcom/gunes/tv/UiColorDrawables;->buildCardBackgroundSelector$default(Lcom/gunes/tv/UiColorDrawables;Landroid/content/Context;IIFIIILjava/lang/Object;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 68
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v3}, Lcom/gunes/tv/AppColors;->channelCardText(Landroid/content/Context;)I

    move-result v1

    .line 69
    iget-object v2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v2, v2, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->channelName:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    iget-object v2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v2, v2, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->tvEpgCurrent:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 71
    iget-object v2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v2, v2, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->favoriteIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    goto :goto_3

    .line 73
    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->channelCardContent:Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v2, Lcom/gunes/tv/R$drawable;->channel_card_selector:I

    invoke-virtual {v1, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundResource(I)V

    .line 74
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->channelName:Landroid/widget/TextView;

    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2, v3}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 75
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->tvEpgCurrent:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/ChannelAdapter;

    invoke-static {v2, v3}, Lcom/gunes/tv/ChannelAdapter;->access$defaultEpgTextColor(Lcom/gunes/tv/ChannelAdapter;Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 76
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->favoriteIcon:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 80
    :goto_3
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->channelCard:Lcom/google/android/material/card/MaterialCardView;

    const-string v2, "channelCard"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->updateEpgText(Lcom/gunes/tv/Channel;)V

    .line 86
    iget-object v3, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/ChannelAdapter;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelAdapter;->getDragPosition()I

    move-result v3

    if-ne p2, v3, :cond_5

    const p2, 0x3f666666    # 0.9f

    .line 87
    invoke-virtual {v1, p2}, Lcom/google/android/material/card/MaterialCardView;->setAlpha(F)V

    const p2, 0x3f933333    # 1.15f

    .line 88
    invoke-virtual {v1, p2}, Lcom/google/android/material/card/MaterialCardView;->setScaleX(F)V

    .line 89
    invoke-virtual {v1, p2}, Lcom/google/android/material/card/MaterialCardView;->setScaleY(F)V

    const/high16 p2, 0x41200000    # 10.0f

    .line 90
    invoke-virtual {v1, p2}, Lcom/google/android/material/card/MaterialCardView;->setElevation(F)V

    const/4 p2, 0x6

    .line 91
    invoke-virtual {v1, p2}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    .line 92
    invoke-virtual {v1, v12}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(I)V

    goto :goto_4

    :cond_5
    const/high16 p2, 0x3f800000    # 1.0f

    .line 94
    invoke-virtual {v1, p2}, Lcom/google/android/material/card/MaterialCardView;->setAlpha(F)V

    .line 95
    invoke-virtual {v1, p2}, Lcom/google/android/material/card/MaterialCardView;->setScaleX(F)V

    .line 96
    invoke-virtual {v1, p2}, Lcom/google/android/material/card/MaterialCardView;->setScaleY(F)V

    const/high16 p2, 0x40000000    # 2.0f

    .line 97
    invoke-virtual {v1, p2}, Lcom/google/android/material/card/MaterialCardView;->setElevation(F)V

    .line 98
    invoke-virtual {v1, v11}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    .line 102
    :goto_4
    new-instance p2, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {p2}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 103
    sget v1, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {p2, v1}, Lcom/bumptech/glide/request/RequestOptions;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p2

    check-cast p2, Lcom/bumptech/glide/request/RequestOptions;

    .line 104
    sget v1, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {p2, v1}, Lcom/bumptech/glide/request/RequestOptions;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p2

    const-string v1, "error(...)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lcom/bumptech/glide/request/RequestOptions;

    .line 106
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->channelLogo:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    .line 107
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    .line 108
    check-cast p2, Lcom/bumptech/glide/request/BaseRequestOptions;

    invoke-virtual {v1, p2}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    .line 109
    invoke-virtual {p2}, Lcom/bumptech/glide/RequestBuilder;->dontAnimate()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p2

    check-cast p2, Lcom/bumptech/glide/RequestBuilder;

    .line 110
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->channelLogo:Landroid/widget/ImageView;

    invoke-virtual {p2, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 113
    iget-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object p2, p2, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->favoriteIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_6

    .line 114
    sget v0, Lcom/gunes/tv/R$drawable;->ic_heart_filled:I

    goto :goto_5

    :cond_6
    sget v0, Lcom/gunes/tv/R$drawable;->ic_heart_empty:I

    .line 113
    :goto_5
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 116
    iget-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object p2, p2, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->favoriteIcon:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/ChannelAdapter;

    new-instance v1, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1, p0}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;)V

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    iget-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p2

    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/ChannelAdapter;

    new-instance v1, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0, p1}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;)V

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    iget-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p2

    const-string v0, "getRoot(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/ChannelAdapter;

    new-instance v3, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1, p1}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;)V

    invoke-static {p2, v3}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 139
    iget-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p2

    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/ChannelAdapter;

    new-instance v3, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, v1, p1}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;)V

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 169
    iget-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, p2

    check-cast v3, Landroid/view/View;

    .line 170
    iget-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, p2

    check-cast v4, Landroid/view/View;

    .line 171
    iget-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object p2, p2, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->channelCardContent:Landroidx/constraintlayout/widget/ConstraintLayout;

    const-string v0, "channelCardContent"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, p2

    check-cast v5, Landroid/view/View;

    .line 172
    iget-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object p2, p2, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->channelCard:Lcom/google/android/material/card/MaterialCardView;

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, p2

    check-cast v6, Landroid/view/View;

    .line 169
    iget-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/ChannelAdapter;

    new-instance v9, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda4;

    invoke-direct {v9, p2, p1}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;)V

    const v7, 0x3f83d70a    # 1.03f

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static/range {v3 .. v9}, Lcom/gunes/tv/ViewExtensionsKt;->setupCardFocusPulse(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;FFLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final getBinding()Lcom/gunes/tv/databinding/ItemChannelCardBinding;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    return-object v0
.end method

.method public final getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-object v0
.end method

.method public final updateEpgText(Lcom/gunes/tv/Channel;)V
    .locals 2

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getCurrentEpg()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string v0, ""

    if-nez p1, :cond_1

    move-object p1, v0

    .line 197
    :cond_1
    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 198
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->tvEpgCurrent:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    iget-object p1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->tvEpgCurrent:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 201
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->tvEpgCurrent:Landroid/widget/TextView;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    iget-object p1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->tvEpgCurrent:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public final updateFavoriteIcon(Lcom/gunes/tv/Channel;)V
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 188
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/ChannelAdapter;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelAdapter;->getFavoriteChannelIds$app_release()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    .line 189
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->binding:Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->favoriteIcon:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    .line 190
    sget p1, Lcom/gunes/tv/R$drawable;->ic_heart_filled:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/gunes/tv/R$drawable;->ic_heart_empty:I

    .line 189
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method
