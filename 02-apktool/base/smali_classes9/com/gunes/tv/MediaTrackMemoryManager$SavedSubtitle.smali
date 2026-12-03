.class public final Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;
.super Ljava/lang/Object;
.source "MediaTrackMemoryManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/MediaTrackMemoryManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SavedSubtitle"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\tH\u00c6\u0003JA\u0010\u0019\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001J\t\u0010\u001f\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000fR\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006 "
    }
    d2 = {
        "Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;",
        "",
        "type",
        "Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;",
        "languageCode",
        "",
        "label",
        "uriOrUrl",
        "delayMs",
        "",
        "<init>",
        "(Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V",
        "getType",
        "()Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;",
        "getLanguageCode",
        "()Ljava/lang/String;",
        "getLabel",
        "getUriOrUrl",
        "getDelayMs",
        "()J",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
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
.field public static final $stable:I


# instance fields
.field private final delayMs:J

.field private final label:Ljava/lang/String;

.field private final languageCode:Ljava/lang/String;

.field private final type:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

.field private final uriOrUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 1

    const-string/jumbo v0, "type"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->type:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    .line 31
    iput-object p2, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->languageCode:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->label:Ljava/lang/String;

    .line 33
    iput-object p4, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->uriOrUrl:Ljava/lang/String;

    .line 34
    iput-wide p5, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->delayMs:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILjava/lang/Object;)Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;
    .locals 0

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->type:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->languageCode:Ljava/lang/String;

    :cond_1
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->label:Ljava/lang/String;

    :cond_2
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_3

    iget-object p4, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->uriOrUrl:Ljava/lang/String;

    :cond_3
    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_4

    iget-wide p5, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->delayMs:J

    :cond_4
    move-wide p7, p5

    move-object p5, p3

    move-object p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p8}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->copy(Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->type:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->languageCode:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->label:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->uriOrUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->delayMs:J

    return-wide v0
.end method

.method public final copy(Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;
    .locals 8

    const-string/jumbo v0, "type"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-wide v6, p5

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;-><init>(Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;

    iget-object v1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->type:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    iget-object v3, p1, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->type:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->languageCode:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->languageCode:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->label:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->label:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->uriOrUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->uriOrUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->delayMs:J

    iget-wide v5, p1, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->delayMs:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getDelayMs()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->delayMs:J

    return-wide v0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->label:Ljava/lang/String;

    return-object v0
.end method

.method public final getLanguageCode()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->languageCode:Ljava/lang/String;

    return-object v0
.end method

.method public final getType()Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->type:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    return-object v0
.end method

.method public final getUriOrUrl()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->uriOrUrl:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->type:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    invoke-virtual {v0}, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->languageCode:Ljava/lang/String;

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

    iget-object v1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->label:Ljava/lang/String;

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->uriOrUrl:Ljava/lang/String;

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->delayMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->type:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    iget-object v1, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->languageCode:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->label:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->uriOrUrl:Ljava/lang/String;

    iget-wide v4, p0, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->delayMs:J

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "SavedSubtitle(type="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", languageCode="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", label="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", uriOrUrl="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", delayMs="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
