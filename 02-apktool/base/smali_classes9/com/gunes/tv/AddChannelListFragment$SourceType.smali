.class public final enum Lcom/gunes/tv/AddChannelListFragment$SourceType;
.super Ljava/lang/Enum;
.source "AddChannelListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/AddChannelListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SourceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/AddChannelListFragment$SourceType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\t\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\t\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/gunes/tv/AddChannelListFragment$SourceType;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "XTREAM",
        "M3U",
        "MAC",
        "MEDIAHUB",
        "BULK",
        "DIRECT",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/AddChannelListFragment$SourceType;

.field public static final enum BULK:Lcom/gunes/tv/AddChannelListFragment$SourceType;

.field public static final enum DIRECT:Lcom/gunes/tv/AddChannelListFragment$SourceType;

.field public static final enum M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

.field public static final enum MAC:Lcom/gunes/tv/AddChannelListFragment$SourceType;

.field public static final enum MEDIAHUB:Lcom/gunes/tv/AddChannelListFragment$SourceType;

.field public static final enum XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/AddChannelListFragment$SourceType;
    .locals 6

    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v1, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v2, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MAC:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v3, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v4, Lcom/gunes/tv/AddChannelListFragment$SourceType;->BULK:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    sget-object v5, Lcom/gunes/tv/AddChannelListFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    filled-new-array/range {v0 .. v5}, [Lcom/gunes/tv/AddChannelListFragment$SourceType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 47
    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const-string v1, "XTREAM"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/AddChannelListFragment$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const-string v1, "M3U"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/AddChannelListFragment$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->M3U:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const-string v1, "MAC"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/AddChannelListFragment$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MAC:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const-string v1, "MEDIAHUB"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/AddChannelListFragment$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const-string v1, "BULK"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/AddChannelListFragment$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->BULK:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    new-instance v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;

    const-string v1, "DIRECT"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/AddChannelListFragment$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->DIRECT:Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {}, Lcom/gunes/tv/AddChannelListFragment$SourceType;->$values()[Lcom/gunes/tv/AddChannelListFragment$SourceType;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->$VALUES:[Lcom/gunes/tv/AddChannelListFragment$SourceType;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/AddChannelListFragment$SourceType;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/AddChannelListFragment$SourceType;
    .locals 1

    const-class v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/AddChannelListFragment$SourceType;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/AddChannelListFragment$SourceType;
    .locals 1

    sget-object v0, Lcom/gunes/tv/AddChannelListFragment$SourceType;->$VALUES:[Lcom/gunes/tv/AddChannelListFragment$SourceType;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/AddChannelListFragment$SourceType;

    return-object v0
.end method
