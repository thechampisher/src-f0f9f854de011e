.class public final synthetic Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/Ref$IntRef;

.field public final synthetic f$1:Lkotlin/jvm/internal/Ref$FloatRef;

.field public final synthetic f$2:Lkotlin/jvm/internal/Ref$FloatRef;

.field public final synthetic f$3:Lkotlin/jvm/internal/Ref$BooleanRef;

.field public final synthetic f$4:Lcom/gunes/tv/PlayerFragment;

.field public final synthetic f$5:F


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/PlayerFragment;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$0:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$1:Lkotlin/jvm/internal/Ref$FloatRef;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$2:Lkotlin/jvm/internal/Ref$FloatRef;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$3:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$4:Lcom/gunes/tv/PlayerFragment;

    iput p6, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$5:F

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$0:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$1:Lkotlin/jvm/internal/Ref$FloatRef;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$2:Lkotlin/jvm/internal/Ref$FloatRef;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$3:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$4:Lcom/gunes/tv/PlayerFragment;

    iget v5, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$$ExternalSyntheticLambda2;->f$5:F

    move-object v6, p1

    move-object v7, p2

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/PlayerFragmentGestureKt;->$r8$lambda$TcZI_AWAVfqKlEZKd-syIowI1s0(Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/PlayerFragment;FLandroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
