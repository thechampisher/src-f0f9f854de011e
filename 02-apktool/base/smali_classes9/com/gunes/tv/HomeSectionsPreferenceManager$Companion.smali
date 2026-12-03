.class public final Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;
.super Ljava/lang/Object;
.source "HomeSectionsPreferenceManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/HomeSectionsPreferenceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHomeSectionsPreferenceManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HomeSectionsPreferenceManager.kt\ncom/gunes/tv/HomeSectionsPreferenceManager$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,140:1\n1563#2:141\n1634#2,3:142\n1#3:145\n*S KotlinDebug\n*F\n+ 1 HomeSectionsPreferenceManager.kt\ncom/gunes/tv/HomeSectionsPreferenceManager$Companion\n*L\n43#1:141\n43#1:142,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010 \n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000c\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u000fJ\u000e\u0010\u0016\u001a\u00020\u00152\u0006\u0010\u0017\u001a\u00020\u0018R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;",
        "",
        "<init>",
        "()V",
        "PREFS_NAME",
        "",
        "KEY_SECTIONS_ORDER",
        "ID_RECENT_CHANNELS",
        "ID_FAVORITE_CHANNELS",
        "ID_RECENT_MOVIES",
        "ID_RECENT_SERIES",
        "ID_WATCHLIST",
        "ID_RECENT_RADIOS",
        "ID_RECENT_WEB",
        "ALL_SECTION_IDS",
        "",
        "getALL_SECTION_IDS",
        "()Ljava/util/List;",
        "getDefaultSections",
        "Lcom/gunes/tv/HomeSectionConfig;",
        "instance",
        "Lcom/gunes/tv/HomeSectionsPreferenceManager;",
        "getInstance",
        "context",
        "Landroid/content/Context;",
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

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getALL_SECTION_IDS()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 32
    invoke-static {}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->access$getALL_SECTION_IDS$cp()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final getDefaultSections()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HomeSectionConfig;",
            ">;"
        }
    .end annotation

    .line 43
    invoke-virtual {p0}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;->getALL_SECTION_IDS()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 141
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 142
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 143
    check-cast v2, Ljava/lang/String;

    .line 44
    new-instance v3, Lcom/gunes/tv/HomeSectionConfig;

    const/4 v4, 0x1

    invoke-direct {v3, v2, v4}, Lcom/gunes/tv/HomeSectionConfig;-><init>(Ljava/lang/String;Z)V

    .line 143
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 144
    :cond_0
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public final getInstance(Landroid/content/Context;)Lcom/gunes/tv/HomeSectionsPreferenceManager;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-static {}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->access$getInstance$cp()Lcom/gunes/tv/HomeSectionsPreferenceManager;

    move-result-object v0

    if-nez v0, :cond_1

    monitor-enter p0

    .line 53
    :try_start_0
    invoke-static {}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->access$getInstance$cp()Lcom/gunes/tv/HomeSectionsPreferenceManager;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/gunes/tv/HomeSectionsPreferenceManager;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "getApplicationContext(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p1}, Lcom/gunes/tv/HomeSectionsPreferenceManager;-><init>(Landroid/content/Context;)V

    sget-object p1, Lcom/gunes/tv/HomeSectionsPreferenceManager;->Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    invoke-static {v0}, Lcom/gunes/tv/HomeSectionsPreferenceManager;->access$setInstance$cp(Lcom/gunes/tv/HomeSectionsPreferenceManager;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    :cond_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_1
    return-object v0
.end method
