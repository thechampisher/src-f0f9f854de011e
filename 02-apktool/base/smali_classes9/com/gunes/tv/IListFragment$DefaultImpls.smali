.class public final Lcom/gunes/tv/IListFragment$DefaultImpls;
.super Ljava/lang/Object;
.source "IListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/IListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static showRefreshIndicator(Lcom/gunes/tv/IListFragment;Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 18
    invoke-static {p0, p1}, Lcom/gunes/tv/IListFragment;->access$showRefreshIndicator$jd(Lcom/gunes/tv/IListFragment;Z)V

    return-void
.end method

.method public static triggerEpgRefreshIfPossible(Lcom/gunes/tv/IListFragment;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string/jumbo v0, "reason"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-static {p0, p1}, Lcom/gunes/tv/IListFragment;->access$triggerEpgRefreshIfPossible$jd(Lcom/gunes/tv/IListFragment;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic triggerEpgRefreshIfPossible$default(Lcom/gunes/tv/IListFragment;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    .line 24
    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/IListFragment;->triggerEpgRefreshIfPossible$default(Lcom/gunes/tv/IListFragment;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public static updateEpgUrl(Lcom/gunes/tv/IListFragment;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 21
    invoke-static {p0, p1}, Lcom/gunes/tv/IListFragment;->access$updateEpgUrl$jd(Lcom/gunes/tv/IListFragment;Ljava/lang/String;)V

    return-void
.end method
