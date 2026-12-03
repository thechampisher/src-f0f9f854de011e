.class public final synthetic Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/ChannelListFragment;

.field public final synthetic f$1:Lcom/gunes/tv/EpgUpdateResult;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/ChannelListFragment;

    iput-object p2, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/EpgUpdateResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/ChannelListFragment;

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/EpgUpdateResult;

    invoke-static {v0, v1}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$r8$lambda$MyVAtBw09R26HypShoE51xgAdbo(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;)V

    return-void
.end method
