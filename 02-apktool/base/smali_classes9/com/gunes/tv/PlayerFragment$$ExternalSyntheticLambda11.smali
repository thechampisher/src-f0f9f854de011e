.class public final synthetic Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda11;->f$0:Lcom/gunes/tv/PlayerFragment;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda11;->f$0:Lcom/gunes/tv/PlayerFragment;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    check-cast p2, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, v2, p2}, Lcom/gunes/tv/PlayerFragment;->$r8$lambda$79k8V1SB_NngicIZng2jgWz5HxM(Lcom/gunes/tv/PlayerFragment;JLkotlin/jvm/functions/Function1;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
