.class public interface abstract Lcom/gunes/tv/IListFragment;
.super Ljava/lang/Object;
.source "IListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/IListFragment$DefaultImpls;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0008f\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H&J\u0010\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H&J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\u0006H\u0016J>\u0010\u000e\u001a\u00020\u00032\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00102&\u0010\u0012\u001a\"\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0013j\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u0001`\u0014H\'\u00a8\u0006\u0015\u00c0\u0006\u0003"
    }
    d2 = {
        "Lcom/gunes/tv/IListFragment;",
        "",
        "showLoading",
        "",
        "showError",
        "message",
        "",
        "showRefreshIndicator",
        "show",
        "",
        "updateEpgUrl",
        "epgUrl",
        "triggerEpgRefreshIfPossible",
        "reason",
        "updateChannels",
        "channels",
        "",
        "Lcom/gunes/tv/Channel;",
        "headers",
        "Ljava/util/HashMap;",
        "Lkotlin/collections/HashMap;",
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


# direct methods
.method public static synthetic access$showRefreshIndicator$jd(Lcom/gunes/tv/IListFragment;Z)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/gunes/tv/IListFragment;->showRefreshIndicator(Z)V

    return-void
.end method

.method public static synthetic access$triggerEpgRefreshIfPossible$jd(Lcom/gunes/tv/IListFragment;Ljava/lang/String;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/gunes/tv/IListFragment;->triggerEpgRefreshIfPossible(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$updateEpgUrl$jd(Lcom/gunes/tv/IListFragment;Ljava/lang/String;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/gunes/tv/IListFragment;->updateEpgUrl(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic triggerEpgRefreshIfPossible$default(Lcom/gunes/tv/IListFragment;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    if-nez p3, :cond_1

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 24
    const-string p1, "manual"

    :cond_0
    invoke-interface {p0, p1}, Lcom/gunes/tv/IListFragment;->triggerEpgRefreshIfPossible(Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: triggerEpgRefreshIfPossible"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public abstract showError(Ljava/lang/String;)V
.end method

.method public abstract showLoading()V
.end method

.method public showRefreshIndicator(Z)V
    .locals 0

    return-void
.end method

.method public triggerEpgRefreshIfPossible(Ljava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "reason"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public abstract updateChannels(Ljava/util/List;Ljava/util/HashMap;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public updateEpgUrl(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
