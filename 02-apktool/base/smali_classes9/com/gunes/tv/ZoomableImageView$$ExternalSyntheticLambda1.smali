.class public final synthetic Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/ZoomableImageView;

.field public final synthetic f$1:F

.field public final synthetic f$2:F


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/ZoomableImageView;FF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/ZoomableImageView;

    iput p2, p0, Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda1;->f$1:F

    iput p3, p0, Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda1;->f$2:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/ZoomableImageView;

    iget v1, p0, Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda1;->f$1:F

    iget v2, p0, Lcom/gunes/tv/ZoomableImageView$$ExternalSyntheticLambda1;->f$2:F

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/ZoomableImageView;->$r8$lambda$wYUPdNw7szg18jj2_vNigkgzeAA(Lcom/gunes/tv/ZoomableImageView;FFLandroid/animation/ValueAnimator;)V

    return-void
.end method
