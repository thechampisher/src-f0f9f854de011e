.class public final synthetic Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/SeekThumbnailProvider;

.field public final synthetic f$1:Landroid/graphics/Bitmap;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:J

.field public final synthetic f$4:J


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/graphics/Bitmap;Ljava/lang/String;JJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;->f$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;->f$1:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iput-wide p4, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;->f$3:J

    iput-wide p6, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;->f$4:J

    return-void
.end method


# virtual methods
.method public final onPixelCopyFinished(I)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;->f$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;->f$1:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iget-wide v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;->f$3:J

    iget-wide v5, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;->f$4:J

    move v7, p1

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/SeekThumbnailProvider;->$r8$lambda$6KqhklgNRWT-5-IjD9jWj2HDk24(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/graphics/Bitmap;Ljava/lang/String;JJI)V

    return-void
.end method
