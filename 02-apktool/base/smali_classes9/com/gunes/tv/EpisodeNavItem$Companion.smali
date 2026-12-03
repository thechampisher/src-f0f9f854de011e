.class public final Lcom/gunes/tv/EpisodeNavItem$Companion;
.super Ljava/lang/Object;
.source "EpisodeNavItem.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/EpisodeNavItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/gunes/tv/EpisodeNavItem$Companion;",
        "",
        "<init>",
        "()V",
        "fromEpisode",
        "Lcom/gunes/tv/EpisodeNavItem;",
        "episode",
        "Lcom/gunes/tv/Episode;",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/EpisodeNavItem$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromEpisode(Lcom/gunes/tv/Episode;)Lcom/gunes/tv/EpisodeNavItem;
    .locals 4

    const-string v0, "episode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    new-instance v0, Lcom/gunes/tv/EpisodeNavItem;

    .line 14
    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getId()Ljava/lang/String;

    move-result-object v1

    .line 15
    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getTitle()Ljava/lang/String;

    move-result-object v2

    .line 16
    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getEpisodeNumber()I

    move-result v3

    .line 17
    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getSeasonNumber()I

    move-result p1

    .line 13
    invoke-direct {v0, v1, v2, v3, p1}, Lcom/gunes/tv/EpisodeNavItem;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    return-object v0
.end method
