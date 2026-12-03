.class public final Landroidx/media3/exoplayer/dash/manifest/Location;
.super Ljava/lang/Object;
.source "Location.java"


# instance fields
.field public final serviceLocation:Ljava/lang/String;

.field public final url:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/net/Uri;)V
    .locals 1

    .line 39
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroidx/media3/exoplayer/dash/manifest/Location;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Landroidx/media3/exoplayer/dash/manifest/Location;->url:Landroid/net/Uri;

    .line 50
    iput-object p2, p0, Landroidx/media3/exoplayer/dash/manifest/Location;->serviceLocation:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 58
    :cond_0
    instance-of v1, p1, Landroidx/media3/exoplayer/dash/manifest/Location;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 61
    :cond_1
    check-cast p1, Landroidx/media3/exoplayer/dash/manifest/Location;

    .line 62
    iget-object v1, p0, Landroidx/media3/exoplayer/dash/manifest/Location;->url:Landroid/net/Uri;

    iget-object v3, p1, Landroidx/media3/exoplayer/dash/manifest/Location;->url:Landroid/net/Uri;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Landroidx/media3/exoplayer/dash/manifest/Location;->serviceLocation:Ljava/lang/String;

    iget-object p1, p1, Landroidx/media3/exoplayer/dash/manifest/Location;->serviceLocation:Ljava/lang/String;

    .line 63
    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public hashCode()I
    .locals 2

    .line 68
    iget-object v0, p0, Landroidx/media3/exoplayer/dash/manifest/Location;->url:Landroid/net/Uri;

    iget-object v1, p0, Landroidx/media3/exoplayer/dash/manifest/Location;->serviceLocation:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
