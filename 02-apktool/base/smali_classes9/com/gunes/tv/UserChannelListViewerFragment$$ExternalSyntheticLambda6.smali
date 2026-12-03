.class public final synthetic Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/UserChannelListViewerFragment;

.field public final synthetic f$1:Lcom/gunes/tv/Channel;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda6;->f$0:Lcom/gunes/tv/UserChannelListViewerFragment;

    iput-object p2, p0, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda6;->f$1:Lcom/gunes/tv/Channel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda6;->f$0:Lcom/gunes/tv/UserChannelListViewerFragment;

    iget-object v1, p0, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda6;->f$1:Lcom/gunes/tv/Channel;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/UserChannelListViewerFragment;->$r8$lambda$hQyaKccWZ6TVwUJoeGQ8FfbC7aI(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
