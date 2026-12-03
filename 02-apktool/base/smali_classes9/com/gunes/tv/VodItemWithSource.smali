.class public final Lcom/gunes/tv/VodItemWithSource;
.super Ljava/lang/Object;
.source "Database.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0016\u0010\u0004\u001a\u00020\u00058\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/VodItemWithSource;",
        "",
        "item",
        "Lcom/gunes/tv/VodItem;",
        "source",
        "Lcom/gunes/tv/VodSource;",
        "<init>",
        "(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;)V",
        "getItem",
        "()Lcom/gunes/tv/VodItem;",
        "getSource",
        "()Lcom/gunes/tv/VodSource;",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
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
.field private final item:Lcom/gunes/tv/VodItem;

.field private final source:Lcom/gunes/tv/VodSource;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "source"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-object p1, p0, Lcom/gunes/tv/VodItemWithSource;->item:Lcom/gunes/tv/VodItem;

    .line 153
    iput-object p2, p0, Lcom/gunes/tv/VodItemWithSource;->source:Lcom/gunes/tv/VodSource;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/VodItemWithSource;Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;ILjava/lang/Object;)Lcom/gunes/tv/VodItemWithSource;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/VodItemWithSource;->item:Lcom/gunes/tv/VodItem;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/VodItemWithSource;->source:Lcom/gunes/tv/VodSource;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodItemWithSource;->copy(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;)Lcom/gunes/tv/VodItemWithSource;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/gunes/tv/VodItem;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VodItemWithSource;->item:Lcom/gunes/tv/VodItem;

    return-object v0
.end method

.method public final component2()Lcom/gunes/tv/VodSource;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/VodItemWithSource;->source:Lcom/gunes/tv/VodSource;

    return-object v0
.end method

.method public final copy(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;)Lcom/gunes/tv/VodItemWithSource;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "source"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/VodItemWithSource;

    invoke-direct {v0, p1, p2}, Lcom/gunes/tv/VodItemWithSource;-><init>(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/VodItemWithSource;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/VodItemWithSource;

    iget-object v1, p0, Lcom/gunes/tv/VodItemWithSource;->item:Lcom/gunes/tv/VodItem;

    iget-object v3, p1, Lcom/gunes/tv/VodItemWithSource;->item:Lcom/gunes/tv/VodItem;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/VodItemWithSource;->source:Lcom/gunes/tv/VodSource;

    iget-object p1, p1, Lcom/gunes/tv/VodItemWithSource;->source:Lcom/gunes/tv/VodSource;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getItem()Lcom/gunes/tv/VodItem;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/gunes/tv/VodItemWithSource;->item:Lcom/gunes/tv/VodItem;

    return-object v0
.end method

.method public final getSource()Lcom/gunes/tv/VodSource;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/gunes/tv/VodItemWithSource;->source:Lcom/gunes/tv/VodSource;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/gunes/tv/VodItemWithSource;->item:Lcom/gunes/tv/VodItem;

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/VodItemWithSource;->source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/gunes/tv/VodItemWithSource;->item:Lcom/gunes/tv/VodItem;

    iget-object v1, p0, Lcom/gunes/tv/VodItemWithSource;->source:Lcom/gunes/tv/VodSource;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "VodItemWithSource(item="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", source="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
