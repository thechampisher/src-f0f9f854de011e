.class public final synthetic Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/gunes/tv/ChannelSearchFragment;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView;ILcom/gunes/tv/ChannelSearchFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView;

    iput p2, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1$$ExternalSyntheticLambda0;->f$2:Lcom/gunes/tv/ChannelSearchFragment;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView;

    iget v1, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1$$ExternalSyntheticLambda0;->f$2:Lcom/gunes/tv/ChannelSearchFragment;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;->$r8$lambda$iMhJmkaYTzSkLbinTLlxb6ct_iw(Landroidx/recyclerview/widget/RecyclerView;ILcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
