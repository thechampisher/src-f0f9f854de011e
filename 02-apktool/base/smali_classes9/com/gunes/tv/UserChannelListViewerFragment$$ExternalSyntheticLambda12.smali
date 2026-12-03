.class public final synthetic Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/UserChannelListViewerFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda12;->f$0:Lcom/gunes/tv/UserChannelListViewerFragment;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment$$ExternalSyntheticLambda12;->f$0:Lcom/gunes/tv/UserChannelListViewerFragment;

    check-cast p1, Lcom/gunes/tv/Channel;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-static {v0, p1, p2}, Lcom/gunes/tv/UserChannelListViewerFragment;->$r8$lambda$AEKcHZ7UkqmTcUWrmyvC2l6Czqk(Lcom/gunes/tv/UserChannelListViewerFragment;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
