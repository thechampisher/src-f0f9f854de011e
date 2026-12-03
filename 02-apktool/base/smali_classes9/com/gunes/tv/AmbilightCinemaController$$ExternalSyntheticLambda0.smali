.class public final synthetic Lcom/gunes/tv/AmbilightCinemaController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# instance fields
.field public final synthetic f$0:Landroid/graphics/Bitmap;

.field public final synthetic f$1:Lcom/gunes/tv/AmbilightCinemaController;


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/Bitmap;Lcom/gunes/tv/AmbilightCinemaController;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/AmbilightCinemaController$$ExternalSyntheticLambda0;->f$0:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/gunes/tv/AmbilightCinemaController$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/AmbilightCinemaController;

    return-void
.end method


# virtual methods
.method public final onPixelCopyFinished(I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/AmbilightCinemaController$$ExternalSyntheticLambda0;->f$0:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/gunes/tv/AmbilightCinemaController$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/AmbilightCinemaController;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/AmbilightCinemaController;->$r8$lambda$mVPu38yUFBPi3B6LrItAPuXvSMo(Landroid/graphics/Bitmap;Lcom/gunes/tv/AmbilightCinemaController;I)V

    return-void
.end method
