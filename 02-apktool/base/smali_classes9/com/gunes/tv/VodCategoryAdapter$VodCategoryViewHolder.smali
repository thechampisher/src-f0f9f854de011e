.class public final Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "VodCategoryAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodCategoryAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "VodCategoryViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000I\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008*\u0001\u0016\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001cJ\u000e\u0010\u001d\u001a\u00020\u000b2\u0006\u0010\u001e\u001a\u00020\u0014J\u0010\u0010\u001f\u001a\u00020\u001a2\u0006\u0010 \u001a\u00020\u0014H\u0002J\u0006\u0010!\u001a\u00020\u001aJ\u0010\u0010\"\u001a\u00020\u000b2\u0006\u0010#\u001a\u00020\u0011H\u0002R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u00020\rX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0017R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006$"
    }
    d2 = {
        "Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "binding",
        "Lcom/gunes/tv/databinding/ItemCategoryBinding;",
        "<init>",
        "(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V",
        "getBinding",
        "()Lcom/gunes/tv/databinding/ItemCategoryBinding;",
        "innerVodAdapter",
        "Lcom/gunes/tv/VodAdapter;",
        "isLoaded",
        "",
        "categoryTitleLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "getCategoryTitleLongPressHandler$app_release",
        "()Lcom/gunes/tv/RemoteLongPressHandler;",
        "pendingInnerFocusPosition",
        "",
        "pendingInnerFocusRetryCount",
        "lastBoundKey",
        "",
        "requestPendingInnerFocusRunnable",
        "com/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1",
        "Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;",
        "lastBoundCategoryName",
        "bind",
        "",
        "vodCategory",
        "Lcom/gunes/tv/VodCategory;",
        "focusStream",
        "streamId",
        "restoreScrollState",
        "key",
        "clearPendingInnerFocus",
        "requestInnerItemFocus",
        "position",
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
.field private final binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

.field private final categoryTitleLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field private innerVodAdapter:Lcom/gunes/tv/VodAdapter;

.field private isLoaded:Z

.field private lastBoundCategoryName:Ljava/lang/String;

.field private lastBoundKey:Ljava/lang/String;

.field private pendingInnerFocusPosition:I

.field private pendingInnerFocusRetryCount:I

.field private final requestPendingInnerFocusRunnable:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;

.field final synthetic this$0:Lcom/gunes/tv/VodCategoryAdapter;


# direct methods
.method public static synthetic $r8$lambda$6SV29ak4k3OmOvYra2OIlXIMM58(Lcom/gunes/tv/VodCategoryAdapter;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$1(Lcom/gunes/tv/VodCategoryAdapter;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$G-Y2S2MxkKYVn_YkdEeCwoBXSwg(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;ZLcom/gunes/tv/VodCategoryAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$2(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;ZLcom/gunes/tv/VodCategoryAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$MBGOw3eb100WnObPmEgPZ3y_cJg(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Landroid/view/View;IIILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$4(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Landroid/view/View;IIILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$NaCWLQ8Vq4S2C_0F5Kjoms4uZYo(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$0$0(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QRrC5a-ENEEpx24pYsM3ZFOl6jw(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$3(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ZfdpVKDgcqc2qj3yQpaphUWHK44(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$0$1(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$bKgO6b4qJR4ZREuqqkbXk07kkcw(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$7(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$c1x85WVb-0j5CJca5Um6UESMPbs(Landroidx/recyclerview/widget/RecyclerView;IZ)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$2$2(Landroidx/recyclerview/widget/RecyclerView;IZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$dLdZfIHquYHc8PiE_x7D_lbNsyY(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$2$2$0(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V

    return-void
.end method

.method public static synthetic $r8$lambda$u3XbW3RMTSm8cvqRBC4cUQRxqFM(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->focusStream$lambda$0(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$vsR0IPk2Z0w7JTRTlrKg5O5npPE(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$2$0(Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$wVR8bx5t8PmASSOQQOKbmUljJvU(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$4$0(Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$x99ujSdh_B2rihXp3-d97cUtVkM(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind$lambda$2$1(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/databinding/ItemCategoryBinding;",
            ")V"
        }
    .end annotation

    const-string v0, "binding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    .line 39
    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemCategoryBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 38
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    .line 44
    iget-object p1, p2, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    const-string/jumbo p2, "tvCategoryName"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    const/4 p2, 0x0

    const/4 v0, 0x3

    invoke-static {p1, p2, p2, v0, p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->categoryTitleLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    const/4 p1, -0x1

    .line 45
    iput p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->pendingInnerFocusPosition:I

    .line 49
    new-instance p1, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->requestPendingInnerFocusRunnable:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;

    return-void
.end method

.method public static final synthetic access$getInnerVodAdapter$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)Lcom/gunes/tv/VodAdapter;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->innerVodAdapter:Lcom/gunes/tv/VodAdapter;

    return-object p0
.end method

.method public static final synthetic access$getLastBoundCategoryName$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->lastBoundCategoryName:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getLastBoundKey$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->lastBoundKey:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getPendingInnerFocusPosition$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->pendingInnerFocusPosition:I

    return p0
.end method

.method public static final synthetic access$getPendingInnerFocusRetryCount$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->pendingInnerFocusRetryCount:I

    return p0
.end method

.method public static final synthetic access$restoreScrollState(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->restoreScrollState(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$setLoaded$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Z)V
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->isLoaded:Z

    return-void
.end method

.method public static final synthetic access$setPendingInnerFocusRetryCount$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;I)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->pendingInnerFocusRetryCount:I

    return-void
.end method

.method private static final bind$lambda$0$0(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;Landroid/view/View;)V
    .locals 0

    .line 92
    invoke-static {p0}, Lcom/gunes/tv/VodCategoryAdapter;->access$getOnCategoryTitleClick$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$0$1(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    invoke-static {p0}, Lcom/gunes/tv/VodCategoryAdapter;->access$getOnCategoryLongClick$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/VodCategoryAdapter;Landroid/view/View;Z)V
    .locals 3

    .line 100
    const-string v0, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    const-wide/16 v0, 0xc8

    if-eqz p2, :cond_0

    .line 102
    sget-object p0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v2, "getContext(...)"

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 103
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f933333    # 1.15f

    .line 104
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 105
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x41700000    # 15.0f

    .line 106
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 107
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 108
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 110
    :cond_0
    move-object p2, p1

    check-cast p2, Landroid/view/View;

    invoke-static {p0, p2}, Lcom/gunes/tv/VodCategoryAdapter;->access$resolveThemeTextColor(Lcom/gunes/tv/VodCategoryAdapter;Landroid/view/View;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 112
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 113
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    .line 114
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 115
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 116
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final bind$lambda$2(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;ZLcom/gunes/tv/VodCategoryAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 121
    iget-object p3, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->categoryTitleLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-static {p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p3, p4, p5}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p3

    const/4 v0, 0x1

    if-eqz p3, :cond_0

    return v0

    .line 124
    :cond_0
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    const/4 p5, 0x0

    if-eqz p3, :cond_1

    return p5

    .line 128
    :cond_1
    iget-object p3, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of v1, p3, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_2

    check-cast p3, Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    :goto_0
    const/16 v1, 0x13

    if-eq p4, v1, :cond_8

    const/16 p2, 0x14

    if-eq p4, p2, :cond_3

    return p5

    :cond_3
    if-eqz p1, :cond_7

    .line 132
    invoke-virtual {p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->getBindingAdapterPosition()I

    move-result p0

    add-int/2addr p0, v0

    if-eqz p3, :cond_4

    .line 133
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p5

    :cond_4
    if-ge p0, p5, :cond_6

    if-eqz p3, :cond_5

    .line 134
    invoke-virtual {p3, p0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_5
    if-eqz p3, :cond_6

    .line 135
    new-instance p1, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {p1, p3, p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda1;-><init>(Landroidx/recyclerview/widget/RecyclerView;I)V

    invoke-virtual {p3, p1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_6
    return v0

    .line 144
    :cond_7
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p5}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 145
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p2, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return v0

    .line 155
    :cond_8
    invoke-virtual {p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->getBindingAdapterPosition()I

    move-result p0

    sub-int/2addr p0, v0

    if-ltz p0, :cond_b

    .line 157
    invoke-static {p2, p0}, Lcom/gunes/tv/VodCategoryAdapter;->access$getItem(Lcom/gunes/tv/VodCategoryAdapter;I)Lcom/gunes/tv/VodCategory;

    move-result-object p1

    .line 158
    invoke-virtual {p2}, Lcom/gunes/tv/VodCategoryAdapter;->getHiddenCategories()Ljava/util/Set;

    move-result-object p2

    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p3, :cond_9

    .line 159
    invoke-virtual {p3, p0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_9
    if-eqz p3, :cond_a

    .line 160
    new-instance p2, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda3;

    invoke-direct {p2, p3, p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda3;-><init>(Landroidx/recyclerview/widget/RecyclerView;IZ)V

    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_a
    return v0

    :cond_b
    return p5
.end method

.method private static final bind$lambda$2$0(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    if-nez p0, :cond_0

    goto :goto_1

    .line 138
    :cond_0
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    if-eqz p1, :cond_1

    check-cast p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    .line 139
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    if-eqz p0, :cond_2

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    :cond_2
    :goto_1
    return-void
.end method

.method private static final bind$lambda$2$1(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V
    .locals 1

    .line 146
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    .line 147
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 146
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    .line 149
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final bind$lambda$2$2(Landroidx/recyclerview/widget/RecyclerView;IZ)V
    .locals 0

    .line 162
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p2, :cond_1

    if-eqz p0, :cond_3

    .line 164
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    if-eqz p0, :cond_3

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    return-void

    :cond_1
    if-eqz p0, :cond_2

    .line 166
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    if-eqz p1, :cond_2

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_2

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_2
    if-eqz p0, :cond_3

    .line 167
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    if-eqz p1, :cond_3

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_3

    new-instance p2, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void
.end method

.method private static final bind$lambda$2$2$0(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V
    .locals 1

    .line 168
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    .line 169
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 168
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    .line 171
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final bind$lambda$3(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;)Lkotlin/Unit;
    .locals 0

    .line 192
    invoke-static {p0}, Lcom/gunes/tv/VodCategoryAdapter;->access$getOnCategoryTitleClick$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final bind$lambda$4(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Landroid/view/View;IIILandroid/view/KeyEvent;)Z
    .locals 2

    const-string v0, "<unused var>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "event"

    invoke-static {p5, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p5, 0x0

    if-eqz p1, :cond_0

    return p5

    .line 198
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    const/16 v0, 0x13

    const/4 v1, 0x1

    if-eq p4, v0, :cond_b

    const/16 v0, 0x14

    if-eq p4, v0, :cond_6

    const/16 p1, 0x16

    if-eq p4, p1, :cond_2

    return p5

    :cond_2
    const/4 p1, -0x1

    if-eq p2, p1, :cond_5

    if-nez p3, :cond_3

    goto :goto_1

    :cond_3
    add-int/2addr p2, v1

    if-lt p2, p3, :cond_4

    .line 206
    invoke-virtual {p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->clearPendingInnerFocus()V

    return v1

    .line 209
    :cond_4
    invoke-direct {p0, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->requestInnerItemFocus(I)Z

    move-result p0

    return p0

    :cond_5
    :goto_1
    return p5

    .line 214
    :cond_6
    invoke-virtual {p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->getBindingAdapterPosition()I

    move-result p0

    add-int/2addr p0, v1

    if-eqz p1, :cond_7

    .line 215
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p2

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p2

    goto :goto_2

    :cond_7
    move p2, p5

    :goto_2
    if-ge p0, p2, :cond_a

    if-eqz p1, :cond_8

    .line 216
    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_8
    if-eqz p1, :cond_9

    .line 217
    new-instance p2, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda10;

    invoke-direct {p2, p1, p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda10;-><init>(Landroidx/recyclerview/widget/RecyclerView;I)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_9
    return v1

    :cond_a
    return p5

    .line 229
    :cond_b
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    return v1
.end method

.method private static final bind$lambda$4$0(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    if-nez p0, :cond_0

    goto :goto_1

    .line 220
    :cond_0
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    if-eqz p1, :cond_1

    check-cast p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    .line 221
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    if-eqz p0, :cond_2

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    :cond_2
    :goto_1
    return-void
.end method

.method private static final bind$lambda$7(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    .line 276
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->restoreScrollState(Ljava/lang/String;)V

    .line 277
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final focusStream$lambda$0(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;I)V
    .locals 0

    .line 306
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 307
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 306
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    .line 309
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private final requestInnerItemFocus(I)Z
    .locals 3

    .line 335
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string v1, "channelRecyclerView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 336
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-ltz p1, :cond_3

    if-ge p1, v1, :cond_3

    .line 339
    invoke-virtual {p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->clearPendingInnerFocus()V

    .line 341
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 342
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    move-result v1

    if-ne v1, v2, :cond_2

    return v2

    .line 346
    :cond_2
    iput p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->pendingInnerFocusPosition:I

    .line 347
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 348
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->requestPendingInnerFocusRunnable:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;

    check-cast p1, Ljava/lang/Runnable;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return v2
.end method

.method private final restoreScrollState(Ljava/lang/String;)V
    .locals 2

    .line 315
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-static {v0}, Lcom/gunes/tv/VodCategoryAdapter;->access$getScrollStates$p(Lcom/gunes/tv/VodCategoryAdapter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Parcelable;

    .line 316
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->innerVodAdapter:Lcom/gunes/tv/VodAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/VodAdapter;->getItemCount()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz p1, :cond_2

    if-lez v0, :cond_2

    .line 319
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    .line 321
    :catch_0
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-void

    .line 324
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    return-void
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/VodCategory;)V
    .locals 14

    const-string/jumbo v0, "vodCategory"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->categoryTitleLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 81
    invoke-virtual {p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->clearPendingInnerFocus()V

    .line 83
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-virtual {v0}, Lcom/gunes/tv/VodCategoryAdapter;->getHiddenCategories()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 84
    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    .line 85
    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    const-string/jumbo v6, "\ud83d\udd12 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u203a"

    :goto_0
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    .line 84
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    const/16 v5, 0x8

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    invoke-virtual {v1, v5}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 87
    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setPivotX(F)V

    .line 89
    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    const/4 v6, 0x1

    .line 90
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 91
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setClickable(Z)V

    .line 92
    new-instance v7, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v7, v5, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;)V

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 93
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Landroid/view/View;

    new-instance v7, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda4;

    invoke-direct {v7, v5, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;)V

    invoke-static {v1, v7}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 99
    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    new-instance v7, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda5;

    invoke-direct {v7, v5}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/VodCategoryAdapter;)V

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 120
    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    new-instance v7, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda6;

    invoke-direct {v7, p0, v0, v5}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;ZLcom/gunes/tv/VodCategoryAdapter;)V

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 184
    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getCacheKey()Ljava/lang/String;

    move-result-object v1

    .line 185
    iget-object v5, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->lastBoundCategoryName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    .line 187
    iget-object v7, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->innerVodAdapter:Lcom/gunes/tv/VodAdapter;

    if-nez v7, :cond_2

    .line 188
    new-instance v8, Lcom/gunes/tv/VodAdapter;

    .line 189
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v9

    .line 190
    iget-object v7, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-static {v7}, Lcom/gunes/tv/VodCategoryAdapter;->access$getOnVodItemClick$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object v10

    .line 191
    iget-object v7, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-static {v7}, Lcom/gunes/tv/VodCategoryAdapter;->access$getOnVodItemLongClick$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object v11

    .line 235
    iget-object v7, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    new-instance v12, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda7;

    invoke-direct {v12, v7, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;)V

    new-instance v13, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda8;

    invoke-direct {v13, p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V

    .line 188
    invoke-direct/range {v8 .. v13}, Lcom/gunes/tv/VodAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function5;)V

    .line 235
    iget-object v7, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    .line 236
    invoke-virtual {v7}, Lcom/gunes/tv/VodCategoryAdapter;->getProgressMap()Ljava/util/Map;

    move-result-object v7

    invoke-virtual {v8, v7}, Lcom/gunes/tv/VodAdapter;->setProgressMap(Ljava/util/Map;)V

    .line 188
    iput-object v8, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->innerVodAdapter:Lcom/gunes/tv/VodAdapter;

    .line 239
    iget-object v7, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v7, v7, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v8, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    .line 241
    new-instance v9, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v7}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10, v4, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v9, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    .line 240
    invoke-virtual {v7, v9}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 242
    iget-object v9, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->innerVodAdapter:Lcom/gunes/tv/VodAdapter;

    check-cast v9, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v7, v9}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const/4 v9, 0x0

    .line 243
    invoke-virtual {v7, v9}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    .line 244
    invoke-virtual {v7, v4}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 245
    invoke-virtual {v7, v4}, Landroidx/recyclerview/widget/RecyclerView;->setClipChildren(Z)V

    .line 246
    invoke-virtual {v7, v4}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    const/16 v9, 0xa

    .line 247
    invoke-virtual {v7, v9}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    .line 249
    new-instance v9, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$7$1;

    invoke-direct {v9, p0, v8}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$7$1;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Lcom/gunes/tv/VodCategoryAdapter;)V

    check-cast v9, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {v7, v9}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 263
    :cond_2
    iget-object v7, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->innerVodAdapter:Lcom/gunes/tv/VodAdapter;

    if-eqz v7, :cond_3

    iget-object v8, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-virtual {v8}, Lcom/gunes/tv/VodCategoryAdapter;->getProgressMap()Ljava/util/Map;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/gunes/tv/VodAdapter;->updateProgressMap(Ljava/util/Map;)V

    :cond_3
    if-nez v5, :cond_4

    .line 266
    iput-boolean v4, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->isLoaded:Z

    .line 268
    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->lastBoundCategoryName:Ljava/lang/String;

    .line 269
    iput-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->lastBoundKey:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-void

    .line 273
    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getItems()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    .line 274
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->innerVodAdapter:Lcom/gunes/tv/VodAdapter;

    if-eqz v0, :cond_6

    iget-object v4, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-virtual {v4}, Lcom/gunes/tv/VodCategoryAdapter;->getProgressMap()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/gunes/tv/VodAdapter;->updateProgressMap(Ljava/util/Map;)V

    .line 275
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->innerVodAdapter:Lcom/gunes/tv/VodAdapter;

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Lcom/gunes/tv/VodCategory;->getItems()Ljava/util/List;

    move-result-object v2

    new-instance v4, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0, v1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v4}, Lcom/gunes/tv/VodAdapter;->updateItems(Ljava/util/List;Lkotlin/jvm/functions/Function0;)V

    .line 278
    :cond_7
    iput-boolean v6, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->isLoaded:Z

    return-void

    .line 279
    :cond_8
    iget-boolean v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->isLoaded:Z

    if-nez v0, :cond_9

    .line 280
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-static {v0}, Lcom/gunes/tv/VodCategoryAdapter;->access$getScope$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;

    move-object v4, v1

    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    const/4 v5, 0x0

    move-object v3, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;-><init>(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v1, v0

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v2, v6

    const/4 v6, 0x2

    move-object v3, v7

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_9
    move-object v4, v1

    .line 294
    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->innerVodAdapter:Lcom/gunes/tv/VodAdapter;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-virtual {v2}, Lcom/gunes/tv/VodCategoryAdapter;->getProgressMap()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gunes/tv/VodAdapter;->updateProgressMap(Ljava/util/Map;)V

    .line 295
    :cond_a
    invoke-direct {p0, v4}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->restoreScrollState(Ljava/lang/String;)V

    return-void
.end method

.method public final clearPendingInnerFocus()V
    .locals 2

    const/4 v0, -0x1

    .line 329
    iput v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->pendingInnerFocusPosition:I

    const/4 v0, 0x0

    .line 330
    iput v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->pendingInnerFocusRetryCount:I

    .line 331
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->requestPendingInnerFocusRunnable:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final focusStream(Ljava/lang/String;)Z
    .locals 2

    const-string/jumbo v0, "streamId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 300
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->innerVodAdapter:Lcom/gunes/tv/VodAdapter;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 301
    :cond_0
    invoke-virtual {v0, p1}, Lcom/gunes/tv/VodAdapter;->indexOfStreamId(Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    return v1

    .line 304
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 305
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;I)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public final getBinding()Lcom/gunes/tv/databinding/ItemCategoryBinding;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    return-object v0
.end method

.method public final getCategoryTitleLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->categoryTitleLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-object v0
.end method
