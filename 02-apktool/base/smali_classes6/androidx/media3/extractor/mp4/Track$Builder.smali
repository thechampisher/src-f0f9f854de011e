.class public final Landroidx/media3/extractor/mp4/Track$Builder;
.super Ljava/lang/Object;
.source "Track.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/extractor/mp4/Track;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private chapterTrackId:I

.field private durationUs:J

.field private editListDurations:Lcom/google/common/primitives/ImmutableLongArray;

.field private editListMediaTimes:Lcom/google/common/primitives/ImmutableLongArray;

.field private format:Landroidx/media3/common/Format;

.field private id:I

.field private mediaDurationUs:J

.field private movieTimescale:J

.field private nalUnitLengthFieldLength:I

.field private sampleDescriptionEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

.field private sampleTransformation:I

.field private shouldBeExposed:Z

.field private timescale:J

.field private type:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 56
    iput v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->type:I

    const-wide/16 v1, -0x1

    .line 57
    iput-wide v1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->timescale:J

    .line 58
    iput-wide v1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->movieTimescale:J

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 59
    iput-wide v1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->durationUs:J

    .line 60
    iput-wide v1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->mediaDurationUs:J

    const/4 v1, 0x0

    .line 61
    iput v1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->sampleTransformation:I

    const/4 v1, 0x1

    .line 62
    iput-boolean v1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->shouldBeExposed:Z

    .line 63
    iput v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->chapterTrackId:I

    return-void
.end method

