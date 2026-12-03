.class public final synthetic Lcom/gunes/tv/LiveTvFragment$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/LiveTvFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/LiveTvFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/LiveTvFragment$$ExternalSyntheticLambda16;->f$0:Lcom/gunes/tv/LiveTvFragment;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/LiveTvFragment$$ExternalSyntheticLambda16;->f$0:Lcom/gunes/tv/LiveTvFragment;

    check-cast p1, Lcom/gunes/tv/Service;

    invoke-static {v0, p1}, Lcom/gunes/tv/LiveTvFragment;->$r8$lambda$F6naeQCeuXIoGLOoOxORMRnhhcI(Lcom/gunes/tv/LiveTvFragment;Lcom/gunes/tv/Service;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
