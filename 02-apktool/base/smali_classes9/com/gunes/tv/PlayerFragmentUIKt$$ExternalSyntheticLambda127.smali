.class public final synthetic Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda127;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/PlayerFragment;

.field public final synthetic f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

.field public final synthetic f$2:Landroid/os/Handler;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/PlayerFragment;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/os/Handler;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda127;->f$0:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda127;->f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda127;->f$2:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda127;->f$0:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda127;->f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda127;->f$2:Landroid/os/Handler;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt;->$r8$lambda$E0c6Akfw6q68qJV8vMQUDL6cmI4(Lcom/gunes/tv/PlayerFragment;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/os/Handler;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
