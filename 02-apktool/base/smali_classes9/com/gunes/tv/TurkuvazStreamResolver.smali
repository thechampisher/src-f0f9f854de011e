.class public final Lcom/gunes/tv/TurkuvazStreamResolver;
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
        "Lcom/gunes/tv/TurkuvazStreamResolver;",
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

.field public static final INSTANCE:Lcom/gunes/tv/TurkuvazStreamResolver;

.field private static final id:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/TurkuvazStreamResolver;

    invoke-direct {v0}, Lcom/gunes/tv/TurkuvazStreamResolver;-><init>()V

    sput-object v0, Lcom/gunes/tv/TurkuvazStreamResolver;->INSTANCE:Lcom/gunes/tv/TurkuvazStreamResolver;

    .line 175
    const-string v0, "NATIVE_TURKUVAZ"

    sput-object v0, Lcom/gunes/tv/TurkuvazStreamResolver;->id:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canHandle(Ljava/lang/String;)Z
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 177
    sget-object v0, Lcom/gunes/tv/TurkuvazResolver;->INSTANCE:Lcom/gunes/tv/TurkuvazResolver;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/TurkuvazResolver;->isSupportedUrl(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 175
    sget-object v0, Lcom/gunes/tv/TurkuvazStreamResolver;->id:Ljava/lang/String;

    return-object v0
.end method

.method public resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;
    .locals 10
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

    .line 180
    sget-object v0, Lcom/gunes/tv/TurkuvazResolver;->INSTANCE:Lcom/gunes/tv/TurkuvazResolver;

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/TurkuvazResolver;->resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 181
    :cond_0
    new-instance v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 182
    invoke-virtual {p1}, Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;->getStreamUrl()Ljava/lang/String;

    move-result-object v1

    .line 183
    invoke-virtual {p1}, Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;->getHeaders()Ljava/util/Map;

    move-result-object v2

    .line 184
    invoke-virtual {p1}, Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;->getDetectedReferer()Ljava/lang/String;

    move-result-object v3

    .line 185
    sget-object v4, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 186
    invoke-virtual {p0}, Lcom/gunes/tv/TurkuvazStreamResolver;->getId()Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0x50

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    .line 181
    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method
