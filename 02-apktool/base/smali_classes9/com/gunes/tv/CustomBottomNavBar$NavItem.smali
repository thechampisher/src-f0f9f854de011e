.class public final Lcom/gunes/tv/CustomBottomNavBar$NavItem;
.super Ljava/lang/Object;
.source "CustomBottomNavBar.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/CustomBottomNavBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NavItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B%\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u000f\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\t\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/CustomBottomNavBar$NavItem;",
        "",
        "id",
        "",
        "titleRes",
        "iconRes",
        "<init>",
        "(III)V",
        "getId",
        "()I",
        "getTitleRes",
        "getIconRes",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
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
.field private final iconRes:I

.field private final id:I

.field private final titleRes:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput p1, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->id:I

    .line 31
    iput p2, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->titleRes:I

    .line 32
    iput p3, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->iconRes:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/CustomBottomNavBar$NavItem;IIIILjava/lang/Object;)Lcom/gunes/tv/CustomBottomNavBar$NavItem;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->id:I

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->titleRes:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->iconRes:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->copy(III)Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->id:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->titleRes:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->iconRes:I

    return v0
.end method

.method public final copy(III)Lcom/gunes/tv/CustomBottomNavBar$NavItem;
    .locals 1

    new-instance v0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    invoke-direct {v0, p1, p2, p3}, Lcom/gunes/tv/CustomBottomNavBar$NavItem;-><init>(III)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    iget v1, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->id:I

    iget v3, p1, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->id:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->titleRes:I

    iget v3, p1, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->titleRes:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->iconRes:I

    iget p1, p1, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->iconRes:I

    if-eq v1, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getIconRes()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->iconRes:I

    return v0
.end method

.method public final getId()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->id:I

    return v0
.end method

.method public final getTitleRes()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->titleRes:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->titleRes:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->iconRes:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->id:I

    iget v1, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->titleRes:I

    iget v2, p0, Lcom/gunes/tv/CustomBottomNavBar$NavItem;->iconRes:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "NavItem(id="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", titleRes="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", iconRes="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
