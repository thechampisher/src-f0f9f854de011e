.class public final Lcom/gunes/tv/HomeSectionsConfigDialog;
.super Landroidx/fragment/app/DialogFragment;
.source "HomeSectionsConfigDialog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHomeSectionsConfigDialog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HomeSectionsConfigDialog.kt\ncom/gunes/tv/HomeSectionsConfigDialog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,137:1\n1#2:138\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0011\u001a\u00020\u000c2\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0016J&\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0016J\u001a\u0010\u001a\u001a\u00020\u000c2\u0006\u0010\u001b\u001a\u00020\u00152\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0016J\u0008\u0010\u001c\u001a\u00020\u000cH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/gunes/tv/HomeSectionsConfigDialog;",
        "Landroidx/fragment/app/DialogFragment;",
        "<init>",
        "()V",
        "prefManager",
        "Lcom/gunes/tv/HomeSectionsPreferenceManager;",
        "adapter",
        "Lcom/gunes/tv/HomeSectionsConfigAdapter;",
        "itemTouchHelper",
        "Landroidx/recyclerview/widget/ItemTouchHelper;",
        "onSectionsUpdated",
        "Lkotlin/Function0;",
        "",
        "getOnSectionsUpdated",
        "()Lkotlin/jvm/functions/Function0;",
        "setOnSectionsUpdated",
        "(Lkotlin/jvm/functions/Function0;)V",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "onViewCreated",
        "view",
        "onStart",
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
.field private adapter:Lcom/gunes/tv/HomeSectionsConfigAdapter;

.field private itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

.field private onSectionsUpdated:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private prefManager:Lcom/gunes/tv/HomeSectionsPreferenceManager;


