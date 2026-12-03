.class public final Lcom/gunes/tv/HomeSectionsPreferenceManager;
.super Ljava/lang/Object;
.source "HomeSectionsPreferenceManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHomeSectionsPreferenceManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HomeSectionsPreferenceManager.kt\ncom/gunes/tv/HomeSectionsPreferenceManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,140:1\n774#2:141\n865#2,2:142\n1563#2:144\n1634#2,3:145\n*S KotlinDebug\n*F\n+ 1 HomeSectionsPreferenceManager.kt\ncom/gunes/tv/HomeSectionsPreferenceManager\n*L\n75#1:141\n75#1:142,2\n76#1:144\n76#1:145,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 \u00162\u00020\u0001:\u0001\u0016B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bJ\u0014\u0010\r\u001a\u00020\u000e2\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bJ\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bJ\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0007J\u0010\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0007R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/gunes/tv/HomeSectionsPreferenceManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "gson",
        "Lcom/google/gson/Gson;",
        "getSections",
        "",
        "Lcom/gunes/tv/HomeSectionConfig;",
        "saveSections",
        "",
        "sections",
        "resetToDefault",
        "getTitleResId",
        "",
        "id",
        "",
        "getIconResId",
        "Companion",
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

.field private static final ALL_SECTION_IDS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

.field public static final ID_FAVORITE_CHANNELS:Ljava/lang/String; = "favorite_channels"

.field public static final ID_RECENT_CHANNELS:Ljava/lang/String; = "recent_channels"

.field public static final ID_RECENT_MOVIES:Ljava/lang/String; = "recent_movies"

.field public static final ID_RECENT_RADIOS:Ljava/lang/String; = "recent_radios"

.field public static final ID_RECENT_SERIES:Ljava/lang/String; = "recent_series"

.field public static final ID_RECENT_WEB:Ljava/lang/String; = "recent_web"

.field public static final ID_WATCHLIST:Ljava/lang/String; = "watchlist"

.field private static final KEY_SECTIONS_ORDER:Ljava/lang/String; = "sections_order_and_visibility"

.field public static final PREFS_NAME:Ljava/lang/String; = "home_sections_prefs"

.field private static volatile instance:Lcom/gunes/tv/HomeSectionsPreferenceManager;


# instance fields
.field private final gson:Lcom/google/gson/Gson;

.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->$stable:I

    .line 38
    const-string/jumbo v6, "recent_radios"

    .line 39
    const-string/jumbo v7, "recent_web"

    const-string/jumbo v1, "recent_channels"

    const-string v2, "favorite_channels"

    const-string/jumbo v3, "recent_movies"

    const-string/jumbo v4, "recent_series"

    const-string/jumbo v5, "watchlist"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    .line 32
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->ALL_SECTION_IDS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-string v0, "home_sections_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "getSharedPreferences(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->prefs:Landroid/content/SharedPreferences;

    .line 18
    new-instance p1, Lcom/google/gson/Gson;

    invoke-direct {p1}, Lcom/google/gson/Gson;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->gson:Lcom/google/gson/Gson;

    return-void
.end method

.method public static final synthetic access$getALL_SECTION_IDS$cp()Ljava/util/List;
    .locals 1

    .line 15
    sget-object v0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->ALL_SECTION_IDS:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getInstance$cp()Lcom/gunes/tv/HomeSectionsPreferenceManager;
    .locals 1

    .line 15
    sget-object v0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->instance:Lcom/gunes/tv/HomeSectionsPreferenceManager;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/gunes/tv/HomeSectionsPreferenceManager;)V
    .locals 0

    .line 15
    sput-object p0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->instance:Lcom/gunes/tv/HomeSectionsPreferenceManager;

    return-void
.end method


# virtual methods
.method public final getIconResId(Ljava/lang/String;)I
    .locals 1

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string/jumbo v0, "recent_channels"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 129
    :cond_0
    sget p1, Lcom/gunes/tv/R$drawable;->ic_tv_custom:I

    return p1

    .line 128
    :sswitch_1
    const-string/jumbo v0, "recent_series"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 132
    :cond_1
    sget p1, Lcom/gunes/tv/R$drawable;->ic_epg:I

    return p1

    .line 128
    :sswitch_2
    const-string/jumbo v0, "recent_radios"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 134
    :cond_2
    sget p1, Lcom/gunes/tv/R$drawable;->ic_audio_info:I

    return p1

    .line 128
    :sswitch_3
    const-string/jumbo v0, "recent_movies"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    .line 131
    :cond_3
    sget p1, Lcom/gunes/tv/R$drawable;->ic_trailer_24:I

    return p1

    .line 128
    :sswitch_4
    const-string/jumbo v0, "recent_web"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 135
    :cond_4
    sget p1, Lcom/gunes/tv/R$drawable;->ic_nav_web:I

    return p1

    .line 128
    :sswitch_5
    const-string/jumbo v0, "watchlist"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    .line 133
    :cond_5
    sget p1, Lcom/gunes/tv/R$drawable;->ic_bookmark_list:I

    return p1

    .line 128
    :sswitch_6
    const-string v0, "favorite_channels"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    .line 130
    :cond_6
    sget p1, Lcom/gunes/tv/R$drawable;->ic_heart_filled:I

    return p1

    .line 136
    :goto_0
    sget p1, Lcom/gunes/tv/R$drawable;->ic_sort:I

    return p1

    :sswitch_data_0
    .sparse-switch
        -0x782564ed -> :sswitch_6
        -0x10af8a13 -> :sswitch_5
        0x14e29b70 -> :sswitch_4
        0x5e0d91a7 -> :sswitch_3
        0x65c8563c -> :sswitch_2
        0x67bbe8db -> :sswitch_1
        0x6c4d0534 -> :sswitch_0
    .end sparse-switch
