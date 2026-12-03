.class public final synthetic Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function2;Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda3;->f$0:Lkotlin/jvm/functions/Function2;

    iput-object p2, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda3;->f$1:Lorg/mozilla/geckoview/GeckoRuntime;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda3;->f$0:Lkotlin/jvm/functions/Function2;

    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$$ExternalSyntheticLambda3;->f$1:Lorg/mozilla/geckoview/GeckoRuntime;

    check-cast p1, Lorg/mozilla/geckoview/WebExtension;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->$r8$lambda$n-Ht_GKEF1_FwEQTMgq6wrGfmfQ(Lkotlin/jvm/functions/Function2;Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebExtension;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
