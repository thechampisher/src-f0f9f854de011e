.class public final enum Lcom/gunes/tv/TransferredFileType;
.super Ljava/lang/Enum;
.source "WifiTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/TransferredFileType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\r\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\r\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/gunes/tv/TransferredFileType;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "BACKUP",
        "M3U_PLAYLIST",
        "JSON_PLAYLIST",
        "URL_LINK",
        "APK",
        "IMAGE",
        "VIDEO",
        "AUDIO",
        "DOCUMENT",
        "UNKNOWN",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/TransferredFileType;

.field public static final enum APK:Lcom/gunes/tv/TransferredFileType;

.field public static final enum AUDIO:Lcom/gunes/tv/TransferredFileType;

.field public static final enum BACKUP:Lcom/gunes/tv/TransferredFileType;

.field public static final enum DOCUMENT:Lcom/gunes/tv/TransferredFileType;

.field public static final enum IMAGE:Lcom/gunes/tv/TransferredFileType;

.field public static final enum JSON_PLAYLIST:Lcom/gunes/tv/TransferredFileType;

.field public static final enum M3U_PLAYLIST:Lcom/gunes/tv/TransferredFileType;

.field public static final enum UNKNOWN:Lcom/gunes/tv/TransferredFileType;

.field public static final enum URL_LINK:Lcom/gunes/tv/TransferredFileType;

.field public static final enum VIDEO:Lcom/gunes/tv/TransferredFileType;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/TransferredFileType;
    .locals 10

    sget-object v0, Lcom/gunes/tv/TransferredFileType;->BACKUP:Lcom/gunes/tv/TransferredFileType;

    sget-object v1, Lcom/gunes/tv/TransferredFileType;->M3U_PLAYLIST:Lcom/gunes/tv/TransferredFileType;

    sget-object v2, Lcom/gunes/tv/TransferredFileType;->JSON_PLAYLIST:Lcom/gunes/tv/TransferredFileType;

    sget-object v3, Lcom/gunes/tv/TransferredFileType;->URL_LINK:Lcom/gunes/tv/TransferredFileType;

    sget-object v4, Lcom/gunes/tv/TransferredFileType;->APK:Lcom/gunes/tv/TransferredFileType;

    sget-object v5, Lcom/gunes/tv/TransferredFileType;->IMAGE:Lcom/gunes/tv/TransferredFileType;

    sget-object v6, Lcom/gunes/tv/TransferredFileType;->VIDEO:Lcom/gunes/tv/TransferredFileType;

    sget-object v7, Lcom/gunes/tv/TransferredFileType;->AUDIO:Lcom/gunes/tv/TransferredFileType;

    sget-object v8, Lcom/gunes/tv/TransferredFileType;->DOCUMENT:Lcom/gunes/tv/TransferredFileType;

    sget-object v9, Lcom/gunes/tv/TransferredFileType;->UNKNOWN:Lcom/gunes/tv/TransferredFileType;

    filled-new-array/range {v0 .. v9}, [Lcom/gunes/tv/TransferredFileType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 31
    new-instance v0, Lcom/gunes/tv/TransferredFileType;

    const-string v1, "BACKUP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/TransferredFileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->BACKUP:Lcom/gunes/tv/TransferredFileType;

    .line 32
    new-instance v0, Lcom/gunes/tv/TransferredFileType;

    const-string v1, "M3U_PLAYLIST"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/TransferredFileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->M3U_PLAYLIST:Lcom/gunes/tv/TransferredFileType;

    .line 33
    new-instance v0, Lcom/gunes/tv/TransferredFileType;

    const-string v1, "JSON_PLAYLIST"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/TransferredFileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->JSON_PLAYLIST:Lcom/gunes/tv/TransferredFileType;

    .line 34
    new-instance v0, Lcom/gunes/tv/TransferredFileType;

    const-string v1, "URL_LINK"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/TransferredFileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->URL_LINK:Lcom/gunes/tv/TransferredFileType;

    .line 35
    new-instance v0, Lcom/gunes/tv/TransferredFileType;

    const-string v1, "APK"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/TransferredFileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->APK:Lcom/gunes/tv/TransferredFileType;

    .line 36
    new-instance v0, Lcom/gunes/tv/TransferredFileType;

    const-string v1, "IMAGE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/TransferredFileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->IMAGE:Lcom/gunes/tv/TransferredFileType;

    .line 37
    new-instance v0, Lcom/gunes/tv/TransferredFileType;

    const-string v1, "VIDEO"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/TransferredFileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->VIDEO:Lcom/gunes/tv/TransferredFileType;

    .line 38
    new-instance v0, Lcom/gunes/tv/TransferredFileType;

    const-string v1, "AUDIO"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/TransferredFileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->AUDIO:Lcom/gunes/tv/TransferredFileType;

    .line 39
    new-instance v0, Lcom/gunes/tv/TransferredFileType;

    const-string v1, "DOCUMENT"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/TransferredFileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->DOCUMENT:Lcom/gunes/tv/TransferredFileType;

    .line 40
    new-instance v0, Lcom/gunes/tv/TransferredFileType;

    const-string v1, "UNKNOWN"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/TransferredFileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->UNKNOWN:Lcom/gunes/tv/TransferredFileType;

    invoke-static {}, Lcom/gunes/tv/TransferredFileType;->$values()[Lcom/gunes/tv/TransferredFileType;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->$VALUES:[Lcom/gunes/tv/TransferredFileType;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/TransferredFileType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/TransferredFileType;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/TransferredFileType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/TransferredFileType;
    .locals 1

    const-class v0, Lcom/gunes/tv/TransferredFileType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/TransferredFileType;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/TransferredFileType;
    .locals 1

    sget-object v0, Lcom/gunes/tv/TransferredFileType;->$VALUES:[Lcom/gunes/tv/TransferredFileType;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/TransferredFileType;

    return-object v0
.end method
