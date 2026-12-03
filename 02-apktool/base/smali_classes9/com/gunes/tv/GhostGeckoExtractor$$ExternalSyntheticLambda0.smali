.class public final synthetic Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/GhostGeckoExtractor;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/GhostGeckoExtractor;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/GhostGeckoExtractor;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoExtractor$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/GhostGeckoExtractor;

    check-cast p1, Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/gunes/tv/GhostGeckoExtractor;->$r8$lambda$9caj0z9V51ZJBVq6vz3apmwl55U(Lcom/gunes/tv/GhostGeckoExtractor;Lorg/json/JSONObject;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
