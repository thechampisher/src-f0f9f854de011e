.class public final synthetic Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    iput-object p2, p0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda1;->f$1:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/BillingManager$SubscriptionPlan;

    iget-object v1, p0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda1;->f$1:Lkotlin/jvm/functions/Function1;

    check-cast p1, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/BillingManager;->$r8$lambda$ieRZ6aqwRvekK2M3-UdviEtHSug(Lcom/gunes/tv/BillingManager$SubscriptionPlan;Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
