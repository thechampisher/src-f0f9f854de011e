.class public final Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;
.super Ljava/lang/Object;
.source "SettingsFragment.kt"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SettingsFragment;->showSingleColorEditor(Lcom/gunes/tv/AppColorSetting;)V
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
        "com/gunes/tv/SettingsFragment$showSingleColorEditor$3",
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
.field final synthetic $alphaLabel:Landroid/widget/TextView;

.field final synthetic $picker:Lcom/gunes/tv/TouchColorGridView;

.field final synthetic $preview:Landroid/view/View;

.field final synthetic $selectedAlpha:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $tvSelectedHex:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/gunes/tv/SettingsFragment;


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/TouchColorGridView;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$selectedAlpha:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p2, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$picker:Lcom/gunes/tv/TouchColorGridView;

    iput-object p3, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$preview:Landroid/view/View;

    iput-object p4, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$tvSelectedHex:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->this$0:Lcom/gunes/tv/SettingsFragment;

    iput-object p6, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$alphaLabel:Landroid/widget/TextView;

    .line 1270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 6

    .line 1272
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$selectedAlpha:Lkotlin/jvm/internal/Ref$IntRef;

    const/4 p3, 0x0

    const/16 v0, 0xff

    invoke-static {p2, p3, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    iput p2, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 1273
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$picker:Lcom/gunes/tv/TouchColorGridView;

    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$selectedAlpha:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$preview:Landroid/view/View;

    iget-object v3, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$tvSelectedHex:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->this$0:Lcom/gunes/tv/SettingsFragment;

    iget-object v5, p0, Lcom/gunes/tv/SettingsFragment$showSingleColorEditor$3;->$alphaLabel:Landroid/widget/TextView;

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/SettingsFragment;->access$showSingleColorEditor$updatePreviewFromPicker(Lcom/gunes/tv/TouchColorGridView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/widget/TextView;Lcom/gunes/tv/SettingsFragment;Landroid/widget/TextView;)V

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
