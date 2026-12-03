.class public final Lcom/gunes/tv/CustomBottomNavBar;
.super Landroid/widget/LinearLayout;
.source "CustomBottomNavBar.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;,
        Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;,
        Lcom/gunes/tv/CustomBottomNavBar$NavItem;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCustomBottomNavBar.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CustomBottomNavBar.kt\ncom/gunes/tv/CustomBottomNavBar\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,242:1\n1869#2,2:243\n*S KotlinDebug\n*F\n+ 1 CustomBottomNavBar.kt\ncom/gunes/tv/CustomBottomNavBar\n*L\n180#1:243,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000p\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u0007\n\u0002\u0008\u0004\u0008\u0007\u0018\u00002\u00020\u0001:\u0003GHIB\'\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0008\u00108\u001a\u00020\u001bH\u0002J\u0010\u00109\u001a\u00020\u001b2\u0006\u0010:\u001a\u00020\u0007H\u0016J)\u0010;\u001a\u00020\u001b2!\u0010<\u001a\u001d\u0012\u0013\u0012\u00110\u0007\u00a2\u0006\u000c\u0008\u0016\u0012\u0008\u0008\u0017\u0012\u0004\u0008\u0008(\u0018\u0012\u0004\u0012\u00020\u00190\u0015J)\u0010=\u001a\u00020\u001b2!\u0010<\u001a\u001d\u0012\u0013\u0012\u00110\u0007\u00a2\u0006\u000c\u0008\u0016\u0012\u0008\u0008\u0017\u0012\u0004\u0008\u0008(\u0018\u0012\u0004\u0012\u00020\u001b0\u0015J&\u0010>\u001a\u00020\u001b2\u0006\u0010?\u001a\u00020\u00072\u0006\u0010@\u001a\u00020\u00072\u0006\u0010A\u001a\u00020\u00072\u0006\u0010B\u001a\u00020\u0007J\u0008\u0010C\u001a\u00020\u001bH\u0002J\u0010\u0010D\u001a\u00020\u00072\u0006\u0010E\u001a\u00020FH\u0002R\u0014\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u000f0\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00110\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00130\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R+\u0010\u0014\u001a\u001f\u0012\u0013\u0012\u00110\u0007\u00a2\u0006\u000c\u0008\u0016\u0012\u0008\u0008\u0017\u0012\u0004\u0008\u0008(\u0018\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R+\u0010\u001a\u001a\u001f\u0012\u0013\u0012\u00110\u0007\u00a2\u0006\u000c\u0008\u0016\u0012\u0008\u0008\u0017\u0012\u0004\u0008\u0008(\u0018\u0012\u0004\u0012\u00020\u001b\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u0010 \u001a\u00020\u00072\u0006\u0010\u001f\u001a\u00020\u0007@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008!\u0010\"\"\u0004\u0008#\u0010$R(\u0010&\u001a\u0004\u0018\u00010%2\u0008\u0010\u001f\u001a\u0004\u0018\u00010%@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\'\u0010(\"\u0004\u0008)\u0010*R(\u0010+\u001a\u0004\u0018\u00010%2\u0008\u0010\u001f\u001a\u0004\u0018\u00010%@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008,\u0010(\"\u0004\u0008-\u0010*R\u001c\u0010.\u001a\u0004\u0018\u00010%X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008/\u0010(\"\u0004\u00080\u0010*R\u001c\u00101\u001a\u0004\u0018\u00010%X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00082\u0010(\"\u0004\u00083\u0010*R\u0011\u00104\u001a\u000205\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00086\u00107\u00a8\u0006J"
    }
    d2 = {
        "Lcom/gunes/tv/CustomBottomNavBar;",
        "Landroid/widget/LinearLayout;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "defStyleAttr",
        "",
        "<init>",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "navItems",
        "",
        "Lcom/gunes/tv/CustomBottomNavBar$NavItem;",
        "itemViews",
        "",
        "Landroid/view/View;",
        "itemIcons",
        "Landroid/widget/ImageView;",
        "itemTexts",
        "Landroid/widget/TextView;",
        "onItemSelectedListener",
        "Lkotlin/Function1;",
        "Lkotlin/ParameterName;",
        "name",
        "itemId",
        "",
        "onItemReselectedListener",
        "",
        "activeColor",
        "focusColor",
        "inactiveColor",
        "value",
        "selectedItemId",
        "getSelectedItemId",
        "()I",
        "setSelectedItemId",
        "(I)V",
        "Landroid/content/res/ColorStateList;",
        "itemTextColor",
        "getItemTextColor",
        "()Landroid/content/res/ColorStateList;",
        "setItemTextColor",
        "(Landroid/content/res/ColorStateList;)V",
        "itemIconTintList",
        "getItemIconTintList",
        "setItemIconTintList",
        "itemRippleColor",
        "getItemRippleColor",
        "setItemRippleColor",
        "itemActiveIndicatorColor",
        "getItemActiveIndicatorColor",
        "setItemActiveIndicatorColor",
        "menu",
        "Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;",
        "getMenu",
        "()Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;",
        "buildItems",
        "setNextFocusUpId",
        "nextFocusUpId",
        "setOnItemSelectedListener",
        "listener",
        "setOnItemReselectedListener",
        "applyColors",
        "active",
        "focus",
        "inactive",
        "surface",
        "updateSelectionState",
        "dpToPx",
        "dp",
        "",
        "NavItem",
        "FakeMenu",
        "FakeMenuItem",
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
.field private activeColor:I

.field private focusColor:I

.field private inactiveColor:I

.field private itemActiveIndicatorColor:Landroid/content/res/ColorStateList;

.field private itemIconTintList:Landroid/content/res/ColorStateList;

.field private final itemIcons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private itemRippleColor:Landroid/content/res/ColorStateList;

.field private itemTextColor:Landroid/content/res/ColorStateList;

.field private final itemTexts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final itemViews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final menu:Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;

.field private final navItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/CustomBottomNavBar$NavItem;",
            ">;"
        }
    .end annotation
