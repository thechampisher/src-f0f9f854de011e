.class public final synthetic Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/MainActivity;

.field public final synthetic f$1:Landroid/widget/Button;

.field public final synthetic f$2:Landroid/widget/Button;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/MainActivity;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda6;->f$0:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda6;->f$1:Landroid/widget/Button;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda6;->f$2:Landroid/widget/Button;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda6;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda6;->f$0:Lcom/gunes/tv/MainActivity;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda6;->f$1:Landroid/widget/Button;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda6;->f$2:Landroid/widget/Button;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda6;->f$3:Landroid/widget/TextView;

    check-cast p1, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/gunes/tv/MainActivityAdsKt;->$r8$lambda$r6iXLOIv1mO5y2PZxZkXdFyBzkc(Lcom/gunes/tv/MainActivity;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/TextView;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
