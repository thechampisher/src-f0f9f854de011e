.class public final Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;
.super Ljava/lang/Object;
.source "BillingManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/BillingManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SubscriptionPlansInfo"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B/\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J9\u0010\u0014\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u0005H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000bR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\r\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;",
        "",
        "monthlyDetails",
        "Lcom/android/billingclient/api/ProductDetails;",
        "monthlyFormattedPrice",
        "",
        "yearlyDetails",
        "yearlyFormattedPrice",
        "<init>",
        "(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)V",
        "getMonthlyDetails",
        "()Lcom/android/billingclient/api/ProductDetails;",
        "getMonthlyFormattedPrice",
        "()Ljava/lang/String;",
        "getYearlyDetails",
        "getYearlyFormattedPrice",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final monthlyDetails:Lcom/android/billingclient/api/ProductDetails;

.field private final monthlyFormattedPrice:Ljava/lang/String;

.field private final yearlyDetails:Lcom/android/billingclient/api/ProductDetails;

.field private final yearlyFormattedPrice:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyDetails:Lcom/android/billingclient/api/ProductDetails;

    .line 36
    iput-object p2, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyFormattedPrice:Ljava/lang/String;

    .line 37
    iput-object p3, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyDetails:Lcom/android/billingclient/api/ProductDetails;

    .line 38
    iput-object p4, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyFormattedPrice:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyDetails:Lcom/android/billingclient/api/ProductDetails;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyFormattedPrice:Ljava/lang/String;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyDetails:Lcom/android/billingclient/api/ProductDetails;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyFormattedPrice:Ljava/lang/String;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->copy(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/android/billingclient/api/ProductDetails;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyDetails:Lcom/android/billingclient/api/ProductDetails;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyFormattedPrice:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Lcom/android/billingclient/api/ProductDetails;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyDetails:Lcom/android/billingclient/api/ProductDetails;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyFormattedPrice:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;
    .locals 1

    new-instance v0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;-><init>(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;

    iget-object v1, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyDetails:Lcom/android/billingclient/api/ProductDetails;

    iget-object v3, p1, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyDetails:Lcom/android/billingclient/api/ProductDetails;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyFormattedPrice:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyFormattedPrice:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyDetails:Lcom/android/billingclient/api/ProductDetails;

    iget-object v3, p1, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyDetails:Lcom/android/billingclient/api/ProductDetails;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyFormattedPrice:Ljava/lang/String;

    iget-object p1, p1, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyFormattedPrice:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getMonthlyDetails()Lcom/android/billingclient/api/ProductDetails;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyDetails:Lcom/android/billingclient/api/ProductDetails;

    return-object v0
.end method

.method public final getMonthlyFormattedPrice()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyFormattedPrice:Ljava/lang/String;

    return-object v0
.end method

.method public final getYearlyDetails()Lcom/android/billingclient/api/ProductDetails;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyDetails:Lcom/android/billingclient/api/ProductDetails;

    return-object v0
.end method

.method public final getYearlyFormattedPrice()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyFormattedPrice:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyDetails:Lcom/android/billingclient/api/ProductDetails;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/android/billingclient/api/ProductDetails;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyFormattedPrice:Ljava/lang/String;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyDetails:Lcom/android/billingclient/api/ProductDetails;

    if-nez v2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyFormattedPrice:Ljava/lang/String;

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_3
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyDetails:Lcom/android/billingclient/api/ProductDetails;

    iget-object v1, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->monthlyFormattedPrice:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyDetails:Lcom/android/billingclient/api/ProductDetails;

    iget-object v3, p0, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;->yearlyFormattedPrice:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "SubscriptionPlansInfo(monthlyDetails="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", monthlyFormattedPrice="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", yearlyDetails="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", yearlyFormattedPrice="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
