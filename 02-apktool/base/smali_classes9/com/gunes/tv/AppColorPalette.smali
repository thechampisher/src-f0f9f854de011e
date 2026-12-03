.class public final enum Lcom/gunes/tv/AppColorPalette;
.super Ljava/lang/Enum;
.source "AppColorPaletteManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AppColorPalette$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/AppColorPalette;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000f\u0008\u0086\u0081\u0002\u0018\u0000 \u00132\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0013B!\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\nj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010j\u0002\u0008\u0011j\u0002\u0008\u0012\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/gunes/tv/AppColorPalette;",
        "",
        "prefValue",
        "",
        "styleRes",
        "",
        "title",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V",
        "getPrefValue",
        "()Ljava/lang/String;",
        "getStyleRes",
        "()I",
        "getTitle",
        "SUN",
        "OCEAN",
        "FOREST",
        "RUBY",
        "MATERIAL_YOU",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/gunes/tv/AppColorPalette;

.field public static final Companion:Lcom/gunes/tv/AppColorPalette$Companion;

.field public static final enum FOREST:Lcom/gunes/tv/AppColorPalette;

.field public static final enum MATERIAL_YOU:Lcom/gunes/tv/AppColorPalette;

.field public static final enum OCEAN:Lcom/gunes/tv/AppColorPalette;

.field public static final enum RUBY:Lcom/gunes/tv/AppColorPalette;

.field public static final enum SUN:Lcom/gunes/tv/AppColorPalette;


# instance fields
.field private final prefValue:Ljava/lang/String;

.field private final styleRes:I

.field private final title:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/AppColorPalette;
    .locals 5

    sget-object v0, Lcom/gunes/tv/AppColorPalette;->SUN:Lcom/gunes/tv/AppColorPalette;

    sget-object v1, Lcom/gunes/tv/AppColorPalette;->OCEAN:Lcom/gunes/tv/AppColorPalette;

    sget-object v2, Lcom/gunes/tv/AppColorPalette;->FOREST:Lcom/gunes/tv/AppColorPalette;

    sget-object v3, Lcom/gunes/tv/AppColorPalette;->RUBY:Lcom/gunes/tv/AppColorPalette;

    sget-object v4, Lcom/gunes/tv/AppColorPalette;->MATERIAL_YOU:Lcom/gunes/tv/AppColorPalette;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/gunes/tv/AppColorPalette;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 10

    .line 16
    new-instance v0, Lcom/gunes/tv/AppColorPalette;

    sget v4, Lcom/gunes/tv/R$style;->ThemeOverlayGunesPaletteSun:I

    const-string v5, "Gunes"

    const-string v1, "SUN"

    const/4 v2, 0x0

    const-string/jumbo v3, "sun"

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/AppColorPalette;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/AppColorPalette;->SUN:Lcom/gunes/tv/AppColorPalette;

    .line 17
    new-instance v1, Lcom/gunes/tv/AppColorPalette;

    sget v5, Lcom/gunes/tv/R$style;->ThemeOverlayGunesPaletteOcean:I

    const-string v6, "Okyanus"

    const-string v2, "OCEAN"

    const/4 v3, 0x1

    const-string v4, "ocean"

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/AppColorPalette;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/gunes/tv/AppColorPalette;->OCEAN:Lcom/gunes/tv/AppColorPalette;

    .line 18
    new-instance v2, Lcom/gunes/tv/AppColorPalette;

    sget v6, Lcom/gunes/tv/R$style;->ThemeOverlayGunesPaletteForest:I

    const-string v7, "Orman"

    const-string v3, "FOREST"

    const/4 v4, 0x2

    const-string v5, "forest"

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/AppColorPalette;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/gunes/tv/AppColorPalette;->FOREST:Lcom/gunes/tv/AppColorPalette;

    .line 19
    new-instance v3, Lcom/gunes/tv/AppColorPalette;

    sget v7, Lcom/gunes/tv/R$style;->ThemeOverlayGunesPaletteRuby:I

    const-string v8, "Ruby"

    const-string v4, "RUBY"

    const/4 v5, 0x3

    const-string/jumbo v6, "ruby"

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/AppColorPalette;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcom/gunes/tv/AppColorPalette;->RUBY:Lcom/gunes/tv/AppColorPalette;

    .line 20
    new-instance v4, Lcom/gunes/tv/AppColorPalette;

    sget v8, Lcom/gunes/tv/R$style;->ThemeOverlayGunesPaletteMaterialYou:I

    const-string v9, "Material You"

    const-string v5, "MATERIAL_YOU"

    const/4 v6, 0x4

    const-string/jumbo v7, "you"

    invoke-direct/range {v4 .. v9}, Lcom/gunes/tv/AppColorPalette;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/gunes/tv/AppColorPalette;->MATERIAL_YOU:Lcom/gunes/tv/AppColorPalette;

    invoke-static {}, Lcom/gunes/tv/AppColorPalette;->$values()[Lcom/gunes/tv/AppColorPalette;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AppColorPalette;->$VALUES:[Lcom/gunes/tv/AppColorPalette;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AppColorPalette;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lcom/gunes/tv/AppColorPalette$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/AppColorPalette$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/AppColorPalette;->Companion:Lcom/gunes/tv/AppColorPalette$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 12
    iput-object p3, p0, Lcom/gunes/tv/AppColorPalette;->prefValue:Ljava/lang/String;

    .line 13
    iput p4, p0, Lcom/gunes/tv/AppColorPalette;->styleRes:I

    .line 14
    iput-object p5, p0, Lcom/gunes/tv/AppColorPalette;->title:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/AppColorPalette;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/AppColorPalette;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/AppColorPalette;
    .locals 1

    const-class v0, Lcom/gunes/tv/AppColorPalette;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/AppColorPalette;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/AppColorPalette;
    .locals 1

    sget-object v0, Lcom/gunes/tv/AppColorPalette;->$VALUES:[Lcom/gunes/tv/AppColorPalette;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/AppColorPalette;

    return-object v0
.end method


# virtual methods
.method public final getPrefValue()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/gunes/tv/AppColorPalette;->prefValue:Ljava/lang/String;

    return-object v0
.end method

.method public final getStyleRes()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/gunes/tv/AppColorPalette;->styleRes:I

    return v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/gunes/tv/AppColorPalette;->title:Ljava/lang/String;

    return-object v0
.end method
