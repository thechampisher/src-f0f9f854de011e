.class public final synthetic Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;

.field public final synthetic f$1:Lcom/gunes/tv/ChannelAdapter;

.field public final synthetic f$2:Lcom/gunes/tv/Channel;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;

    iput-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda3;->f$1:Lcom/gunes/tv/ChannelAdapter;

    iput-object p3, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda3;->f$2:Lcom/gunes/tv/Channel;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;

    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda3;->f$1:Lcom/gunes/tv/ChannelAdapter;

    iget-object v2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda3;->f$2:Lcom/gunes/tv/Channel;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->$r8$lambda$6jKPSRRhBlSTksC8l7AmwrA3TE0(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
