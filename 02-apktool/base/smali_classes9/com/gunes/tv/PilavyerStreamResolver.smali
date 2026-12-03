.class public final Lcom/gunes/tv/PilavyerStreamResolver;
.super Ljava/lang/Object;
.source "IframeResolverPipeline.kt"

# interfaces
.implements Lcom/gunes/tv/NativeStreamResolver;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016J&\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\n\u001a\u00020\u00052\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u000eH\u0016R\u0014\u0010\u0004\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/gunes/tv/PilavyerStreamResolver;",
        "Lcom/gunes/tv/NativeStreamResolver;",
        "<init>",
        "()V",
        "id",
        "",
        "getId",
        "()Ljava/lang/String;",
        "canHandle",
        "",
        "url",
        "resolveSync",
        "Lcom/gunes/tv/ResolvedStreamCandidate;",
        "initialHeaders",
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

.field public static final INSTANCE:Lcom/gunes/tv/PilavyerStreamResolver;

.field private static final id:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/PilavyerStreamResolver;

    invoke-direct {v0}, Lcom/gunes/tv/PilavyerStreamResolver;-><init>()V

    sput-object v0, Lcom/gunes/tv/PilavyerStreamResolver;->INSTANCE:Lcom/gunes/tv/PilavyerStreamResolver;

    .line 326
    const-string v0, "NATIVE_PILAVYER"

    sput-object v0, Lcom/gunes/tv/PilavyerStreamResolver;->id:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 325
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canHandle(Ljava/lang/String;)Z
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 328
    sget-object v0, Lcom/gunes/tv/PilavyerResolver;->INSTANCE:Lcom/gunes/tv/PilavyerResolver;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/PilavyerResolver;->isSupportedUrl(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 326
    sget-object v0, Lcom/gunes/tv/PilavyerStreamResolver;->id:Ljava/lang/String;

    return-object v0
.end method

.method public resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/ResolvedStreamCandidate;"
        }
    .end annotation

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initialHeaders"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 331
    sget-object v0, Lcom/gunes/tv/PilavyerResolver;->INSTANCE:Lcom/gunes/tv/PilavyerResolver;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/PilavyerResolver;->isPilavyerPlayerUrl(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 332
    const-string v0, "Referer"

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_0

    move-object v0, p1

    .line 333
    :cond_0
    sget-object v2, Lcom/gunes/tv/PilavyerResolver;->INSTANCE:Lcom/gunes/tv/PilavyerResolver;

    invoke-virtual {v2, p1, v0, p2}, Lcom/gunes/tv/PilavyerResolver;->resolveFromPilavyerPlayerSync(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/PilavyerResolver$ResolvedMedia;

    move-result-object p1

    goto :goto_0

    .line 334
    :cond_1
    sget-object v0, Lcom/gunes/tv/PilavyerResolver;->INSTANCE:Lcom/gunes/tv/PilavyerResolver;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/PilavyerResolver;->isFilmModuPageUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 335
    sget-object v0, Lcom/gunes/tv/PilavyerResolver;->INSTANCE:Lcom/gunes/tv/PilavyerResolver;

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/PilavyerResolver;->resolveFromFilmModuPageSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/PilavyerResolver$ResolvedMedia;

    move-result-object p1

    goto :goto_0

    :cond_2
    move-object p1, v1

    :goto_0
    if-nez p1, :cond_3

    return-object v1

    .line 340
    :cond_3
    new-instance v2, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 341
    invoke-virtual {p1}, Lcom/gunes/tv/PilavyerResolver$ResolvedMedia;->getStreamUrl()Ljava/lang/String;

    move-result-object v3

    .line 342
    invoke-virtual {p1}, Lcom/gunes/tv/PilavyerResolver$ResolvedMedia;->getHeaders()Ljava/util/Map;

    move-result-object v4

    .line 343
    invoke-virtual {p1}, Lcom/gunes/tv/PilavyerResolver$ResolvedMedia;->getDetectedReferer()Ljava/lang/String;

    move-result-object v5

    .line 344
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 345
    invoke-virtual {p1}, Lcom/gunes/tv/PilavyerResolver$ResolvedMedia;->getSubtitles()Ljava/util/List;

    move-result-object v7

    .line 346
    invoke-virtual {p0}, Lcom/gunes/tv/PilavyerStreamResolver;->getId()Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x40

    const/4 v11, 0x0

    const/4 v9, 0x0

    .line 340
    invoke-direct/range {v2 .. v11}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v2
.end method
