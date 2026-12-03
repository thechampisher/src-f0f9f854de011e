.class public final Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;
.super Ljava/lang/Object;
.source "GunesAudioStudioOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesAudioStudioOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AudioContextSnapshot"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0012\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003JA\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00062\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0006H\u00c6\u0001J\u0013\u0010\u0016\u001a\u00020\u00032\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u0006H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0002\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u000bR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\r\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;",
        "",
        "isLive",
        "",
        "isRadio",
        "channelId",
        "",
        "title",
        "category",
        "<init>",
        "(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "()Z",
        "getChannelId",
        "()Ljava/lang/String;",
        "getTitle",
        "getCategory",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field public static final $stable:I


# instance fields
.field private final category:Ljava/lang/String;

.field private final channelId:Ljava/lang/String;

.field private final isLive:Z

.field private final isRadio:Z

.field private final title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-boolean p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive:Z

    .line 44
    iput-boolean p2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio:Z

    .line 45
    iput-object p3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->channelId:Ljava/lang/String;

    .line 46
    iput-object p4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->title:Ljava/lang/String;

    .line 47
    iput-object p5, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->category:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-boolean p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive:Z

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-boolean p2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio:Z

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->channelId:Ljava/lang/String;

    :cond_2
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_3

    iget-object p4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->title:Ljava/lang/String;

    :cond_3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_4

    iget-object p5, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->category:Ljava/lang/String;

    :cond_4
    move-object p6, p4

    move-object p7, p5

    move p4, p2

    move-object p5, p3

    move-object p2, p0

    move p3, p1

    invoke-virtual/range {p2 .. p7}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->copy(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive:Z

    return v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio:Z

    return v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->channelId:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->category:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;
    .locals 6

    new-instance v0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;-><init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive:Z

    iget-boolean v3, p1, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio:Z

    iget-boolean v3, p1, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->channelId:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->channelId:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->category:Ljava/lang/String;

    iget-object p1, p1, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->category:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getCategory()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->category:Ljava/lang/String;

    return-object v0
.end method

.method public final getChannelId()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->channelId:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->channelId:Ljava/lang/String;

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

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->title:Ljava/lang/String;

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->category:Ljava/lang/String;

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    return v0
.end method

.method public final isLive()Z
    .locals 1

    .line 43
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive:Z

    return v0
.end method

.method public final isRadio()Z
    .locals 1

    .line 44
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive:Z

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio:Z

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->channelId:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->title:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->category:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "AudioContextSnapshot(isLive="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isRadio="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", channelId="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", title="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", category="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
