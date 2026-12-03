.class public final synthetic Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/PlayerFragment;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;

.field public final synthetic f$3:Lcom/gunes/tv/Channel;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/PlayerFragment;ILcom/gunes/tv/PlayerFragment$ChannelListAdapter;Lcom/gunes/tv/Channel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/PlayerFragment;

    iput p2, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;->f$1:I

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;->f$2:Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;->f$3:Lcom/gunes/tv/Channel;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/PlayerFragment;

    iget v1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;->f$1:I

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;->f$2:Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;->f$3:Lcom/gunes/tv/Channel;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->$r8$lambda$QExszNMhzVk9i1jslSuhSRMbHcE(Lcom/gunes/tv/PlayerFragment;ILcom/gunes/tv/PlayerFragment$ChannelListAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V

    return-void
.end method
