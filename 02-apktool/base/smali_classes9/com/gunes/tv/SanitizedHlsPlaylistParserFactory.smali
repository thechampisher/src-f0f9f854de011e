.class public final Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;
.super Ljava/lang/Object;
.source "SanitizedHlsPlaylistParserFactory.kt"

# interfaces
.implements Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \u000f2\u00020\u0001:\u0001\u000fB%\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0001\u0012\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u0004\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000e\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\tH\u0016J \u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;",
        "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;",
        "delegate",
        "preferLowestVariant",
        "",
        "forPreviewExtractor",
        "<init>",
        "(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;ZZ)V",
        "createPlaylistParser",
        "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;",
        "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;",
        "multivariantPlaylist",
        "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;",
        "previousMediaPlaylist",
        "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;",
        "Companion",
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

.field private static final AUDIO_ATTR_REGEX:Lkotlin/text/Regex;

.field private static final CC_ATTR_REGEX:Lkotlin/text/Regex;

.field public static final Companion:Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;

.field private static final SUBTITLES_ATTR_REGEX:Lkotlin/text/Regex;

.field private static final TAG:Ljava/lang/String; = "SanitizedHlsParser"

.field private static final ZERO_IV:Ljava/lang/String; = "IV=0x00000000000000000000000000000000"


# instance fields
.field private final delegate:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;

.field private final forPreviewExtractor:Z

.field private final preferLowestVariant:Z


# direct methods
.method public static synthetic $r8$lambda$oy7k-3_Nkrmo2z9RdVo1SPSgNSc(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroid/net/Uri;Ljava/io/InputStream;)Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->createPlaylistParser$lambda$1(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroid/net/Uri;Ljava/io/InputStream;)Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vQ--t9YN4W1Keb3Uok9wuuCtz9I(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroid/net/Uri;Ljava/io/InputStream;)Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->createPlaylistParser$lambda$0(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroid/net/Uri;Ljava/io/InputStream;)Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->Companion:Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->$stable:I

    .line 39
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, ",?\\s*AUDIO=\"[^\"]*\""

    sget-object v2, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->AUDIO_ATTR_REGEX:Lkotlin/text/Regex;

    .line 40
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, ",?\\s*SUBTITLES=\"[^\"]*\""

    sget-object v2, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->SUBTITLES_ATTR_REGEX:Lkotlin/text/Regex;

    .line 41
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, ",?\\s*CLOSED-CAPTIONS=\"[^\"]*\""

    sget-object v2, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->CC_ATTR_REGEX:Lkotlin/text/Regex;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;ZZ)V
    .locals 1

    const-string v0, "delegate"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->delegate:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;

    .line 32
    iput-boolean p2, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->preferLowestVariant:Z

    .line 33
    iput-boolean p3, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->forPreviewExtractor:Z

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    .line 31
    new-instance p1, Landroidx/media3/exoplayer/hls/playlist/DefaultHlsPlaylistParserFactory;

    invoke-direct {p1}, Landroidx/media3/exoplayer/hls/playlist/DefaultHlsPlaylistParserFactory;-><init>()V

    check-cast p1, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_1

    move p2, v0

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    move p3, v0

    .line 30
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;ZZ)V

    return-void
.end method

.method public static final synthetic access$getAUDIO_ATTR_REGEX$cp()Lkotlin/text/Regex;
    .locals 1

    .line 29
    sget-object v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->AUDIO_ATTR_REGEX:Lkotlin/text/Regex;

    return-object v0
.end method

.method public static final synthetic access$getCC_ATTR_REGEX$cp()Lkotlin/text/Regex;
    .locals 1

    .line 29
    sget-object v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->CC_ATTR_REGEX:Lkotlin/text/Regex;

    return-object v0
.end method

.method public static final synthetic access$getSUBTITLES_ATTR_REGEX$cp()Lkotlin/text/Regex;
    .locals 1

    .line 29
    sget-object v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->SUBTITLES_ATTR_REGEX:Lkotlin/text/Regex;

    return-object v0
.end method

.method private static final createPlaylistParser$lambda$0(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroid/net/Uri;Ljava/io/InputStream;)Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;
    .locals 3

    const-string/jumbo v0, "uri"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inputStream"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 371
    sget-object v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->Companion:Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;

    iget-boolean v1, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->preferLowestVariant:Z

    iget-boolean v2, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->forPreviewExtractor:Z

    invoke-virtual {v0, p3, v1, v2, p2}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;->sanitizeHlsInputStream(Ljava/io/InputStream;ZZLandroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p3

    .line 372
    invoke-interface {p1, p2, p3}, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;->parse(Landroid/net/Uri;Ljava/io/InputStream;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "parse(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;

    .line 373
    instance-of p2, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    if-eqz p2, :cond_1

    move-object p2, p1

    check-cast p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    iget-object p3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    const-string/jumbo v0, "segments"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Ljava/util/Collection;

    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_1

    iget-boolean p3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-nez p3, :cond_0

    iget-object p3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    const/16 v1, 0x8

    if-lt p3, v1, :cond_1

    .line 374
    :cond_0
    sget-object p3, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    iget-object p2, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->forPreviewExtractor:Z

    invoke-virtual {p3, p2, p0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->updateVodHlsSegmentStartTimes(Ljava/util/List;Z)V

    :cond_1
    return-object p1
.end method

.method private static final createPlaylistParser$lambda$1(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroid/net/Uri;Ljava/io/InputStream;)Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;
    .locals 3

    const-string/jumbo v0, "uri"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inputStream"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 386
    sget-object v0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->Companion:Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;

    iget-boolean v1, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->preferLowestVariant:Z

    iget-boolean v2, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->forPreviewExtractor:Z

    invoke-virtual {v0, p3, v1, v2, p2}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;->sanitizeHlsInputStream(Ljava/io/InputStream;ZZLandroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p3

    .line 387
    invoke-interface {p1, p2, p3}, Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;->parse(Landroid/net/Uri;Ljava/io/InputStream;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "parse(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;

    .line 388
    instance-of p2, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    if-eqz p2, :cond_1

    move-object p2, p1

    check-cast p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    iget-object p3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    const-string/jumbo v0, "segments"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Ljava/util/Collection;

    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_1

    iget-boolean p3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-nez p3, :cond_0

    iget-object p3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    const/16 v1, 0x8

    if-lt p3, v1, :cond_1

    .line 389
    :cond_0
    sget-object p3, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    iget-object p2, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->forPreviewExtractor:Z

    invoke-virtual {p3, p2, p0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->updateVodHlsSegmentStartTimes(Ljava/util/List;Z)V

    :cond_1
    return-object p1
.end method


# virtual methods
.method public createPlaylistParser()Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;",
            ">;"
        }
    .end annotation

    .line 369
    iget-object v0, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->delegate:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;

    invoke-interface {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;->createPlaylistParser()Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;

    move-result-object v0

    const-string v1, "createPlaylistParser(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 370
    new-instance v1, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;)V

    return-object v1
.end method

.method public createPlaylistParser(Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;",
            ")",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;",
            ">;"
        }
    .end annotation

    const-string v0, "multivariantPlaylist"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 384
    iget-object v0, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->delegate:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;

    invoke-interface {v0, p1, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;->createPlaylistParser(Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;

    move-result-object p1

    const-string p2, "createPlaylistParser(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 385
    new-instance p2, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;)V

    return-object p2
.end method
