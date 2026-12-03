.class public final synthetic Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/exoplayer/video/VideoFrameMetadataListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/SeekThumbnailProvider;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda7;->f$0:Lcom/gunes/tv/SeekThumbnailProvider;

    return-void
.end method


# virtual methods
.method public final onVideoFrameAboutToBeRendered(JJLandroidx/media3/common/Format;Landroid/media/MediaFormat;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda7;->f$0:Lcom/gunes/tv/SeekThumbnailProvider;

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/SeekThumbnailProvider;->$r8$lambda$mNV9GemyToA-1iWZQkQg8XA0Vok(Lcom/gunes/tv/SeekThumbnailProvider;JJLandroidx/media3/common/Format;Landroid/media/MediaFormat;)V

    return-void
.end method
