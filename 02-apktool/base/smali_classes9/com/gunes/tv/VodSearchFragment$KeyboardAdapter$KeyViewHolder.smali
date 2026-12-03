.class public final Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "VodSearchFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "KeyViewHolder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u0008\u0010\u0013\u001a\u00020\u0010H\u0002J\u0008\u0010\u0014\u001a\u00020\u0010H\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "itemView",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Landroid/view/View;)V",
        "container",
        "Landroidx/constraintlayout/widget/ConstraintLayout;",
        "tvChar",
        "Landroid/widget/TextView;",
        "tvAlt",
        "ivIcon",
        "Landroid/widget/ImageView;",
        "pulseAnimator",
        "Landroid/animation/AnimatorSet;",
        "bind",
        "",
        "key",
        "Lcom/gunes/tv/VodSearchFragment$KeyModel;",
        "startPulse",
        "stopPulse",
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
.field private final container:Landroidx/constraintlayout/widget/ConstraintLayout;

.field private final ivIcon:Landroid/widget/ImageView;

.field private pulseAnimator:Landroid/animation/AnimatorSet;

.field final synthetic this$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

.field private final tvAlt:Landroid/widget/TextView;

.field private final tvChar:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$3_C9NjoXOrr3UJYBy4bhGKuXBvg(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Lcom/gunes/tv/VodSearchFragment$KeyModel;Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->bind$lambda$1(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Lcom/gunes/tv/VodSearchFragment$KeyModel;Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$6-kkPVf2R_ryDWd4I-Zx6S8_Qe8(Lcom/gunes/tv/VodSearchFragment$KeyModel;Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->bind$lambda$2(Lcom/gunes/tv/VodSearchFragment$KeyModel;Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$qz4SWiJv4nyAUVzwNvDC7UTKzrE(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Lcom/gunes/tv/VodSearchFragment$KeyModel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->bind$lambda$0(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Lcom/gunes/tv/VodSearchFragment$KeyModel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tnJXN5rRkoBApzqCYxVOPoF8eRk(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->bind$lambda$3(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Landroid/view/View;)V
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

    .line 1333
    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->this$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 1334
    sget p1, Lcom/gunes/tv/R$id;->key_container:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 1335
    sget p1, Lcom/gunes/tv/R$id;->tv_key_char:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->tvChar:Landroid/widget/TextView;

    .line 1336
    sget p1, Lcom/gunes/tv/R$id;->tv_key_alt:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->tvAlt:Landroid/widget/TextView;

    .line 1337
    sget p1, Lcom/gunes/tv/R$id;->iv_key_icon:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->ivIcon:Landroid/widget/ImageView;

    return-void
.end method

.method private static final bind$lambda$0(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Lcom/gunes/tv/VodSearchFragment$KeyModel;Landroid/view/View;)V
    .locals 0

    .line 1392
    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;->access$getOnKeyClick$p(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Lcom/gunes/tv/VodSearchFragment$KeyModel;Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1394
    invoke-static {p0}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;->access$getOnKeyLongClick$p(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;)Lkotlin/jvm/functions/Function2;

    move-result-object p0

    iget-object p2, p2, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-interface {p0, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$2(Lcom/gunes/tv/VodSearchFragment$KeyModel;Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;Z)V
    .locals 1

    .line 1400
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object p0

    sget-object v0, Lcom/gunes/tv/VodSearchFragment$KeyType;->VOICE:Lcom/gunes/tv/VodSearchFragment$KeyType;

    if-ne p0, v0, :cond_0

    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$isVoiceListening$p(Lcom/gunes/tv/VodSearchFragment;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    const-wide/16 p0, 0x96

    if-eqz p3, :cond_1

    .line 1404
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const v0, 0x3f866666    # 1.05f

    invoke-virtual {p3, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, p0, p1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/high16 p0, 0x41200000    # 10.0f

    .line 1405
    invoke-virtual {p2, p0}, Landroid/view/View;->setElevation(F)V

    return-void

    .line 1407
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p3, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, p0, p1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p0, 0x0

    .line 1408
    invoke-virtual {p2, p0}, Landroid/view/View;->setElevation(F)V

    return-void
.end method

.method private static final bind$lambda$3(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1413
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    const/4 p4, 0x0

    if-eqz p2, :cond_0

    return p4

    :cond_0
    const/16 p2, 0x13

    const/4 v0, 0x1

    if-eq p3, p2, :cond_6

    const/16 p2, 0x14

    if-eq p3, p2, :cond_1

    goto/16 :goto_1

    .line 1424
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->getBindingAdapterPosition()I

    move-result p0

    .line 1425
    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$getKeyboardKeys$p(Lcom/gunes/tv/VodSearchFragment;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x5

    if-lt p0, p2, :cond_7

    .line 1427
    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$getBinding(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    const-string p2, "chipGroupHistory"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1428
    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$getBinding(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutHistory:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p0}, Lcom/google/android/material/chip/ChipGroup;->getChildCount()I

    move-result p2

    if-lez p2, :cond_3

    .line 1429
    invoke-virtual {p0, p4}, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_2
    return v0

    .line 1431
    :cond_3
    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$getBinding(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_7

    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$getSearchAdapter$p(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/VodGridAdapter;

    move-result-object p0

    if-nez p0, :cond_4

    const-string/jumbo p0, "searchAdapter"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_4
    invoke-virtual {p0}, Lcom/gunes/tv/VodGridAdapter;->getItemCount()I

    move-result p0

    if-lez p0, :cond_7

    .line 1432
    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$getBinding(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0, p4}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 1433
    :cond_5
    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$getBinding(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    :goto_0
    return v0

    .line 1416
    :cond_6
    invoke-virtual {p0}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->getBindingAdapterPosition()I

    move-result p0

    if-ltz p0, :cond_7

    const/16 p2, 0xa

    if-ge p0, p2, :cond_7

    .line 1418
    invoke-static {p1}, Lcom/gunes/tv/VodSearchFragment;->access$getBinding(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return v0

    :cond_7
    :goto_1
    return p4
.end method

.method private final startPulse()V
    .locals 7

    .line 1445
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v0

    .line 1446
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v3, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/gunes/tv/AppColors;->accentContrast(Landroid/content/Context;)I

    move-result v1

    .line 1447
    iget-object v2, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 1448
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->setElevation(F)V

    .line 1449
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->ivIcon:Landroid/widget/ImageView;

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1451
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    sget-object v1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    const/4 v2, 0x2

    new-array v3, v2, [F

    fill-array-data v3, :array_0

    invoke-static {v0, v1, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const/4 v1, -0x1

    .line 1452
    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1453
    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 1455
    iget-object v3, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    sget-object v4, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v5, v2, [F

    fill-array-data v5, :array_1

    invoke-static {v3, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 1456
    invoke-virtual {v3, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1457
    invoke-virtual {v3, v2}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 1459
    iget-object v4, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    sget-object v5, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v6, v2, [F

    fill-array-data v6, :array_2

    invoke-static {v4, v5, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 1460
    invoke-virtual {v4, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1461
    invoke-virtual {v4, v2}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 1463
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v5, 0x208

    .line 1464
    invoke-virtual {v1, v5, v6}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    const/4 v5, 0x3

    .line 1465
    new-array v5, v5, [Landroid/animation/Animator;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    aput-object v3, v5, v0

    aput-object v4, v5, v2

    invoke-virtual {v1, v5}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 1466
    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    .line 1463
    iput-object v1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->pulseAnimator:Landroid/animation/AnimatorSet;

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f91eb85    # 1.14f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f91eb85    # 1.14f
    .end array-data

    :array_2
    .array-data 4
        0x3f800000    # 1.0f
        0x3f47ae14    # 0.78f
    .end array-data
.end method

.method private final stopPulse()V
    .locals 1

    .line 1471
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->pulseAnimator:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 1472
    iput-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->pulseAnimator:Landroid/animation/AnimatorSet;

    return-void
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/VodSearchFragment$KeyModel;)V
    .locals 7

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1341
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->stopPulse()V

    .line 1342
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1343
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->setScaleX(F)V

    .line 1344
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->setScaleY(F)V

    .line 1345
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->setAlpha(F)V

    .line 1346
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->setElevation(F)V

    .line 1347
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 1348
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->ivIcon:Landroid/widget/ImageView;

    const/4 v2, -0x1

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1350
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v0

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/4 v3, 0x0

    if-ne v0, v2, :cond_0

    .line 1351
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V

    .line 1352
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p1, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->setFocusable(Z)V

    .line 1353
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p1, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->setClickable(Z)V

    return-void

    .line 1357
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V

    .line 1358
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->setFocusable(Z)V

    .line 1359
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->setClickable(Z)V

    .line 1361
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getAltLabel()Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x8

    if-eqz v0, :cond_2

    .line 1362
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->tvAlt:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getAltLabel()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1363
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->tvAlt:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 1365
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->tvAlt:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1368
    :cond_3
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v0

    sget-object v5, Lcom/gunes/tv/VodSearchFragment$KeyType;->BACKSPACE:Lcom/gunes/tv/VodSearchFragment$KeyType;

    const/4 v6, 0x3

    if-eq v0, v5, :cond_4

    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v0

    sget-object v5, Lcom/gunes/tv/VodSearchFragment$KeyType;->VOICE:Lcom/gunes/tv/VodSearchFragment$KeyType;

    if-ne v0, v5, :cond_5

    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getIconRes()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1369
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->tvChar:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1370
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->ivIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1371
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->ivIcon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getIconRes()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_3

    .line 1373
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->tvChar:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1374
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->ivIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1375
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->tvChar:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v3

    sget-object v4, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lcom/gunes/tv/VodSearchFragment$KeyType;->ordinal()I

    move-result v3

    aget v3, v4, v3

    if-eq v3, v2, :cond_8

    const/4 v2, 0x2

    if-eq v3, v2, :cond_7

    if-eq v3, v6, :cond_6

    .line 1379
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getLabel()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 1378
    :cond_6
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getLabel()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 1377
    :cond_7
    iget-object v2, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->this$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    iget-object v2, v2, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;->this$0:Lcom/gunes/tv/VodSearchFragment;

    sget v3, Lcom/gunes/tv/R$string;->keyboard_space:I

    invoke-virtual {v2, v3}, Lcom/gunes/tv/VodSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 1376
    :cond_8
    iget-object v2, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->this$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    iget-object v2, v2, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;->this$0:Lcom/gunes/tv/VodSearchFragment;

    sget v3, Lcom/gunes/tv/R$string;->keyboard_clear:I

    invoke-virtual {v2, v3}, Lcom/gunes/tv/VodSearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1379
    :goto_1
    check-cast v2, Ljava/lang/CharSequence;

    .line 1375
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1381
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v0

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->SPACE:Lcom/gunes/tv/VodSearchFragment$KeyType;

    if-eq v0, v2, :cond_a

    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v0

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->CLEAR:Lcom/gunes/tv/VodSearchFragment$KeyType;

    if-eq v0, v2, :cond_a

    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v0

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->MODE_SWITCH:Lcom/gunes/tv/VodSearchFragment$KeyType;

    if-ne v0, v2, :cond_9

    goto :goto_2

    .line 1384
    :cond_9
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->tvChar:Landroid/widget/TextView;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_3

    .line 1382
    :cond_a
    :goto_2
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->tvChar:Landroid/widget/TextView;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1388
    :goto_3
    invoke-virtual {p1}, Lcom/gunes/tv/VodSearchFragment$KeyModel;->getType()Lcom/gunes/tv/VodSearchFragment$KeyType;

    move-result-object v0

    sget-object v2, Lcom/gunes/tv/VodSearchFragment$KeyType;->VOICE:Lcom/gunes/tv/VodSearchFragment$KeyType;

    if-ne v0, v2, :cond_b

    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->this$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    iget-object v0, v0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodSearchFragment;->access$isVoiceListening$p(Lcom/gunes/tv/VodSearchFragment;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1389
    invoke-direct {p0}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->startPulse()V

    .line 1392
    :cond_b
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v2, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->this$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    new-instance v3, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2, p1}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Lcom/gunes/tv/VodSearchFragment$KeyModel;)V

    invoke-virtual {v0, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1393
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    check-cast v0, Landroid/view/View;

    iget-object v2, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->this$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    new-instance v3, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v3, v2, p1, p0}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Lcom/gunes/tv/VodSearchFragment$KeyModel;Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;)V

    invoke-static {v0, v3}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 1397
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    check-cast v0, Landroid/view/View;

    invoke-static {v0, v1, v1, v6, v1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->enableRemoteLongClickFallback$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    .line 1399
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->this$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    iget-object v1, v1, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;->this$0:Lcom/gunes/tv/VodSearchFragment;

    new-instance v2, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1, v1}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/VodSearchFragment$KeyModel;Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1412
    iget-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->this$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    iget-object v0, v0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;->this$0:Lcom/gunes/tv/VodSearchFragment;

    new-instance v1, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;Lcom/gunes/tv/VodSearchFragment;)V

    invoke-virtual {p1, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method
