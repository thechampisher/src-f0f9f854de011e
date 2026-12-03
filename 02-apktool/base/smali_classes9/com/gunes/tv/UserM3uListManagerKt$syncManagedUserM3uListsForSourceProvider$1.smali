.class final Lcom/gunes/tv/UserM3uListManagerKt$syncManagedUserM3uListsForSourceProvider$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "UserM3uListManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListsForSourceProvider(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/List;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.gunes.tv.UserM3uListManagerKt"
    f = "UserM3uListManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x166
    }
    m = "syncManagedUserM3uListsForSourceProvider"
    n = {
        "$this$syncManagedUserM3uListsForSourceProvider",
        "sourceProvider",
        "sourceChannels",
        "fallbackSourceProviderStableIds",
        "sourceProviderStableId",
        "normalizedFallbackStableIds",
        "managedLists",
        "sourceIndex",
        "$this$forEach$iv",
        "element$iv",
        "summary",
        "targetFile",
        "entries",
        "hasChanges",
        "matchedCount",
        "updatedCount",
        "unmatchedCount",
        "syncedEntries",
        "$i$f$forEach",
        "$i$a$-forEach-UserM3uListManagerKt$syncManagedUserM3uListsForSourceProvider$2"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$10",
        "L$11",
        "L$12",
        "L$13",
        "L$14",
        "L$15",
        "L$16",
        "L$17",
        "L$18",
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

.field L$10:Ljava/lang/Object;

.field L$11:Ljava/lang/Object;

.field L$12:Ljava/lang/Object;

.field L$13:Ljava/lang/Object;

.field L$14:Ljava/lang/Object;

.field L$15:Ljava/lang/Object;

.field L$16:Ljava/lang/Object;

.field L$17:Ljava/lang/Object;

.field L$18:Ljava/lang/Object;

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
            "Lcom/gunes/tv/UserM3uListManagerKt$syncManagedUserM3uListsForSourceProvider$1;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/gunes/tv/UserM3uListManagerKt$syncManagedUserM3uListsForSourceProvider$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/UserM3uListManagerKt$syncManagedUserM3uListsForSourceProvider$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/UserM3uListManagerKt$syncManagedUserM3uListsForSourceProvider$1;->label:I

    const/4 p1, 0x0

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {p1, p1, p1, p1, v0}, Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListsForSourceProvider(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;Ljava/util/List;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
