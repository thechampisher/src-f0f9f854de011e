.class public final enum Lcom/gunes/tv/RadioAnimation;
.super Ljava/lang/Enum;
.source "PlayerFragment.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/RadioAnimation;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0008\r\u0008\u0087\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u001f\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010j\u0002\u0008\u0011\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/gunes/tv/RadioAnimation;",
        "",
        "titleRes",
        "",
        "resourceIds",
        "",
        "<init>",
        "(Ljava/lang/String;IILjava/util/List;)V",
        "getTitleRes",
        "()I",
        "getResourceIds",
        "()Ljava/util/List;",
        "SHUFFLE",
        "SOUNDWAVE_1",
        "SOUNDWAVE_2",
        "SOUNDWAVE_3",
        "SOUNDWAVE_4",
        "SOM\u0130NE",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/RadioAnimation;

.field public static final enum SHUFFLE:Lcom/gunes/tv/RadioAnimation;

.field public static final enum SOMİNE:Lcom/gunes/tv/RadioAnimation;

.field public static final enum SOUNDWAVE_1:Lcom/gunes/tv/RadioAnimation;

.field public static final enum SOUNDWAVE_2:Lcom/gunes/tv/RadioAnimation;

.field public static final enum SOUNDWAVE_3:Lcom/gunes/tv/RadioAnimation;

.field public static final enum SOUNDWAVE_4:Lcom/gunes/tv/RadioAnimation;


# instance fields
.field private final resourceIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final titleRes:I


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/RadioAnimation;
    .locals 6

    sget-object v0, Lcom/gunes/tv/RadioAnimation;->SHUFFLE:Lcom/gunes/tv/RadioAnimation;

    sget-object v1, Lcom/gunes/tv/RadioAnimation;->SOUNDWAVE_1:Lcom/gunes/tv/RadioAnimation;

    sget-object v2, Lcom/gunes/tv/RadioAnimation;->SOUNDWAVE_2:Lcom/gunes/tv/RadioAnimation;

    sget-object v3, Lcom/gunes/tv/RadioAnimation;->SOUNDWAVE_3:Lcom/gunes/tv/RadioAnimation;

    sget-object v4, Lcom/gunes/tv/RadioAnimation;->SOUNDWAVE_4:Lcom/gunes/tv/RadioAnimation;

    sget-object v5, Lcom/gunes/tv/RadioAnimation;->SOMİNE:Lcom/gunes/tv/RadioAnimation;

    filled-new-array/range {v0 .. v5}, [Lcom/gunes/tv/RadioAnimation;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 133
    new-instance v0, Lcom/gunes/tv/RadioAnimation;

    sget v1, Lcom/gunes/tv/R$string;->anim_shuffle:I

    sget v2, Lcom/gunes/tv/R$raw;->soundwave1:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget v3, Lcom/gunes/tv/R$raw;->soundwave2:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/gunes/tv/R$raw;->soundwave3:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget v5, Lcom/gunes/tv/R$raw;->soundwave4:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "SHUFFLE"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/RadioAnimation;-><init>(Ljava/lang/String;IILjava/util/List;)V

    sput-object v0, Lcom/gunes/tv/RadioAnimation;->SHUFFLE:Lcom/gunes/tv/RadioAnimation;

    .line 135
    new-instance v0, Lcom/gunes/tv/RadioAnimation;

    sget v1, Lcom/gunes/tv/R$string;->anim_soundwave1:I

    sget v2, Lcom/gunes/tv/R$raw;->soundwave1:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "SOUNDWAVE_1"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/RadioAnimation;-><init>(Ljava/lang/String;IILjava/util/List;)V

    sput-object v0, Lcom/gunes/tv/RadioAnimation;->SOUNDWAVE_1:Lcom/gunes/tv/RadioAnimation;

    .line 137
    new-instance v0, Lcom/gunes/tv/RadioAnimation;

    sget v1, Lcom/gunes/tv/R$string;->anim_soundwave2:I

    sget v2, Lcom/gunes/tv/R$raw;->soundwave2:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "SOUNDWAVE_2"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/RadioAnimation;-><init>(Ljava/lang/String;IILjava/util/List;)V

    sput-object v0, Lcom/gunes/tv/RadioAnimation;->SOUNDWAVE_2:Lcom/gunes/tv/RadioAnimation;

    .line 139
    new-instance v0, Lcom/gunes/tv/RadioAnimation;

    sget v1, Lcom/gunes/tv/R$string;->anim_soundwave3:I

    sget v2, Lcom/gunes/tv/R$raw;->soundwave3:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "SOUNDWAVE_3"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/RadioAnimation;-><init>(Ljava/lang/String;IILjava/util/List;)V

    sput-object v0, Lcom/gunes/tv/RadioAnimation;->SOUNDWAVE_3:Lcom/gunes/tv/RadioAnimation;

    .line 141
    new-instance v0, Lcom/gunes/tv/RadioAnimation;

    sget v1, Lcom/gunes/tv/R$string;->anim_soundwave4:I

    sget v2, Lcom/gunes/tv/R$raw;->soundwave4:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "SOUNDWAVE_4"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/RadioAnimation;-><init>(Ljava/lang/String;IILjava/util/List;)V

    sput-object v0, Lcom/gunes/tv/RadioAnimation;->SOUNDWAVE_4:Lcom/gunes/tv/RadioAnimation;

    .line 143
    new-instance v0, Lcom/gunes/tv/RadioAnimation;

    sget v1, Lcom/gunes/tv/R$string;->anim_somine:I

    sget v2, Lcom/gunes/tv/R$raw;->somine:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "SOM\u0130NE"

    const/4 v4, 0x5

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/RadioAnimation;-><init>(Ljava/lang/String;IILjava/util/List;)V

    sput-object v0, Lcom/gunes/tv/RadioAnimation;->SOMİNE:Lcom/gunes/tv/RadioAnimation;

    invoke-static {}, Lcom/gunes/tv/RadioAnimation;->$values()[Lcom/gunes/tv/RadioAnimation;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/RadioAnimation;->$VALUES:[Lcom/gunes/tv/RadioAnimation;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/RadioAnimation;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 129
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 131
    iput p3, p0, Lcom/gunes/tv/RadioAnimation;->titleRes:I

    iput-object p4, p0, Lcom/gunes/tv/RadioAnimation;->resourceIds:Ljava/util/List;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/RadioAnimation;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/RadioAnimation;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/RadioAnimation;
    .locals 1

    const-class v0, Lcom/gunes/tv/RadioAnimation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/RadioAnimation;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/RadioAnimation;
    .locals 1

    sget-object v0, Lcom/gunes/tv/RadioAnimation;->$VALUES:[Lcom/gunes/tv/RadioAnimation;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/RadioAnimation;

    return-object v0
.end method


# virtual methods
.method public final getResourceIds()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcom/gunes/tv/RadioAnimation;->resourceIds:Ljava/util/List;

    return-object v0
.end method

.method public final getTitleRes()I
    .locals 1

    .line 131
    iget v0, p0, Lcom/gunes/tv/RadioAnimation;->titleRes:I

    return v0
.end method
