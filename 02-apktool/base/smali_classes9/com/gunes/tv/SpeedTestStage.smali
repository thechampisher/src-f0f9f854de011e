.class public final enum Lcom/gunes/tv/SpeedTestStage;
.super Ljava/lang/Enum;
.source "SpeedTestManager.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/SpeedTestStage;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0008\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/gunes/tv/SpeedTestStage;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "IDLE",
        "PING",
        "DOWNLOAD",
        "COMPLETED",
        "ERROR",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/SpeedTestStage;

.field public static final enum COMPLETED:Lcom/gunes/tv/SpeedTestStage;

.field public static final enum DOWNLOAD:Lcom/gunes/tv/SpeedTestStage;

.field public static final enum ERROR:Lcom/gunes/tv/SpeedTestStage;

.field public static final enum IDLE:Lcom/gunes/tv/SpeedTestStage;

.field public static final enum PING:Lcom/gunes/tv/SpeedTestStage;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/SpeedTestStage;
    .locals 5

    sget-object v0, Lcom/gunes/tv/SpeedTestStage;->IDLE:Lcom/gunes/tv/SpeedTestStage;

    sget-object v1, Lcom/gunes/tv/SpeedTestStage;->PING:Lcom/gunes/tv/SpeedTestStage;

    sget-object v2, Lcom/gunes/tv/SpeedTestStage;->DOWNLOAD:Lcom/gunes/tv/SpeedTestStage;

    sget-object v3, Lcom/gunes/tv/SpeedTestStage;->COMPLETED:Lcom/gunes/tv/SpeedTestStage;

    sget-object v4, Lcom/gunes/tv/SpeedTestStage;->ERROR:Lcom/gunes/tv/SpeedTestStage;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/gunes/tv/SpeedTestStage;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 18
    new-instance v0, Lcom/gunes/tv/SpeedTestStage;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/SpeedTestStage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/SpeedTestStage;->IDLE:Lcom/gunes/tv/SpeedTestStage;

    .line 19
    new-instance v0, Lcom/gunes/tv/SpeedTestStage;

    const-string v1, "PING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/SpeedTestStage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/SpeedTestStage;->PING:Lcom/gunes/tv/SpeedTestStage;

    .line 20
    new-instance v0, Lcom/gunes/tv/SpeedTestStage;

    const-string v1, "DOWNLOAD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/SpeedTestStage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/SpeedTestStage;->DOWNLOAD:Lcom/gunes/tv/SpeedTestStage;

    .line 21
    new-instance v0, Lcom/gunes/tv/SpeedTestStage;

    const-string v1, "COMPLETED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/SpeedTestStage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/SpeedTestStage;->COMPLETED:Lcom/gunes/tv/SpeedTestStage;

    .line 22
    new-instance v0, Lcom/gunes/tv/SpeedTestStage;

    const-string v1, "ERROR"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/SpeedTestStage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/SpeedTestStage;->ERROR:Lcom/gunes/tv/SpeedTestStage;

    invoke-static {}, Lcom/gunes/tv/SpeedTestStage;->$values()[Lcom/gunes/tv/SpeedTestStage;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/SpeedTestStage;->$VALUES:[Lcom/gunes/tv/SpeedTestStage;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/SpeedTestStage;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/SpeedTestStage;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/SpeedTestStage;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/SpeedTestStage;
    .locals 1

    const-class v0, Lcom/gunes/tv/SpeedTestStage;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/SpeedTestStage;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/SpeedTestStage;
    .locals 1

    sget-object v0, Lcom/gunes/tv/SpeedTestStage;->$VALUES:[Lcom/gunes/tv/SpeedTestStage;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/SpeedTestStage;

    return-object v0
.end method