# direct methods
.method public static synthetic $r8$lambda$6gi31OiW44w9GTT9QJ6pFgtNlA0(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeSectionsConfigDialog;->onViewCreated$lambda$6(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7euLdY4FwSLqyYJVSI18edK3GHY(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeSectionsConfigDialog;->onViewCreated$lambda$0(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$DMoMfU_q65e6eGywpmk7sJbHFOM(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeSectionsConfigDialog;->onViewCreated$lambda$1$0(Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$HdXkTyXVEsOKGAVs8pcZYZgfUT0(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeSectionsConfigDialog;->onViewCreated$lambda$5(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JW3XxYLBWNbtIvLD1EzkKhmF5mc(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeSectionsConfigDialog;->onViewCreated$lambda$3(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UZ4tGRFUc7oRVdExOHeSTU6MSmI(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeSectionsConfigDialog;->onViewCreated$lambda$1(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jScBsuscPmGyLpg9lHMQwXik_mQ(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HomeSectionsConfigDialog;->onViewCreated$lambda$7(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$x9Y53wGYE9eWUBJ6IBSapMdcgZY(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeSectionsConfigDialog;->onViewCreated$lambda$4(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method

.method public static final synthetic access$getAdapter$p(Lcom/gunes/tv/HomeSectionsConfigDialog;)Lcom/gunes/tv/HomeSectionsConfigAdapter;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->adapter:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    return-object p0
.end method

.method private static final onViewCreated$lambda$0(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lkotlin/Unit;
    .locals 1

    const-string/jumbo v0, "viewHolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    iget-object p0, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/ItemTouchHelper;->startDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 57
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final onViewCreated$lambda$1(Landroidx/recyclerview/widget/RecyclerView;I)Lkotlin/Unit;
    .locals 1

    .line 59
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 60
    new-instance v0, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda0;-><init>(Landroidx/recyclerview/widget/RecyclerView;I)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    .line 65
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final onViewCreated$lambda$1$0(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 1

    .line 61
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-nez v0, :cond_2

    .line 62
    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :cond_2
    :goto_0
    if-eqz v0, :cond_3

    .line 63
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_3
    return-void
.end method

.method private static final onViewCreated$lambda$3(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/view/View;)V
    .locals 0

    .line 100
    invoke-virtual {p0}, Lcom/gunes/tv/HomeSectionsConfigDialog;->dismiss()V

    return-void
.end method

.method private static final onViewCreated$lambda$4(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/view/View;)V
    .locals 0

    .line 101
    invoke-virtual {p0}, Lcom/gunes/tv/HomeSectionsConfigDialog;->dismiss()V

    return-void
.end method

.method private static final onViewCreated$lambda$5(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 104
    iget-object p2, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->prefManager:Lcom/gunes/tv/HomeSectionsPreferenceManager;

    const/4 v0, 0x0

    if-nez p2, :cond_0

    const-string p2, "prefManager"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v0

    :cond_0
    invoke-virtual {p2}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->resetToDefault()Ljava/util/List;

    move-result-object p2

    .line 105
    iget-object p0, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->adapter:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    if-nez p0, :cond_1

    const-string p0, "adapter"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v0, p0

    :goto_0
    invoke-virtual {v0, p2}, Lcom/gunes/tv/HomeSectionsConfigAdapter;->updateItems(Ljava/util/List;)V

    .line 106
    sget p0, Lcom/gunes/tv/R$string;->toast_home_sections_reset:I

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final onViewCreated$lambda$6(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/content/Context;Landroid/view/View;)V
    .locals 2

    .line 110
    iget-object p2, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->adapter:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    const/4 v0, 0x0

    if-nez p2, :cond_0

    const-string p2, "adapter"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v0

    :cond_0
    invoke-virtual {p2}, Lcom/gunes/tv/HomeSectionsConfigAdapter;->getItems()Ljava/util/List;

    move-result-object p2

    .line 111
    iget-object v1, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->prefManager:Lcom/gunes/tv/HomeSectionsPreferenceManager;

    if-nez v1, :cond_1

    const-string v1, "prefManager"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v0

    :cond_1
    invoke-virtual {v1, p2}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->saveSections(Ljava/util/List;)V

    .line 112
    sget p2, Lcom/gunes/tv/R$string;->toast_home_sections_saved:I

    const/4 v1, 0x0

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 113
    iget-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->onSectionsUpdated:Lkotlin/jvm/functions/Function0;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 114
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/HomeSectionsConfigDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    instance-of p2, p1, Lcom/gunes/tv/MainActivity;

    if-eqz p2, :cond_3

    move-object v0, p1

    check-cast v0, Lcom/gunes/tv/MainActivity;

    :cond_3
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->reloadHomeSections()V

    .line 115
    :cond_4
    invoke-virtual {p0}, Lcom/gunes/tv/HomeSectionsConfigDialog;->dismiss()V

    return-void
.end method

.method private static final onViewCreated$lambda$7(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 120
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method


# virtual methods
.method public final getOnSectionsUpdated()Lkotlin/jvm/functions/Function0;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 23
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->onSectionsUpdated:Lkotlin/jvm/functions/Function0;

    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 26
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 27
    sget v0, Lcom/gunes/tv/R$style;->AppTheme:I

    invoke-virtual {p0, p1, v0}, Lcom/gunes/tv/HomeSectionsConfigDialog;->setStyle(II)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    sget p3, Lcom/gunes/tv/R$layout;->dialog_home_sections_config:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onStart()V
    .locals 6

    .line 125
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStart()V

    .line 126
    invoke-virtual {p0}, Lcom/gunes/tv/HomeSectionsConfigDialog;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 127
    invoke-virtual {p0}, Lcom/gunes/tv/HomeSectionsConfigDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 128
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v2, v2

    const-wide v4, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v2, v4

    double-to-int v2, v2

    const/16 v3, 0x168

    int-to-float v3, v3

    .line 129
    iget v4, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    const/16 v4, 0x280

    int-to-float v4, v4

    .line 130
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v4, v1

    float-to-int v1, v4

    .line 128
    invoke-static {v2, v3, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    const/4 v2, -0x2

    .line 132
    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 133
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 10

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/DialogFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 41
    invoke-virtual {p0}, Lcom/gunes/tv/HomeSectionsConfigDialog;->requireContext()Landroid/content/Context;

    move-result-object p2

    const-string/jumbo v0, "requireContext(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    sget-object v0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    invoke-virtual {v0, p2}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;->getInstance(Landroid/content/Context;)Lcom/gunes/tv/HomeSectionsPreferenceManager;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->prefManager:Lcom/gunes/tv/HomeSectionsPreferenceManager;

    .line 44
    sget v0, Lcom/gunes/tv/R$id;->rv_home_sections:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 45
    sget v1, Lcom/gunes/tv/R$id;->btn_close_top:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    .line 46
    sget v2, Lcom/gunes/tv/R$id;->btn_sections_reset:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/button/MaterialButton;

    .line 47
    sget v3, Lcom/gunes/tv/R$id;->btn_sections_cancel:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/button/MaterialButton;

    .line 48
    sget v4, Lcom/gunes/tv/R$id;->btn_sections_save:I

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    .line 50
    iget-object v4, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->prefManager:Lcom/gunes/tv/HomeSectionsPreferenceManager;

    const-string v5, "prefManager"

    const/4 v6, 0x0

    if-nez v4, :cond_0

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v6

    :cond_0
    invoke-virtual {v4}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->getSections()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v4

    .line 52
    new-instance v7, Lcom/gunes/tv/HomeSectionsConfigAdapter;

    .line 54
    iget-object v8, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->prefManager:Lcom/gunes/tv/HomeSectionsPreferenceManager;

    if-nez v8, :cond_1

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v8, v6

    .line 52
    :cond_1
    new-instance v5, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0}, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/HomeSectionsConfigDialog;)V

    new-instance v9, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda2;

    invoke-direct {v9, v0}, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda2;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-direct {v7, v4, v8, v5, v9}, Lcom/gunes/tv/HomeSectionsConfigAdapter;-><init>(Ljava/util/List;Lcom/gunes/tv/HomeSectionsPreferenceManager;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    iput-object v7, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->adapter:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    .line 68
    new-instance v4, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v4, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 69
    iget-object v4, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->adapter:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    if-nez v4, :cond_2

    const-string v4, "adapter"

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v6, v4

    :goto_0
    check-cast v6, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 72
    new-instance v4, Landroidx/recyclerview/widget/ItemTouchHelper;

    new-instance v5, Lcom/gunes/tv/HomeSectionsConfigDialog$onViewCreated$3;

    invoke-direct {v5, p0}, Lcom/gunes/tv/HomeSectionsConfigDialog$onViewCreated$3;-><init>(Lcom/gunes/tv/HomeSectionsConfigDialog;)V

    check-cast v5, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;

    invoke-direct {v4, v5}, Landroidx/recyclerview/widget/ItemTouchHelper;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper$Callback;)V

    .line 98
    invoke-virtual {v4, v0}, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 72
    iput-object v4, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

    .line 100
    new-instance v4, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/HomeSectionsConfigDialog;)V

    invoke-virtual {v1, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    new-instance v1, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/HomeSectionsConfigDialog;)V

    invoke-virtual {v3, v1}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    new-instance v1, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2}, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    new-instance v1, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p2}, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/HomeSectionsConfigDialog;Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    new-instance p1, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda7;

    invoke-direct {p1, v0}, Lcom/gunes/tv/HomeSectionsConfigDialog$$ExternalSyntheticLambda7;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setOnSectionsUpdated(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 23
    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigDialog;->onSectionsUpdated:Lkotlin/jvm/functions/Function0;

    return-void
.end method
