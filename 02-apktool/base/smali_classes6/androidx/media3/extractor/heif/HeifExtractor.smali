.class public final Landroidx/media3/extractor/heif/HeifExtractor;
.super Ljava/lang/Object;
.source "HeifExtractor.java"

# interfaces
.implements Landroidx/media3/extractor/Extractor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/extractor/heif/HeifExtractor$Flags;
    }
.end annotation


# static fields
.field public static final FLAG_READ_IMAGE:I = 0x1


# instance fields
.field private activeExtractor:Landroidx/media3/extractor/Extractor;

.field private extractorOutput:Landroidx/media3/extractor/ExtractorOutput;

.field private final imageExtractor:Landroidx/media3/extractor/Extractor;

.field private pendingSeek:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final videoExtractor:Landroidx/media3/extractor/Extractor;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-direct {p0, v0}, Landroidx/media3/extractor/heif/HeifExtractor;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Landroidx/media3/extractor/SingleSampleExtractor;

    const/4 v1, -0x1

    const-string v2, "image/heif"

    invoke-direct {v0, v1, v1, v2}, Landroidx/media3/extractor/SingleSampleExtractor;-><init>(IILjava/lang/String;)V

    iput-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->imageExtractor:Landroidx/media3/extractor/Extractor;

    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 85
    :cond_0
    new-instance p1, Landroidx/media3/extractor/heif/HeicMotionPhotoExtractor;

    invoke-direct {p1}, Landroidx/media3/extractor/heif/HeicMotionPhotoExtractor;-><init>()V

    :goto_0
    iput-object p1, p0, Landroidx/media3/extractor/heif/HeifExtractor;->videoExtractor:Landroidx/media3/extractor/Extractor;

    return-void
.end method

.method private assignActiveExtractor(Landroidx/media3/extractor/ExtractorInput;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "this.activeExtractor"
        }
    .end annotation

    .line 134
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->activeExtractor:Landroidx/media3/extractor/Extractor;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 137
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->videoExtractor:Landroidx/media3/extractor/Extractor;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/extractor/Extractor;

    invoke-interface {v0, p1}, Landroidx/media3/extractor/Extractor;->sniff(Landroidx/media3/extractor/ExtractorInput;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->videoExtractor:Landroidx/media3/extractor/Extractor;

    goto :goto_1

    :cond_1
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->imageExtractor:Landroidx/media3/extractor/Extractor;

    :goto_1
    iput-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->activeExtractor:Landroidx/media3/extractor/Extractor;

    .line 138
    invoke-interface {p1}, Landroidx/media3/extractor/ExtractorInput;->resetPeekPosition()V

    .line 139
    iget-object p1, p0, Landroidx/media3/extractor/heif/HeifExtractor;->pendingSeek:Landroid/util/Pair;

    if-eqz p1, :cond_2

    .line 140
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->activeExtractor:Landroidx/media3/extractor/Extractor;

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object p1, p0, Landroidx/media3/extractor/heif/HeifExtractor;->pendingSeek:Landroid/util/Pair;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v0, v1, v2, v3, v4}, Landroidx/media3/extractor/Extractor;->seek(JJ)V

    const/4 p1, 0x0

    .line 141
    iput-object p1, p0, Landroidx/media3/extractor/heif/HeifExtractor;->pendingSeek:Landroid/util/Pair;

    .line 143
    :cond_2
    iget-object p1, p0, Landroidx/media3/extractor/heif/HeifExtractor;->activeExtractor:Landroidx/media3/extractor/Extractor;

    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->extractorOutput:Landroidx/media3/extractor/ExtractorOutput;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/extractor/ExtractorOutput;

    invoke-interface {p1, v0}, Landroidx/media3/extractor/Extractor;->init(Landroidx/media3/extractor/ExtractorOutput;)V

    return-void
.end method


# virtual methods
.method public init(Landroidx/media3/extractor/ExtractorOutput;)V
    .locals 1

    .line 99
    iput-object p1, p0, Landroidx/media3/extractor/heif/HeifExtractor;->extractorOutput:Landroidx/media3/extractor/ExtractorOutput;

    .line 100
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->videoExtractor:Landroidx/media3/extractor/Extractor;

    if-nez v0, :cond_0

    .line 101
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->imageExtractor:Landroidx/media3/extractor/Extractor;

    iput-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->activeExtractor:Landroidx/media3/extractor/Extractor;

    .line 102
    invoke-interface {v0, p1}, Landroidx/media3/extractor/Extractor;->init(Landroidx/media3/extractor/ExtractorOutput;)V

    :cond_0
    return-void
.end method

.method public read(Landroidx/media3/extractor/ExtractorInput;Landroidx/media3/extractor/PositionHolder;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->activeExtractor:Landroidx/media3/extractor/Extractor;

    if-nez v0, :cond_0

    .line 110
    invoke-direct {p0, p1}, Landroidx/media3/extractor/heif/HeifExtractor;->assignActiveExtractor(Landroidx/media3/extractor/ExtractorInput;)V

    .line 112
    :cond_0
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->activeExtractor:Landroidx/media3/extractor/Extractor;

    invoke-interface {v0, p1, p2}, Landroidx/media3/extractor/Extractor;->read(Landroidx/media3/extractor/ExtractorInput;Landroidx/media3/extractor/PositionHolder;)I

    move-result p1

    return p1
.end method

.method public release()V
    .locals 1

    .line 126
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->videoExtractor:Landroidx/media3/extractor/Extractor;

    if-eqz v0, :cond_0

    .line 127
    invoke-interface {v0}, Landroidx/media3/extractor/Extractor;->release()V

    .line 129
    :cond_0
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->imageExtractor:Landroidx/media3/extractor/Extractor;

    invoke-interface {v0}, Landroidx/media3/extractor/Extractor;->release()V

    return-void
.end method

.method public seek(JJ)V
    .locals 1

    .line 117
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->activeExtractor:Landroidx/media3/extractor/Extractor;

    if-eqz v0, :cond_0

    .line 118
    invoke-interface {v0, p1, p2, p3, p4}, Landroidx/media3/extractor/Extractor;->seek(JJ)V

    return-void

    .line 120
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/extractor/heif/HeifExtractor;->pendingSeek:Landroid/util/Pair;

    return-void
.end method

.method public sniff(Landroidx/media3/extractor/ExtractorInput;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    iget-object v0, p0, Landroidx/media3/extractor/heif/HeifExtractor;->videoExtractor:Landroidx/media3/extractor/Extractor;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Landroidx/media3/extractor/Extractor;->sniff(Landroidx/media3/extractor/ExtractorInput;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 93
    :cond_0
    invoke-interface {p1}, Landroidx/media3/extractor/ExtractorInput;->resetPeekPosition()V

    const/4 v0, 0x0

    .line 94
    invoke-static {p1, v0}, Landroidx/media3/extractor/heif/HeifSniffer;->sniff(Landroidx/media3/extractor/ExtractorInput;Z)Z

    move-result p1

    return p1
.end method
