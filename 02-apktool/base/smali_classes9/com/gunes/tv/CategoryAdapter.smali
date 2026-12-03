.class public final Lcom/gunes/tv/CategoryAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "CategoryAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/CategoryAdapter$CategoryDiffCallback;,
        Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;,
        Lcom/gunes/tv/CategoryAdapter$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCategoryAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CategoryAdapter.kt\ncom/gunes/tv/CategoryAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,593:1\n360#2,7:594\n295#2,2:601\n360#2,7:603\n1563#2:610\n1634#2,3:611\n*S KotlinDebug\n*F\n+ 1 CategoryAdapter.kt\ncom/gunes/tv/CategoryAdapter\n*L\n149#1:594,7\n166#1:601,2\n169#1:603,7\n195#1:610\n195#1:611,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\t\n\u0002\u0010\"\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0000\n\u0002\u0008\u0015\u0008\u0007\u0018\u0000 D2\u000c\u0012\u0008\u0012\u00060\u0002R\u00020\u00000\u0001:\u0003DEFB\u00b3\u0001\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0014\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007\u0012\u0012\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u0012\u001a\u0008\u0002\u0010\u000e\u001a\u0014\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\r0\u000f\u0012\u0014\u0008\u0002\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u0012\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\r0\u000b\u0012\u0014\u0008\u0002\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\r0\u000b\u0012\u0016\u0008\u0002\u0010\u0014\u001a\u0010\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r\u0018\u00010\u000b\u00a2\u0006\u0004\u0008\u0015\u0010\u0016J\u0010\u0010\'\u001a\u00020#2\u0006\u0010(\u001a\u00020)H\u0002J\u001c\u0010*\u001a\u00060\u0002R\u00020\u00002\u0006\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020#H\u0016J\u001c\u0010.\u001a\u00020\r2\n\u0010/\u001a\u00060\u0002R\u00020\u00002\u0006\u00100\u001a\u00020#H\u0016J*\u0010.\u001a\u00020\r2\n\u0010/\u001a\u00060\u0002R\u00020\u00002\u0006\u00100\u001a\u00020#2\u000c\u00101\u001a\u0008\u0012\u0004\u0012\u0002020\u0004H\u0016J\u0014\u00103\u001a\u00020\r2\n\u0010/\u001a\u00060\u0002R\u00020\u0000H\u0016J\u0008\u00104\u001a\u00020#H\u0016J$\u00105\u001a\u00020\r2\u000c\u00106\u001a\u0008\u0012\u0004\u0012\u00020\u00050!2\u000e\u0008\u0002\u00107\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001aJ\u0006\u00108\u001a\u00020\u0010J\u0006\u00109\u001a\u00020\u0010J$\u0010:\u001a\u00020\r2\u000c\u00106\u001a\u0008\u0012\u0004\u0012\u00020\u00050!2\u000e\u0008\u0002\u00107\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001aJ\u0014\u0010;\u001a\u00020\r2\u000c\u00107\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001aJ*\u0010<\u001a\u00020\r2\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001a2\n\u0008\u0002\u0010=\u001a\u0004\u0018\u00010\u00082\u0008\u0008\u0002\u0010>\u001a\u00020\u0010J\u0014\u0010?\u001a\u00020\r2\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001aJ\u0014\u0010@\u001a\u00020\r2\u000c\u0010A\u001a\u0008\u0012\u0004\u0012\u00020\u000c0!J\u0016\u0010B\u001a\u00020\r2\u000c\u00106\u001a\u0008\u0012\u0004\u0012\u00020\u00050!H\u0002J\u0016\u0010C\u001a\u00020\r2\u000c\u00106\u001a\u0008\u0012\u0004\u0012\u00020\u00050!H\u0002R\u001a\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u001c\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u000e\u001a\u0014\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\r0\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0014\u001a\u0010\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r\u0018\u00010\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R*\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001a2\u000c\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001a@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR*\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001a2\u000c\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001a@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001dR\u0014\u0010 \u001a\u0008\u0012\u0004\u0012\u00020\u00050!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020#0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006G"
    }
    d2 = {
        "Lcom/gunes/tv/CategoryAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;",
        "categories",
        "",
        "Lcom/gunes/tv/Category;",
        "scrollStates",
        "",
        "",
        "Landroid/os/Parcelable;",
        "onChannelClick",
        "Lkotlin/Function1;",
        "Lcom/gunes/tv/Channel;",
        "",
        "onFavoriteToggle",
        "Lkotlin/Function2;",
        "",
        "onChannelLongClick",
        "onCategoryTitleClick",
        "onCategoryLongClick",
        "onChannelFocus",
        "<init>",
        "(Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V",
        "getCategories$app_release",
        "()Ljava/util/List;",
        "value",
        "",
        "favoriteChannelIds",
        "getFavoriteChannelIds",
        "()Ljava/util/Set;",
        "hiddenCategories",
        "getHiddenCategories",
        "allCategoriesSource",
        "",
        "categoryPageSize",
        "",
        "loadedCategoryCount",
        "pendingFocusRestoreCategoryName",
        "loadedChannelCounts",
        "resolveThemeTextColor",
        "view",
        "Landroid/view/View;",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "onBindViewHolder",
        "holder",
        "position",
        "payloads",
        "",
        "onViewRecycled",
        "getItemCount",
        "submitPagedCategories",
        "newCategories",
        "favoriteIds",
        "loadNextCategoryPage",
        "hasMoreCategoryPages",
        "updateCategories",
        "updateFavoriteIds",
        "updateHiddenCategories",
        "changedCategoryName",
        "restoreFocus",
        "setHiddenCategories",
        "updateFavoritesCategory",
        "favorites",
        "syncCachedCategoryState",
        "applyCategoryDiff",
        "Companion",
        "CategoryDiffCallback",
        "CategoryViewHolder",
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
.field public static final $stable:I

.field public static final Companion:Lcom/gunes/tv/CategoryAdapter$Companion;

.field private static final PAYLOAD_FAVORITE_IDS_CHANGED:Ljava/lang/String; = "PAYLOAD_FAVORITE_IDS_CHANGED"

.field private static final PAYLOAD_HIDDEN_STATE_CHANGED:Ljava/lang/String; = "PAYLOAD_HIDDEN_STATE_CHANGED"


# instance fields
.field private allCategoriesSource:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Category;",
            ">;"
        }
    .end annotation
