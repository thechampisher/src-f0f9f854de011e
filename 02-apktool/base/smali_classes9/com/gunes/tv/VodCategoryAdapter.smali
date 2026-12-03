.class public final Lcom/gunes/tv/VodCategoryAdapter;
.super Landroidx/recyclerview/widget/ListAdapter;
.source "VodCategoryAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/ListAdapter<",
        "Lcom/gunes/tv/VodCategory;",
        "Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodCategoryAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodCategoryAdapter.kt\ncom/gunes/tv/VodCategoryAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,408:1\n360#2,7:409\n360#2,3:416\n1761#2,3:419\n363#2,4:422\n*S KotlinDebug\n*F\n+ 1 VodCategoryAdapter.kt\ncom/gunes/tv/VodCategoryAdapter\n*L\n377#1:409,7\n379#1:416,3\n380#1:419,3\n379#1:422,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000|\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\"\n\u0002\u0008\u0005\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u00002\u0012\u0012\u0004\u0012\u00020\u0002\u0012\u0008\u0012\u00060\u0003R\u00020\u00000\u0001:\u00018B\u00c3\u0001\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0014\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007\u0012(\u0010\n\u001a$\u0008\u0001\u0012\u0004\u0012\u00020\u0008\u0012\u0010\u0012\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000e0\r0\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u000f0\u000b\u0012\u001e\u0010\u0010\u001a\u001a\u0012\u0004\u0012\u00020\u0008\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000e0\r\u0012\u0004\u0012\u00020\u00110\u000b\u0012\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\u0013\u0012\u0012\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00110\u0013\u0012\u0014\u0008\u0002\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00110\u0013\u0012\u0014\u0008\u0002\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\u0013\u00a2\u0006\u0004\u0008\u0017\u0010\u0018J\u0010\u0010\'\u001a\u00020\"2\u0006\u0010(\u001a\u00020)H\u0002J\u001c\u0010*\u001a\u00060\u0003R\u00020\u00002\u0006\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\"H\u0016J\u0014\u0010.\u001a\u00020\u00112\n\u0010/\u001a\u00060\u0003R\u00020\u0000H\u0016J\u001c\u00100\u001a\u00020\u00112\n\u0010/\u001a\u00060\u0003R\u00020\u00002\u0006\u00101\u001a\u00020\"H\u0016J \u00102\u001a\u0002032\u0006\u00104\u001a\u0002052\u0008\u00106\u001a\u0004\u0018\u00010\u00082\u0006\u00107\u001a\u00020\u0008R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R2\u0010\n\u001a$\u0008\u0001\u0012\u0004\u0012\u00020\u0008\u0012\u0010\u0012\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000e0\r0\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u000f0\u000bX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0019R&\u0010\u0010\u001a\u001a\u0012\u0004\u0012\u00020\u0008\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000e0\r\u0012\u0004\u0012\u00020\u00110\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00110\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00110\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u001d\"\u0004\u0008\u001e\u0010\u001fR&\u0010 \u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\"0!X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008#\u0010$\"\u0004\u0008%\u0010&\u00a8\u00069"
    }
    d2 = {
        "Lcom/gunes/tv/VodCategoryAdapter;",
        "Landroidx/recyclerview/widget/ListAdapter;",
        "Lcom/gunes/tv/VodCategory;",
        "Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "scrollStates",
        "",
        "",
        "Landroid/os/Parcelable;",
        "onLoadItems",
        "Lkotlin/Function2;",
        "Lkotlin/coroutines/Continuation;",
        "",
        "Lcom/gunes/tv/VodListSummary;",
        "",
        "onDataLoaded",
        "",
        "onVodItemClick",
        "Lkotlin/Function1;",
        "onCategoryTitleClick",
        "onCategoryLongClick",
        "onVodItemLongClick",
        "<init>",
        "(Lkotlinx/coroutines/CoroutineScope;Ljava/util/Map;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V",
        "Lkotlin/jvm/functions/Function2;",
        "hiddenCategories",
        "",
        "getHiddenCategories",
        "()Ljava/util/Set;",
        "setHiddenCategories",
        "(Ljava/util/Set;)V",
        "progressMap",
        "",
        "",
        "getProgressMap",
        "()Ljava/util/Map;",
        "setProgressMap",
        "(Ljava/util/Map;)V",
        "resolveThemeTextColor",
        "view",
        "Landroid/view/View;",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "onViewRecycled",
        "holder",
        "onBindViewHolder",
        "position",
        "focusItem",
        "",
        "parentRecyclerView",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "categoryName",
        "streamId",
        "VodCategoryViewHolder",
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
.field private hiddenCategories:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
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

.field private final onDataLoaded:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onLoadItems:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final onVodItemClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onVodItemLongClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private progressMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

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
.method public static synthetic $r8$lambda$LV0vSCcY4CsztgFVo7PbmObNaAQ(Landroidx/recyclerview/widget/RecyclerView;ILjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter;->focusItem$lambda$2(Landroidx/recyclerview/widget/RecyclerView;ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$imaM-uCc0uTq7pqeP_hRwyspxu4(Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodCategoryAdapter;->_init_$lambda$0(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sSOBfUBoRj2sj44kIiMpWKarFEQ(Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodCategoryAdapter;->_init_$lambda$1(Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Ljava/util/Map;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Parcelable;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/String;",
            "-",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VodListSummary;",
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
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "scope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "scrollStates"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onLoadItems"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDataLoaded"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onVodItemClick"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onCategoryTitleClick"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onCategoryLongClick"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onVodItemLongClick"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    new-instance v0, Lcom/gunes/tv/VodCategoryDiffCallback;

    invoke-direct {v0}, Lcom/gunes/tv/VodCategoryDiffCallback;-><init>()V

    check-cast v0, Landroidx/recyclerview/widget/DiffUtil$ItemCallback;

    .line 20
    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/ListAdapter;-><init>(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V

    .line 21
    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 22
    iput-object p2, p0, Lcom/gunes/tv/VodCategoryAdapter;->scrollStates:Ljava/util/Map;

    .line 23
    iput-object p3, p0, Lcom/gunes/tv/VodCategoryAdapter;->onLoadItems:Lkotlin/jvm/functions/Function2;

    .line 24
    iput-object p4, p0, Lcom/gunes/tv/VodCategoryAdapter;->onDataLoaded:Lkotlin/jvm/functions/Function2;

    .line 25
    iput-object p5, p0, Lcom/gunes/tv/VodCategoryAdapter;->onVodItemClick:Lkotlin/jvm/functions/Function1;

    .line 26
    iput-object p6, p0, Lcom/gunes/tv/VodCategoryAdapter;->onCategoryTitleClick:Lkotlin/jvm/functions/Function1;

    .line 27
    iput-object p7, p0, Lcom/gunes/tv/VodCategoryAdapter;->onCategoryLongClick:Lkotlin/jvm/functions/Function1;

    .line 28
    iput-object p8, p0, Lcom/gunes/tv/VodCategoryAdapter;->onVodItemLongClick:Lkotlin/jvm/functions/Function1;

    .line 31
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter;->hiddenCategories:Ljava/util/Set;

    .line 32
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter;->progressMap:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(Lkotlinx/coroutines/CoroutineScope;Ljava/util/Map;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 11

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_0

    .line 27
    new-instance v1, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda1;-><init>()V

    move-object v9, v1

    goto :goto_0

    :cond_0
    move-object/from16 v9, p7

    :goto_0
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_1

    .line 28
    new-instance v0, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda2;-><init>()V

    move-object v10, v0

    goto :goto_1

    :cond_1
    move-object/from16 v10, p8

    :goto_1
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    .line 20
    invoke-direct/range {v2 .. v10}, Lcom/gunes/tv/VodCategoryAdapter;-><init>(Lkotlinx/coroutines/CoroutineScope;Ljava/util/Map;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final _init_$lambda$0(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$1(Lcom/gunes/tv/VodListSummary;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$getItem(Lcom/gunes/tv/VodCategoryAdapter;I)Lcom/gunes/tv/VodCategory;
    .locals 0

    .line 20
    invoke-virtual {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/VodCategory;

    return-object p0
.end method

.method public static final synthetic access$getOnCategoryLongClick$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter;->onCategoryLongClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnCategoryTitleClick$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter;->onCategoryTitleClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnDataLoaded$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter;->onDataLoaded:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$getOnLoadItems$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter;->onLoadItems:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$getOnVodItemClick$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter;->onVodItemClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnVodItemLongClick$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter;->onVodItemLongClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getScope$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public static final synthetic access$getScrollStates$p(Lcom/gunes/tv/VodCategoryAdapter;)Ljava/util/Map;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/VodCategoryAdapter;->scrollStates:Ljava/util/Map;

    return-object p0
.end method

.method public static final synthetic access$resolveThemeTextColor(Lcom/gunes/tv/VodCategoryAdapter;Landroid/view/View;)I
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter;->resolveThemeTextColor(Landroid/view/View;)I

    move-result p0

    return p0
.end method

.method private static final focusItem$lambda$2(Landroidx/recyclerview/widget/RecyclerView;ILjava/lang/String;)V
    .locals 0

    .line 388
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    .line 389
    invoke-virtual {p0, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->focusStream(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 390
    invoke-virtual {p0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemCategoryBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    :cond_1
    return-void
.end method

.method private final resolveThemeTextColor(Landroid/view/View;)I
    .locals 2

    .line 35
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "getContext(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result p1

    return p1
.end method


# virtual methods
.method public final focusItem(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    const-string v0, "parentRecyclerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "streamId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 373
    invoke-virtual {p0}, Lcom/gunes/tv/VodCategoryAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 376
    :cond_0
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "getCurrentList(...)"

    const/4 v3, -0x1

    if-eqz v0, :cond_3

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 377
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/VodCategoryAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 410
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 411
    check-cast v4, Lcom/gunes/tv/VodCategory;

    .line 377
    invoke-virtual {v4}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_4

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 379
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/VodCategoryAdapter;->getCurrentList()Ljava/util/List;

    move-result-object p2

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 417
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move v2, v1

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 418
    check-cast v0, Lcom/gunes/tv/VodCategory;

    .line 380
    invoke-virtual {v0}, Lcom/gunes/tv/VodCategory;->getItems()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 419
    instance-of v4, v0, Ljava/util/Collection;

    if-eqz v4, :cond_4

    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_3

    .line 420
    :cond_4
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/VodListSummary;

    .line 380
    invoke-virtual {v4}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_4

    :cond_6
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_7
    move v2, v3

    :goto_4
    if-ne v2, v3, :cond_8

    return v1

    .line 385
    :cond_8
    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 386
    new-instance p2, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1, v2, p3}, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda0;-><init>(Landroidx/recyclerview/widget/RecyclerView;ILjava/lang/String;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1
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

    .line 31
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter;->hiddenCategories:Ljava/util/Set;

    return-object v0
.end method

.method public final getProgressMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter;->progressMap:Ljava/util/Map;

    return-object v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 20
    check-cast p1, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter;->onBindViewHolder(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;I)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 365
    invoke-virtual {p0, p2}, Lcom/gunes/tv/VodCategoryAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    const-string v0, "getItem(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lcom/gunes/tv/VodCategory;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind(Lcom/gunes/tv/VodCategory;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 20
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;
    .locals 1

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 354
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lcom/gunes/tv/databinding/ItemCategoryBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemCategoryBinding;

    move-result-object p1

    const-string p2, "inflate(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 355
    new-instance p2, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;-><init>(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V

    return-object p2
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 20
    check-cast p1, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter;->onViewRecycled(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 359
    invoke-virtual {p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->getCategoryTitleLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 360
    invoke-virtual {p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->clearPendingInnerFocus()V

    .line 361
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/ListAdapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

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

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter;->hiddenCategories:Ljava/util/Set;

    return-void
.end method

.method public final setProgressMap(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter;->progressMap:Ljava/util/Map;

    return-void
.end method
