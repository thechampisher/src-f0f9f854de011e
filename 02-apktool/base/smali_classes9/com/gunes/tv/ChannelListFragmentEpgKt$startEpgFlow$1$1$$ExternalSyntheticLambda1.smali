.class public final synthetic Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lcom/gunes/tv/EpgUpdateResult;

.field public final synthetic f$2:Lcom/gunes/tv/ChannelListFragment;


# direct methods
.method public synthetic constructor <init>(ZLcom/gunes/tv/EpgUpdateResult;Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda1;->f$0:Z

    iput-object p2, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/EpgUpdateResult;

    iput-object p3, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/ChannelListFragment;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-boolean v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda1;->f$0:Z

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/EpgUpdateResult;

    iget-object v2, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/ChannelListFragment;

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1$1;->$r8$lambda$Sy9jVfAgszo7WjKMWCEJ0IYnl5A(ZLcom/gunes/tv/EpgUpdateResult;Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method
