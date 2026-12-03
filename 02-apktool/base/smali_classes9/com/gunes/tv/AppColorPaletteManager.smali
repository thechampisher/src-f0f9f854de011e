.class public final Lcom/gunes/tv/AppColorPaletteManager;
.super Ljava/lang/Object;
.source "AppColorPaletteManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppColorPaletteManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppColorPaletteManager.kt\ncom/gunes/tv/AppColorPaletteManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,353:1\n1563#2:354\n1634#2,3:355\n37#3,2:358\n1#4:360\n*S KotlinDebug\n*F\n+ 1 AppColorPaletteManager.kt\ncom/gunes/tv/AppColorPaletteManager\n*L\n50#1:354\n50#1:355,3\n50#1:358,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\u0008J\u000e\u0010\u000e\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u0010J\u0011\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0012\u00a2\u0006\u0002\u0010\u0013J\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u0016\u001a\u00020\u00082\u0006\u0010\u0017\u001a\u00020\u0015R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/gunes/tv/AppColorPaletteManager;",
        "",
        "<init>",
        "()V",
        "PREFS_NAME",
        "",
        "PALETTE_KEY",
        "getSelectedPalette",
        "Lcom/gunes/tv/AppColorPalette;",
        "context",
        "Landroid/content/Context;",
        "savePalette",
        "",
        "palette",
        "applyPalette",
        "activity",
        "Landroid/app/Activity;",
        "paletteTitles",
        "",
        "()[Ljava/lang/String;",
        "selectedIndex",
        "",
        "paletteAt",
        "index",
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
.field public static final $stable:I = 0x0

.field public static final INSTANCE:Lcom/gunes/tv/AppColorPaletteManager;

.field private static final PALETTE_KEY:Ljava/lang/String; = "color_palette"

.field private static final PREFS_NAME:Ljava/lang/String; = "AppSettings"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/AppColorPaletteManager;

    invoke-direct {v0}, Lcom/gunes/tv/AppColorPaletteManager;-><init>()V

    sput-object v0, Lcom/gunes/tv/AppColorPaletteManager;->INSTANCE:Lcom/gunes/tv/AppColorPaletteManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyPalette(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/gunes/tv/AppColorPaletteManager;->getSelectedPalette(Landroid/content/Context;)Lcom/gunes/tv/AppColorPalette;

    move-result-object v0

    .line 47
    invoke-virtual {p1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    invoke-virtual {v0}, Lcom/gunes/tv/AppColorPalette;->getStyleRes()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    return-void
.end method

.method public final getSelectedPalette(Landroid/content/Context;)Lcom/gunes/tv/AppColorPalette;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    const-string v0, "AppSettings"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 35
    sget-object v0, Lcom/gunes/tv/AppColorPalette;->Companion:Lcom/gunes/tv/AppColorPalette$Companion;

    sget-object v1, Lcom/gunes/tv/AppColorPalette;->SUN:Lcom/gunes/tv/AppColorPalette;

    invoke-virtual {v1}, Lcom/gunes/tv/AppColorPalette;->getPrefValue()Ljava/lang/String;

    move-result-object v1

    const-string v2, "color_palette"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/gunes/tv/AppColorPalette$Companion;->fromPrefValue(Ljava/lang/String;)Lcom/gunes/tv/AppColorPalette;

    move-result-object p1

    return-object p1
.end method

.method public final paletteAt(I)Lcom/gunes/tv/AppColorPalette;
    .locals 2

    .line 58
    invoke-static {}, Lcom/gunes/tv/AppColorPalette;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/gunes/tv/AppColorPalette;->SUN:Lcom/gunes/tv/AppColorPalette;

    :goto_0
    check-cast p1, Lcom/gunes/tv/AppColorPalette;

    return-object p1
.end method

.method public final paletteTitles()[Ljava/lang/String;
    .locals 3

    .line 50
    invoke-static {}, Lcom/gunes/tv/AppColorPalette;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 354
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 355
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 356
    check-cast v2, Lcom/gunes/tv/AppColorPalette;

    .line 50
    invoke-virtual {v2}, Lcom/gunes/tv/AppColorPalette;->getTitle()Ljava/lang/String;

    move-result-object v2

    .line 356
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 357
    :cond_0
    check-cast v1, Ljava/util/List;

    .line 354
    check-cast v1, Ljava/util/Collection;

    const/4 v0, 0x0

    .line 359
    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public final savePalette(Landroid/content/Context;Lcom/gunes/tv/AppColorPalette;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "palette"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    const-string v0, "AppSettings"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 40
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 41
    const-string v0, "color_palette"

    invoke-virtual {p2}, Lcom/gunes/tv/AppColorPalette;->getPrefValue()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 42
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final selectedIndex(Landroid/content/Context;)I
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-virtual {p0, p1}, Lcom/gunes/tv/AppColorPaletteManager;->getSelectedPalette(Landroid/content/Context;)Lcom/gunes/tv/AppColorPalette;

    move-result-object p1

    .line 54
    invoke-static {}, Lcom/gunes/tv/AppColorPalette;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    invoke-interface {v0, p1}, Lkotlin/enums/EnumEntries;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    return p1
.end method
