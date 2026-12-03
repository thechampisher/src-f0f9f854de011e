.class public final Lcom/gunes/tv/CloseLoadStreamResolver;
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
        "Lcom/gunes/tv/CloseLoadStreamResolver;",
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

.field public static final INSTANCE:Lcom/gunes/tv/CloseLoadStreamResolver;

.field private static final id:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/CloseLoadStreamResolver;

    invoke-direct {v0}, Lcom/gunes/tv/CloseLoadStreamResolver;-><init>()V

    sput-object v0, Lcom/gunes/tv/CloseLoadStreamResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadStreamResolver;

    .line 352
    const-string v0, "NATIVE_CLOSELOAD"

    sput-object v0, Lcom/gunes/tv/CloseLoadStreamResolver;->id:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canHandle(Ljava/lang/String;)Z
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 354
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/CloseLoadResolver;->isSupportedUrl(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 352
    sget-object v0, Lcom/gunes/tv/CloseLoadStreamResolver;->id:Ljava/lang/String;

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

    .line 357
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/CloseLoadResolver;->resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    return-object p2

    .line 358
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;->getStreamUrl()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 360
    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, ".mpd"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {v0, v1, v2, v3, p2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object p2, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    :goto_0
    move-object v4, p2

    goto :goto_1

    .line 361
    :cond_1
    const-string v1, ".mp4"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, p2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    sget-object p2, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_0

    .line 362
    :cond_2
    sget-object p2, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    goto :goto_0

    .line 364
    :goto_1
    new-instance v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 365
    invoke-virtual {p1}, Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;->getStreamUrl()Ljava/lang/String;

    move-result-object v1

    .line 366
    invoke-virtual {p1}, Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;->getHeaders()Ljava/util/Map;

    move-result-object v2

    .line 367
    invoke-virtual {p1}, Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;->getDetectedReferer()Ljava/lang/String;

    move-result-object v3

    .line 369
    invoke-virtual {p1}, Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;->getSubtitles()Ljava/util/List;

    move-result-object v5

    .line 370
    invoke-virtual {p0}, Lcom/gunes/tv/CloseLoadStreamResolver;->getId()Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0x40

    const/4 v9, 0x0

    const/4 v7, 0x0

    .line 364
    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method
