.class public final enum Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;
.super Ljava/lang/Enum;
.source "AiSubtitleSettingsManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/AiSubtitleSettingsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DisplayMode"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\r\u0008\u0086\u0081\u0002\u0018\u0000 \u000f2\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u000fB!\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000e\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;",
        "",
        "id",
        "",
        "title",
        "shortBadge",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getId",
        "()Ljava/lang/String;",
        "getTitle",
        "getShortBadge",
        "TRANSLATED_ONLY",
        "DUAL_ORIG_TOP",
        "ORIGINAL_ONLY",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

.field public static final Companion:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode$Companion;

.field public static final enum DUAL_ORIG_TOP:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

.field public static final enum ORIGINAL_ONLY:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

.field public static final enum TRANSLATED_ONLY:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;


# instance fields
.field private final id:Ljava/lang/String;

.field private final shortBadge:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;
    .locals 3

    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->TRANSLATED_ONLY:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    sget-object v1, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->DUAL_ORIG_TOP:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    sget-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->ORIGINAL_ONLY:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    filled-new-array {v0, v1, v2}, [Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 8

    .line 95
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    .line 97
    const-string v4, "Tek Dil (Sadece \u00c7evrilen Dil)"

    .line 98
    const-string v5, "Tek Dil"

    .line 95
    const-string v1, "TRANSLATED_ONLY"

    const/4 v2, 0x0

    const-string/jumbo v3, "translated_only"

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->TRANSLATED_ONLY:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    .line 100
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    .line 102
    const-string/jumbo v5, "\u00c7ift Dil (\u00dcstte Orijinal \u2022 Altta \u00c7eviri)"

    .line 103
    const-string/jumbo v6, "\u00c7ift Dil"

    .line 100
    const-string v2, "DUAL_ORIG_TOP"

    const/4 v3, 0x1

    const-string v4, "dual_orig_top"

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->DUAL_ORIG_TOP:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    .line 105
    new-instance v2, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    .line 107
    const-string v6, "Sadece Orijinal Konu\u015fma Dili (\u00c7evirisiz)"

    .line 108
    const-string v7, "Orijinal"

    .line 105
    const-string v3, "ORIGINAL_ONLY"

    const/4 v4, 0x2

    const-string v5, "original_only"

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->ORIGINAL_ONLY:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    invoke-static {}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->$values()[Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->$VALUES:[Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->Companion:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 90
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 91
    iput-object p3, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->id:Ljava/lang/String;

    .line 92
    iput-object p4, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->title:Ljava/lang/String;

    .line 93
    iput-object p5, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->shortBadge:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;
    .locals 1

    const-class v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;
    .locals 1

    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->$VALUES:[Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    return-object v0
.end method


# virtual methods
.method public final getId()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getShortBadge()Ljava/lang/String;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->shortBadge:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->title:Ljava/lang/String;

    return-object v0
.end method
