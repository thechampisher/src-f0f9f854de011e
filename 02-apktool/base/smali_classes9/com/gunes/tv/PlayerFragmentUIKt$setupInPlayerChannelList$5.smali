.class public final Lcom/gunes/tv/PlayerFragmentUIKt$setupInPlayerChannelList$5;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "PlayerFragmentUI.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentUIKt;->setupInPlayerChannelList(Lcom/gunes/tv/PlayerFragment;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/gunes/tv/PlayerFragmentUIKt$setupInPlayerChannelList$5",
        "Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;",
        "onScrollStateChanged",
        "",
        "recyclerView",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "newState",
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
.field final synthetic $this_setupInPlayerChannelList:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupInPlayerChannelList$5;->$this_setupInPlayerChannelList:Lcom/gunes/tv/PlayerFragment;

    .line 2897
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 1

    const-string/jumbo v0, "recyclerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 2903
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupInPlayerChannelList$5;->$this_setupInPlayerChannelList:Lcom/gunes/tv/PlayerFragment;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt;->keepChannelListVisibleAfterInteraction(Lcom/gunes/tv/PlayerFragment;Z)V

    :cond_0
    return-void
.end method
