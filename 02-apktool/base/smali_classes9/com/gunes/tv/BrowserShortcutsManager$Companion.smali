.class public final Lcom/gunes/tv/BrowserShortcutsManager$Companion;
.super Ljava/lang/Object;
.source "BrowserShortcutsManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/BrowserShortcutsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\n\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000c8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/gunes/tv/BrowserShortcutsManager$Companion;",
        "",
        "<init>",
        "()V",
        "PREFS_NAME",
        "",
        "KEY_SHORTCUTS",
        "KEY_ARCHIVE_DEFAULT_SEEDED",
        "DEFAULT_ARCHIVE_ID",
        "DEFAULT_ARCHIVE_URL",
        "defaultArchiveTitle",
        "DEFAULT_SHORTCUTS",
        "",
        "Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;",
        "getDEFAULT_SHORTCUTS",
        "()Ljava/util/List;",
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

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/BrowserShortcutsManager$Companion;-><init>()V

    return-void
.end method

.method private final defaultArchiveTitle()Ljava/lang/String;
    .locals 3

    .line 33
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getLanguage(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "ROOT"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    const-string/jumbo v1, "tr"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "\ud83c\udfac Internet Archive Filmler"

    return-object v0

    :cond_0
    const-string/jumbo v0, "\ud83c\udfac Internet Archive Movies"

    return-object v0
.end method


# virtual methods
.method public final getDEFAULT_SHORTCUTS()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;",
            ">;"
        }
    .end annotation

    .line 39
    new-instance v0, Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;

    .line 41
    invoke-direct {p0}, Lcom/gunes/tv/BrowserShortcutsManager$Companion;->defaultArchiveTitle()Ljava/lang/String;

    move-result-object v1

    .line 42
    const-string v2, "https://archive.org/details/feature_films"

    .line 39
    const-string v3, "default_internet_archive_movies"

    invoke-direct {v0, v3, v1, v2}, Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
