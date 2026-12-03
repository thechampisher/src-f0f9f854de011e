.class public final synthetic Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/ChannelAdapter;

.field public final synthetic f$1:Lcom/gunes/tv/Channel;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda4;->f$0:Lcom/gunes/tv/ChannelAdapter;

    iput-object p2, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda4;->f$1:Lcom/gunes/tv/Channel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda4;->f$0:Lcom/gunes/tv/ChannelAdapter;

    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda4;->f$1:Lcom/gunes/tv/Channel;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->$r8$lambda$ATkI2QtHcNRkX9op5en_YStW1d0(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
