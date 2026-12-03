.class public final Lcom/gunes/tv/SubtitleManager$OsData;
.super Ljava/lang/Object;
.source "SubtitleManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SubtitleManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OsData"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/gunes/tv/SubtitleManager$OsData;",
        "",
        "id",
        "",
        "attributes",
        "Lcom/gunes/tv/SubtitleManager$OsAttributes;",
        "<init>",
        "(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OsAttributes;)V",
        "getId",
        "()Ljava/lang/String;",
        "getAttributes",
        "()Lcom/gunes/tv/SubtitleManager$OsAttributes;",
        "component1",
        "component2",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final attributes:Lcom/gunes/tv/SubtitleManager$OsAttributes;

.field private final id:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OsAttributes;)V
    .locals 1

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attributes"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 396
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 397
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$OsData;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$OsData;->attributes:Lcom/gunes/tv/SubtitleManager$OsAttributes;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/SubtitleManager$OsData;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OsAttributes;ILjava/lang/Object;)Lcom/gunes/tv/SubtitleManager$OsData;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$OsData;->id:Ljava/lang/String;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager$OsData;->attributes:Lcom/gunes/tv/SubtitleManager$OsAttributes;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$OsData;->copy(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OsAttributes;)Lcom/gunes/tv/SubtitleManager$OsData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OsData;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Lcom/gunes/tv/SubtitleManager$OsAttributes;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OsData;->attributes:Lcom/gunes/tv/SubtitleManager$OsAttributes;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OsAttributes;)Lcom/gunes/tv/SubtitleManager$OsData;
    .locals 1

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attributes"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/SubtitleManager$OsData;

    invoke-direct {v0, p1, p2}, Lcom/gunes/tv/SubtitleManager$OsData;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OsAttributes;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/SubtitleManager$OsData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/SubtitleManager$OsData;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$OsData;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/SubtitleManager$OsData;->id:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$OsData;->attributes:Lcom/gunes/tv/SubtitleManager$OsAttributes;

    iget-object p1, p1, Lcom/gunes/tv/SubtitleManager$OsData;->attributes:Lcom/gunes/tv/SubtitleManager$OsAttributes;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getAttributes()Lcom/gunes/tv/SubtitleManager$OsAttributes;
    .locals 1

    .line 397
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OsData;->attributes:Lcom/gunes/tv/SubtitleManager$OsAttributes;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 397
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OsData;->id:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OsData;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$OsData;->attributes:Lcom/gunes/tv/SubtitleManager$OsAttributes;

    invoke-virtual {v1}, Lcom/gunes/tv/SubtitleManager$OsAttributes;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OsData;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$OsData;->attributes:Lcom/gunes/tv/SubtitleManager$OsAttributes;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "OsData(id="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", attributes="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
