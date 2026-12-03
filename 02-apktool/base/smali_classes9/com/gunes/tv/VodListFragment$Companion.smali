.class public final Lcom/gunes/tv/VodListFragment$Companion;
.super Ljava/lang/Object;
.source "VodListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001a\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/gunes/tv/VodListFragment$Companion;",
        "",
        "<init>",
        "()V",
        "ARG_SOURCE_ID",
        "",
        "ARG_INITIAL_FILTER_TYPE",
        "newInstance",
        "Lcom/gunes/tv/VodListFragment;",
        "sourceId",
        "",
        "initialFilterType",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1336
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/VodListFragment$Companion;-><init>()V

    return-void
.end method

.method public static synthetic newInstance$default(Lcom/gunes/tv/VodListFragment$Companion;ILjava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/VodListFragment;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 1340
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$Companion;->newInstance(ILjava/lang/String;)Lcom/gunes/tv/VodListFragment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final newInstance(ILjava/lang/String;)Lcom/gunes/tv/VodListFragment;
    .locals 3

    .line 1341
    new-instance v0, Lcom/gunes/tv/VodListFragment;

    invoke-direct {v0}, Lcom/gunes/tv/VodListFragment;-><init>()V

    .line 1342
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1343
    const-string/jumbo v2, "source_id"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    if-eqz p2, :cond_0

    .line 1345
    const-string p1, "initial_filter_type"

    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1342
    :cond_0
    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodListFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method
