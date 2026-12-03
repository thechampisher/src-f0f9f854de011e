.class public final enum Lcom/gunes/tv/InterstitialPipReadiness;
.super Ljava/lang/Enum;
.source "MainActivityPictureInPicture.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/InterstitialPipReadiness;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0006\u0008\u0080\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/gunes/tv/InterstitialPipReadiness;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "READY",
        "WAITING_FOR_PLAYER",
        "INELIGIBLE",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/InterstitialPipReadiness;

.field public static final enum INELIGIBLE:Lcom/gunes/tv/InterstitialPipReadiness;

.field public static final enum READY:Lcom/gunes/tv/InterstitialPipReadiness;

.field public static final enum WAITING_FOR_PLAYER:Lcom/gunes/tv/InterstitialPipReadiness;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/InterstitialPipReadiness;
    .locals 3

    sget-object v0, Lcom/gunes/tv/InterstitialPipReadiness;->READY:Lcom/gunes/tv/InterstitialPipReadiness;

    sget-object v1, Lcom/gunes/tv/InterstitialPipReadiness;->WAITING_FOR_PLAYER:Lcom/gunes/tv/InterstitialPipReadiness;

    sget-object v2, Lcom/gunes/tv/InterstitialPipReadiness;->INELIGIBLE:Lcom/gunes/tv/InterstitialPipReadiness;

    filled-new-array {v0, v1, v2}, [Lcom/gunes/tv/InterstitialPipReadiness;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 22
    new-instance v0, Lcom/gunes/tv/InterstitialPipReadiness;

    const-string v1, "READY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/InterstitialPipReadiness;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/InterstitialPipReadiness;->READY:Lcom/gunes/tv/InterstitialPipReadiness;

    .line 23
    new-instance v0, Lcom/gunes/tv/InterstitialPipReadiness;

    const-string v1, "WAITING_FOR_PLAYER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/InterstitialPipReadiness;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/InterstitialPipReadiness;->WAITING_FOR_PLAYER:Lcom/gunes/tv/InterstitialPipReadiness;

    .line 24
    new-instance v0, Lcom/gunes/tv/InterstitialPipReadiness;

    const-string v1, "INELIGIBLE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/InterstitialPipReadiness;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/InterstitialPipReadiness;->INELIGIBLE:Lcom/gunes/tv/InterstitialPipReadiness;

    invoke-static {}, Lcom/gunes/tv/InterstitialPipReadiness;->$values()[Lcom/gunes/tv/InterstitialPipReadiness;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/InterstitialPipReadiness;->$VALUES:[Lcom/gunes/tv/InterstitialPipReadiness;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/InterstitialPipReadiness;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/InterstitialPipReadiness;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/InterstitialPipReadiness;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/InterstitialPipReadiness;
    .locals 1

    const-class v0, Lcom/gunes/tv/InterstitialPipReadiness;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/InterstitialPipReadiness;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/InterstitialPipReadiness;
    .locals 1

    sget-object v0, Lcom/gunes/tv/InterstitialPipReadiness;->$VALUES:[Lcom/gunes/tv/InterstitialPipReadiness;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/InterstitialPipReadiness;

    return-object v0
.end method
