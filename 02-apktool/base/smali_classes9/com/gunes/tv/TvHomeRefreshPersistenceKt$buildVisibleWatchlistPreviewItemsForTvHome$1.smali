.class final Lcom/gunes/tv/TvHomeRefreshPersistenceKt$buildVisibleWatchlistPreviewItemsForTvHome$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "TvHomeRefreshPersistence.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/TvHomeRefreshPersistenceKt;->buildVisibleWatchlistPreviewItemsForTvHome(Landroid/content/Context;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.gunes.tv.TvHomeRefreshPersistenceKt"
    f = "TvHomeRefreshPersistence.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x4a,
        0x4b
    }
    m = "buildVisibleWatchlistPreviewItemsForTvHome"
    n = {
        "context",
        "vodDao",
        "prefManager",
        "context",
        "vodDao",
        "prefManager",
        "$this$mapNotNull$iv",
        "$this$mapNotNullTo$iv$iv",
        "destination$iv$iv",
        "$this$forEach$iv$iv$iv",
        "element$iv$iv$iv",
        "element$iv$iv",
        "item",
        "$i$f$mapNotNull",
        "$i$f$mapNotNullTo",
        "$i$f$forEach",
        "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv",
        "$i$a$-mapNotNull-TvHomeRefreshPersistenceKt$buildVisibleWatchlistPreviewItemsForTvHome$2"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$8",
        "L$9",
        "L$10",
        "I$0",
        "I$1",
        "I$2",
        "I$3",
        "I$4"
    }
    v = 0x1
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field I$2:I

.field I$3:I

.field I$4:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$10:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/TvHomeRefreshPersistenceKt$buildVisibleWatchlistPreviewItemsForTvHome$1;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/gunes/tv/TvHomeRefreshPersistenceKt$buildVisibleWatchlistPreviewItemsForTvHome$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/TvHomeRefreshPersistenceKt$buildVisibleWatchlistPreviewItemsForTvHome$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/TvHomeRefreshPersistenceKt$buildVisibleWatchlistPreviewItemsForTvHome$1;->label:I

    const/4 p1, 0x0

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {p1, p1, v0}, Lcom/gunes/tv/TvHomeRefreshPersistenceKt;->buildVisibleWatchlistPreviewItemsForTvHome(Landroid/content/Context;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
