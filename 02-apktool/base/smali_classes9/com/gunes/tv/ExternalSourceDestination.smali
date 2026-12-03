.class final enum Lcom/gunes/tv/ExternalSourceDestination;
.super Ljava/lang/Enum;
.source "MainActivityDeepLink.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/ExternalSourceDestination;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000c\u0008\u0082\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B#\u0008\u0002\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/gunes/tv/ExternalSourceDestination;",
        "",
        "providerSource",
        "",
        "navItemId",
        "",
        "labelRes",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;II)V",
        "getProviderSource",
        "()Ljava/lang/String;",
        "getNavItemId",
        "()I",
        "getLabelRes",
        "LIVE_TV",
        "RADIO",
        "MOVIES",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/ExternalSourceDestination;

.field public static final enum LIVE_TV:Lcom/gunes/tv/ExternalSourceDestination;

.field public static final enum MOVIES:Lcom/gunes/tv/ExternalSourceDestination;

.field public static final enum RADIO:Lcom/gunes/tv/ExternalSourceDestination;


# instance fields
.field private final labelRes:I

.field private final navItemId:I

.field private final providerSource:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/ExternalSourceDestination;
    .locals 3

    sget-object v0, Lcom/gunes/tv/ExternalSourceDestination;->LIVE_TV:Lcom/gunes/tv/ExternalSourceDestination;

    sget-object v1, Lcom/gunes/tv/ExternalSourceDestination;->RADIO:Lcom/gunes/tv/ExternalSourceDestination;

    sget-object v2, Lcom/gunes/tv/ExternalSourceDestination;->MOVIES:Lcom/gunes/tv/ExternalSourceDestination;

    filled-new-array {v0, v1, v2}, [Lcom/gunes/tv/ExternalSourceDestination;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 8

    .line 34
    new-instance v0, Lcom/gunes/tv/ExternalSourceDestination;

    sget v4, Lcom/gunes/tv/R$id;->nav_live_tv:I

    sget v5, Lcom/gunes/tv/R$string;->ui_canl_tv:I

    const-string v1, "LIVE_TV"

    const/4 v2, 0x0

    const-string v3, "TV"

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/ExternalSourceDestination;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/gunes/tv/ExternalSourceDestination;->LIVE_TV:Lcom/gunes/tv/ExternalSourceDestination;

    .line 35
    new-instance v1, Lcom/gunes/tv/ExternalSourceDestination;

    sget v5, Lcom/gunes/tv/R$id;->nav_radio:I

    sget v6, Lcom/gunes/tv/R$string;->ui_radyo:I

    const-string v2, "RADIO"

    const/4 v3, 0x1

    const-string v4, "Radio"

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/ExternalSourceDestination;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v1, Lcom/gunes/tv/ExternalSourceDestination;->RADIO:Lcom/gunes/tv/ExternalSourceDestination;

    .line 36
    new-instance v2, Lcom/gunes/tv/ExternalSourceDestination;

    sget v6, Lcom/gunes/tv/R$id;->nav_movies_series:I

    sget v7, Lcom/gunes/tv/R$string;->ui_dizi_film:I

    const-string v3, "MOVIES"

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/ExternalSourceDestination;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v2, Lcom/gunes/tv/ExternalSourceDestination;->MOVIES:Lcom/gunes/tv/ExternalSourceDestination;

    invoke-static {}, Lcom/gunes/tv/ExternalSourceDestination;->$values()[Lcom/gunes/tv/ExternalSourceDestination;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ExternalSourceDestination;->$VALUES:[Lcom/gunes/tv/ExternalSourceDestination;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ExternalSourceDestination;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 30
    iput-object p3, p0, Lcom/gunes/tv/ExternalSourceDestination;->providerSource:Ljava/lang/String;

    .line 31
    iput p4, p0, Lcom/gunes/tv/ExternalSourceDestination;->navItemId:I

    .line 32
    iput p5, p0, Lcom/gunes/tv/ExternalSourceDestination;->labelRes:I

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/ExternalSourceDestination;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/ExternalSourceDestination;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/ExternalSourceDestination;
    .locals 1

    const-class v0, Lcom/gunes/tv/ExternalSourceDestination;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/ExternalSourceDestination;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/ExternalSourceDestination;
    .locals 1

    sget-object v0, Lcom/gunes/tv/ExternalSourceDestination;->$VALUES:[Lcom/gunes/tv/ExternalSourceDestination;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/ExternalSourceDestination;

    return-object v0
.end method


# virtual methods
.method public final getLabelRes()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/gunes/tv/ExternalSourceDestination;->labelRes:I

    return v0
.end method

.method public final getNavItemId()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/gunes/tv/ExternalSourceDestination;->navItemId:I

    return v0
.end method

.method public final getProviderSource()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/gunes/tv/ExternalSourceDestination;->providerSource:Ljava/lang/String;

    return-object v0
.end method
