.class public final enum Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;
.super Ljava/lang/Enum;
.source "BrowserAdBlockManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/BrowserAdBlockManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AdBlockLevel"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0011\u0008\u0086\u0081\u0002\u0018\u0000 \u00152\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0015B5\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0001\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000cR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000cj\u0002\u0008\u0012j\u0002\u0008\u0013j\u0002\u0008\u0014\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;",
        "",
        "prefValue",
        "",
        "titleRes",
        "",
        "descRes",
        "title",
        "description",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;Ljava/lang/String;)V",
        "getPrefValue",
        "()Ljava/lang/String;",
        "getTitleRes",
        "()I",
        "getDescRes",
        "getTitle",
        "getDescription",
        "STANDARD",
        "LIGHT",
        "OFF",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

.field public static final Companion:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel$Companion;

.field public static final enum LIGHT:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

.field public static final enum OFF:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

.field public static final enum STANDARD:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;


# instance fields
.field private final descRes:I

.field private final description:Ljava/lang/String;

.field private final prefValue:Ljava/lang/String;

.field private final title:Ljava/lang/String;

.field private final titleRes:I


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;
    .locals 3

    sget-object v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->STANDARD:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    sget-object v1, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->LIGHT:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    sget-object v2, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->OFF:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    filled-new-array {v0, v1, v2}, [Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 10

    .line 19
    new-instance v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    .line 21
    sget v4, Lcom/gunes/tv/R$string;->ui_browser_adblock_standard:I

    .line 22
    sget v5, Lcom/gunes/tv/R$string;->ui_browser_adblock_standard_desc:I

    .line 23
    const-string/jumbo v6, "\ud83d\udee1\ufe0f Standart Koruma (\u00d6nerilen)"

    .line 24
    const-string v7, "Zararl\u0131 reklam a\u011flar\u0131n\u0131, sahte butonlar\u0131 ve a\u00e7\u0131l\u0131r pencereleri engeller."

    .line 19
    const-string v1, "STANDARD"

    const/4 v2, 0x0

    const-string/jumbo v3, "standard"

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;-><init>(Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->STANDARD:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    .line 26
    new-instance v1, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    .line 28
    sget v5, Lcom/gunes/tv/R$string;->ui_browser_adblock_light:I

    .line 29
    sget v6, Lcom/gunes/tv/R$string;->ui_browser_adblock_light_desc:I

    .line 30
    const-string/jumbo v7, "\ud83d\udfe1 Esnek Koruma (Video Dostu)"

    .line 31
    const-string v8, "Yaln\u0131zca yeni sekme ve a\u00e7\u0131l\u0131r pencereleri engeller; video oynat\u0131c\u0131 scriptlerine izin verir."

    .line 26
    const-string v2, "LIGHT"

    const/4 v3, 0x1

    const-string v4, "light"

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;-><init>(Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->LIGHT:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    .line 33
    new-instance v2, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    .line 35
    sget v6, Lcom/gunes/tv/R$string;->ui_browser_adblock_off:I

    .line 36
    sget v7, Lcom/gunes/tv/R$string;->ui_browser_adblock_off_desc:I

    .line 37
    const-string/jumbo v8, "\ud83d\udeab Korumay\u0131 Kapat"

    .line 38
    const-string v9, "T\u00fcm reklam ve pop-up korumas\u0131n\u0131 kapat\u0131r. Sayfa orijinal haliyle y\u00fcklenir."

    .line 33
    const-string v3, "OFF"

    const/4 v4, 0x2

    const-string v5, "off"

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;-><init>(Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->OFF:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    invoke-static {}, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->$values()[Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->$VALUES:[Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->Companion:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 13
    iput-object p3, p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->prefValue:Ljava/lang/String;

    .line 14
    iput p4, p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->titleRes:I

    .line 15
    iput p5, p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->descRes:I

    .line 16
    iput-object p6, p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->title:Ljava/lang/String;

    .line 17
    iput-object p7, p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->description:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;
    .locals 1

    const-class v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;
    .locals 1

    sget-object v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->$VALUES:[Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    return-object v0
.end method


# virtual methods
.method public final getDescRes()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->descRes:I

    return v0
.end method

.method public final getDescription()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getPrefValue()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->prefValue:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitleRes()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->titleRes:I

    return v0
.end method
