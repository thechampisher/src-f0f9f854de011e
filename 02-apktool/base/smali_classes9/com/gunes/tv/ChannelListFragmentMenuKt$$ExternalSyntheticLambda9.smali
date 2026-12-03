.class public final synthetic Lcom/gunes/tv/ChannelListFragmentMenuKt$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/ChannelListFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$$ExternalSyntheticLambda9;->f$0:Lcom/gunes/tv/ChannelListFragment;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$$ExternalSyntheticLambda9;->f$0:Lcom/gunes/tv/ChannelListFragment;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    check-cast p3, Landroid/view/KeyEvent;

    invoke-static {v0, p1, p2, p3}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->$r8$lambda$zwWos4_MVj91cH1Kk6WCcM8HHuk(Lcom/gunes/tv/ChannelListFragment;IILandroid/view/KeyEvent;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
