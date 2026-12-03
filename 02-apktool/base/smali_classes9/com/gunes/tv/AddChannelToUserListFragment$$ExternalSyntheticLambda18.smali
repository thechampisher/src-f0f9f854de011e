.class public final synthetic Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$1:Lcom/gunes/tv/AddChannelToUserListFragment;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda18;->f$0:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda18;->f$1:Lcom/gunes/tv/AddChannelToUserListFragment;

    iput-object p3, p0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda18;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda18;->f$0:Lkotlin/jvm/functions/Function0;

    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda18;->f$1:Lcom/gunes/tv/AddChannelToUserListFragment;

    iget-object v2, p0, Lcom/gunes/tv/AddChannelToUserListFragment$$ExternalSyntheticLambda18;->f$2:Landroid/view/View;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/AddChannelToUserListFragment;->$r8$lambda$CUcMAQxZn5tpL7WwCXQnBAV2YlI(Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AddChannelToUserListFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
