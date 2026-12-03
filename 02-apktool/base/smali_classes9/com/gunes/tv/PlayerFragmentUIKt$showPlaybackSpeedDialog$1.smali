.class public final Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;
.super Ljava/lang/Object;
.source "PlayerFragmentUI.kt"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentUIKt;->showPlaybackSpeedDialog(Lcom/gunes/tv/PlayerFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1",
        "Landroid/widget/SeekBar$OnSeekBarChangeListener;",
        "onProgressChanged",
        "",
        "seekBar",
        "Landroid/widget/SeekBar;",
        "progress",
        "",
        "fromUser",
        "",
        "onStartTrackingTouch",
        "onStopTrackingTouch",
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
.field final synthetic $btnSpeedReset:Landroid/widget/Button;

.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $isUpdatingFromCode:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic $presetButtons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/widget/Button;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $sbSpeed:Landroid/widget/SeekBar;

.field final synthetic $this_showPlaybackSpeedDialog:Lcom/gunes/tv/PlayerFragment;

.field final synthetic $tvHeroSpeedBadge:Landroid/widget/TextView;

.field final synthetic $tvHeroSpeedDesc:Landroid/widget/TextView;

.field final synthetic $tvHeroSpeedValue:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/PlayerFragment;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/SeekBar;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Lcom/gunes/tv/PlayerFragment;",
            "Landroid/widget/TextView;",
            "Landroid/widget/TextView;",
            "Landroid/content/Context;",
            "Landroid/widget/TextView;",
            "Landroid/widget/Button;",
            "Landroid/widget/SeekBar;",
            "Ljava/util/Map<",
            "Landroid/widget/Button;",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$isUpdatingFromCode:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$this_showPlaybackSpeedDialog:Lcom/gunes/tv/PlayerFragment;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$tvHeroSpeedValue:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$tvHeroSpeedBadge:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$ctx:Landroid/content/Context;

    iput-object p6, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$tvHeroSpeedDesc:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$btnSpeedReset:Landroid/widget/Button;

    iput-object p8, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$sbSpeed:Landroid/widget/SeekBar;

    iput-object p9, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$presetButtons:Ljava/util/Map;

    .line 5468
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 10

    if-eqz p3, :cond_0

    .line 5472
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$isUpdatingFromCode:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean p1, p1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez p1, :cond_0

    .line 5474
    invoke-static {p2}, Lcom/gunes/tv/PlayerFragmentUIKt;->access$showPlaybackSpeedDialog$progressToSpeed(I)F

    move-result v9

    .line 5476
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$this_showPlaybackSpeedDialog:Lcom/gunes/tv/PlayerFragment;

    const/4 p2, 0x2

    const/4 p3, 0x0

    const/4 v0, 0x0

    invoke-static {p1, v9, v0, p2, p3}, Lcom/gunes/tv/PlayerFragmentUIKt;->applyPlaybackSpeed$default(Lcom/gunes/tv/PlayerFragment;FZILjava/lang/Object;)V

    .line 5478
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$tvHeroSpeedValue:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$tvHeroSpeedBadge:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$this_showPlaybackSpeedDialog:Lcom/gunes/tv/PlayerFragment;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$tvHeroSpeedDesc:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$btnSpeedReset:Landroid/widget/Button;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$isUpdatingFromCode:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$sbSpeed:Landroid/widget/SeekBar;

    iget-object v8, p0, Lcom/gunes/tv/PlayerFragmentUIKt$showPlaybackSpeedDialog$1;->$presetButtons:Ljava/util/Map;

    invoke-static/range {v0 .. v9}, Lcom/gunes/tv/PlayerFragmentUIKt;->access$showPlaybackSpeedDialog$updateDialogViews(Landroid/widget/TextView;Landroid/widget/TextView;Lcom/gunes/tv/PlayerFragment;Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/Button;Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/widget/SeekBar;Ljava/util/Map;F)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
