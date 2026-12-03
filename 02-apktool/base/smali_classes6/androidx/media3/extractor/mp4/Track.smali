.class public final Landroidx/media3/extractor/mp4/Track;
.super Ljava/lang/Object;
.source "Track.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/extractor/mp4/Track$Builder;,
        Landroidx/media3/extractor/mp4/Track$Transformation;
    }
.end annotation


# static fields
.field public static final TIMESCALE_UNSET:J = -0x1L

.field public static final TRANSFORMATION_CEA608_CDAT:I = 0x1

.field public static final TRANSFORMATION_NONE:I


# instance fields
.field public final chapterTrackId:I

.field public final durationUs:J

.field public final editListDurations:Lcom/google/common/primitives/ImmutableLongArray;

.field public final editListMediaTimes:Lcom/google/common/primitives/ImmutableLongArray;

.field public final format:Landroidx/media3/common/Format;

.field public final id:I

.field public final mediaDurationUs:J

.field public final movieTimescale:J

.field public final nalUnitLengthFieldLength:I

.field private final sampleDescriptionEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

.field public final sampleTransformation:I

.field public final shouldBeExposed:Z

.field public final timescale:J

.field public final type:I


# direct methods
.method public constructor <init>(IIJJJJLandroidx/media3/common/Format;I[Landroidx/media3/extractor/mp4/TrackEncryptionBox;I[J[JZI)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 379
    iput p1, p0, Landroidx/media3/extractor/mp4/Track;->id:I

    .line 380
    iput p2, p0, Landroidx/media3/extractor/mp4/Track;->type:I

    .line 381
    iput-wide p3, p0, Landroidx/media3/extractor/mp4/Track;->timescale:J

    .line 382
    iput-wide p5, p0, Landroidx/media3/extractor/mp4/Track;->movieTimescale:J

    .line 383
    iput-wide p7, p0, Landroidx/media3/extractor/mp4/Track;->durationUs:J

    .line 384
    iput-wide p9, p0, Landroidx/media3/extractor/mp4/Track;->mediaDurationUs:J

    .line 385
    iput-object p11, p0, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    .line 386
    iput p12, p0, Landroidx/media3/extractor/mp4/Track;->sampleTransformation:I

    const/4 p1, 0x0

    if-nez p13, :cond_0

    move-object p2, p1

    goto :goto_0

    .line 388
    :cond_0
    invoke-virtual {p13}, [Landroidx/media3/extractor/mp4/TrackEncryptionBox;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    :goto_0
    iput-object p2, p0, Landroidx/media3/extractor/mp4/Track;->sampleDescriptionEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    .line 389
    iput p14, p0, Landroidx/media3/extractor/mp4/Track;->nalUnitLengthFieldLength:I

    if-nez p15, :cond_1

    move-object p2, p1

    goto :goto_1

    .line 391
    :cond_1
    invoke-static {p15}, Lcom/google/common/primitives/ImmutableLongArray;->copyOf([J)Lcom/google/common/primitives/ImmutableLongArray;

    move-result-object p2

    :goto_1
    iput-object p2, p0, Landroidx/media3/extractor/mp4/Track;->editListDurations:Lcom/google/common/primitives/ImmutableLongArray;

    if-nez p16, :cond_2

    goto :goto_2

    .line 393
    :cond_2
    invoke-static/range {p16 .. p16}, Lcom/google/common/primitives/ImmutableLongArray;->copyOf([J)Lcom/google/common/primitives/ImmutableLongArray;

    move-result-object p1

    :goto_2
    iput-object p1, p0, Landroidx/media3/extractor/mp4/Track;->editListMediaTimes:Lcom/google/common/primitives/ImmutableLongArray;

    move/from16 p1, p17

    .line 394
    iput-boolean p1, p0, Landroidx/media3/extractor/mp4/Track;->shouldBeExposed:Z

    move/from16 p1, p18

    .line 395
    iput p1, p0, Landroidx/media3/extractor/mp4/Track;->chapterTrackId:I

    return-void
.end method

.method private constructor <init>(Landroidx/media3/extractor/mp4/Track$Builder;)V
    .locals 2

    .line 343
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 344
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$200(Landroidx/media3/extractor/mp4/Track$Builder;)I

    move-result v0

    iput v0, p0, Landroidx/media3/extractor/mp4/Track;->id:I

    .line 345
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$300(Landroidx/media3/extractor/mp4/Track$Builder;)I

    move-result v0

    iput v0, p0, Landroidx/media3/extractor/mp4/Track;->type:I

    .line 346
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$400(Landroidx/media3/extractor/mp4/Track$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/extractor/mp4/Track;->timescale:J

    .line 347
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$500(Landroidx/media3/extractor/mp4/Track$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/extractor/mp4/Track;->movieTimescale:J

    .line 348
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$600(Landroidx/media3/extractor/mp4/Track$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/extractor/mp4/Track;->durationUs:J

    .line 349
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$700(Landroidx/media3/extractor/mp4/Track$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/extractor/mp4/Track;->mediaDurationUs:J

    .line 350
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$800(Landroidx/media3/extractor/mp4/Track$Builder;)Landroidx/media3/common/Format;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/Format;

    iput-object v0, p0, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    .line 351
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$900(Landroidx/media3/extractor/mp4/Track$Builder;)I

    move-result v0

    iput v0, p0, Landroidx/media3/extractor/mp4/Track;->sampleTransformation:I

    .line 352
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$1000(Landroidx/media3/extractor/mp4/Track$Builder;)[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/extractor/mp4/Track;->sampleDescriptionEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    .line 353
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$1100(Landroidx/media3/extractor/mp4/Track$Builder;)I

    move-result v0

    iput v0, p0, Landroidx/media3/extractor/mp4/Track;->nalUnitLengthFieldLength:I

    .line 354
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$1200(Landroidx/media3/extractor/mp4/Track$Builder;)Lcom/google/common/primitives/ImmutableLongArray;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/extractor/mp4/Track;->editListDurations:Lcom/google/common/primitives/ImmutableLongArray;

    .line 355
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$1300(Landroidx/media3/extractor/mp4/Track$Builder;)Lcom/google/common/primitives/ImmutableLongArray;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/extractor/mp4/Track;->editListMediaTimes:Lcom/google/common/primitives/ImmutableLongArray;

    .line 356
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$1400(Landroidx/media3/extractor/mp4/Track$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroidx/media3/extractor/mp4/Track;->shouldBeExposed:Z

    .line 357
    invoke-static {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->access$1500(Landroidx/media3/extractor/mp4/Track$Builder;)I

    move-result p1

    iput p1, p0, Landroidx/media3/extractor/mp4/Track;->chapterTrackId:I

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/extractor/mp4/Track$Builder;Landroidx/media3/extractor/mp4/Track$1;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Landroidx/media3/extractor/mp4/Track;-><init>(Landroidx/media3/extractor/mp4/Track$Builder;)V

    return-void
.end method

.method static synthetic access$000(Landroidx/media3/extractor/mp4/Track;)[Landroidx/media3/extractor/mp4/TrackEncryptionBox;
    .locals 0

    .line 35
    iget-object p0, p0, Landroidx/media3/extractor/mp4/Track;->sampleDescriptionEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    return-object p0
.end method


# virtual methods
.method public buildUpon()Landroidx/media3/extractor/mp4/Track$Builder;
    .locals 2

    .line 400
    new-instance v0, Landroidx/media3/extractor/mp4/Track$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/extractor/mp4/Track$Builder;-><init>(Landroidx/media3/extractor/mp4/Track;Landroidx/media3/extractor/mp4/Track$1;)V

    return-object v0
.end method

.method public copyWithFormat(Landroidx/media3/common/Format;)Landroidx/media3/extractor/mp4/Track;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 422
    invoke-virtual {p0}, Landroidx/media3/extractor/mp4/Track;->buildUpon()Landroidx/media3/extractor/mp4/Track$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/media3/extractor/mp4/Track$Builder;->setFormat(Landroidx/media3/common/Format;)Landroidx/media3/extractor/mp4/Track$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/extractor/mp4/Track$Builder;->build()Landroidx/media3/extractor/mp4/Track;

    move-result-object p1

    return-object p1
.end method

.method public copyWithoutEditLists()Landroidx/media3/extractor/mp4/Track;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 430
    invoke-virtual {p0}, Landroidx/media3/extractor/mp4/Track;->buildUpon()Landroidx/media3/extractor/mp4/Track$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/media3/extractor/mp4/Track$Builder;->setEditListDurations(Lcom/google/common/primitives/ImmutableLongArray;)Landroidx/media3/extractor/mp4/Track$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroidx/media3/extractor/mp4/Track$Builder;->setEditListMediaTimes(Lcom/google/common/primitives/ImmutableLongArray;)Landroidx/media3/extractor/mp4/Track$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/extractor/mp4/Track$Builder;->build()Landroidx/media3/extractor/mp4/Track;

    move-result-object v0

    return-object v0
.end method

.method public getSampleDescriptionEncryptionBox(I)Landroidx/media3/extractor/mp4/TrackEncryptionBox;
    .locals 1

    .line 412
    iget-object v0, p0, Landroidx/media3/extractor/mp4/Track;->sampleDescriptionEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 414
    :cond_0
    aget-object p1, v0, p1

    return-object p1
.end method
