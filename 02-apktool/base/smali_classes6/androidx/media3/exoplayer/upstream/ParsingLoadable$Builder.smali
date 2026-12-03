.class public final Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;
.super Ljava/lang/Object;
.source "ParsingLoadable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/upstream/ParsingLoadable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final dataSource:Landroidx/media3/datasource/DataSource;

.field private final dataSpec:Landroidx/media3/datasource/DataSpec;

.field private final parser:Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private steeredPathwayId:Ljava/lang/String;

.field private final type:I


# direct methods
.method public constructor <init>(Landroidx/media3/datasource/DataSource;Landroid/net/Uri;ILandroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/datasource/DataSource;",
            "Landroid/net/Uri;",
            "I",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<",
            "+TT;>;)V"
        }
    .end annotation

    .line 79
    new-instance v0, Landroidx/media3/datasource/DataSpec$Builder;

    invoke-direct {v0}, Landroidx/media3/datasource/DataSpec$Builder;-><init>()V

    .line 81
    invoke-virtual {v0, p2}, Landroidx/media3/datasource/DataSpec$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroidx/media3/datasource/DataSpec$Builder;->setFlags(I)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object p2

    .line 79
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;-><init>(Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;ILandroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;)V

    return-void
.end method

.method public constructor <init>(Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;ILandroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/datasource/DataSource;",
            "Landroidx/media3/datasource/DataSpec;",
            "I",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<",
            "+TT;>;)V"
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;->dataSource:Landroidx/media3/datasource/DataSource;

    .line 100
    iput-object p2, p0, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;->dataSpec:Landroidx/media3/datasource/DataSpec;

    .line 101
    iput p3, p0, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;->type:I

    .line 102
    iput-object p4, p0, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;->parser:Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;)Landroidx/media3/datasource/DataSource;
    .locals 0

    .line 62
    iget-object p0, p0, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;->dataSource:Landroidx/media3/datasource/DataSource;

    return-object p0
.end method

.method static synthetic access$200(Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;)Landroidx/media3/datasource/DataSpec;
    .locals 0

    .line 62
    iget-object p0, p0, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;->dataSpec:Landroidx/media3/datasource/DataSpec;

    return-object p0
.end method

.method static synthetic access$300(Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;)I
    .locals 0

    .line 62
    iget p0, p0, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;->type:I

    return p0
.end method

.method static synthetic access$400(Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;)Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;
    .locals 0

    .line 62
    iget-object p0, p0, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;->parser:Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;

    return-object p0
.end method

.method static synthetic access$500(Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;)Ljava/lang/String;
    .locals 0

    .line 62
    iget-object p0, p0, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;->steeredPathwayId:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public build()Landroidx/media3/exoplayer/upstream/ParsingLoadable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable<",
            "TT;>;"
        }
    .end annotation

    .line 119
    new-instance v0, Landroidx/media3/exoplayer/upstream/ParsingLoadable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/exoplayer/upstream/ParsingLoadable;-><init>(Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;Landroidx/media3/exoplayer/upstream/ParsingLoadable$1;)V

    return-object v0
.end method

.method public setSteeredPathwayId(Ljava/lang/String;)Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder<",
            "TT;>;"
        }
    .end annotation

    .line 113
    iput-object p1, p0, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Builder;->steeredPathwayId:Ljava/lang/String;

    return-object p0
.end method
