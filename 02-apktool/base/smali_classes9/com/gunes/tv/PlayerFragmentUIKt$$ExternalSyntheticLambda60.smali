.class public final synthetic Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/PlayerFragment;

.field public final synthetic f$1:Landroidx/media3/ui/DefaultTimeBar;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/ui/DefaultTimeBar;IIII)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$0:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$1:Landroidx/media3/ui/DefaultTimeBar;

    iput p3, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$2:I

    iput p4, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$3:I

    iput p5, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$4:I

    iput p6, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$5:I

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$0:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$1:Landroidx/media3/ui/DefaultTimeBar;

    iget v2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$2:I

    iget v3, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$3:I

    iget v4, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$4:I

    iget v5, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda60;->f$5:I

    move-object v6, p1

    move v7, p2

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/PlayerFragmentUIKt;->$r8$lambda$c-2duTcjVRZTjAP-RvbDkhjA6Mo(Lcom/gunes/tv/PlayerFragment;Landroidx/media3/ui/DefaultTimeBar;IIIILandroid/view/View;Z)V

    return-void
.end method