.end field

.field private onItemReselectedListener:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private onItemSelectedListener:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private selectedItemId:I


# direct methods
.method public static synthetic $r8$lambda$8dQX3lsTaQFV-61JgPgPIfrz97k(Lcom/gunes/tv/CustomBottomNavBar;Lcom/gunes/tv/CustomBottomNavBar$NavItem;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/CustomBottomNavBar;->buildItems$lambda$3(Lcom/gunes/tv/CustomBottomNavBar;Lcom/gunes/tv/CustomBottomNavBar$NavItem;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$drwM8Xtn2oozwvHVnUjeHoIFgug(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/gunes/tv/CustomBottomNavBar;Landroid/widget/TextView;Lcom/gunes/tv/CustomBottomNavBar$NavItem;Landroid/view/View;Z)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/CustomBottomNavBar;->buildItems$lambda$4(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/gunes/tv/CustomBottomNavBar;Landroid/widget/TextView;Lcom/gunes/tv/CustomBottomNavBar$NavItem;Landroid/view/View;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/CustomBottomNavBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/CustomBottomNavBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x5

    .line 36
    new-array p2, p2, [Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    new-instance p3, Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    sget v0, Lcom/gunes/tv/R$id;->nav_home:I

    sget v1, Lcom/gunes/tv/R$string;->ui_ana_sayfa:I

    sget v2, Lcom/gunes/tv/R$drawable;->home:I

    invoke-direct {p3, v0, v1, v2}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;-><init>(III)V

    const/4 v0, 0x0

    aput-object p3, p2, v0

    .line 37
    new-instance p3, Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    sget v1, Lcom/gunes/tv/R$id;->nav_live_tv:I

    sget v2, Lcom/gunes/tv/R$string;->ui_canl_tv:I

    sget v3, Lcom/gunes/tv/R$drawable;->tv:I

    invoke-direct {p3, v1, v2, v3}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;-><init>(III)V

    const/4 v1, 0x1

    aput-object p3, p2, v1

    .line 38
    new-instance p3, Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    sget v1, Lcom/gunes/tv/R$id;->nav_radio:I

    sget v2, Lcom/gunes/tv/R$string;->ui_radyo:I

    sget v3, Lcom/gunes/tv/R$drawable;->radio:I

    invoke-direct {p3, v1, v2, v3}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;-><init>(III)V

    const/4 v1, 0x2

    aput-object p3, p2, v1

    .line 39
    new-instance p3, Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    sget v1, Lcom/gunes/tv/R$id;->nav_movies_series:I

    sget v2, Lcom/gunes/tv/R$string;->ui_dizi_film:I

    sget v3, Lcom/gunes/tv/R$drawable;->movies:I

    invoke-direct {p3, v1, v2, v3}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;-><init>(III)V

    const/4 v1, 0x3

    aput-object p3, p2, v1

    .line 40
    new-instance p3, Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    sget v1, Lcom/gunes/tv/R$id;->nav_web:I

    sget v2, Lcom/gunes/tv/R$string;->ui_web:I

    sget v3, Lcom/gunes/tv/R$drawable;->ic_nav_web:I

    invoke-direct {p3, v1, v2, v3}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;-><init>(III)V

    const/4 v1, 0x4

    aput-object p3, p2, v1

    .line 35
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/gunes/tv/CustomBottomNavBar;->navItems:Ljava/util/List;

    .line 43
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p2, Ljava/util/Map;

    iput-object p2, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemViews:Ljava/util/Map;

    .line 44
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p2, Ljava/util/Map;

    iput-object p2, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemIcons:Ljava/util/Map;

    .line 45
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p2, Ljava/util/Map;

    iput-object p2, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemTexts:Ljava/util/Map;

    .line 50
    sget-object p2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p2, p1}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/gunes/tv/CustomBottomNavBar;->activeColor:I

    .line 51
    sget-object p2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p2, p1}, Lcom/gunes/tv/AppColors;->focus(Landroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/gunes/tv/CustomBottomNavBar;->focusColor:I

    .line 52
    sget-object p2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p2, p1}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->inactiveColor:I

    .line 54
    sget p1, Lcom/gunes/tv/R$id;->nav_home:I

    iput p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->selectedItemId:I

    .line 83
    new-instance p1, Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;

    invoke-direct {p1, p0}, Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;-><init>(Lcom/gunes/tv/CustomBottomNavBar;)V

    iput-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->menu:Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;

    .line 86
    invoke-virtual {p0, v0}, Lcom/gunes/tv/CustomBottomNavBar;->setOrientation(I)V

    const/16 p1, 0x10

    .line 87
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CustomBottomNavBar;->setGravity(I)V

    const/high16 p1, 0x42600000    # 56.0f

    .line 88
    invoke-direct {p0, p1}, Lcom/gunes/tv/CustomBottomNavBar;->dpToPx(F)I

    move-result p1

    .line 89
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CustomBottomNavBar;->setMinimumHeight(I)V

    .line 90
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 p3, -0x2

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/CustomBottomNavBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    invoke-direct {p0}, Lcom/gunes/tv/CustomBottomNavBar;->buildItems()V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 23
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/CustomBottomNavBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static final synthetic access$getItemViews$p(Lcom/gunes/tv/CustomBottomNavBar;)Ljava/util/Map;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemViews:Ljava/util/Map;

    return-object p0
.end method

.method private final buildItems()V
    .locals 11

    .line 96
    invoke-virtual {p0}, Lcom/gunes/tv/CustomBottomNavBar;->removeAllViews()V

    .line 97
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemViews:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 98
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemIcons:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 99
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemTexts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 101
    sget-object v0, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/CustomBottomNavBar;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    .line 103
    iget-object v1, p0, Lcom/gunes/tv/CustomBottomNavBar;->navItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    .line 104
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/gunes/tv/CustomBottomNavBar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v4, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 105
    invoke-virtual {v8}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setId(I)V

    const/4 v2, 0x1

    .line 106
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x11

    .line 107
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 108
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 109
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 110
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v9, -0x1

    invoke-direct {v5, v6, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    sget v5, Lcom/gunes/tv/R$drawable;->bg_nav_item_selector:I

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    if-eqz v0, :cond_0

    const/high16 v5, 0x41000000    # 8.0f

    goto :goto_1

    :cond_0
    const/high16 v5, 0x40c00000    # 6.0f

    .line 112
    :goto_1
    invoke-direct {p0, v5}, Lcom/gunes/tv/CustomBottomNavBar;->dpToPx(F)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    .line 113
    invoke-direct {p0, v6}, Lcom/gunes/tv/CustomBottomNavBar;->dpToPx(F)I

    move-result v7

    .line 114
    invoke-virtual {v4, v7, v5, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 115
    invoke-virtual {p0}, Lcom/gunes/tv/CustomBottomNavBar;->getNextFocusUpId()I

    move-result v5

    if-eq v5, v9, :cond_1

    .line 116
    invoke-virtual {p0}, Lcom/gunes/tv/CustomBottomNavBar;->getNextFocusUpId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setNextFocusUpId(I)V

    .line 120
    :cond_1
    new-instance v5, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/gunes/tv/CustomBottomNavBar;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x41c00000    # 24.0f

    .line 121
    invoke-direct {p0, v7}, Lcom/gunes/tv/CustomBottomNavBar;->dpToPx(F)I

    move-result v7

    .line 122
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 123
    iput v2, v9, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 122
    check-cast v9, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 126
    invoke-virtual {v5}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v8}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getIconRes()I

    move-result v9

    invoke-static {v7, v9}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 129
    new-instance v7, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gunes/tv/CustomBottomNavBar;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v7, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 130
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 131
    iput v2, v9, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 132
    invoke-direct {p0, v6}, Lcom/gunes/tv/CustomBottomNavBar;->dpToPx(F)I

    move-result v6

    iput v6, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 130
    check-cast v9, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    invoke-virtual {v7}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v8}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getTitleRes()I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v0, :cond_2

    const/high16 v6, 0x41400000    # 12.0f

    goto :goto_2

    :cond_2
    const/high16 v6, 0x41200000    # 10.0f

    :goto_2
    const/4 v9, 0x2

    .line 135
    invoke-virtual {v7, v9, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 136
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 137
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 138
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 141
    move-object v2, v5

    check-cast v2, Landroid/view/View;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    move-object v2, v7

    check-cast v2, Landroid/view/View;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    new-instance v2, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v8}, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/CustomBottomNavBar;Lcom/gunes/tv/CustomBottomNavBar$NavItem;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    new-instance v3, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;

    move-object v6, p0

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/gunes/tv/CustomBottomNavBar;Landroid/widget/TextView;Lcom/gunes/tv/CustomBottomNavBar$NavItem;)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 169
    move-object v2, v4

    check-cast v2, Landroid/view/View;

    invoke-virtual {p0, v2}, Lcom/gunes/tv/CustomBottomNavBar;->addView(Landroid/view/View;)V

    .line 170
    iget-object v2, v6, Lcom/gunes/tv/CustomBottomNavBar;->itemViews:Ljava/util/Map;

    invoke-virtual {v8}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    iget-object v2, v6, Lcom/gunes/tv/CustomBottomNavBar;->itemIcons:Ljava/util/Map;

    invoke-virtual {v8}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    iget-object v2, v6, Lcom/gunes/tv/CustomBottomNavBar;->itemTexts:Ljava/util/Map;

    invoke-virtual {v8}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_3
    move-object v6, p0

    .line 175
    invoke-direct {p0}, Lcom/gunes/tv/CustomBottomNavBar;->updateSelectionState()V

    return-void
.end method

.method private static final buildItems$lambda$3(Lcom/gunes/tv/CustomBottomNavBar;Lcom/gunes/tv/CustomBottomNavBar$NavItem;Landroid/view/View;)V
    .locals 1

    .line 145
    iget p2, p0, Lcom/gunes/tv/CustomBottomNavBar;->selectedItemId:I

    invoke-virtual {p1}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result v0

    if-ne p2, v0, :cond_0

    .line 146
    iget-object p0, p0, Lcom/gunes/tv/CustomBottomNavBar;->onItemReselectedListener:Lkotlin/jvm/functions/Function1;

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 148
    :cond_0
    iget-object p2, p0, Lcom/gunes/tv/CustomBottomNavBar;->onItemSelectedListener:Lkotlin/jvm/functions/Function1;

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    :goto_0
    if-eqz p2, :cond_2

    .line 150
    invoke-virtual {p1}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/CustomBottomNavBar;->setSelectedItemId(I)V

    :cond_2
    return-void
.end method

.method private static final buildItems$lambda$4(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/gunes/tv/CustomBottomNavBar;Landroid/widget/TextView;Lcom/gunes/tv/CustomBottomNavBar$NavItem;Landroid/view/View;Z)V
    .locals 2

    const-wide/16 v0, 0x96

    if-eqz p6, :cond_0

    .line 157
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p4, 0x3f8a3d71    # 1.08f

    invoke-virtual {p0, p4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p4}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 158
    iget p0, p2, Lcom/gunes/tv/CustomBottomNavBar;->focusColor:I

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 159
    iget p0, p2, Lcom/gunes/tv/CustomBottomNavBar;->focusColor:I

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 161
    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p5, 0x3f800000    # 1.0f

    invoke-virtual {p0, p5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 162
    iget p0, p2, Lcom/gunes/tv/CustomBottomNavBar;->selectedItemId:I

    invoke-virtual {p4}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result p4

    if-ne p0, p4, :cond_1

    .line 163
    iget p0, p2, Lcom/gunes/tv/CustomBottomNavBar;->activeColor:I

    goto :goto_0

    :cond_1
    iget p0, p2, Lcom/gunes/tv/CustomBottomNavBar;->inactiveColor:I

    .line 164
    :goto_0
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 165
    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private final dpToPx(F)I
    .locals 2

    .line 223
    invoke-virtual {p0}, Lcom/gunes/tv/CustomBottomNavBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    .line 220
    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private final updateSelectionState()V
    .locals 8

    .line 200
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->navItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    .line 201
    invoke-virtual {v1}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result v2

    iget v3, p0, Lcom/gunes/tv/CustomBottomNavBar;->selectedItemId:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v2, v3, :cond_0

    move v2, v4

    goto :goto_1

    :cond_0
    move v2, v5

    .line 202
    :goto_1
    iget-object v3, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemViews:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-nez v3, :cond_1

    goto :goto_0

    .line 203
    :cond_1
    iget-object v6, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemIcons:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    if-nez v6, :cond_2

    goto :goto_0

    .line 204
    :cond_2
    iget-object v7, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemTexts:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-nez v1, :cond_3

    goto :goto_0

    .line 206
    :cond_3
    invoke-virtual {v3, v2}, Landroid/view/View;->setSelected(Z)V

    .line 207
    invoke-virtual {v3}, Landroid/view/View;->hasFocus()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 209
    iget v7, p0, Lcom/gunes/tv/CustomBottomNavBar;->focusColor:I

    goto :goto_2

    :cond_4
    if-eqz v2, :cond_5

    .line 210
    iget v7, p0, Lcom/gunes/tv/CustomBottomNavBar;->activeColor:I

    goto :goto_2

    .line 211
    :cond_5
    iget v7, p0, Lcom/gunes/tv/CustomBottomNavBar;->inactiveColor:I

    .line 213
    :goto_2
    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 214
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 215
    invoke-virtual {v1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    if-nez v2, :cond_7

    if-eqz v3, :cond_6

    goto :goto_3

    :cond_6
    move v4, v5

    :cond_7
    :goto_3
    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    goto :goto_0

    :cond_8
    return-void
.end method


# virtual methods
.method public final applyColors(IIII)V
    .locals 0

    .line 192
    iput p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->activeColor:I

    .line 193
    iput p2, p0, Lcom/gunes/tv/CustomBottomNavBar;->focusColor:I

    .line 194
    iput p3, p0, Lcom/gunes/tv/CustomBottomNavBar;->inactiveColor:I

    .line 195
    invoke-virtual {p0, p4}, Lcom/gunes/tv/CustomBottomNavBar;->setBackgroundColor(I)V

    .line 196
    invoke-direct {p0}, Lcom/gunes/tv/CustomBottomNavBar;->updateSelectionState()V

    return-void
.end method

.method public final getItemActiveIndicatorColor()Landroid/content/res/ColorStateList;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemActiveIndicatorColor:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public final getItemIconTintList()Landroid/content/res/ColorStateList;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemIconTintList:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public final getItemRippleColor()Landroid/content/res/ColorStateList;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemRippleColor:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public final getItemTextColor()Landroid/content/res/ColorStateList;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemTextColor:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public final getMenu()Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->menu:Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;

    return-object v0
.end method

.method public final getSelectedItemId()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->selectedItemId:I

    return v0
.end method

.method public final setItemActiveIndicatorColor(Landroid/content/res/ColorStateList;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemActiveIndicatorColor:Landroid/content/res/ColorStateList;

    return-void
.end method

.method public final setItemIconTintList(Landroid/content/res/ColorStateList;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemIconTintList:Landroid/content/res/ColorStateList;

    .line 77
    invoke-direct {p0}, Lcom/gunes/tv/CustomBottomNavBar;->updateSelectionState()V

    return-void
.end method

.method public final setItemRippleColor(Landroid/content/res/ColorStateList;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemRippleColor:Landroid/content/res/ColorStateList;

    return-void
.end method

.method public final setItemTextColor(Landroid/content/res/ColorStateList;)V
    .locals 2

    .line 65
    iput-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemTextColor:Landroid/content/res/ColorStateList;

    if-eqz p1, :cond_0

    const v0, 0x10100a0

    .line 67
    filled-new-array {v0}, [I

    move-result-object v0

    iget v1, p0, Lcom/gunes/tv/CustomBottomNavBar;->activeColor:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    iput v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->activeColor:I

    const v0, 0x101009c

    .line 68
    filled-new-array {v0}, [I

    move-result-object v0

    iget v1, p0, Lcom/gunes/tv/CustomBottomNavBar;->focusColor:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    iput v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->focusColor:I

    const/4 v0, 0x0

    .line 69
    new-array v0, v0, [I

    iget v1, p0, Lcom/gunes/tv/CustomBottomNavBar;->inactiveColor:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p1

    iput p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->inactiveColor:I

    .line 70
    invoke-direct {p0}, Lcom/gunes/tv/CustomBottomNavBar;->updateSelectionState()V

    :cond_0
    return-void
.end method

.method public setNextFocusUpId(I)V
    .locals 2

    .line 179
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setNextFocusUpId(I)V

    .line 180
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->itemViews:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 243
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 180
    invoke-virtual {v1, p1}, Landroid/view/View;->setNextFocusUpId(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final setOnItemReselectedListener(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 188
    iput-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->onItemReselectedListener:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setOnItemSelectedListener(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 184
    iput-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->onItemSelectedListener:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setSelectedItemId(I)V
    .locals 1

    .line 56
    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar;->selectedItemId:I

    if-eq v0, p1, :cond_0

    .line 57
    iput p1, p0, Lcom/gunes/tv/CustomBottomNavBar;->selectedItemId:I

    .line 58
    invoke-direct {p0}, Lcom/gunes/tv/CustomBottomNavBar;->updateSelectionState()V

    :cond_0
    return-void
.end method
