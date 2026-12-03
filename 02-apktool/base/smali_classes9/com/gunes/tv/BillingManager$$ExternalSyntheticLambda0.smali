.class public final synthetic Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$1:Lcom/gunes/tv/BillingManager;

.field public final synthetic f$2:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/BillingManager;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function2;

    iput-object p2, p0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/BillingManager;

    iput-object p3, p0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function2;

    iget-object v1, p0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/BillingManager;

    iget-object v2, p0, Lcom/gunes/tv/BillingManager$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    check-cast p1, Lcom/android/billingclient/api/ProductDetails;

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/BillingManager;->$r8$lambda$3nXJ5DUqyiI-eC6PO_VXlOCfxrY(Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/BillingManager;Landroid/app/Activity;Lcom/android/billingclient/api/ProductDetails;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
