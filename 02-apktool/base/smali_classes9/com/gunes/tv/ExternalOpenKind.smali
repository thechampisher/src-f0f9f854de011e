.class final enum Lcom/gunes/tv/ExternalOpenKind;
.super Ljava/lang/Enum;
.source "MainActivityDeepLink.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/ExternalOpenKind;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0008\u0008\u0082\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/gunes/tv/ExternalOpenKind;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "VIDEO",
        "M3U",
        "JSON",
        "BACKUP",
        "UNSUPPORTED",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/ExternalOpenKind;

.field public static final enum BACKUP:Lcom/gunes/tv/ExternalOpenKind;

.field public static final enum JSON:Lcom/gunes/tv/ExternalOpenKind;

.field public static final enum M3U:Lcom/gunes/tv/ExternalOpenKind;

.field public static final enum UNSUPPORTED:Lcom/gunes/tv/ExternalOpenKind;

.field public static final enum VIDEO:Lcom/gunes/tv/ExternalOpenKind;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/ExternalOpenKind;
    .locals 5

    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->VIDEO:Lcom/gunes/tv/ExternalOpenKind;

    sget-object v1, Lcom/gunes/tv/ExternalOpenKind;->M3U:Lcom/gunes/tv/ExternalOpenKind;

    sget-object v2, Lcom/gunes/tv/ExternalOpenKind;->JSON:Lcom/gunes/tv/ExternalOpenKind;

    sget-object v3, Lcom/gunes/tv/ExternalOpenKind;->BACKUP:Lcom/gunes/tv/ExternalOpenKind;

    sget-object v4, Lcom/gunes/tv/ExternalOpenKind;->UNSUPPORTED:Lcom/gunes/tv/ExternalOpenKind;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/gunes/tv/ExternalOpenKind;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 22
    new-instance v0, Lcom/gunes/tv/ExternalOpenKind;

    const-string v1, "VIDEO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ExternalOpenKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ExternalOpenKind;->VIDEO:Lcom/gunes/tv/ExternalOpenKind;

    .line 23
    new-instance v0, Lcom/gunes/tv/ExternalOpenKind;

    const-string v1, "M3U"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ExternalOpenKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ExternalOpenKind;->M3U:Lcom/gunes/tv/ExternalOpenKind;

    .line 24
    new-instance v0, Lcom/gunes/tv/ExternalOpenKind;

    const-string v1, "JSON"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ExternalOpenKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ExternalOpenKind;->JSON:Lcom/gunes/tv/ExternalOpenKind;

    .line 25
    new-instance v0, Lcom/gunes/tv/ExternalOpenKind;

    const-string v1, "BACKUP"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ExternalOpenKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ExternalOpenKind;->BACKUP:Lcom/gunes/tv/ExternalOpenKind;

    .line 26
    new-instance v0, Lcom/gunes/tv/ExternalOpenKind;

    const-string v1, "UNSUPPORTED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ExternalOpenKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ExternalOpenKind;->UNSUPPORTED:Lcom/gunes/tv/ExternalOpenKind;

    invoke-static {}, Lcom/gunes/tv/ExternalOpenKind;->$values()[Lcom/gunes/tv/ExternalOpenKind;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ExternalOpenKind;->$VALUES:[Lcom/gunes/tv/ExternalOpenKind;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ExternalOpenKind;->$ENTRIES:Lkotlin/enums/EnumEntries;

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
            "Lcom/gunes/tv/ExternalOpenKind;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/ExternalOpenKind;
    .locals 1

    const-class v0, Lcom/gunes/tv/ExternalOpenKind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/ExternalOpenKind;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/ExternalOpenKind;
    .locals 1

    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->$VALUES:[Lcom/gunes/tv/ExternalOpenKind;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/ExternalOpenKind;

    return-object v0
.end method
