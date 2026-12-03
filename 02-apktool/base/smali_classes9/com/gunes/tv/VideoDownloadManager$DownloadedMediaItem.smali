.class public final Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;
.super Ljava/lang/Object;
.source "VideoDownloadManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VideoDownloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DownloadedMediaItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u001f\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001Bg\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\u0006\u0010\u000c\u001a\u00020\u0003\u0012\u0008\u0010\r\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u000e\u001a\u00020\u000b\u0012\u0006\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0004\u0008\u0011\u0010\u0012J\t\u0010!\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010$\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010%\u001a\u00020\u0008H\u00c6\u0003J\u000b\u0010&\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\'\u001a\u00020\u000bH\u00c6\u0003J\t\u0010(\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010*\u001a\u00020\u000bH\u00c6\u0003J\t\u0010+\u001a\u00020\u0010H\u00c6\u0003J\u007f\u0010,\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u0010H\u00c6\u0001J\u0013\u0010-\u001a\u00020\u00102\u0008\u0010.\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010/\u001a\u000200H\u00d6\u0001J\t\u00101\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0014R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0014R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0014R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0014R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0014R\u0011\u0010\u000e\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001cR\u0011\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010 \u00a8\u00062"
    }
    d2 = {
        "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;",
        "",
        "title",
        "",
        "displayTitle",
        "subTitle",
        "posterUrl",
        "fileUri",
        "Landroid/net/Uri;",
        "filePath",
        "fileSizeBytes",
        "",
        "fileSizeFormatted",
        "quality",
        "downloadDate",
        "isSeries",
        "",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JZ)V",
        "getTitle",
        "()Ljava/lang/String;",
        "getDisplayTitle",
        "getSubTitle",
        "getPosterUrl",
        "getFileUri",
        "()Landroid/net/Uri;",
        "getFilePath",
        "getFileSizeBytes",
        "()J",
        "getFileSizeFormatted",
        "getQuality",
        "getDownloadDate",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final displayTitle:Ljava/lang/String;

.field private final downloadDate:J

.field private final filePath:Ljava/lang/String;

.field private final fileSizeBytes:J

.field private final fileSizeFormatted:Ljava/lang/String;

.field private final fileUri:Landroid/net/Uri;

.field private final isSeries:Z

.field private final posterUrl:Ljava/lang/String;

.field private final quality:Ljava/lang/String;

.field private final subTitle:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JZ)V
    .locals 1

    const-string/jumbo v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayTitle"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileUri"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileSizeFormatted"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->title:Ljava/lang/String;

    .line 73
    iput-object p2, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->displayTitle:Ljava/lang/String;

    .line 74
    iput-object p3, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->subTitle:Ljava/lang/String;

    .line 75
    iput-object p4, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->posterUrl:Ljava/lang/String;

    .line 76
    iput-object p5, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileUri:Landroid/net/Uri;

    .line 77
    iput-object p6, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->filePath:Ljava/lang/String;

    .line 78
    iput-wide p7, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeBytes:J

    .line 79
    iput-object p9, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeFormatted:Ljava/lang/String;

    .line 80
    iput-object p10, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->quality:Ljava/lang/String;

    .line 81
    iput-wide p11, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->downloadDate:J

    .line 82
    iput-boolean p13, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->isSeries:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JZILjava/lang/Object;)Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;
    .locals 12

    move/from16 v0, p14

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->title:Ljava/lang/String;

    :cond_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->displayTitle:Ljava/lang/String;

    goto :goto_0

    :cond_1
    move-object v1, p2

    :goto_0
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->subTitle:Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v2, p3

    :goto_1
    and-int/lit8 v3, v0, 0x8

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->posterUrl:Ljava/lang/String;

    goto :goto_2

    :cond_3
    move-object/from16 v3, p4

    :goto_2
    and-int/lit8 v4, v0, 0x10

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileUri:Landroid/net/Uri;

    goto :goto_3

    :cond_4
    move-object/from16 v4, p5

    :goto_3
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->filePath:Ljava/lang/String;

    goto :goto_4

    :cond_5
    move-object/from16 v5, p6

    :goto_4
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_6

    iget-wide v6, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeBytes:J

    goto :goto_5

    :cond_6
    move-wide/from16 v6, p7

    :goto_5
    and-int/lit16 v8, v0, 0x80

    if-eqz v8, :cond_7

    iget-object v8, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeFormatted:Ljava/lang/String;

    goto :goto_6

    :cond_7
    move-object/from16 v8, p9

    :goto_6
    and-int/lit16 v9, v0, 0x100

    if-eqz v9, :cond_8

    iget-object v9, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->quality:Ljava/lang/String;

    goto :goto_7

    :cond_8
    move-object/from16 v9, p10

    :goto_7
    and-int/lit16 v10, v0, 0x200

    if-eqz v10, :cond_9

    iget-wide v10, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->downloadDate:J

    goto :goto_8

    :cond_9
    move-wide/from16 v10, p11

    :goto_8
    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->isSeries:Z

    move/from16 p15, v0

    goto :goto_9

    :cond_a
    move/from16 p15, p13

    :goto_9
    move-object p2, p0

    move-object p3, p1

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    move-object/from16 p6, v3

    move-object/from16 p7, v4

    move-object/from16 p8, v5

    move-wide/from16 p9, v6

    move-object/from16 p11, v8

    move-object/from16 p12, v9

    move-wide/from16 p13, v10

    invoke-virtual/range {p2 .. p15}, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JZ)Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->downloadDate:J

    return-wide v0
