.class public final Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2;
.super Ljava/lang/Object;
.source "HomeFragment.kt"

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HomeFragment;->setupSectionNavigation(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHomeFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HomeFragment.kt\ncom/gunes/tv/HomeFragment$setupSectionNavigation$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,2331:1\n360#2,7:2332\n*S KotlinDebug\n*F\n+ 1 HomeFragment.kt\ncom/gunes/tv/HomeFragment$setupSectionNavigation$2\n*L\n1272#1:2332,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005H\u0016J\u001c\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/gunes/tv/HomeFragment$setupSectionNavigation$2",
        "Landroid/view/ViewGroup$OnHierarchyChangeListener;",
        "onChildViewAdded",
        "",
        "parent",
        "Landroid/view/View;",
        "child",
        "onChildViewRemoved",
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
.field final synthetic $title:Landroid/widget/TextView;

.field final synthetic $view:Landroid/view/View;

.field final synthetic this$0:Lcom/gunes/tv/HomeFragment;


# direct methods
.method public static synthetic $r8$lambda$HuPu2xF7PJoX12WSlhB1BpPsRH0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2;->onChildViewAdded$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2;->this$0:Lcom/gunes/tv/HomeFragment;

    iput-object p2, p0, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2;->$view:Landroid/view/View;

    iput-object p3, p0, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2;->$title:Landroid/widget/TextView;

    .line 1265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onChildViewAdded$lambda$0(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1268
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    const/4 p5, 0x0

    if-nez p3, :cond_4

    const/16 p3, 0x13

    const/4 v0, 0x1

    if-eq p4, p3, :cond_3

    const/16 p3, 0x14

    if-eq p4, p3, :cond_0

    goto :goto_2

    .line 1271
    :cond_0
    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->access$getVisibleSections(Lcom/gunes/tv/HomeFragment;Landroid/view/View;)Ljava/util/List;

    move-result-object p0

    .line 2333
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move p3, p5

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    .line 2334
    check-cast p4, Lkotlin/Pair;

    .line 1272
    invoke-virtual {p4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p4

    if-ne p4, p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_2
    const/4 p3, -0x1

    :goto_1
    if-ltz p3, :cond_4

    .line 1273
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v0

    if-ge p3, p1, :cond_4

    add-int/2addr p3, v0

    .line 1275
    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlin/Pair;

    invoke-virtual {p0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    return v0

    .line 1282
    :cond_3
    invoke-virtual {p2}, Landroid/widget/TextView;->requestFocus()Z

    return v0

    :cond_4
    :goto_2
    return p5
.end method


# virtual methods
.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 3

    if-eqz p2, :cond_0

    .line 1267
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2;->this$0:Lcom/gunes/tv/HomeFragment;

    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2;->$view:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2;->$title:Landroid/widget/TextView;

    new-instance v2, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v0, v1}, Lcom/gunes/tv/HomeFragment$setupSectionNavigation$2$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {p2, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_0
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    return-void
.end method
