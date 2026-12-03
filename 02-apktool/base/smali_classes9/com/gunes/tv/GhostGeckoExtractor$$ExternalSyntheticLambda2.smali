.class public final synthetic Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/GhostGeckoExtractor;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/util/Map;

.field public final synthetic f$4:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/GhostGeckoExtractor;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/GhostGeckoExtractor;

    iput-object p2, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;->f$1:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;->f$3:Ljava/util/Map;

    iput-object p5, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;->f$4:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/GhostGeckoExtractor;

    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;->f$1:Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;->f$3:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda2;->f$4:Lkotlin/jvm/functions/Function1;

    move-object v5, p1

    check-cast v5, Lorg/mozilla/geckoview/GeckoRuntime;

    move-object v6, p2

    check-cast v6, Lorg/mozilla/geckoview/WebExtension;

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/GhostGeckoExtractor;->$r8$lambda$y8t5vsfpFn8MirxhKYnREwf0X5s(Lcom/gunes/tv/GhostGeckoExtractor;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebExtension;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
