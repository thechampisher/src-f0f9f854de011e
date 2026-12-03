.class public final enum Lcom/gunes/tv/BehindLiveAction;
.super Ljava/lang/Enum;
.source "LiveStreamQualityMonitor.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/BehindLiveAction;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0005\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/gunes/tv/BehindLiveAction;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "SEEK_TO_LIVE_EDGE",
        "TRIGGER_SEVERE_FAILOVER",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/BehindLiveAction;

.field public static final enum SEEK_TO_LIVE_EDGE:Lcom/gunes/tv/BehindLiveAction;

.field public static final enum TRIGGER_SEVERE_FAILOVER:Lcom/gunes/tv/BehindLiveAction;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/BehindLiveAction;
    .locals 2

    sget-object v0, Lcom/gunes/tv/BehindLiveAction;->SEEK_TO_LIVE_EDGE:Lcom/gunes/tv/BehindLiveAction;

    sget-object v1, Lcom/gunes/tv/BehindLiveAction;->TRIGGER_SEVERE_FAILOVER:Lcom/gunes/tv/BehindLiveAction;

    filled-new-array {v0, v1}, [Lcom/gunes/tv/BehindLiveAction;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 14
    new-instance v0, Lcom/gunes/tv/BehindLiveAction;

    const-string v1, "SEEK_TO_LIVE_EDGE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BehindLiveAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BehindLiveAction;->SEEK_TO_LIVE_EDGE:Lcom/gunes/tv/BehindLiveAction;

    .line 15
    new-instance v0, Lcom/gunes/tv/BehindLiveAction;

    const-string v1, "TRIGGER_SEVERE_FAILOVER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/BehindLiveAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/BehindLiveAction;->TRIGGER_SEVERE_FAILOVER:Lcom/gunes/tv/BehindLiveAction;

    invoke-static {}, Lcom/gunes/tv/BehindLiveAction;->$values()[Lcom/gunes/tv/BehindLiveAction;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/BehindLiveAction;->$VALUES:[Lcom/gunes/tv/BehindLiveAction;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/BehindLiveAction;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 13
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/BehindLiveAction;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/BehindLiveAction;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/BehindLiveAction;
    .locals 1

    const-class v0, Lcom/gunes/tv/BehindLiveAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/BehindLiveAction;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/BehindLiveAction;
    .locals 1

    sget-object v0, Lcom/gunes/tv/BehindLiveAction;->$VALUES:[Lcom/gunes/tv/BehindLiveAction;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/BehindLiveAction;

    return-object v0
.end method
