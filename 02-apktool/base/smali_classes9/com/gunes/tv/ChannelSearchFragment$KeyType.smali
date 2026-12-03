.class public final enum Lcom/gunes/tv/ChannelSearchFragment$KeyType;
.super Ljava/lang/Enum;
.source "ChannelSearchFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/ChannelSearchFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "KeyType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/ChannelSearchFragment$KeyType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\n\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\n\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelSearchFragment$KeyType;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "CHAR",
        "SPACE",
        "BACKSPACE",
        "CLEAR",
        "MODE_SWITCH",
        "VOICE",
        "SPACER",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/ChannelSearchFragment$KeyType;

.field public static final enum BACKSPACE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

.field public static final enum CHAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

.field public static final enum CLEAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

.field public static final enum MODE_SWITCH:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

.field public static final enum SPACE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

.field public static final enum SPACER:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

.field public static final enum VOICE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/ChannelSearchFragment$KeyType;
    .locals 7

    sget-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    sget-object v1, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    sget-object v2, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->BACKSPACE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    sget-object v3, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CLEAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    sget-object v4, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->MODE_SWITCH:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    sget-object v5, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->VOICE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    sget-object v6, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    filled-new-array/range {v0 .. v6}, [Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 101
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const-string v1, "CHAR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelSearchFragment$KeyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CHAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const-string v1, "SPACE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelSearchFragment$KeyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const-string v1, "BACKSPACE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelSearchFragment$KeyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->BACKSPACE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const-string v1, "CLEAR"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelSearchFragment$KeyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->CLEAR:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const-string v1, "MODE_SWITCH"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelSearchFragment$KeyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->MODE_SWITCH:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const-string v1, "VOICE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelSearchFragment$KeyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->VOICE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    const-string v1, "SPACER"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelSearchFragment$KeyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACER:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    invoke-static {}, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->$values()[Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->$VALUES:[Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 101
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/ChannelSearchFragment$KeyType;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/ChannelSearchFragment$KeyType;
    .locals 1

    const-class v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/ChannelSearchFragment$KeyType;
    .locals 1

    sget-object v0, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->$VALUES:[Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    return-object v0
.end method
