.class final Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;
.super Ljava/lang/Object;
.source "Mp4Extractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/extractor/mp4/Mp4Extractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Mp4Track"
.end annotation


# instance fields
.field private final isItutT35:Z

.field private final isVideo:Z

.field private pendingFormat:Landroidx/media3/common/Format;

.field public sampleIndex:I

.field public final sampleTable:Landroidx/media3/extractor/mp4/TrackSampleTable;

.field public final track:Landroidx/media3/extractor/mp4/Track;

.field public final trackOutput:Landroidx/media3/extractor/TrackOutput;

.field public final trueHdSampleRechunker:Landroidx/media3/extractor/TrueHdSampleRechunker;


# direct methods
.method public constructor <init>(Landroidx/media3/extractor/mp4/Track;Landroidx/media3/extractor/mp4/TrackSampleTable;Landroidx/media3/extractor/TrackOutput;)V
    .locals 0

    .line 1432
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1433
    iput-object p1, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;->track:Landroidx/media3/extractor/mp4/Track;

    .line 1434
    iput-object p2, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Landroidx/media3/extractor/mp4/TrackSampleTable;

    .line 1435
    iput-object p3, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;->trackOutput:Landroidx/media3/extractor/TrackOutput;

    .line 1436
    iget p2, p1, Landroidx/media3/extractor/mp4/Track;->type:I

    const/4 p3, 0x2

    if-ne p2, p3, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;->isVideo:Z

    .line 1437
    iget-object p2, p1, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    iget-object p2, p2, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    const-string p3, "application/x-itut-t35"

    invoke-static {p2, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    iput-boolean p2, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;->isItutT35:Z

    .line 1439
    iget-object p1, p1, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    iget-object p1, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    const-string p2, "audio/true-hd"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1440
    new-instance p1, Landroidx/media3/extractor/TrueHdSampleRechunker;

    invoke-direct {p1}, Landroidx/media3/extractor/TrueHdSampleRechunker;-><init>()V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 1441
    :goto_1
    iput-object p1, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;->trueHdSampleRechunker:Landroidx/media3/extractor/TrueHdSampleRechunker;

    return-void
.end method

.method static synthetic access$000(Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;)Landroidx/media3/common/Format;
    .locals 0

    .line 1415
    iget-object p0, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;->pendingFormat:Landroidx/media3/common/Format;

    return-object p0
.end method

.method static synthetic access$002(Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;Landroidx/media3/common/Format;)Landroidx/media3/common/Format;
    .locals 0

    .line 1415
    iput-object p1, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;->pendingFormat:Landroidx/media3/common/Format;

    return-object p1
.end method

.method static synthetic access$100(Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;)Z
    .locals 0

    .line 1415
    iget-boolean p0, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;->isVideo:Z

    return p0
.end method

.method static synthetic access$200(Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;)Z
    .locals 0

    .line 1415
    iget-boolean p0, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$Mp4Track;->isItutT35:Z

    return p0
.end method
