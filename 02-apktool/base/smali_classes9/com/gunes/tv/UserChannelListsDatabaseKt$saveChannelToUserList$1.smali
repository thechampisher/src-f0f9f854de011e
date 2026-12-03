.class final Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "UserChannelListsDatabase.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/UserChannelListsDatabaseKt;->saveChannelToUserList(Landroid/content/Context;Lcom/gunes/tv/SaveChannelToUserListRequest;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.gunes.tv.UserChannelListsDatabaseKt"
    f = "UserChannelListsDatabase.kt"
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
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7,
        0x7
    }
    l = {
        0x136,
        0x137,
        0x148,
        0x150,
        0x151,
        0x160,
        0x164,
        0x16e
    }
    m = "saveChannelToUserList"
    n = {
        "context",
        "request",
        "dao",
        "gson",
        "normalizedType",
        "listName",
        "categoryName",
        "sourceProviderId",
        "now",
        "context",
        "request",
        "dao",
        "gson",
        "normalizedType",
        "listName",
        "categoryName",
        "sourceProviderId",
        "now",
        "$i$a$-run-UserChannelListsDatabaseKt$saveChannelToUserList$list$1",
        "context",
        "request",
        "dao",
        "gson",
        "normalizedType",
        "listName",
        "categoryName",
        "sourceProviderId",
        "list",
        "now",
        "context",
        "request",
        "dao",
        "gson",
        "normalizedType",
        "listName",
        "categoryName",
        "sourceProviderId",
        "list",
        "existingItem",
        "channelJson",
        "now",
        "context",
        "request",
        "dao",
        "gson",
        "normalizedType",
        "listName",
        "categoryName",
        "sourceProviderId",
        "list",
        "existingItem",
        "channelJson",
        "now",
        "nextOrder",
        "context",
        "request",
        "dao",
        "gson",
        "normalizedType",
        "listName",
        "categoryName",
        "sourceProviderId",
        "list",
        "existingItem",
        "channelJson",
        "now",
        "nextOrder",
        "context",
        "request",
        "dao",
        "gson",
        "normalizedType",
        "listName",
        "categoryName",
        "sourceProviderId",
        "list",
        "existingItem",
        "channelJson",
        "now",
        "context",
        "request",
        "dao",
        "gson",
        "normalizedType",
        "listName",
        "categoryName",
        "sourceProviderId",
        "list",
        "existingItem",
        "channelJson",
        "now"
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
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "J$0",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "J$0",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "J$0",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "J$0"
    }
    v = 0x1
.end annotation


# instance fields
.field I$0:I

.field J$0:J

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
            "Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    const/4 p1, 0x0

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {p1, p1, v0}, Lcom/gunes/tv/UserChannelListsDatabaseKt;->saveChannelToUserList(Landroid/content/Context;Lcom/gunes/tv/SaveChannelToUserListRequest;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
