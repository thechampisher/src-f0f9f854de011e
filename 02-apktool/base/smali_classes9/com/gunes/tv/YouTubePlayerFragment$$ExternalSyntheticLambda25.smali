.class public final synthetic Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/YouTubePlayerFragment;

.field public final synthetic f$1:Landroid/view/GestureDetector;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/YouTubePlayerFragment;Landroid/view/GestureDetector;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda25;->f$0:Lcom/gunes/tv/YouTubePlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda25;->f$1:Landroid/view/GestureDetector;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda25;->f$0:Lcom/gunes/tv/YouTubePlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda25;->f$1:Landroid/view/GestureDetector;

    invoke-static {v0, v1, p1, p2}, Lcom/gunes/tv/YouTubePlayerFragment;->$r8$lambda$bGbTohnoYO18O2bZkRB464IGNsE(Lcom/gunes/tv/YouTubePlayerFragment;Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
