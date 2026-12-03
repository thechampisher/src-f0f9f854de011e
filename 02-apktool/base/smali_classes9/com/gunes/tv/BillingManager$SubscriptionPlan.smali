.class public final enum Lcom/gunes/tv/BillingManager$SubscriptionPlan;
.super Ljava/lang/Enum;
.source "BillingManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/BillingManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SubscriptionPlan"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/BillingManager$SubscriptionPlan;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0007\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\t\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/gunes/tv/BillingManager$SubscriptionPlan;",
        "",
        "productId",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;)V",
        "getProductId",
        "()Ljava/lang/String;",
        "MONTHLY",
        "YEARLY",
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

.field private static final synthetic $VALUES:[Lcom/gunes/tv/BillingManager$SubscriptionPlan;

.field public static final enum MONTHLY:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

.field public static final enum YEARLY:Lcom/gunes/tv/BillingManager$SubscriptionPlan;


# instance fields
.field private final productId:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/BillingManager$SubscriptionPlan;
    .locals 2

    sget-object v0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->MONTHLY:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    sget-object v1, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->YEARLY:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    filled-new-array {v0, v1}, [Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 30
    new-instance v0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    const/4 v1, 0x0

    const-string/jumbo v2, "sub_remove_ads_monthly"

    const-string v3, "MONTHLY"

    invoke-direct {v0, v3, v1, v2}, Lcom/gunes/tv/BillingManager$SubscriptionPlan;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->MONTHLY:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    .line 31
    new-instance v0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    const/4 v1, 0x1

    const-string/jumbo v2, "sub_remove_ads_yearly"

    const-string v3, "YEARLY"

    invoke-direct {v0, v3, v1, v2}, Lcom/gunes/tv/BillingManager$SubscriptionPlan;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->YEARLY:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    invoke-static {}, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->$values()[Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->$VALUES:[Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->productId:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/BillingManager$SubscriptionPlan;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/BillingManager$SubscriptionPlan;
    .locals 1

    const-class v0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/BillingManager$SubscriptionPlan;
    .locals 1

    sget-object v0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->$VALUES:[Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    return-object v0
.end method


# virtual methods
.method public final getProductId()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlan;->productId:Ljava/lang/String;

    return-object v0
.end method
