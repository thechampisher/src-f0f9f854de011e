.class public final Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;
.super Ljava/lang/Object;
.source "HlsVideoDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/HlsVideoDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HlsManifestAnalysis"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0015\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005\u0012\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\n0\u0005\u0012\u0006\u0010\u000b\u001a\u00020\u000c\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0004\u0008\u000f\u0010\u0010J\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u00c6\u0003J\u000f\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005H\u00c6\u0003J\u000f\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\n0\u0005H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u000cH\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u000eH\u00c6\u0003JW\u0010 \u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u000e\u0008\u0002\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00052\u000e\u0008\u0002\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00052\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\r\u001a\u00020\u000eH\u00c6\u0001J\u0013\u0010!\u001a\u00020\u000e2\u0008\u0010\"\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010#\u001a\u00020$H\u00d6\u0001J\t\u0010%\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0017\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014R\u0017\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\n0\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0014R\u0011\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u0019\u00a8\u0006&"
    }
    d2 = {
        "Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;",
        "",
        "masterUrl",
        "",
        "qualities",
        "",
        "Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;",
        "audioTracks",
        "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
        "subtitleTracks",
        "Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;",
        "durationSec",
        "",
        "isProgressive",
        "",
        "<init>",
        "(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZ)V",
        "getMasterUrl",
        "()Ljava/lang/String;",
        "getQualities",
        "()Ljava/util/List;",
        "getAudioTracks",
        "getSubtitleTracks",
        "getDurationSec",
        "()D",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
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
.field private final audioTracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
            ">;"
        }
    .end annotation
.end field

.field private final durationSec:D

.field private final isProgressive:Z

.field private final masterUrl:Ljava/lang/String;

.field private final qualities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;",
            ">;"
        }
    .end annotation
.end field

.field private final subtitleTracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;",
            ">;DZ)V"
        }
    .end annotation

    const-string v0, "masterUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "qualities"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "audioTracks"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "subtitleTracks"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->masterUrl:Ljava/lang/String;

    .line 131
    iput-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->qualities:Ljava/util/List;

    .line 132
    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->audioTracks:Ljava/util/List;

    .line 133
    iput-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->subtitleTracks:Ljava/util/List;

    .line 134
    iput-wide p5, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->durationSec:D

    .line 135
    iput-boolean p7, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->isProgressive:Z

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 9

    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move v8, v0

    goto :goto_0

    :cond_0
    move/from16 v8, p7

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-wide v6, p5

    .line 129
    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;
    .locals 0

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->masterUrl:Ljava/lang/String;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->qualities:Ljava/util/List;

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->audioTracks:Ljava/util/List;

    :cond_2
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_3

    iget-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->subtitleTracks:Ljava/util/List;

    :cond_3
    and-int/lit8 p9, p8, 0x10

    if-eqz p9, :cond_4

    iget-wide p5, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->durationSec:D

    :cond_4
    and-int/lit8 p8, p8, 0x20

    if-eqz p8, :cond_5

    iget-boolean p7, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->isProgressive:Z

    :cond_5
    move p9, p7

    move-wide p7, p5

    move-object p5, p3

    move-object p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p9}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->copy(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZ)Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->masterUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->qualities:Ljava/util/List;

    return-object v0
.end method

.method public final component3()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->audioTracks:Ljava/util/List;

    return-object v0
.end method

.method public final component4()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->subtitleTracks:Ljava/util/List;

    return-object v0
.end method

.method public final component5()D
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->durationSec:D

    return-wide v0
.end method

.method public final component6()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->isProgressive:Z

    return v0
.end method

.method public final copy(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZ)Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;",
            ">;DZ)",
            "Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;"
        }
    .end annotation

    const-string v0, "masterUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "qualities"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "audioTracks"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "subtitleTracks"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-wide v6, p5

    move/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->masterUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->masterUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->qualities:Ljava/util/List;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->qualities:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->audioTracks:Ljava/util/List;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->audioTracks:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->subtitleTracks:Ljava/util/List;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->subtitleTracks:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->durationSec:D

    iget-wide v5, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->durationSec:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget-boolean v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->isProgressive:Z

    iget-boolean p1, p1, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->isProgressive:Z

    if-eq v1, p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAudioTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
            ">;"
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->audioTracks:Ljava/util/List;

    return-object v0
.end method

.method public final getDurationSec()D
    .locals 2

    .line 134
    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->durationSec:D

    return-wide v0
.end method

.method public final getMasterUrl()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->masterUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getQualities()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;",
            ">;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->qualities:Ljava/util/List;

    return-object v0
.end method

.method public final getSubtitleTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;",
            ">;"
        }
    .end annotation

    .line 133
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->subtitleTracks:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->masterUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->qualities:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->audioTracks:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->subtitleTracks:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->durationSec:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->isProgressive:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isProgressive()Z
    .locals 1

    .line 135
    iget-boolean v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->isProgressive:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->masterUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->qualities:Ljava/util/List;

    iget-object v2, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->audioTracks:Ljava/util/List;

    iget-object v3, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->subtitleTracks:Ljava/util/List;

    iget-wide v4, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->durationSec:D

    iget-boolean v6, p0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->isProgressive:Z

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "HlsManifestAnalysis(masterUrl="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", qualities="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", audioTracks="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", subtitleTracks="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", durationSec="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, ", isProgressive="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
