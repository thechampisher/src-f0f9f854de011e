.class public Landroidx/media3/extractor/metadata/Chapter$Builder;
.super Ljava/lang/Object;
.source "Chapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/extractor/metadata/Chapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private endTimeMs:J

.field private isHidden:Z

.field private startTimeMs:J

.field private title:Landroidx/media3/common/Label;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 54
    iput-wide v0, p0, Landroidx/media3/extractor/metadata/Chapter$Builder;->startTimeMs:J

    .line 55
    iput-wide v0, p0, Landroidx/media3/extractor/metadata/Chapter$Builder;->endTimeMs:J

    return-void
.end method


# virtual methods
.method public build()Landroidx/media3/extractor/metadata/Chapter;
    .locals 7

    .line 112
    new-instance v0, Landroidx/media3/extractor/metadata/ChapterImpl;

    iget-wide v1, p0, Landroidx/media3/extractor/metadata/Chapter$Builder;->startTimeMs:J

    iget-wide v3, p0, Landroidx/media3/extractor/metadata/Chapter$Builder;->endTimeMs:J

    iget-boolean v5, p0, Landroidx/media3/extractor/metadata/Chapter$Builder;->isHidden:Z

    iget-object v6, p0, Landroidx/media3/extractor/metadata/Chapter$Builder;->title:Landroidx/media3/common/Label;

    invoke-direct/range {v0 .. v6}, Landroidx/media3/extractor/metadata/ChapterImpl;-><init>(JJZLandroidx/media3/common/Label;)V

    return-object v0
.end method

.method public setEndTimeMs(J)Landroidx/media3/extractor/metadata/Chapter$Builder;
    .locals 0

    .line 80
    iput-wide p1, p0, Landroidx/media3/extractor/metadata/Chapter$Builder;->endTimeMs:J

    return-object p0
.end method

.method public setHidden(Z)Landroidx/media3/extractor/metadata/Chapter$Builder;
    .locals 0

    .line 93
    iput-boolean p1, p0, Landroidx/media3/extractor/metadata/Chapter$Builder;->isHidden:Z

    return-object p0
.end method

.method public setStartTimeMs(J)Landroidx/media3/extractor/metadata/Chapter$Builder;
    .locals 0

    .line 67
    iput-wide p1, p0, Landroidx/media3/extractor/metadata/Chapter$Builder;->startTimeMs:J

    return-object p0
.end method

.method public setTitle(Landroidx/media3/common/Label;)Landroidx/media3/extractor/metadata/Chapter$Builder;
    .locals 0

    .line 106
    iput-object p1, p0, Landroidx/media3/extractor/metadata/Chapter$Builder;->title:Landroidx/media3/common/Label;

    return-object p0
.end method
