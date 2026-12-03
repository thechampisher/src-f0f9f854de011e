.class public final Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "DrawerFavoriteAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/DrawerFavoriteAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001bH\u0002J\u000e\u0010\u001c\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019J\u0010\u0010\u001d\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\u0008\u0010\u001e\u001a\u00020\u0017H\u0002J\u0010\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u001bH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u00020\rX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0014\u0010\u0010\u001a\u00020\u0011X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "itemView",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/DrawerFavoriteAdapter;Landroid/view/View;)V",
        "logo",
        "Landroid/widget/ImageView;",
        "name",
        "Landroid/widget/TextView;",
        "actionIcon",
        "epgText",
        "card",
        "Lcom/google/android/material/card/MaterialCardView;",
        "getCard$app_release",
        "()Lcom/google/android/material/card/MaterialCardView;",
        "remoteLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "getRemoteLongPressHandler$app_release",
        "()Lcom/gunes/tv/RemoteLongPressHandler;",
        "lastLongClickMs",
        "",
        "fireLongClick",
        "",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "pos",
        "",
        "bind",
        "bindNormalMode",
        "bindEditMode",
        "isDpad",
        "",
        "keyCode",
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
.field private final actionIcon:Landroid/widget/ImageView;

.field private final card:Lcom/google/android/material/card/MaterialCardView;

.field private final epgText:Landroid/widget/TextView;

.field private lastLongClickMs:J

.field private final logo:Landroid/widget/ImageView;

.field private final name:Landroid/widget/TextView;

.field private final remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field final synthetic this$0:Lcom/gunes/tv/DrawerFavoriteAdapter;


