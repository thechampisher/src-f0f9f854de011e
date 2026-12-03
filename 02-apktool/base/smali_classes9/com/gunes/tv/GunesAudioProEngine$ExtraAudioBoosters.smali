.class public final Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;
.super Ljava/lang/Object;
.source "GunesAudioProEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesAudioProEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ExtraAudioBoosters"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000b\n\u0002\u0010\u0008\n\u0002\u0008\u000b\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B/\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J1\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00032\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u000fH\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\nR\u0011\u0010\u000e\u001a\u00020\u000f8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;",
        "",
        "dialoguePlus",
        "",
        "nightExplosionGuard",
        "surround3dPlus",
        "deepBassPlus",
        "<init>",
        "(ZZZZ)V",
        "getDialoguePlus",
        "()Z",
        "getNightExplosionGuard",
        "getSurround3dPlus",
        "getDeepBassPlus",
        "activeCount",
        "",
        "getActiveCount",
        "()I",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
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
.field private final deepBassPlus:Z

.field private final dialoguePlus:Z

.field private final nightExplosionGuard:Z

.field private final surround3dPlus:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;-><init>(ZZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(ZZZZ)V
    .locals 0

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    iput-boolean p1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->dialoguePlus:Z

    .line 128
    iput-boolean p2, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->nightExplosionGuard:Z

    .line 129
    iput-boolean p3, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->surround3dPlus:Z

    .line 130
    iput-boolean p4, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->deepBassPlus:Z

    return-void
.end method

.method public synthetic constructor <init>(ZZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p6, p5, 0x1

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    move p2, v0

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    move p3, v0

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    move p4, v0

    .line 126
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;-><init>(ZZZZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;ZZZZILjava/lang/Object;)Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-boolean p1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->dialoguePlus:Z

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-boolean p2, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->nightExplosionGuard:Z

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-boolean p3, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->surround3dPlus:Z

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-boolean p4, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->deepBassPlus:Z

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->copy(ZZZZ)Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->dialoguePlus:Z

    return v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->nightExplosionGuard:Z

    return v0
.end method

.method public final component3()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->surround3dPlus:Z

    return v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->deepBassPlus:Z

    return v0
.end method

.method public final copy(ZZZZ)Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;
    .locals 1

    new-instance v0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;-><init>(ZZZZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->dialoguePlus:Z

    iget-boolean v3, p1, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->dialoguePlus:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->nightExplosionGuard:Z

    iget-boolean v3, p1, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->nightExplosionGuard:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->surround3dPlus:Z

    iget-boolean v3, p1, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->surround3dPlus:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->deepBassPlus:Z

    iget-boolean p1, p1, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->deepBassPlus:Z

    if-eq v1, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getActiveCount()I
    .locals 2

    .line 133
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->dialoguePlus:Z

    .line 134
    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->nightExplosionGuard:Z

    add-int/2addr v0, v1

    .line 135
    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->surround3dPlus:Z

    add-int/2addr v0, v1

    .line 136
    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->deepBassPlus:Z

    add-int/2addr v0, v1

    return v0
.end method

.method public final getDeepBassPlus()Z
    .locals 1

    .line 130
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->deepBassPlus:Z

    return v0
.end method

.method public final getDialoguePlus()Z
    .locals 1

    .line 127
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->dialoguePlus:Z

    return v0
.end method

.method public final getNightExplosionGuard()Z
    .locals 1

    .line 128
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->nightExplosionGuard:Z

    return v0
.end method

.method public final getSurround3dPlus()Z
    .locals 1

    .line 129
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->surround3dPlus:Z

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->dialoguePlus:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->nightExplosionGuard:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->surround3dPlus:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->deepBassPlus:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->dialoguePlus:Z

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->nightExplosionGuard:Z

    iget-boolean v2, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->surround3dPlus:Z

    iget-boolean v3, p0, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->deepBassPlus:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ExtraAudioBoosters(dialoguePlus="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", nightExplosionGuard="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", surround3dPlus="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", deepBassPlus="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
