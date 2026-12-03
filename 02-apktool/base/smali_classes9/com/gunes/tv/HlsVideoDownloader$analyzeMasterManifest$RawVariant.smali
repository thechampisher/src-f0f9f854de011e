.class public final Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;
.super Ljava/lang/Object;
.source "HlsVideoDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HlsVideoDownloader;->analyzeMasterManifest(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RawVariant"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0017\n\u0002\u0010\u000b\n\u0002\u0008\u0004*\u0001\u0000\u0008\u008a\u0008\u0018\u00002\u00020\u0001B;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0008\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\n\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003JN\u0010\u001c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u001dJ\u0013\u0010\u001e\u001a\u00020\u001f2\u0008\u0010 \u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010!\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\"\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000eR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u000eR\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u000e\u00a8\u0006#"
    }
    d2 = {
        "com/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant",
        "",
        "url",
        "",
        "height",
        "",
        "bandwidth",
        "",
        "codecs",
        "audioGroup",
        "subtitleGroup",
        "<init>",
        "(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getUrl",
        "()Ljava/lang/String;",
        "getHeight",
        "()I",
        "getBandwidth",
        "()J",
        "getCodecs",
        "getAudioGroup",
        "getSubtitleGroup",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;",
        "equals",
        "",
        "other",
        "hashCode",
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


# instance fields
.field private final audioGroup:Ljava/lang/String;

.field private final bandwidth:J

.field private final codecs:Ljava/lang/String;

.field private final height:I

.field private final subtitleGroup:Ljava/lang/String;

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "codecs"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 947
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 948
    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->url:Ljava/lang/String;

    .line 949
    iput p2, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->height:I

    .line 950
    iput-wide p3, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->bandwidth:J

    .line 951
    iput-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->codecs:Ljava/lang/String;

    .line 952
    iput-object p6, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->audioGroup:Ljava/lang/String;

    .line 953
    iput-object p7, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->subtitleGroup:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;
    .locals 0

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->url:Ljava/lang/String;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget p2, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->height:I

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    iget-wide p3, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->bandwidth:J

    :cond_2
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_3

    iget-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->codecs:Ljava/lang/String;

    :cond_3
    and-int/lit8 p9, p8, 0x10

    if-eqz p9, :cond_4

    iget-object p6, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->audioGroup:Ljava/lang/String;

    :cond_4
    and-int/lit8 p8, p8, 0x20

    if-eqz p8, :cond_5

    iget-object p7, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->subtitleGroup:Ljava/lang/String;

    :cond_5
    move-object p8, p6

    move-object p9, p7

    move-object p7, p5

    move-wide p5, p3

    move-object p3, p1

    move p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p9}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->copy(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->height:I

    return v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->bandwidth:J

    return-wide v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->codecs:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->audioGroup:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->subtitleGroup:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;
    .locals 9

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "codecs"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;-><init>(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->url:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->url:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->height:I

    iget v3, p1, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->height:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->bandwidth:J

    iget-wide v5, p1, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->bandwidth:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->codecs:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->codecs:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->audioGroup:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->audioGroup:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->subtitleGroup:Ljava/lang/String;

    iget-object p1, p1, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->subtitleGroup:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAudioGroup()Ljava/lang/String;
    .locals 1

    .line 952
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->audioGroup:Ljava/lang/String;

    return-object v0
.end method

.method public final getBandwidth()J
    .locals 2

    .line 950
    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->bandwidth:J

    return-wide v0
.end method

.method public final getCodecs()Ljava/lang/String;
    .locals 1

    .line 951
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->codecs:Ljava/lang/String;

    return-object v0
.end method

.method public final getHeight()I
    .locals 1

    .line 949
    iget v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->height:I

    return v0
.end method

.method public final getSubtitleGroup()Ljava/lang/String;
    .locals 1

    .line 953
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->subtitleGroup:Ljava/lang/String;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    .line 948
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->url:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->height:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->bandwidth:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->codecs:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->audioGroup:Ljava/lang/String;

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

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->subtitleGroup:Ljava/lang/String;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->url:Ljava/lang/String;

    iget v1, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->height:I

    iget-wide v2, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->bandwidth:J

    iget-object v4, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->codecs:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->audioGroup:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->subtitleGroup:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "RawVariant(url="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", height="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", bandwidth="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", codecs="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", audioGroup="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", subtitleGroup="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