.end field

.field private final categories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Category;",
            ">;"
        }
    .end annotation
.end field

.field private final categoryPageSize:I

.field private favoriteChannelIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private hiddenCategories:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private loadedCategoryCount:I

.field private final loadedChannelCounts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final onCategoryLongClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onCategoryTitleClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onChannelClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onChannelFocus:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onChannelLongClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onFavoriteToggle:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/gunes/tv/Channel;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private pendingFocusRestoreCategoryName:Ljava/lang/String;

.field private final scrollStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$gtCQXK4pvqUJecr_0m56b-E2atY(Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/CategoryAdapter;->_init_$lambda$0(Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vlJsFHg9YuiIOJ2xFRRT8Yfm3CA(Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/CategoryAdapter;->_init_$lambda$1(Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xD8woedbXDpkTeXH5MBzVWv8_kw(Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/CategoryAdapter;->_init_$lambda$2(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/CategoryAdapter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/CategoryAdapter$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/CategoryAdapter;->Companion:Lcom/gunes/tv/CategoryAdapter$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/CategoryAdapter;->$stable:I

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Category;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Parcelable;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "categories"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "scrollStates"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onChannelClick"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onFavoriteToggle"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onChannelLongClick"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onCategoryTitleClick"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onCategoryLongClick"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    .line 21
    iput-object p2, p0, Lcom/gunes/tv/CategoryAdapter;->scrollStates:Ljava/util/Map;

    .line 22
    iput-object p3, p0, Lcom/gunes/tv/CategoryAdapter;->onChannelClick:Lkotlin/jvm/functions/Function1;

    .line 23
    iput-object p4, p0, Lcom/gunes/tv/CategoryAdapter;->onFavoriteToggle:Lkotlin/jvm/functions/Function2;

    .line 24
    iput-object p5, p0, Lcom/gunes/tv/CategoryAdapter;->onChannelLongClick:Lkotlin/jvm/functions/Function1;

    .line 25
    iput-object p6, p0, Lcom/gunes/tv/CategoryAdapter;->onCategoryTitleClick:Lkotlin/jvm/functions/Function1;

    .line 26
    iput-object p7, p0, Lcom/gunes/tv/CategoryAdapter;->onCategoryLongClick:Lkotlin/jvm/functions/Function1;

    .line 27
    iput-object p8, p0, Lcom/gunes/tv/CategoryAdapter;->onChannelFocus:Lkotlin/jvm/functions/Function1;

    .line 35
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->favoriteChannelIds:Ljava/util/Set;

    .line 38
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->hiddenCategories:Ljava/util/Set;

    .line 41
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->allCategoriesSource:Ljava/util/List;

    const/16 p1, 0xc

    .line 42
    iput p1, p0, Lcom/gunes/tv/CategoryAdapter;->categoryPageSize:I

    .line 45
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->loadedChannelCounts:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 9

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_0

    .line 23
    new-instance p4, Lcom/gunes/tv/CategoryAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p4}, Lcom/gunes/tv/CategoryAdapter$$ExternalSyntheticLambda0;-><init>()V

    :cond_0
    move-object v4, p4

    and-int/lit8 p4, v0, 0x10

    if-eqz p4, :cond_1

    .line 24
    new-instance p4, Lcom/gunes/tv/CategoryAdapter$$ExternalSyntheticLambda1;

    invoke-direct {p4}, Lcom/gunes/tv/CategoryAdapter$$ExternalSyntheticLambda1;-><init>()V

    move-object v5, p4

    goto :goto_0

    :cond_1
    move-object v5, p5

    :goto_0
    and-int/lit8 p4, v0, 0x40

    if-eqz p4, :cond_2

    .line 26
    new-instance p4, Lcom/gunes/tv/CategoryAdapter$$ExternalSyntheticLambda2;

    invoke-direct {p4}, Lcom/gunes/tv/CategoryAdapter$$ExternalSyntheticLambda2;-><init>()V

    move-object v7, p4

    goto :goto_1

    :cond_2
    move-object/from16 v7, p7

    :goto_1
    and-int/lit16 p4, v0, 0x80

    if-eqz p4, :cond_3

    const/4 p4, 0x0

    move-object v8, p4

    goto :goto_2

    :cond_3
    move-object/from16 v8, p8

    :goto_2
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v6, p6

    .line 19
    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/CategoryAdapter;-><init>(Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final _init_$lambda$0(Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    const-string p1, "<unused var>"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$1(Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$2(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$getLoadedChannelCounts$p(Lcom/gunes/tv/CategoryAdapter;)Ljava/util/Map;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/gunes/tv/CategoryAdapter;->loadedChannelCounts:Ljava/util/Map;

    return-object p0
.end method

.method public static final synthetic access$getOnCategoryLongClick$p(Lcom/gunes/tv/CategoryAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/gunes/tv/CategoryAdapter;->onCategoryLongClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnCategoryTitleClick$p(Lcom/gunes/tv/CategoryAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/gunes/tv/CategoryAdapter;->onCategoryTitleClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnChannelClick$p(Lcom/gunes/tv/CategoryAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/gunes/tv/CategoryAdapter;->onChannelClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnChannelFocus$p(Lcom/gunes/tv/CategoryAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/gunes/tv/CategoryAdapter;->onChannelFocus:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnChannelLongClick$p(Lcom/gunes/tv/CategoryAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/gunes/tv/CategoryAdapter;->onChannelLongClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnFavoriteToggle$p(Lcom/gunes/tv/CategoryAdapter;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/gunes/tv/CategoryAdapter;->onFavoriteToggle:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$getPendingFocusRestoreCategoryName$p(Lcom/gunes/tv/CategoryAdapter;)Ljava/lang/String;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/gunes/tv/CategoryAdapter;->pendingFocusRestoreCategoryName:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getScrollStates$p(Lcom/gunes/tv/CategoryAdapter;)Ljava/util/Map;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/gunes/tv/CategoryAdapter;->scrollStates:Ljava/util/Map;

    return-object p0
.end method

.method public static final synthetic access$resolveThemeTextColor(Lcom/gunes/tv/CategoryAdapter;Landroid/view/View;)I
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/gunes/tv/CategoryAdapter;->resolveThemeTextColor(Landroid/view/View;)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$setPendingFocusRestoreCategoryName$p(Lcom/gunes/tv/CategoryAdapter;Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->pendingFocusRestoreCategoryName:Ljava/lang/String;

    return-void
.end method

.method private final applyCategoryDiff(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Category;",
            ">;)V"
        }
    .end annotation

    .line 204
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 205
    new-instance v1, Ljava/util/ArrayList;

    check-cast p1, Ljava/util/Collection;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 206
    new-instance p1, Lcom/gunes/tv/CategoryAdapter$CategoryDiffCallback;

    check-cast v0, Ljava/util/List;

    move-object v2, v1

    check-cast v2, Ljava/util/List;

    invoke-direct {p1, v0, v2}, Lcom/gunes/tv/CategoryAdapter$CategoryDiffCallback;-><init>(Ljava/util/List;Ljava/util/List;)V

    check-cast p1, Landroidx/recyclerview/widget/DiffUtil$Callback;

    invoke-static {p1}, Landroidx/recyclerview/widget/DiffUtil;->calculateDiff(Landroidx/recyclerview/widget/DiffUtil$Callback;)Landroidx/recyclerview/widget/DiffUtil$DiffResult;

    move-result-object p1

    const-string v0, "calculateDiff(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 208
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 209
    move-object v0, p0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->dispatchUpdatesTo(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method private final resolveThemeTextColor(Landroid/view/View;)I
    .locals 2

    .line 48
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "getContext(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result p1

    return p1
.end method

.method public static synthetic submitPagedCategories$default(Lcom/gunes/tv/CategoryAdapter;Ljava/util/List;Ljava/util/Set;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 95
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p2

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/CategoryAdapter;->submitPagedCategories(Ljava/util/List;Ljava/util/Set;)V

    return-void
.end method

.method private final syncCachedCategoryState(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Category;",
            ">;)V"
        }
    .end annotation

    .line 195
    check-cast p1, Ljava/lang/Iterable;

    .line 610
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 611
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 612
    check-cast v1, Lcom/gunes/tv/Category;

    .line 195
    invoke-virtual {v1}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v1

    .line 612
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 613
    :cond_0
    check-cast v0, Ljava/util/List;

    .line 610
    check-cast v0, Ljava/lang/Iterable;

    .line 195
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    .line 196
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->loadedChannelCounts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 197
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->scrollStates:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 198
    check-cast p1, Ljava/lang/Iterable;

    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->pendingFocusRestoreCategoryName:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    .line 199
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->pendingFocusRestoreCategoryName:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public static synthetic updateCategories$default(Lcom/gunes/tv/CategoryAdapter;Ljava/util/List;Ljava/util/Set;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 116
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p2

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/CategoryAdapter;->updateCategories(Ljava/util/List;Ljava/util/Set;)V

    return-void
.end method

.method public static synthetic updateHiddenCategories$default(Lcom/gunes/tv/CategoryAdapter;Ljava/util/Set;Ljava/lang/String;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 136
    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/CategoryAdapter;->updateHiddenCategories(Ljava/util/Set;Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public final getCategories$app_release()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Category;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    return-object v0
.end method

.method public final getFavoriteChannelIds()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->favoriteChannelIds:Ljava/util/Set;

    return-object v0
.end method

.method public final getHiddenCategories()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->hiddenCategories:Ljava/util/Set;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final hasMoreCategoryPages()Z
    .locals 2

    .line 114
    iget v0, p0, Lcom/gunes/tv/CategoryAdapter;->loadedCategoryCount:I

    iget-object v1, p0, Lcom/gunes/tv/CategoryAdapter;->allCategoriesSource:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final loadNextCategoryPage()Z
    .locals 2

    .line 108
    iget v0, p0, Lcom/gunes/tv/CategoryAdapter;->loadedCategoryCount:I

    iget-object v1, p0, Lcom/gunes/tv/CategoryAdapter;->allCategoriesSource:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 109
    :cond_0
    iget v0, p0, Lcom/gunes/tv/CategoryAdapter;->loadedCategoryCount:I

    iget v1, p0, Lcom/gunes/tv/CategoryAdapter;->categoryPageSize:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/gunes/tv/CategoryAdapter;->allCategoriesSource:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/gunes/tv/CategoryAdapter;->loadedCategoryCount:I

    .line 110
    iget-object v1, p0, Lcom/gunes/tv/CategoryAdapter;->allCategoriesSource:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1, v0}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gunes/tv/CategoryAdapter;->applyCategoryDiff(Ljava/util/List;)V

    const/4 v0, 0x1

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 19
    check-cast p1, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/CategoryAdapter;->onBindViewHolder(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;I)V

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V
    .locals 0

    .line 19
    check-cast p1, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/CategoryAdapter;->onBindViewHolder(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;ILjava/util/List;)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;I)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/Category;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->bind(Lcom/gunes/tv/Category;)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;ILjava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "payloads"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V

    return-void

    .line 70
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Category;

    .line 73
    const-string v1, "PAYLOAD_FAVORITE_IDS_CHANGED"

    invoke-interface {p3, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 74
    invoke-virtual {p1}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->refreshFavoriteState()V

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 77
    :goto_0
    const-string v3, "PAYLOAD_HIDDEN_STATE_CHANGED"

    invoke-interface {p3, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 78
    invoke-virtual {p1, v0}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->refreshHiddenState(Lcom/gunes/tv/Category;)V

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    if-nez v2, :cond_3

    .line 83
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V

    :cond_3
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 19
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/CategoryAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;
    .locals 1

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lcom/gunes/tv/databinding/ItemCategoryBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemCategoryBinding;

    move-result-object p1

    const-string p2, "inflate(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    new-instance p2, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;-><init>(Lcom/gunes/tv/CategoryAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V

    return-object p2
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 19
    check-cast p1, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/CategoryAdapter;->onViewRecycled(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    invoke-virtual {p1}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->persistScrollState()V

    .line 89
    invoke-virtual {p1}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->clearPendingInnerFocus()V

    .line 90
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    return-void
.end method

.method public final setHiddenCategories(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "hiddenCategories"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->hiddenCategories:Ljava/util/Set;

    const/4 p1, 0x0

    .line 162
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->pendingFocusRestoreCategoryName:Ljava/lang/String;

    return-void
.end method

.method public final submitPagedCategories(Ljava/util/List;Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Category;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newCategories"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "favoriteIds"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->favoriteChannelIds:Ljava/util/Set;

    .line 97
    iput-object p2, p0, Lcom/gunes/tv/CategoryAdapter;->favoriteChannelIds:Ljava/util/Set;

    .line 98
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->allCategoriesSource:Ljava/util/List;

    .line 99
    invoke-direct {p0, p1}, Lcom/gunes/tv/CategoryAdapter;->syncCachedCategoryState(Ljava/util/List;)V

    .line 100
    iget p1, p0, Lcom/gunes/tv/CategoryAdapter;->categoryPageSize:I

    iget-object v1, p0, Lcom/gunes/tv/CategoryAdapter;->allCategoriesSource:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/gunes/tv/CategoryAdapter;->loadedCategoryCount:I

    .line 101
    iget-object v1, p0, Lcom/gunes/tv/CategoryAdapter;->allCategoriesSource:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1, p1}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/gunes/tv/CategoryAdapter;->applyCategoryDiff(Ljava/util/List;)V

    .line 102
    invoke-static {v0, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_0

    .line 103
    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter;->getItemCount()I

    move-result p1

    const-string p2, "PAYLOAD_FAVORITE_IDS_CHANGED"

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/gunes/tv/CategoryAdapter;->notifyItemRangeChanged(IILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final updateCategories(Ljava/util/List;Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Category;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newCategories"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "favoriteIds"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->favoriteChannelIds:Ljava/util/Set;

    .line 118
    iput-object p2, p0, Lcom/gunes/tv/CategoryAdapter;->favoriteChannelIds:Ljava/util/Set;

    .line 119
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->allCategoriesSource:Ljava/util/List;

    .line 120
    invoke-direct {p0, p1}, Lcom/gunes/tv/CategoryAdapter;->syncCachedCategoryState(Ljava/util/List;)V

    .line 121
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    iput v1, p0, Lcom/gunes/tv/CategoryAdapter;->loadedCategoryCount:I

    .line 122
    invoke-direct {p0, p1}, Lcom/gunes/tv/CategoryAdapter;->applyCategoryDiff(Ljava/util/List;)V

    .line 123
    invoke-static {v0, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_0

    .line 124
    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter;->getItemCount()I

    move-result p1

    const-string p2, "PAYLOAD_FAVORITE_IDS_CHANGED"

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/gunes/tv/CategoryAdapter;->notifyItemRangeChanged(IILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final updateFavoriteIds(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "favoriteIds"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->favoriteChannelIds:Ljava/util/Set;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->favoriteChannelIds:Ljava/util/Set;

    .line 131
    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_1

    .line 132
    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter;->getItemCount()I

    move-result p1

    const-string v0, "PAYLOAD_FAVORITE_IDS_CHANGED"

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1, v0}, Lcom/gunes/tv/CategoryAdapter;->notifyItemRangeChanged(IILjava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final updateFavoritesCategory(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)V"
        }
    .end annotation

    const-string v0, "favorites"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 166
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 601
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "Favoriler"

    const-string v3, "Favorite Channels"

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/gunes/tv/Category;

    .line 167
    invoke-virtual {v4}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v4}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Favori Kanallar"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v4}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 166
    :cond_2
    :goto_0
    check-cast v1, Lcom/gunes/tv/Category;

    if-eqz v1, :cond_3

    .line 168
    invoke-virtual {v1}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    move-object v3, v0

    .line 169
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    .line 604
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v4, v1

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 605
    check-cast v5, Lcom/gunes/tv/Category;

    .line 170
    invoke-virtual {v5}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v5}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    move v4, v6

    .line 173
    :cond_6
    :goto_2
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    if-eq v4, v6, :cond_9

    .line 175
    iget-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    invoke-interface {p1, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 176
    invoke-virtual {p0, v4}, Lcom/gunes/tv/CategoryAdapter;->notifyItemRemoved(I)V

    goto :goto_3

    .line 179
    :cond_7
    new-instance v0, Lcom/gunes/tv/Category;

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, v3, p1}, Lcom/gunes/tv/Category;-><init>(Ljava/lang/String;Ljava/util/List;)V

    if-ne v4, v6, :cond_8

    .line 181
    iget-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    invoke-interface {p1, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 182
    invoke-virtual {p0, v1}, Lcom/gunes/tv/CategoryAdapter;->notifyItemInserted(I)V

    goto :goto_3

    .line 184
    :cond_8
    iget-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    invoke-interface {p1, v4, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 185
    invoke-virtual {p0, v4}, Lcom/gunes/tv/CategoryAdapter;->notifyItemChanged(I)V

    .line 189
    :cond_9
    :goto_3
    iget-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->allCategoriesSource:Ljava/util/List;

    .line 190
    invoke-direct {p0, p1}, Lcom/gunes/tv/CategoryAdapter;->syncCachedCategoryState(Ljava/util/List;)V

    .line 191
    iget-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lcom/gunes/tv/CategoryAdapter;->loadedCategoryCount:I

    return-void
.end method

.method public final updateHiddenCategories(Ljava/util/Set;Ljava/lang/String;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    const-string v0, "hiddenCategories"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->hiddenCategories:Ljava/util/Set;

    const/4 p1, 0x0

    if-nez p2, :cond_0

    .line 144
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->pendingFocusRestoreCategoryName:Ljava/lang/String;

    .line 145
    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter;->notifyDataSetChanged()V

    return-void

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter;->categories:Ljava/util/List;

    .line 595
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 596
    check-cast v2, Lcom/gunes/tv/Category;

    .line 149
    invoke-virtual {v2}, Lcom/gunes/tv/Category;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_1
    if-ne v1, v3, :cond_3

    .line 151
    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter;->pendingFocusRestoreCategoryName:Ljava/lang/String;

    .line 152
    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter;->notifyDataSetChanged()V

    return-void

    :cond_3
    if-eqz p3, :cond_4

    goto :goto_2

    :cond_4
    move-object p2, p1

    .line 156
    :goto_2
    iput-object p2, p0, Lcom/gunes/tv/CategoryAdapter;->pendingFocusRestoreCategoryName:Ljava/lang/String;

    .line 157
    const-string p1, "PAYLOAD_HIDDEN_STATE_CHANGED"

    invoke-virtual {p0, v1, p1}, Lcom/gunes/tv/CategoryAdapter;->notifyItemChanged(ILjava/lang/Object;)V

    return-void
.end method
