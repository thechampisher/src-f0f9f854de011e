.class public final synthetic Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda6;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda6;->f$1:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda6;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda6;->f$1:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/gunes/tv/ChannelStreamHealthManager;->$r8$lambda$C794fBLWczC8Rs2ssBTZv69BDBo(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object v0

    return-object v0
.end method