# direct methods
.method public static synthetic $r8$lambda$83Rrc4zGPNGfJBqtatCb9iFWmLA(Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->fireLongClick$lambda$0(Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8WQ9WOxeP0xIxfJb-vhIPvMWsKQ(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->bindNormalMode$lambda$3(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$IJOxdQ0j9COirdVXawcHRj5c714(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->bindNormalMode$lambda$0(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NWeem8lxYvophkbyDFc3502F7I4(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/DrawerFavoriteAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->bindEditMode$lambda$0(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/DrawerFavoriteAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$PpcJTdQ6sezwkN95MGsmRlrOmEo(Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->bindNormalMode$lambda$1(Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cnl7nYKAGI0CpRt8iAVTkXe8Hx4(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/Channel;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->bindNormalMode$lambda$2(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/Channel;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$o-9bTe0Rf5D8-cwOU38kqjRqz-Q(Lcom/gunes/tv/DrawerFavoriteAdapter;ILcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->bindEditMode$lambda$0$0(Lcom/gunes/tv/DrawerFavoriteAdapter;ILcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/DrawerFavoriteAdapter;Landroid/view/View;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    const-string v0, "itemView"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    iput-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerFavoriteAdapter;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 81
    sget p1, Lcom/gunes/tv/R$id;->channel_logo:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->logo:Landroid/widget/ImageView;

    .line 82
    sget p1, Lcom/gunes/tv/R$id;->channel_name:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->name:Landroid/widget/TextView;

    .line 83
    sget p1, Lcom/gunes/tv/R$id;->favorite_icon:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->actionIcon:Landroid/widget/ImageView;

    .line 84
    sget p1, Lcom/gunes/tv/R$id;->tv_epg_current:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->epgText:Landroid/widget/TextView;

    .line 85
    sget p1, Lcom/gunes/tv/R$id;->channel_card:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/google/android/material/card/MaterialCardView;

    iput-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->card:Lcom/google/android/material/card/MaterialCardView;

    .line 87
    sget-object p1, Lcom/gunes/tv/RemoteLongPressHandler;->Companion:Lcom/gunes/tv/RemoteLongPressHandler$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/RemoteLongPressHandler$Companion;->getCENTER_KEYS()Ljava/util/Set;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x2

    .line 86
    invoke-static {p2, p1, v0, v1, v0}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method

.method private final bindEditMode()V
    .locals 6

    .line 159
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 160
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerFavoriteAdapter;

    invoke-virtual {v0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->getGrabbedPosition()I

    move-result v0

    invoke-virtual {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->getBindingAdapterPosition()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 162
    :goto_0
    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->actionIcon:Landroid/widget/ImageView;

    sget v2, Lcom/gunes/tv/R$drawable;->ic_move:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 163
    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->actionIcon:Landroid/widget/ImageView;

    .line 164
    const-string v2, "getContext(...)"

    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v4, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    invoke-virtual {v3, v4}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v3

    goto :goto_1

    :cond_1
    invoke-virtual {v3, v4}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v3

    .line 165
    :goto_1
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    .line 163
    invoke-virtual {v1, v3, v4}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 167
    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->actionIcon:Landroid/widget/ImageView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 169
    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->card:Lcom/google/android/material/card/MaterialCardView;

    if-eqz v0, :cond_2

    const/4 v4, 0x6

    goto :goto_2

    :cond_2
    const/4 v4, 0x3

    :goto_2
    invoke-virtual {v1, v4}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    .line 170
    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->card:Lcom/google/android/material/card/MaterialCardView;

    .line 172
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v5, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v0, :cond_3

    invoke-virtual {v4, v5}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v2

    goto :goto_3

    :cond_3
    invoke-virtual {v4, v5}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v2

    .line 171
    :goto_3
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    .line 170
    invoke-virtual {v1, v2}, Lcom/google/android/material/card/MaterialCardView;->setStrokeColor(Landroid/content/res/ColorStateList;)V

    .line 175
    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    const v2, 0x3f8a3d71    # 1.08f

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v0, :cond_4

    move v5, v2

    goto :goto_4

    :cond_4
    move v5, v4

    :goto_4
    invoke-virtual {v1, v5}, Landroid/view/View;->setScaleX(F)V

    .line 176
    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    if-eqz v0, :cond_5

    goto :goto_5

    :cond_5
    move v2, v4

    :goto_5
    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleY(F)V

    .line 178
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    const-string v1, "itemView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->clearConsistentLongClickListener(Landroid/view/View;)V

    .line 181
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerFavoriteAdapter;

    new-instance v2, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v1}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/DrawerFavoriteAdapter;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final bindEditMode$lambda$0(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/DrawerFavoriteAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 182
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_8

    invoke-virtual {p4}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-eqz p2, :cond_0

    goto/16 :goto_3

    .line 186
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->getBindingAdapterPosition()I

    move-result p2

    const/4 p4, -0x1

    if-ne p2, p4, :cond_1

    return v0

    :cond_1
    const/16 v1, 0x42

    const/4 v2, 0x1

    if-eq p3, v1, :cond_5

    packed-switch p3, :pswitch_data_0

    return v0

    .line 208
    :pswitch_0
    invoke-virtual {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->getGrabbedPosition()I

    move-result v1

    if-eq v1, p2, :cond_2

    return v0

    :cond_2
    packed-switch p3, :pswitch_data_1

    goto :goto_1

    .line 213
    :pswitch_1
    rem-int/lit8 p3, p2, 0x2

    if-nez p3, :cond_3

    add-int/lit8 p3, p2, 0x1

    invoke-static {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$getChannels$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_3

    goto :goto_0

    .line 214
    :pswitch_2
    rem-int/lit8 p3, p2, 0x2

    if-ne p3, v2, :cond_3

    add-int/lit8 p3, p2, -0x1

    if-ltz p3, :cond_3

    goto :goto_0

    :pswitch_3
    add-int/lit8 p3, p2, 0x2

    .line 215
    invoke-static {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$getChannels$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_3

    goto :goto_0

    :pswitch_4
    add-int/lit8 p3, p2, -0x2

    if-ltz p3, :cond_3

    :goto_0
    move p4, p3

    :cond_3
    :goto_1
    if-ltz p4, :cond_4

    .line 221
    invoke-virtual {p1, p2, p4}, Lcom/gunes/tv/DrawerFavoriteAdapter;->onItemMoved(II)V

    .line 222
    invoke-virtual {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->onDragComplete()V

    .line 223
    invoke-static {p1, p4}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$setGrabbedPosition$p(Lcom/gunes/tv/DrawerFavoriteAdapter;I)V

    .line 224
    iget-object p2, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    new-instance p3, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda6;

    invoke-direct {p3, p1, p4, p0}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/DrawerFavoriteAdapter;ILcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_4
    return v2

    .line 191
    :cond_5
    :pswitch_5
    invoke-virtual {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->getGrabbedPosition()I

    move-result p0

    if-ne p0, p2, :cond_6

    .line 192
    invoke-virtual {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->getGrabbedPosition()I

    move-result p0

    .line 193
    invoke-static {p1, p4}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$setGrabbedPosition$p(Lcom/gunes/tv/DrawerFavoriteAdapter;I)V

    .line 194
    invoke-virtual {p1, p0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->notifyItemChanged(I)V

    goto :goto_2

    .line 196
    :cond_6
    invoke-virtual {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->getGrabbedPosition()I

    move-result p0

    .line 197
    invoke-static {p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$setGrabbedPosition$p(Lcom/gunes/tv/DrawerFavoriteAdapter;I)V

    if-ltz p0, :cond_7

    .line 198
    invoke-virtual {p1, p0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->notifyItemChanged(I)V

    .line 199
    :cond_7
    invoke-virtual {p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter;->notifyItemChanged(I)V

    :goto_2
    return v2

    :cond_8
    :goto_3
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_5
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static final bindEditMode$lambda$0$0(Lcom/gunes/tv/DrawerFavoriteAdapter;ILcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;)V
    .locals 0

    .line 225
    invoke-virtual {p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->notifyItemChanged(I)V

    .line 226
    iget-object p0, p2, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p2, p0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p2, :cond_0

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    .line 227
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_1
    return-void
.end method

.method private final bindNormalMode(Lcom/gunes/tv/Channel;)V
    .locals 3

    .line 123
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->actionIcon:Landroid/widget/ImageView;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_heart_filled:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 124
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->actionIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 125
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->actionIcon:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerFavoriteAdapter;

    new-instance v2, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->card:Lcom/google/android/material/card/MaterialCardView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setStrokeWidth(I)V

    .line 135
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 136
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 138
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerFavoriteAdapter;

    new-instance v2, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    const-string v1, "itemView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/Channel;)V

    invoke-static {v0, v1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 152
    iget-object p1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    new-instance v0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static final bindNormalMode$lambda$0(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 1

    .line 126
    invoke-virtual {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->getBindingAdapterPosition()I

    move-result p0

    const/4 p3, -0x1

    if-eq p0, p3, :cond_0

    .line 128
    invoke-static {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$getOnFavoriteToggle$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Lkotlin/jvm/functions/Function2;

    move-result-object p3

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, p2, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    invoke-static {p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$getChannels$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 130
    invoke-virtual {p1, p0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->notifyItemRemoved(I)V

    :cond_0
    return-void
.end method

.method private static final bindNormalMode$lambda$1(Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 1

    .line 139
    invoke-static {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$getSuppressNextClickChannelId$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 140
    invoke-static {p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$setSuppressNextClickChannelId$p(Lcom/gunes/tv/DrawerFavoriteAdapter;Ljava/lang/String;)V

    return-void

    .line 143
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$getOnChannelClick$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bindNormalMode$lambda$2(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Lcom/gunes/tv/Channel;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    invoke-virtual {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->getBindingAdapterPosition()I

    move-result p2

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 148
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->fireLongClick(Lcom/gunes/tv/Channel;I)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static final bindNormalMode$lambda$3(Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 153
    invoke-direct {p0, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->isDpad(I)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 154
    :cond_0
    iget-object p0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p3}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method private final fireLongClick(Lcom/gunes/tv/Channel;I)V
    .locals 6

    .line 93
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 94
    iget-wide v2, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->lastLongClickMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 95
    :cond_0
    iput-wide v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->lastLongClickMs:J

    .line 96
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerFavoriteAdapter;

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$setSuppressNextClickChannelId$p(Lcom/gunes/tv/DrawerFavoriteAdapter;Ljava/lang/String;)V

    .line 97
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerFavoriteAdapter;

    new-instance v2, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda5;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;)V

    const-wide/16 v3, 0x15e

    invoke-virtual {v0, v2, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 102
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerFavoriteAdapter;

    invoke-static {v0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$getOnLongClick$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final fireLongClick$lambda$0(Lcom/gunes/tv/DrawerFavoriteAdapter;Lcom/gunes/tv/Channel;)V
    .locals 1

    .line 98
    invoke-static {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$getSuppressNextClickChannelId$p(Lcom/gunes/tv/DrawerFavoriteAdapter;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 99
    invoke-static {p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter;->access$setSuppressNextClickChannelId$p(Lcom/gunes/tv/DrawerFavoriteAdapter;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private final isDpad(I)Z
    .locals 7

    const/16 v0, 0x15

    .line 241
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v0, 0x16

    .line 242
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v0, 0x13

    .line 243
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v0, 0x14

    .line 244
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v0, 0x17

    .line 245
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v0, 0x42

    .line 246
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Integer;

    move-result-object v0

    .line 240
    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/Channel;)V
    .locals 3

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 107
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->name:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->epgText:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 110
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 111
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 113
    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v1}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 114
    sget v2, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/request/RequestOptions;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v1

    check-cast v1, Lcom/bumptech/glide/request/RequestOptions;

    .line 115
    sget v2, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/request/RequestOptions;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v1

    .line 112
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 117
    iget-object v1, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->logo:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 119
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->this$0:Lcom/gunes/tv/DrawerFavoriteAdapter;

    invoke-virtual {v0}, Lcom/gunes/tv/DrawerFavoriteAdapter;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->bindEditMode()V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->bindNormalMode(Lcom/gunes/tv/Channel;)V

    return-void
.end method

.method public final getCard$app_release()Lcom/google/android/material/card/MaterialCardView;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->card:Lcom/google/android/material/card/MaterialCardView;

    return-object v0
.end method

.method public final getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-object v0
.end method