.end method

.method public final getSections()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HomeSectionConfig;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->prefs:Landroid/content/SharedPreferences;

    const-string/jumbo v1, "sections_order_and_visibility"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 65
    sget-object v1, Lcom/gunes/tv/HomeSectionsPreferenceManager;->Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    invoke-virtual {v1}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;->getDefaultSections()Ljava/util/List;

    move-result-object v1

    .line 66
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_7

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 71
    :cond_0
    :try_start_0
    new-instance v2, Lcom/gunes/tv/HomeSectionsPreferenceManager$getSections$type$1;

    invoke-direct {v2}, Lcom/gunes/tv/HomeSectionsPreferenceManager$getSections$type$1;-><init>()V

    invoke-virtual {v2}, Lcom/gunes/tv/HomeSectionsPreferenceManager$getSections$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v2

    .line 72
    iget-object v3, p0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v3, v0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1

    move-object v0, v1

    .line 75
    :cond_1
    check-cast v0, Ljava/lang/Iterable;

    .line 141
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 142
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/HomeSectionConfig;

    .line 75
    sget-object v5, Lcom/gunes/tv/HomeSectionsPreferenceManager;->ALL_SECTION_IDS:Ljava/util/List;

    invoke-virtual {v4}, Lcom/gunes/tv/HomeSectionConfig;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 142
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 143
    :cond_3
    check-cast v2, Ljava/util/List;

    .line 141
    check-cast v2, Ljava/util/Collection;

    .line 75
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    .line 76
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .line 144
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 145
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 146
    check-cast v4, Lcom/gunes/tv/HomeSectionConfig;

    .line 76
    invoke-virtual {v4}, Lcom/gunes/tv/HomeSectionConfig;->getId()Ljava/lang/String;

    move-result-object v4

    .line 146
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 147
    :cond_4
    check-cast v3, Ljava/util/List;

    .line 144
    check-cast v3, Ljava/lang/Iterable;

    .line 76
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v2

    .line 79
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/HomeSectionConfig;

    .line 80
    invoke-virtual {v4}, Lcom/gunes/tv/HomeSectionConfig;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 81
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :cond_6
    return-object v0

    :catch_0
    :cond_7
    :goto_3
    return-object v1
.end method

.method public final getTitleResId(Ljava/lang/String;)I
    .locals 1

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 111
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string/jumbo v0, "recent_channels"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    sget p1, Lcom/gunes/tv/R$string;->home_section_recent_channels:I

    return p1

    .line 111
    :sswitch_1
    const-string/jumbo v0, "recent_series"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 115
    :cond_1
    sget p1, Lcom/gunes/tv/R$string;->home_section_recent_series:I

    return p1

    .line 111
    :sswitch_2
    const-string/jumbo v0, "recent_radios"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 117
    :cond_2
    sget p1, Lcom/gunes/tv/R$string;->home_section_recent_radios:I

    return p1

    .line 111
    :sswitch_3
    const-string/jumbo v0, "recent_movies"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    .line 114
    :cond_3
    sget p1, Lcom/gunes/tv/R$string;->home_section_recent_movies:I

    return p1

    .line 111
    :sswitch_4
    const-string/jumbo v0, "recent_web"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 118
    :cond_4
    sget p1, Lcom/gunes/tv/R$string;->home_section_recent_web:I

    return p1

    .line 111
    :sswitch_5
    const-string/jumbo v0, "watchlist"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    .line 116
    :cond_5
    sget p1, Lcom/gunes/tv/R$string;->home_section_watchlist:I

    return p1

    .line 111
    :sswitch_6
    const-string v0, "favorite_channels"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    .line 113
    :cond_6
    sget p1, Lcom/gunes/tv/R$string;->home_section_favorite_channels:I

    return p1

    .line 119
    :goto_0
    sget p1, Lcom/gunes/tv/R$string;->home_section_recent_channels:I

    return p1

    :sswitch_data_0
    .sparse-switch
        -0x782564ed -> :sswitch_6
        -0x10af8a13 -> :sswitch_5
        0x14e29b70 -> :sswitch_4
        0x5e0d91a7 -> :sswitch_3
        0x65c8563c -> :sswitch_2
        0x67bbe8db -> :sswitch_1
        0x6c4d0534 -> :sswitch_0
    .end sparse-switch
.end method

.method public final resetToDefault()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HomeSectionConfig;",
            ">;"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string/jumbo v1, "sections_order_and_visibility"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 103
    sget-object v0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->Companion:Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;

    invoke-virtual {v0}, Lcom/gunes/tv/HomeSectionsPreferenceManager$Companion;->getDefaultSections()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final saveSections(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HomeSectionConfig;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "sections"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 95
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsPreferenceManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string/jumbo v1, "sections_order_and_visibility"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
