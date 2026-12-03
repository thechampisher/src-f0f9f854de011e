.class public final enum Lcom/gunes/tv/BackupSection;
.super Ljava/lang/Enum;
.source "AppBackupManager.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/BackupSection;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\r\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\r\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/gunes/tv/BackupSection;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "LIVE_TV_SOURCES",
        "LIVE_TV_ACTIVITY",
        "VOD_DATA",
        "LANGUAGE",
        "APPEARANCE",
        "SEARCH_HISTORY",
        "SUBTITLE_SETTINGS",
        "PLAYER_SETTINGS",
        "BROWSER_DATA",
        "SECURITY_SETTINGS",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/BackupSection;

.field public static final enum APPEARANCE:Lcom/gunes/tv/BackupSection;

.field public static final enum BROWSER_DATA:Lcom/gunes/tv/BackupSection;

.field public static final enum LANGUAGE:Lcom/gunes/tv/BackupSection;

.field public static final enum LIVE_TV_ACTIVITY:Lcom/gunes/tv/BackupSection;

.field public static final enum LIVE_TV_SOURCES:Lcom/gunes/tv/BackupSection;

.field public static final enum PLAYER_SETTINGS:Lcom/gunes/tv/BackupSection;

.field public static final enum SEARCH_HISTORY:Lcom/gunes/tv/BackupSection;

.field public static final enum SECURITY_SETTINGS:Lcom/gunes/tv/BackupSection;

.field public static final enum SUBTITLE_SETTINGS:Lcom/gunes/tv/BackupSection;

.field public static final enum VOD_DATA:Lcom/gunes/tv/BackupSection;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/BackupSection;
    .locals 10

    sget-object v0, Lcom/gunes/tv/BackupSection;->LIVE_TV_SOURCES:Lcom/gunes/tv/BackupSection;

    sget-object v1, Lcom/gunes/tv/BackupSection;->LIVE_TV_ACTIVITY:Lcom/gunes/tv/BackupSection;

    sget-object v2, Lcom/gunes/tv/BackupSection;->VOD_DATA:Lcom/gunes/tv/BackupSection;

    sget-object v3, Lcom/gunes/tv/BackupSection;->LANGUAGE:Lcom/gunes/tv/BackupSection;

    sget-object v4, Lcom/gunes/tv/BackupSection;->APPEARANCE:Lcom/gunes/tv/BackupSection;

    sget-object v5, Lcom/gunes/tv/BackupSection;->SEARCH_HISTORY:Lcom/gunes/tv/BackupSection;

    sget-object v6, Lcom/gunes/tv/BackupSection;->SUBTITLE_SETTINGS:Lcom/gunes/tv/BackupSection;

    sget-object v7, Lcom/gunes/tv/BackupSection;->PLAYER_SETTINGS:Lcom/gunes/tv/BackupSection;

    sget-object v8, Lcom/gunes/tv/BackupSection;->BROWSER_DATA:Lcom/gunes/tv/BackupSection;

    sget-object v9, Lcom/gunes/tv/BackupSection;->SECURITY_SETTINGS:Lcom/gunes/tv/BackupSection;

    filled-new-array/range {v0 .. v9}, [Lcom/gunes/tv/BackupSection;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 37
    new-instance v0, Lcom/gunes/tv/BackupSection;

    const-string v1, "LIVE_TV_SOURCES"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BackupSection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BackupSection;->LIVE_TV_SOURCES:Lcom/gunes/tv/BackupSection;

    .line 38
    new-instance v0, Lcom/gunes/tv/BackupSection;

    const-string v1, "LIVE_TV_ACTIVITY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BackupSection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BackupSection;->LIVE_TV_ACTIVITY:Lcom/gunes/tv/BackupSection;

    .line 39
    new-instance v0, Lcom/gunes/tv/BackupSection;

    const-string v1, "VOD_DATA"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BackupSection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BackupSection;->VOD_DATA:Lcom/gunes/tv/BackupSection;

    .line 40
    new-instance v0, Lcom/gunes/tv/BackupSection;

    const-string v1, "LANGUAGE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BackupSection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BackupSection;->LANGUAGE:Lcom/gunes/tv/BackupSection;

    .line 41
    new-instance v0, Lcom/gunes/tv/BackupSection;

    const-string v1, "APPEARANCE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BackupSection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BackupSection;->APPEARANCE:Lcom/gunes/tv/BackupSection;

    .line 42
    new-instance v0, Lcom/gunes/tv/BackupSection;

    const-string v1, "SEARCH_HISTORY"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BackupSection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BackupSection;->SEARCH_HISTORY:Lcom/gunes/tv/BackupSection;

    .line 43
    new-instance v0, Lcom/gunes/tv/BackupSection;

    const-string v1, "SUBTITLE_SETTINGS"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BackupSection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BackupSection;->SUBTITLE_SETTINGS:Lcom/gunes/tv/BackupSection;

    .line 44
    new-instance v0, Lcom/gunes/tv/BackupSection;

    const-string v1, "PLAYER_SETTINGS"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BackupSection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BackupSection;->PLAYER_SETTINGS:Lcom/gunes/tv/BackupSection;

    .line 45
    new-instance v0, Lcom/gunes/tv/BackupSection;

    const-string v1, "BROWSER_DATA"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BackupSection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BackupSection;->BROWSER_DATA:Lcom/gunes/tv/BackupSection;

    .line 46
    new-instance v0, Lcom/gunes/tv/BackupSection;

    const-string v1, "SECURITY_SETTINGS"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BackupSection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BackupSection;->SECURITY_SETTINGS:Lcom/gunes/tv/BackupSection;

    invoke-static {}, Lcom/gunes/tv/BackupSection;->$values()[Lcom/gunes/tv/BackupSection;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/BackupSection;->$VALUES:[Lcom/gunes/tv/BackupSection;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/BackupSection;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/BackupSection;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/BackupSection;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/BackupSection;
    .locals 1

    const-class v0, Lcom/gunes/tv/BackupSection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/BackupSection;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/BackupSection;
    .locals 1

    sget-object v0, Lcom/gunes/tv/BackupSection;->$VALUES:[Lcom/gunes/tv/BackupSection;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/BackupSection;

    return-object v0
.end method
