.class public final Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;
.super Ljava/lang/Object;
.source "ContinuousLiveTsDataSource.kt"

# interfaces
.implements Landroidx/media3/datasource/DataSource$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/ContinuousLiveTsDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010\u0007\u001a\u00020\u0008H\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;",
        "Landroidx/media3/datasource/DataSource$Factory;",
        "upstreamFactory",
        "maxConsecutiveRetries",
        "",
        "<init>",
        "(Landroidx/media3/datasource/DataSource$Factory;I)V",
        "createDataSource",
        "Landroidx/media3/datasource/DataSource;",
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
.field private final maxConsecutiveRetries:I

.field private final upstreamFactory:Landroidx/media3/datasource/DataSource$Factory;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/media3/datasource/DataSource$Factory;I)V
    .locals 1

    const-string/jumbo v0, "upstreamFactory"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;->upstreamFactory:Landroidx/media3/datasource/DataSource$Factory;

    .line 39
    iput p2, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;->maxConsecutiveRetries:I

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/media3/datasource/DataSource$Factory;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/16 p2, 0xa

    .line 37
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;I)V

    return-void
.end method


# virtual methods
.method public createDataSource()Landroidx/media3/datasource/DataSource;
    .locals 7

    .line 42
    new-instance v0, Lcom/gunes/tv/ContinuousLiveTsDataSource;

    .line 43
    iget-object v1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;->upstreamFactory:Landroidx/media3/datasource/DataSource$Factory;

    invoke-interface {v1}, Landroidx/media3/datasource/DataSource$Factory;->createDataSource()Landroidx/media3/datasource/DataSource;

    move-result-object v1

    const-string v2, "createDataSource(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    iget v2, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;->maxConsecutiveRetries:I

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-wide/16 v3, 0x0

    .line 42
    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/ContinuousLiveTsDataSource;-><init>(Landroidx/media3/datasource/DataSource;IJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v0, Landroidx/media3/datasource/DataSource;

    return-object v0
.end method
