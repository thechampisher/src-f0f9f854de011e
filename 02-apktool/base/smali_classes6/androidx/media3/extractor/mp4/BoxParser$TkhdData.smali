.class final Landroidx/media3/extractor/mp4/BoxParser$TkhdData;
.super Ljava/lang/Object;
.source "BoxParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/extractor/mp4/BoxParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TkhdData"
.end annotation


# instance fields
.field private final alternateGroup:I

.field private final duration:J

.field private final height:I

.field private final id:I

.field private final mirrorHorizontal:Z

.field private final rotationDegrees:I

.field private final width:I


# direct methods
.method public constructor <init>(IJIIZII)V
    .locals 0

    .line 2745
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2746
    iput p1, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->id:I

    .line 2747
    iput-wide p2, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->duration:J

    .line 2748
    iput p4, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->alternateGroup:I

    .line 2749
    iput p5, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->rotationDegrees:I

    .line 2750
    iput-boolean p6, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->mirrorHorizontal:Z

    .line 2751
    iput p7, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->width:I

    .line 2752
    iput p8, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->height:I

    return-void
.end method

.method static synthetic access$000(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)J
    .locals 2

    .line 2728
    iget-wide v0, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->duration:J

    return-wide v0
.end method

.method static synthetic access$1300(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)Z
    .locals 0

    .line 2728
    iget-boolean p0, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->mirrorHorizontal:Z

    return p0
.end method

.method static synthetic access$1400(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)I
    .locals 0

    .line 2728
    iget p0, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->rotationDegrees:I

    return p0
.end method

.method static synthetic access$200(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)I
    .locals 0

    .line 2728
    iget p0, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->alternateGroup:I

    return p0
.end method

.method static synthetic access$500(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)I
    .locals 0

    .line 2728
    iget p0, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->id:I

    return p0
.end method

.method static synthetic access$700(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)I
    .locals 0

    .line 2728
    iget p0, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->width:I

    return p0
.end method

.method static synthetic access$800(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)I
    .locals 0

    .line 2728
    iget p0, p0, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->height:I

    return p0
.end method
