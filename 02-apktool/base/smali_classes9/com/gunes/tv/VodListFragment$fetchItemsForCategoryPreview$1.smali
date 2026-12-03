.class final Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "VodListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodListFragment;->fetchItemsForCategoryPreview(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.VodListFragment"
    f = "VodListFragment.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x4,
        0x5,
        0x5,
        0x5,
        0x5,
        0x6,
        0x6,
        0x6,
        0x6,
        0x7,
        0x7,
        0x7,
        0x7
    }
    l = {
        0x1bc,
        0x1bd,
        0x1be,
        0x1bf,
        0x1c3,
        0x1c4,
        0x1c5,
        0x1c6
    }
    m = "fetchItemsForCategoryPreview"
    n = {
        "categoryName",
        "otherLabel",
        "limit",
        "isNoCategory",
        "categoryName",
        "otherLabel",
        "limit",
        "isNoCategory",
        "categoryName",
        "otherLabel",
        "limit",
        "isNoCategory",
        "categoryName",
        "otherLabel",
        "limit",
        "isNoCategory",
        "categoryName",
        "otherLabel",
        "limit",
        "isNoCategory",
        "categoryName",
        "otherLabel",
        "limit",
        "isNoCategory",
        "categoryName",
        "otherLabel",
        "limit",
        "isNoCategory",
        "categoryName",
        "otherLabel",
        "limit",
        "isNoCategory"
    }
    s = {
        "L$0",
        "L$1",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "I$0",
        "I$1"
    }
    v = 0x1
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/gunes/tv/VodListFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodListFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->label:I

    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$fetchItemsForCategoryPreview$1;->this$0:Lcom/gunes/tv/VodListFragment;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/gunes/tv/VodListFragment;->access$fetchItemsForCategoryPreview(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