.method private constructor <init>(Landroidx/media3/extractor/mp4/Track;)V
    .locals 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iget v0, p1, Landroidx/media3/extractor/mp4/Track;->id:I

    iput v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->id:I

    .line 68
    iget v0, p1, Landroidx/media3/extractor/mp4/Track;->type:I

    iput v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->type:I

    .line 69
    iget-wide v0, p1, Landroidx/media3/extractor/mp4/Track;->timescale:J

    iput-wide v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->timescale:J

    .line 70
    iget-wide v0, p1, Landroidx/media3/extractor/mp4/Track;->movieTimescale:J

    iput-wide v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->movieTimescale:J

    .line 71
    iget-wide v0, p1, Landroidx/media3/extractor/mp4/Track;->durationUs:J

    iput-wide v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->durationUs:J

    .line 72
    iget-wide v0, p1, Landroidx/media3/extractor/mp4/Track;->mediaDurationUs:J

    iput-wide v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->mediaDurationUs:J

    .line 73
    iget-object v0, p1, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    iput-object v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->format:Landroidx/media3/common/Format;

    .line 74
    iget v0, p1, Landroidx/media3/extractor/mp4/Track;->sampleTransformation:I

    iput v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->sampleTransformation:I

    .line 75
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track;->access$000(Landroidx/media3/extractor/mp4/Track;)[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->sampleDescriptionEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    .line 76
    iget v0, p1, Landroidx/media3/extractor/mp4/Track;->nalUnitLengthFieldLength:I

    iput v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->nalUnitLengthFieldLength:I

    .line 77
    iget-object v0, p1, Landroidx/media3/extractor/mp4/Track;->editListDurations:Lcom/google/common/primitives/ImmutableLongArray;

    iput-object v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->editListDurations:Lcom/google/common/primitives/ImmutableLongArray;

    .line 78
    iget-object v0, p1, Landroidx/media3/extractor/mp4/Track;->editListMediaTimes:Lcom/google/common/primitives/ImmutableLongArray;

    iput-object v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->editListMediaTimes:Lcom/google/common/primitives/ImmutableLongArray;

    .line 79
    iget-boolean v0, p1, Landroidx/media3/extractor/mp4/Track;->shouldBeExposed:Z

    iput-boolean v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->shouldBeExposed:Z

    .line 80
    iget p1, p1, Landroidx/media3/extractor/mp4/Track;->chapterTrackId:I

    iput p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->chapterTrackId:I

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/extractor/mp4/Track;Landroidx/media3/extractor/mp4/Track$1;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Landroidx/media3/extractor/mp4/Track$Builder;-><init>(Landroidx/media3/extractor/mp4/Track;)V

    return-void
.end method

.method static synthetic access$1000(Landroidx/media3/extractor/mp4/Track$Builder;)[Landroidx/media3/extractor/mp4/TrackEncryptionBox;
    .locals 0

    .line 38
    iget-object p0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->sampleDescriptionEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    return-object p0
.end method

.method static synthetic access$1100(Landroidx/media3/extractor/mp4/Track$Builder;)I
    .locals 0

    .line 38
    iget p0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->nalUnitLengthFieldLength:I

    return p0
.end method

.method static synthetic access$1200(Landroidx/media3/extractor/mp4/Track$Builder;)Lcom/google/common/primitives/ImmutableLongArray;
    .locals 0

    .line 38
    iget-object p0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->editListDurations:Lcom/google/common/primitives/ImmutableLongArray;

    return-object p0
.end method

.method static synthetic access$1300(Landroidx/media3/extractor/mp4/Track$Builder;)Lcom/google/common/primitives/ImmutableLongArray;
    .locals 0

    .line 38
    iget-object p0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->editListMediaTimes:Lcom/google/common/primitives/ImmutableLongArray;

    return-object p0
.end method

.method static synthetic access$1400(Landroidx/media3/extractor/mp4/Track$Builder;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->shouldBeExposed:Z

    return p0
.end method

.method static synthetic access$1500(Landroidx/media3/extractor/mp4/Track$Builder;)I
    .locals 0

    .line 38
    iget p0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->chapterTrackId:I

    return p0
.end method

.method static synthetic access$200(Landroidx/media3/extractor/mp4/Track$Builder;)I
    .locals 0

    .line 38
    iget p0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->id:I

    return p0
.end method

.method static synthetic access$300(Landroidx/media3/extractor/mp4/Track$Builder;)I
    .locals 0

    .line 38
    iget p0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->type:I

    return p0
.end method

.method static synthetic access$400(Landroidx/media3/extractor/mp4/Track$Builder;)J
    .locals 2

    .line 38
    iget-wide v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->timescale:J

    return-wide v0
.end method

.method static synthetic access$500(Landroidx/media3/extractor/mp4/Track$Builder;)J
    .locals 2

    .line 38
    iget-wide v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->movieTimescale:J

    return-wide v0
.end method

.method static synthetic access$600(Landroidx/media3/extractor/mp4/Track$Builder;)J
    .locals 2

    .line 38
    iget-wide v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->durationUs:J

    return-wide v0
.end method

.method static synthetic access$700(Landroidx/media3/extractor/mp4/Track$Builder;)J
    .locals 2

    .line 38
    iget-wide v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->mediaDurationUs:J

    return-wide v0
.end method

.method static synthetic access$800(Landroidx/media3/extractor/mp4/Track$Builder;)Landroidx/media3/common/Format;
    .locals 0

    .line 38
    iget-object p0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->format:Landroidx/media3/common/Format;

    return-object p0
.end method

.method static synthetic access$900(Landroidx/media3/extractor/mp4/Track$Builder;)I
    .locals 0

    .line 38
    iget p0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->sampleTransformation:I

    return p0
.end method


# virtual methods
.method public build()Landroidx/media3/extractor/mp4/Track;
    .locals 2

    .line 261
    iget-object v0, p0, Landroidx/media3/extractor/mp4/Track$Builder;->format:Landroidx/media3/common/Format;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    new-instance v0, Landroidx/media3/extractor/mp4/Track;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/extractor/mp4/Track;-><init>(Landroidx/media3/extractor/mp4/Track$Builder;Landroidx/media3/extractor/mp4/Track$1;)V

    return-object v0
.end method

.method public setChapterTrackId(I)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 251
    iput p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->chapterTrackId:I

    return-object p0
.end method

.method public setDurationUs(J)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 139
    iput-wide p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->durationUs:J

    return-object p0
.end method

.method public setEditListDurations(Lcom/google/common/primitives/ImmutableLongArray;)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 215
    iput-object p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->editListDurations:Lcom/google/common/primitives/ImmutableLongArray;

    return-object p0
.end method

.method public setEditListMediaTimes(Lcom/google/common/primitives/ImmutableLongArray;)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 227
    iput-object p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->editListMediaTimes:Lcom/google/common/primitives/ImmutableLongArray;

    return-object p0
.end method

.method public setFormat(Landroidx/media3/common/Format;)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 163
    iput-object p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->format:Landroidx/media3/common/Format;

    return-object p0
.end method

.method public setId(I)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 91
    iput p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->id:I

    return-object p0
.end method

.method public setMediaDurationUs(J)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 151
    iput-wide p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->mediaDurationUs:J

    return-object p0
.end method

.method public setMovieTimescale(J)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 127
    iput-wide p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->movieTimescale:J

    return-object p0
.end method

.method public setNalUnitLengthFieldLength(I)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 203
    iput p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->nalUnitLengthFieldLength:I

    return-object p0
.end method

.method public setSampleDescriptionEncryptionBoxes([Landroidx/media3/extractor/mp4/TrackEncryptionBox;)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 191
    :cond_0
    invoke-virtual {p1}, [Landroidx/media3/extractor/mp4/TrackEncryptionBox;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    :goto_0
    iput-object p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->sampleDescriptionEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    return-object p0
.end method

.method public setSampleTransformation(I)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 175
    iput p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->sampleTransformation:I

    return-object p0
.end method

.method public setShouldBeExposed(Z)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 239
    iput-boolean p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->shouldBeExposed:Z

    return-object p0
.end method

.method public setTimescale(J)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 115
    iput-wide p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->timescale:J

    return-object p0
.end method

.method public setType(I)Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 0

    .line 103
    iput p1, p0, Landroidx/media3/extractor/mp4/Track$Builder;->type:I

    return-object p0
.end method
