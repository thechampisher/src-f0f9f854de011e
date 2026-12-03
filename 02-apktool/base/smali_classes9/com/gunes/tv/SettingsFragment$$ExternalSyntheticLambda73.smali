.class public final synthetic Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/SettingsFragment;

.field public final synthetic f$1:Landroid/widget/Button;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/Button;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Ljava/lang/String;Landroid/widget/Button;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;->f$0:Lcom/gunes/tv/SettingsFragment;

    iput-object p2, p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;->f$1:Landroid/widget/Button;

    iput-object p3, p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;->f$3:Landroid/widget/Button;

    iput-object p5, p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;->f$0:Lcom/gunes/tv/SettingsFragment;

    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;->f$1:Landroid/widget/Button;

    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;->f$3:Landroid/widget/Button;

    iget-object v4, p0, Lcom/gunes/tv/SettingsFragment$$ExternalSyntheticLambda73;->f$4:Ljava/lang/String;

    move-object v5, p1

    check-cast v5, Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/SettingsFragment;->$r8$lambda$L1ftIehm4HcGFwhRwe2nhnhaRZw(Lcom/gunes/tv/SettingsFragment;Landroid/widget/Button;Ljava/lang/String;Landroid/widget/Button;Ljava/lang/String;Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
