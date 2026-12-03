.class final Lcom/gunes/tv/UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "UserM3uListManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListFromAvailableSourceCaches(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider$M3u8;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3
    }
    l = {
        0x193,
        0x19e,
        0x1c2,
        0x1cd
    }
    m = "syncManagedUserM3uListFromAvailableSourceCaches"
    n = {
        "$this$syncManagedUserM3uListFromAvailableSourceCaches",
        "provider",
        "entries",
        "sourceProviderStableIds",
        "missingLinkedStableIds",
        "$this$forEach$iv",
        "element$iv",
        "stableId",
        "linkedProvider",
        "$i$f$forEach",
        "$i$a$-forEach-UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$2",
        "$this$syncManagedUserM3uListFromAvailableSourceCaches",
        "provider",
        "entries",
        "sourceProviderStableIds",
        "missingLinkedStableIds",
        "$this$forEach$iv",
        "element$iv",
        "stableId",
        "payload",
        "channels",
        "linkedProvider",
        "$i$f$forEach",
        "$i$a$-forEach-UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$2",
        "$this$syncManagedUserM3uListFromAvailableSourceCaches",
        "provider",
        "entries",
        "sourceProviderStableIds",
        "missingLinkedStableIds",
        "unresolvedEntries",
        "candidateProviders",
        "processedStableIds",
        "$this$forEach$iv",
        "element$iv",
        "candidate",
        "$i$f$forEach",
        "$i$a$-forEach-UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$4",
        "$this$syncManagedUserM3uListFromAvailableSourceCaches",
        "provider",
        "entries",
        "sourceProviderStableIds",
        "missingLinkedStableIds",
        "unresolvedEntries",
        "candidateProviders",
        "processedStableIds",
        "$this$forEach$iv",
        "element$iv",
        "candidate",
        "payload",
        "channels",
        "$i$f$forEach",
        "$i$a$-forEach-UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$4"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$7",
        "L$8",
        "L$9",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "I$0",
        "I$1",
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
        "I$0",
        "I$1",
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
            "Lcom/gunes/tv/UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$1;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/gunes/tv/UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/UserM3uListManagerKt$syncManagedUserM3uListFromAvailableSourceCaches$1;->label:I

    const/4 p1, 0x0

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {p1, p1, v0}, Lcom/gunes/tv/UserM3uListManagerKt;->syncManagedUserM3uListFromAvailableSourceCaches(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider$M3u8;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
