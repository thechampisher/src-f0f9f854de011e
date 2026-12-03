.class public final Lcom/gunes/tv/UserChannelListViewerFragment$setupBackHandling$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "UserChannelListViewerFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/UserChannelListViewerFragment;->setupBackHandling()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/gunes/tv/UserChannelListViewerFragment$setupBackHandling$1",
        "Landroidx/activity/OnBackPressedCallback;",
        "handleOnBackPressed",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gunes/tv/UserChannelListViewerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/UserChannelListViewerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/UserChannelListViewerFragment$setupBackHandling$1;->this$0:Lcom/gunes/tv/UserChannelListViewerFragment;

    const/4 p1, 0x1

    .line 134
    invoke-direct {p0, p1}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment$setupBackHandling$1;->this$0:Lcom/gunes/tv/UserChannelListViewerFragment;

    invoke-static {v0}, Lcom/gunes/tv/UserChannelListViewerFragment;->access$getSelectedCategory$p(Lcom/gunes/tv/UserChannelListViewerFragment;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 137
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment$setupBackHandling$1;->this$0:Lcom/gunes/tv/UserChannelListViewerFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gunes/tv/UserChannelListViewerFragment;->access$setSelectedCategory$p(Lcom/gunes/tv/UserChannelListViewerFragment;Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment$setupBackHandling$1;->this$0:Lcom/gunes/tv/UserChannelListViewerFragment;

    invoke-static {v0}, Lcom/gunes/tv/UserChannelListViewerFragment;->access$renderEntries(Lcom/gunes/tv/UserChannelListViewerFragment;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 140
    invoke-virtual {p0, v0}, Lcom/gunes/tv/UserChannelListViewerFragment$setupBackHandling$1;->setEnabled(Z)V

    .line 141
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListViewerFragment$setupBackHandling$1;->this$0:Lcom/gunes/tv/UserChannelListViewerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/UserChannelListViewerFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->onBackPressed()V

    return-void
.end method