.end method

.method public final component11()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->isSeries:Z

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->displayTitle:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->subTitle:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->posterUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Landroid/net/Uri;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileUri:Landroid/net/Uri;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->filePath:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeBytes:J

    return-wide v0
.end method

.method public final component8()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeFormatted:Ljava/lang/String;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->quality:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JZ)Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;
    .locals 15

    const-string/jumbo v0, "title"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayTitle"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileUri"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileSizeFormatted"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v7, p6

    move-wide/from16 v8, p7

    move-object/from16 v11, p10

    move-wide/from16 v12, p11

    move/from16 v14, p13

    invoke-direct/range {v1 .. v14}, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JZ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->displayTitle:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->displayTitle:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->subTitle:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->subTitle:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->posterUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->posterUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileUri:Landroid/net/Uri;

    iget-object v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileUri:Landroid/net/Uri;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->filePath:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->filePath:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-wide v3, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeBytes:J

    iget-wide v5, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeBytes:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeFormatted:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeFormatted:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->quality:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->quality:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget-wide v3, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->downloadDate:J

    iget-wide v5, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->downloadDate:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_b

    return v2

    :cond_b
    iget-boolean v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->isSeries:Z

    iget-boolean p1, p1, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->isSeries:Z

    if-eq v1, p1, :cond_c

    return v2

    :cond_c
    return v0
.end method

.method public final getDisplayTitle()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->displayTitle:Ljava/lang/String;

    return-object v0
.end method

.method public final getDownloadDate()J
    .locals 2

    .line 81
    iget-wide v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->downloadDate:J

    return-wide v0
.end method

.method public final getFilePath()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->filePath:Ljava/lang/String;

    return-object v0
.end method

.method public final getFileSizeBytes()J
    .locals 2

    .line 78
    iget-wide v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeBytes:J

    return-wide v0
.end method

.method public final getFileSizeFormatted()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeFormatted:Ljava/lang/String;

    return-object v0
.end method

.method public final getFileUri()Landroid/net/Uri;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileUri:Landroid/net/Uri;

    return-object v0
.end method

.method public final getPosterUrl()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->posterUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getQuality()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->quality:Ljava/lang/String;

    return-object v0
.end method

.method public final getSubTitle()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->subTitle:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 5

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->displayTitle:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->subTitle:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->posterUrl:Ljava/lang/String;

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileUri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->filePath:Ljava/lang/String;

    if-nez v1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v3, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeBytes:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeFormatted:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->quality:Ljava/lang/String;

    if-nez v1, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->downloadDate:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->isSeries:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isSeries()Z
    .locals 1

    .line 82
    iget-boolean v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->isSeries:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 15

    iget-object v0, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->displayTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->subTitle:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->posterUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileUri:Landroid/net/Uri;

    iget-object v5, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->filePath:Ljava/lang/String;

    iget-wide v6, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeBytes:J

    iget-object v8, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->fileSizeFormatted:Ljava/lang/String;

    iget-object v9, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->quality:Ljava/lang/String;

    iget-wide v10, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->downloadDate:J

    iget-boolean v12, p0, Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;->isSeries:Z

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "DownloadedMediaItem(title="

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", displayTitle="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", subTitle="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", posterUrl="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", fileUri="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", filePath="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", fileSizeBytes="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", fileSizeFormatted="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", quality="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", downloadDate="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", isSeries="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
