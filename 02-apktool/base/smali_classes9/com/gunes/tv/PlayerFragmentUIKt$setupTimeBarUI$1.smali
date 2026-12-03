.class public final Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;
.super Ljava/lang/Object;
.source "PlayerFragmentUI.kt"

# interfaces
.implements Landroidx/media3/ui/TimeBar$OnScrubListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentUIKt;->setupTimeBarUI(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/ui/PlayerView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J \u0010\t\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000bH\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1",
        "Landroidx/media3/ui/TimeBar$OnScrubListener;",
        "onScrubStart",
        "",
        "timeBar",
        "Landroidx/media3/ui/TimeBar;",
        "position",
        "",
        "onScrubMove",
        "onScrubStop",
        "canceled",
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
.field final synthetic $this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;->$this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;

    .line 1018
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrubMove(Landroidx/media3/ui/TimeBar;J)V
    .locals 1

    const-string/jumbo v0, "timeBar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1036
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;->$this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1038
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;->$this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getSmartSeekManager$app_release()Lcom/gunes/tv/SmartSeekManager;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2, p3}, Lcom/gunes/tv/SmartSeekManager;->onTimeBarScrubMove(J)V

    :cond_0
    return-void
.end method

.method public onScrubStart(Landroidx/media3/ui/TimeBar;J)V
    .locals 2

    const-string/jumbo v0, "timeBar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1022
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;->$this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1024
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;->$this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    sget v0, Lcom/gunes/tv/R$id;->osd_bottom_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x78

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1026
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;->$this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getSmartSeekManager$app_release()Lcom/gunes/tv/SmartSeekManager;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1, p2, p3}, Lcom/gunes/tv/SmartSeekManager;->onTimeBarScrubStart(J)V

    :cond_1
    return-void
.end method

.method public onScrubStop(Landroidx/media3/ui/TimeBar;JZ)V
    .locals 0

    const-string/jumbo p2, "timeBar"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1048
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;->$this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1050
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;->$this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    sget p2, Lcom/gunes/tv/R$id;->osd_bottom_container:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_0

    const-wide/16 p2, 0xb4

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1052
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;->$this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->resetControllerTimeout(Lcom/gunes/tv/PlayerFragment;)V

    .line 1056
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$setupTimeBarUI$1;->$this_setupTimeBarUI:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getSmartSeekManager$app_release()Lcom/gunes/tv/SmartSeekManager;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/gunes/tv/SmartSeekManager;->onTimeBarScrubStop()V

    :cond_2
    return-void
.end method
