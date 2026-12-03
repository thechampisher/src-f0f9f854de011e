.class public final synthetic Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/MainActivity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/MainActivityAdsKt$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/MainActivity;

    check-cast p1, Lcom/google/android/gms/ads/AdError;

    invoke-static {v0, p1}, Lcom/gunes/tv/MainActivityAdsKt;->$r8$lambda$JHufjZHTGppkgxJ-lfSc6VHgXBk(Lcom/gunes/tv/MainActivity;Lcom/google/android/gms/ads/AdError;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
