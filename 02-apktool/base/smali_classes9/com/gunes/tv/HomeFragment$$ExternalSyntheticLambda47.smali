.class public final synthetic Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/HomeFragment;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/HomeFragment;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda47;->f$0:Lcom/gunes/tv/HomeFragment;

    iput-boolean p2, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda47;->f$1:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda47;->f$0:Lcom/gunes/tv/HomeFragment;

    iget-boolean v1, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda47;->f$1:Z

    check-cast p1, Lcom/gunes/tv/Channel;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-static {v0, v1, p1, p2}, Lcom/gunes/tv/HomeFragment;->$r8$lambda$WJ9Hq8MPdQyhMAvrAF2IfOeaAfM(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
