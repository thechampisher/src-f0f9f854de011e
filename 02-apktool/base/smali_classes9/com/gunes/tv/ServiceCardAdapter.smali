.class public final Lcom/gunes/tv/ServiceCardAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "LiveTvFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000c\u0008\u0007\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\"Bi\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u0012\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u0016\u0008\u0002\u0010\u000b\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\u0006\u0010\u0011\u001a\u00020\u000cJ\u0006\u0010\u0012\u001a\u00020\u000cJ\u0018\u0010\u0013\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0016J\u0018\u0010\u0018\u001a\u00020\u00082\u0006\u0010\u0019\u001a\u00020\u00022\u0006\u0010\u001a\u001a\u00020\u0017H\u0017J\u000e\u0010\u001b\u001a\u00020\u00082\u0006\u0010\u001c\u001a\u00020\u0005J\u000e\u0010\u001d\u001a\u00020\u00082\u0006\u0010\u001c\u001a\u00020\u0005J\u000e\u0010\u001e\u001a\u00020\u00082\u0006\u0010\u001f\u001a\u00020\u000cJ\u000e\u0010 \u001a\u00020\u00082\u0006\u0010\u001f\u001a\u00020\u000cJ\u0008\u0010!\u001a\u00020\u0017H\u0016R\u0017\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u000b\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006#"
    }
    d2 = {
        "Lcom/gunes/tv/ServiceCardAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;",
        "services",
        "",
        "Lcom/gunes/tv/Service;",
        "onClickListener",
        "Lkotlin/Function1;",
        "",
        "onRemoveClickListener",
        "onEditClickListener",
        "onLongClick",
        "",
        "<init>",
        "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V",
        "getServices",
        "()Ljava/util/List;",
        "isRemoveMode",
        "isEditMode",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "",
        "onBindViewHolder",
        "holder",
        "position",
        "addItem",
        "service",
        "removeItem",
        "toggleRemoveMode",
        "enabled",
        "toggleEditMode",
        "getItemCount",
        "ServiceCardViewHolder",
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
.field private isEditMode:Z

.field private isRemoveMode:Z

.field private final onClickListener:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Service;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onEditClickListener:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Service;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onLongClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Service;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final onRemoveClickListener:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Service;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final services:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Service;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$AvWog7BiBwJyrwrykXuKblT73Q4(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ServiceCardAdapter;->onBindViewHolder$lambda$3(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FUnpF1_JtLaQAwP2uOxqUblP4Dc(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ServiceCardAdapter;->onBindViewHolder$lambda$0(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Sei_oIfXUytgbCWHCnfJk4u3x7Q(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ServiceCardAdapter;->onBindViewHolder$lambda$1(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tY_DUHf_7ejNabxbUqUuoKNE0_Q(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ServiceCardAdapter;->onBindViewHolder$lambda$2(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Service;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Service;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Service;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Service;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Service;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "services"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClickListener"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onRemoveClickListener"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onEditClickListener"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 488
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 489
    iput-object p1, p0, Lcom/gunes/tv/ServiceCardAdapter;->services:Ljava/util/List;

    .line 490
    iput-object p2, p0, Lcom/gunes/tv/ServiceCardAdapter;->onClickListener:Lkotlin/jvm/functions/Function1;

    .line 491
    iput-object p3, p0, Lcom/gunes/tv/ServiceCardAdapter;->onRemoveClickListener:Lkotlin/jvm/functions/Function1;

    .line 492
    iput-object p4, p0, Lcom/gunes/tv/ServiceCardAdapter;->onEditClickListener:Lkotlin/jvm/functions/Function1;

    .line 493
    iput-object p5, p0, Lcom/gunes/tv/ServiceCardAdapter;->onLongClick:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 488
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/ServiceCardAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$0(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;Landroid/view/View;)V
    .locals 0

    .line 564
    iget-boolean p2, p0, Lcom/gunes/tv/ServiceCardAdapter;->isRemoveMode:Z

    if-eqz p2, :cond_0

    iget-object p0, p0, Lcom/gunes/tv/ServiceCardAdapter;->onRemoveClickListener:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 565
    :cond_0
    iget-boolean p2, p0, Lcom/gunes/tv/ServiceCardAdapter;->isEditMode:Z

    if-eqz p2, :cond_1

    iget-object p0, p0, Lcom/gunes/tv/ServiceCardAdapter;->onEditClickListener:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 566
    :cond_1
    iget-object p0, p0, Lcom/gunes/tv/ServiceCardAdapter;->onClickListener:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;Landroid/view/View;)V
    .locals 0

    .line 571
    iget-object p0, p0, Lcom/gunes/tv/ServiceCardAdapter;->onRemoveClickListener:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final onBindViewHolder$lambda$2(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 576
    iget-object p0, p0, Lcom/gunes/tv/ServiceCardAdapter;->onLongClick:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final onBindViewHolder$lambda$3(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;)Lkotlin/Unit;
    .locals 0

    .line 579
    iget-object p0, p0, Lcom/gunes/tv/ServiceCardAdapter;->onLongClick:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 580
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final addItem(Lcom/gunes/tv/Service;)V
    .locals 2

    const-string/jumbo v0, "service"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 596
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter;->services:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 597
    invoke-virtual {p0, v1}, Lcom/gunes/tv/ServiceCardAdapter;->notifyItemInserted(I)V

    return-void
.end method

.method public getItemCount()I
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter;->services:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final getServices()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Service;",
            ">;"
        }
    .end annotation

    .line 489
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter;->services:Ljava/util/List;

    return-object v0
.end method

.method public final isEditMode()Z
    .locals 1

    .line 500
    iget-boolean v0, p0, Lcom/gunes/tv/ServiceCardAdapter;->isEditMode:Z

    return v0
.end method

.method public final isRemoveMode()Z
    .locals 1

    .line 499
    iget-boolean v0, p0, Lcom/gunes/tv/ServiceCardAdapter;->isRemoveMode:Z

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 488
    check-cast p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ServiceCardAdapter;->onBindViewHolder(Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;I)V
    .locals 11

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 516
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter;->services:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/Service;

    .line 517
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemProviderBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemProviderBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/cardview/widget/CardView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 518
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getNameTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2}, Lcom/gunes/tv/Service;->getName()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 519
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getRemoveButton()Landroid/widget/ImageView;

    move-result-object v0

    iget-boolean v2, p0, Lcom/gunes/tv/ServiceCardAdapter;->isRemoveMode:Z

    const/16 v3, 0x8

    if-eqz v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 522
    invoke-virtual {p2}, Lcom/gunes/tv/Service;->getPosterUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Lcom/gunes/tv/Service;->getPosterUrl()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 523
    :cond_2
    :goto_1
    invoke-virtual {p2}, Lcom/gunes/tv/Service;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v6, "Tr Ulusal"

    invoke-static {v0, v6, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    sget v0, Lcom/gunes/tv/R$drawable;->poster_kanallar_concept:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    :cond_3
    move-object v0, v5

    .line 526
    :goto_2
    invoke-virtual {p2}, Lcom/gunes/tv/Service;->getMetaText()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    if-nez v6, :cond_4

    move-object v6, v7

    :cond_4
    const/4 v8, 0x4

    const/16 v9, 0x11

    if-eqz v0, :cond_6

    .line 529
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemProviderBinding;

    move-result-object v10

    iget-object v10, v10, Lcom/gunes/tv/databinding/ItemProviderBinding;->cvProviderPoster:Landroidx/cardview/widget/CardView;

    invoke-virtual {v10, v1}, Landroidx/cardview/widget/CardView;->setVisibility(I)V

    .line 530
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getNameTextView()Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 531
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getMetaTextView()Landroid/widget/TextView;

    move-result-object v10

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 532
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getMetaTextView()Landroid/widget/TextView;

    move-result-object v10

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    move v6, v3

    goto :goto_3

    :cond_5
    move v6, v1

    :goto_3
    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 533
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getMetaTextView()Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 534
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getMetaTextView()Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 535
    iget-object v6, p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v6

    .line 536
    invoke-virtual {v6, v0}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Object;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 537
    invoke-virtual {v0}, Lcom/bumptech/glide/RequestBuilder;->fitCenter()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 538
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemProviderBinding;

    move-result-object v6

    iget-object v6, v6, Lcom/gunes/tv/databinding/ItemProviderBinding;->ivProviderPoster:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    move-result-object v0

    .line 536
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_5

    .line 540
    :cond_6
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemProviderBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemProviderBinding;->cvProviderPoster:Landroidx/cardview/widget/CardView;

    invoke-virtual {v0, v3}, Landroidx/cardview/widget/CardView;->setVisibility(I)V

    .line 541
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getNameTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 542
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getNameTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 543
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getNameTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 544
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getNameTextView()Landroid/widget/TextView;

    move-result-object v0

    const/4 v10, 0x2

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 545
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getNameTextView()Landroid/widget/TextView;

    move-result-object v0

    const/high16 v10, 0x41700000    # 15.0f

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 546
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getMetaTextView()Landroid/widget/TextView;

    move-result-object v0

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 547
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getMetaTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    move v6, v3

    goto :goto_4

    :cond_7
    move v6, v1

    :goto_4
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 548
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getMetaTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 549
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getMetaTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 550
    iget-object v0, p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemProviderBinding;

    move-result-object v6

    iget-object v6, v6, Lcom/gunes/tv/databinding/ItemProviderBinding;->ivProviderPoster:Landroid/widget/ImageView;

    check-cast v6, Landroid/view/View;

    invoke-virtual {v0, v6}, Lcom/bumptech/glide/RequestManager;->clear(Landroid/view/View;)V

    .line 553
    :goto_5
    invoke-virtual {p2}, Lcom/gunes/tv/Service;->getBadgeText()Ljava/lang/String;

    move-result-object v0

    .line 554
    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_9

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_6

    .line 558
    :cond_8
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getBadgeTextView()Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 559
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getBadgeTextView()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 555
    :cond_9
    :goto_6
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getBadgeTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 556
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getBadgeTextView()Landroid/widget/TextView;

    move-result-object v0

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 562
    :goto_7
    iget-object v0, p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->itemView:Landroid/view/View;

    new-instance v1, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 570
    invoke-virtual {p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->getRemoveButton()Landroid/widget/ImageView;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2}, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 574
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter;->onLongClick:Lkotlin/jvm/functions/Function1;

    const-string v1, "itemView"

    if-eqz v0, :cond_a

    .line 575
    iget-object v0, p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->itemView:Landroid/view/View;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p2}, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;)V

    invoke-static {v0, v3}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 578
    iget-object v0, p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->itemView:Landroid/view/View;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, p2}, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;)V

    invoke-static {v0, v5, v3, v2, v5}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->enableRemoteLongClickFallback$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    goto :goto_8

    .line 582
    :cond_a
    iget-object p2, p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->itemView:Landroid/view/View;

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->clearConsistentLongClickListener(Landroid/view/View;)V

    .line 585
    :goto_8
    iget-object p2, p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->itemView:Landroid/view/View;

    iget-boolean v0, p0, Lcom/gunes/tv/ServiceCardAdapter;->isEditMode:Z

    if-eqz v0, :cond_b

    const v0, 0x3f4ccccd    # 0.8f

    goto :goto_9

    :cond_b
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_9
    invoke-virtual {p2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 586
    iget-object v2, p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->itemView:Landroid/view/View;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 587
    iget-object v3, p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->itemView:Landroid/view/View;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 588
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 589
    iget-object v5, p1, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->itemView:Landroid/view/View;

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v9, 0x20

    const/4 v10, 0x0

    const v6, 0x3f83d70a    # 1.03f

    const/high16 v7, 0x41600000    # 14.0f

    const/4 v8, 0x0

    .line 586
    invoke-static/range {v2 .. v10}, Lcom/gunes/tv/ViewExtensionsKt;->setupCardFocusPulse$default(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;FFLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 488
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ServiceCardAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;
    .locals 1

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 510
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lcom/gunes/tv/databinding/ItemProviderBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemProviderBinding;

    move-result-object p1

    const-string p2, "inflate(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 511
    new-instance p2, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;

    invoke-direct {p2, p1}, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;-><init>(Lcom/gunes/tv/databinding/ItemProviderBinding;)V

    return-object p2
.end method

.method public final removeItem(Lcom/gunes/tv/Service;)V
    .locals 1

    const-string/jumbo v0, "service"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 601
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter;->services:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 603
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter;->services:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 604
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ServiceCardAdapter;->notifyItemRemoved(I)V

    :cond_0
    return-void
.end method

.method public final toggleEditMode(Z)V
    .locals 0

    .line 615
    iput-boolean p1, p0, Lcom/gunes/tv/ServiceCardAdapter;->isEditMode:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 616
    iput-boolean p1, p0, Lcom/gunes/tv/ServiceCardAdapter;->isRemoveMode:Z

    .line 617
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ServiceCardAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public final toggleRemoveMode(Z)V
    .locals 0

    .line 609
    iput-boolean p1, p0, Lcom/gunes/tv/ServiceCardAdapter;->isRemoveMode:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 610
    iput-boolean p1, p0, Lcom/gunes/tv/ServiceCardAdapter;->isEditMode:Z

    .line 611
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ServiceCardAdapter;->notifyDataSetChanged()V

    return-void
.end method
