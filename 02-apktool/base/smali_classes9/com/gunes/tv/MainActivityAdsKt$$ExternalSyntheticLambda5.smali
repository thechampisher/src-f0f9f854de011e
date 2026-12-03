.class public final synthetic Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda5;->f$0:Lcom/gunes/tv/MainActivity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda5;->f$0:Lcom/gunes/tv/MainActivity;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lcom/gunes/tv/MainActivityAdsKt;->$r8$lambda$_KE7SOxZ3Ze6ufv-VQn7H7WMMYs(Lcom/gunes/tv/MainActivity;ZLjava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
