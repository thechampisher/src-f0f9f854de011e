.class public final Lcom/gunes/tv/CloseLoadResolver;
.super Ljava/lang/Object;
.source "CloseLoadResolver.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/CloseLoadResolver$ExtractedEmbed;,
        Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloseLoadResolver.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloseLoadResolver.kt\ncom/gunes/tv/CloseLoadResolver\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 5 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,964:1\n1761#2,3:965\n1761#2,3:968\n1761#2,3:971\n1761#2,3:977\n1563#2:980\n1634#2,3:981\n1563#2:984\n1634#2,3:985\n1068#2:988\n295#2,2:989\n1761#2,3:991\n1#3:974\n1088#4,2:975\n216#5,2:994\n*S KotlinDebug\n*F\n+ 1 CloseLoadResolver.kt\ncom/gunes/tv/CloseLoadResolver\n*L\n309#1:965,3\n312#1:968,3\n321#1:971,3\n467#1:977,3\n650#1:980\n650#1:981,3\n651#1:984\n651#1:985,3\n737#1:988\n776#1:989,2\n849#1:991,3\n445#1:975,2\n884#1:994,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000|\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0010\u0012\n\u0002\u0008\r\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010$\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0002efB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0017\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0017\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008\u0018J\u0017\u0010\u0019\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0017\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008\u001aJ\u0017\u0010\u001b\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0017\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008\u001cJ\u0015\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008\u001eJ\u0015\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008!J*\u0010\"\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u00052\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020$2\u0008\u0008\u0002\u0010&\u001a\u00020\'H\u0002J\u001e\u0010(\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010)2\u0006\u0010*\u001a\u00020\u0005H\u0002J\u0010\u0010+\u001a\u00020\'2\u0008\u0010,\u001a\u0004\u0018\u00010\u0005J\u0010\u0010-\u001a\u00020\'2\u0008\u0010,\u001a\u0004\u0018\u00010\u0005J\u0010\u0010.\u001a\u00020\'2\u0008\u0010,\u001a\u0004\u0018\u00010\u0005J\u0018\u0010/\u001a\u0004\u0018\u00010\u00052\u0006\u00100\u001a\u00020\u00052\u0006\u00101\u001a\u00020\u0005J$\u00102\u001a\u0004\u0018\u00010\u00052\u0006\u00103\u001a\u00020\u00052\u0008\u0008\u0002\u0010#\u001a\u00020$2\u0008\u0008\u0002\u0010%\u001a\u00020$J\u0017\u00104\u001a\u0004\u0018\u00010\u00052\u0006\u00105\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u00086J\u0012\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u00108\u001a\u00020\u0005H\u0002J,\u00109\u001a\u0008\u0012\u0004\u0012\u00020;0:2\u0006\u00100\u001a\u00020\u00052\u0006\u0010<\u001a\u00020\u00052\u000e\u0008\u0002\u0010=\u001a\u0008\u0012\u0004\u0012\u00020\u00050:J\u0017\u0010>\u001a\u0004\u0018\u00010\u00052\u0006\u0010?\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008@J\u001d\u0010A\u001a\u00020$2\u0006\u0010B\u001a\u00020\u00052\u0006\u0010?\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008CJa\u0010D\u001a\u001a\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00050:\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020;0:0)2\u0006\u00100\u001a\u00020\u00052\u0006\u0010?\u001a\u00020\u00052\u0010\u0008\u0002\u0010E\u001a\n\u0012\u0004\u0012\u00020F\u0018\u00010:2\u0018\u0008\u0002\u0010G\u001a\u0012\u0012\u0004\u0012\u00020I\u0012\u0006\u0012\u0004\u0018\u00010\u0005\u0018\u00010HH\u0000\u00a2\u0006\u0002\u0008JJ\u0018\u0010K\u001a\u0004\u0018\u00010L2\u0006\u00100\u001a\u00020\u00052\u0006\u0010?\u001a\u00020\u0005J\u0018\u0010M\u001a\u00020\u00052\u0006\u0010*\u001a\u00020\u00052\u0006\u0010<\u001a\u00020\u0005H\u0002J\u001d\u0010N\u001a\u00020\u00052\u0006\u0010*\u001a\u00020\u00052\u0006\u0010<\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008OJ&\u0010P\u001a\u0004\u0018\u00010\u00052\u0012\u0010Q\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050R2\u0006\u0010S\u001a\u00020\u0005H\u0002J.\u0010T\u001a\u00020U2\u0006\u0010,\u001a\u00020\u00052\u0012\u0010Q\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050R2\u0008\u0010V\u001a\u0004\u0018\u00010\u0005H\u0002J0\u0010W\u001a\u0004\u0018\u00010\u00052\u0006\u0010,\u001a\u00020\u00052\u0012\u0010Q\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050R2\u0008\u0010V\u001a\u0004\u0018\u00010\u0005H\u0002J&\u0010X\u001a\u0004\u0018\u00010Y2\u0006\u0010,\u001a\u00020\u00052\u0014\u0008\u0002\u0010Z\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050RJ\u0018\u0010[\u001a\u00020\'2\u0006\u0010\\\u001a\u00020\u00052\u0006\u0010]\u001a\u00020\u0005H\u0002J&\u0010^\u001a\u00020\u00052\u0006\u0010_\u001a\u00020\u00052\u000c\u0010=\u001a\u0008\u0012\u0004\u0012\u00020\u00050:2\u0006\u0010`\u001a\u00020$H\u0002J7\u0010a\u001a\u0010\u0012\u0004\u0012\u00020I\u0012\u0006\u0012\u0004\u0018\u00010\u00050H2\u0006\u0010<\u001a\u00020\u00052\u0012\u0010Z\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050RH\u0000\u00a2\u0006\u0002\u0008bJ0\u0010c\u001a\u0004\u0018\u00010Y2\u0006\u0010?\u001a\u00020\u00052\u0008\u0010d\u001a\u0004\u0018\u00010\u00052\u0012\u0010Z\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050RH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006g"
    }
    d2 = {
        "Lcom/gunes/tv/CloseLoadResolver;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "BASE64_INV",
        "",
        "SOURCES_FILE_REGEX",
        "Lkotlin/text/Regex;",
        "PROP_STREAM_REGEX",
        "WINDOW_ASSIGN_B64_REGEX",
        "QUOTED_B64_TOKEN_REGEX",
        "GENERIC_DECODE_CALL_REGEX",
        "HEX_ESCAPE_REGEX",
        "DIRECT_STREAM_REGEX",
        "TRACK_TAG_REGEX",
        "ATTR_REGEX",
        "JS_SUB_OBJECT_REGEX",
        "JS_SUB_SIMPLE_REGEX",
        "IFRAME_ATTR_FALLBACK_REGEX",
        "safeBase64DecodeBytes",
        "",
        "input",
        "safeBase64DecodeBytes$app_release",
        "safeBase64DecodeUtf8",
        "safeBase64DecodeUtf8$app_release",
        "safeBase64DecodeLatin1",
        "safeBase64DecodeLatin1$app_release",
        "rot13",
        "rot13$app_release",
        "unescapeHexEscapes",
        "text",
        "unescapeHexEscapes$app_release",
        "shiftString",
        "shiftMod",
        "",
        "shiftOffset",
        "subtract",
        "",
        "parseHostAndPath",
        "Lkotlin/Pair;",
        "rawUrl",
        "isCloseLoadEmbedUrl",
        "url",
        "isFilmMakinesiPageUrl",
        "isSupportedUrl",
        "extractEmbedIframeFromPageHtml",
        "html",
        "pageUrl",
        "decodeCloseLoadToken",
        "token",
        "normalizeAndValidateStreamCandidate",
        "raw",
        "normalizeAndValidateStreamCandidate$app_release",
        "extractUrlFromJsonPayload",
        "jsonText",
        "extractSubtitlesFromHtml",
        "",
        "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
        "baseUrl",
        "unpackedScripts",
        "extractEmbedVideoId",
        "embedUrl",
        "extractEmbedVideoId$app_release",
        "scoreStreamCandidate",
        "candidateUrl",
        "scoreStreamCandidate$app_release",
        "extractRankedCandidatesFromEmbedHtml",
        "pipelinesOverride",
        "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
        "httpExecutor",
        "Lkotlin/Function1;",
        "Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;",
        "extractRankedCandidatesFromEmbedHtml$app_release",
        "extractFromEmbedHtml",
        "Lcom/gunes/tv/CloseLoadResolver$ExtractedEmbed;",
        "resolveRelativeUrlIfRooted",
        "resolveRelativeUrl",
        "resolveRelativeUrl$app_release",
        "findHeaderCaseInsensitive",
        "headers",
        "",
        "name",
        "buildHttpRequest",
        "Lokhttp3/Request;",
        "refererOverride",
        "fetchHtmlSync",
        "resolveSync",
        "Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;",
        "initialHeaders",
        "sharesRootDomain",
        "urlA",
        "urlB",
        "buildDiagnosticHints",
        "embedHtml",
        "candidateCount",
        "buildRecipeHttpExecutor",
        "buildRecipeHttpExecutor$app_release",
        "resolveEmbedSync",
        "refererPageUrl",
        "ExtractedEmbed",
        "ResolvedMedia",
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

.field private static final ATTR_REGEX:Lkotlin/text/Regex;

.field private static final BASE64_INV:[I

.field private static final DIRECT_STREAM_REGEX:Lkotlin/text/Regex;

.field private static final GENERIC_DECODE_CALL_REGEX:Lkotlin/text/Regex;

.field private static final HEX_ESCAPE_REGEX:Lkotlin/text/Regex;

.field private static final IFRAME_ATTR_FALLBACK_REGEX:Lkotlin/text/Regex;

.field public static final INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

.field private static final JS_SUB_OBJECT_REGEX:Lkotlin/text/Regex;

.field private static final JS_SUB_SIMPLE_REGEX:Lkotlin/text/Regex;

.field private static final PROP_STREAM_REGEX:Lkotlin/text/Regex;

.field private static final QUOTED_B64_TOKEN_REGEX:Lkotlin/text/Regex;

.field private static final SOURCES_FILE_REGEX:Lkotlin/text/Regex;

.field private static final TAG:Ljava/lang/String; = "CloseLoadResolver"

.field private static final TRACK_TAG_REGEX:Lkotlin/text/Regex;

.field private static final WINDOW_ASSIGN_B64_REGEX:Lkotlin/text/Regex;


# direct methods
.method public static synthetic $r8$lambda$-lNK0Cg4CwE6RCSKccyPR3gjzc4(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/CloseLoadResolver;->buildDiagnosticHints$lambda$2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VAM3GXjTMJWFI7Lki1begQOv8MM(Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/CloseLoadResolver;->buildRecipeHttpExecutor$lambda$0(Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_3rxurNSNPd7LpeTnFqzcsx_aAE(Ljava/util/List;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->buildDiagnosticHints$lambda$1(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$njiK9JLZIjVmwqySrBPsPKkBMZk(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/CloseLoadResolver;->buildDiagnosticHints$lambda$0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qcJp-MqFVQpxDpzjp4HizkNOQDA(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/CloseLoadResolver;->unescapeHexEscapes$lambda$0(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/gunes/tv/CloseLoadResolver;

    invoke-direct {v0}, Lcom/gunes/tv/CloseLoadResolver;-><init>()V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    const/16 v0, 0x100

    .line 139
    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    const/4 v4, -0x1

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x41

    :goto_1
    const/16 v3, 0x5b

    if-ge v0, v3, :cond_1

    add-int/lit8 v3, v0, -0x41

    .line 140
    aput v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    int-to-char v0, v0

    goto :goto_1

    :cond_1
    const/16 v0, 0x61

    :goto_2
    const/16 v3, 0x7b

    if-ge v0, v3, :cond_2

    add-int/lit8 v3, v0, -0x47

    .line 141
    aput v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    int-to-char v0, v0

    goto :goto_2

    :cond_2
    const/16 v0, 0x30

    :goto_3
    const/16 v3, 0x3a

    if-ge v0, v3, :cond_3

    add-int/lit8 v3, v0, 0x4

    .line 142
    aput v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    int-to-char v0, v0

    goto :goto_3

    :cond_3
    const/16 v0, 0x2b

    const/16 v3, 0x3e

    .line 143
    aput v3, v1, v0

    const/16 v0, 0x2f

    const/16 v3, 0x3f

    .line 144
    aput v3, v1, v0

    .line 139
    sput-object v1, Lcom/gunes/tv/CloseLoadResolver;->BASE64_INV:[I

    .line 147
    new-instance v0, Lkotlin/text/Regex;

    .line 148
    const-string/jumbo v1, "sources\\s*:\\s*\\[\\s*\\{[^}]*?\\b(?:file|src)\\s*:\\s*[\"\']([^\"\']+)[\"\']"

    .line 149
    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    .line 147
    invoke-direct {v0, v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->SOURCES_FILE_REGEX:Lkotlin/text/Regex;

    .line 152
    new-instance v0, Lkotlin/text/Regex;

    .line 153
    const-string v1, "[\"\']?(?:file|src|source|hls|stream|video_url|stream_url|playlist)[\"\']?\\s*[:=]\\s*[\"\']([^\"\'\\s<>]{12,})[\"\']"

    .line 154
    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    .line 152
    invoke-direct {v0, v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->PROP_STREAM_REGEX:Lkotlin/text/Regex;

    .line 157
    new-instance v0, Lkotlin/text/Regex;

    .line 158
    const-string/jumbo v1, "window\\s*\\[\\s*[\"\'][^\"\']+[\"\']\\s*\\]\\s*=\\s*[\"\']([A-Za-z0-9+/=_-]{24,})[\"\']"

    .line 159
    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    .line 157
    invoke-direct {v0, v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->WINDOW_ASSIGN_B64_REGEX:Lkotlin/text/Regex;

    .line 162
    new-instance v0, Lkotlin/text/Regex;

    .line 163
    const-string v1, "[\"\']([A-Za-z0-9+/=_-]{32,})[\"\']"

    .line 162
    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->QUOTED_B64_TOKEN_REGEX:Lkotlin/text/Regex;

    .line 166
    new-instance v0, Lkotlin/text/Regex;

    .line 167
    const-string v1, "(?:dc_\\w+|getSC|getFile|decode\\w*|atob)\\s*\\(\\s*[\"\']([A-Za-z0-9+/=_-]{20,})[\"\']\\s*\\)"

    .line 168
    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    .line 166
    invoke-direct {v0, v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->GENERIC_DECODE_CALL_REGEX:Lkotlin/text/Regex;

    .line 171
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "\\\\x([0-9a-fA-F]{2})"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->HEX_ESCAPE_REGEX:Lkotlin/text/Regex;

    .line 173
    new-instance v0, Lkotlin/text/Regex;

    .line 174
    const-string v1, "(https?://[^\\s\"\'<>\\\\]+?(?:\\.(?:m3u8|mpd|mp4)|master\\.txt|playlist\\.txt|/hls/)[^\\s\"\'<>\\\\]*)"

    .line 175
    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    .line 173
    invoke-direct {v0, v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->DIRECT_STREAM_REGEX:Lkotlin/text/Regex;

    .line 178
    new-instance v0, Lkotlin/text/Regex;

    .line 179
    const-string v1, "<track\\b([^>]+)>"

    .line 180
    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    .line 178
    invoke-direct {v0, v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->TRACK_TAG_REGEX:Lkotlin/text/Regex;

    .line 183
    new-instance v0, Lkotlin/text/Regex;

    .line 184
    const-string v1, "([a-zA-Z_:][-a-zA-Z0-9_:.]*)\\s*=\\s*(?:\"([^\"]*)\"|\'([^\']*)\')"

    .line 183
    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->ATTR_REGEX:Lkotlin/text/Regex;

    .line 187
    new-instance v0, Lkotlin/text/Regex;

    const/4 v1, 0x2

    .line 189
    new-array v1, v1, [Lkotlin/text/RegexOption;

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    aput-object v3, v1, v2

    sget-object v2, Lkotlin/text/RegexOption;->DOT_MATCHES_ALL:Lkotlin/text/RegexOption;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    .line 187
    const-string v2, "\\{[^{}]{0,400}\\b(?:file|src|url)\\s*:\\s*[\"\']([^\"\']+\\.(?:vtt|srt)[^\"\']*)[\"\'][^{}]{0,400}\\}"

    invoke-direct {v0, v2, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->JS_SUB_OBJECT_REGEX:Lkotlin/text/Regex;

    .line 192
    new-instance v0, Lkotlin/text/Regex;

    .line 193
    const-string v1, "[\"\']?(?:file|src|url)[\"\']?\\s*:\\s*[\"\']([^\"\']+\\.(?:vtt|srt)[^\"\']*)[\"\']"

    .line 194
    sget-object v2, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    .line 192
    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->JS_SUB_SIMPLE_REGEX:Lkotlin/text/Regex;

    .line 197
    new-instance v0, Lkotlin/text/Regex;

    .line 198
    const-string v1, "<iframe[^>]+(?:data-src|data-lazy-src|data-embed|data-url|src)\\s*=\\s*[\"\']([^\"\']+)[\"\']"

    .line 199
    sget-object v2, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    .line 197
    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/gunes/tv/CloseLoadResolver;->IFRAME_ATTR_FALLBACK_REGEX:Lkotlin/text/Regex;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/CloseLoadResolver;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final buildDiagnosticHints(Ljava/lang/String;Ljava/util/List;I)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 845
    const-string v5, "fetch"

    const-string v6, "ajax"

    const-string v0, "jwplayer"

    const-string v1, "dc_"

    const-string v2, "atob"

    const-string v3, "playmix"

    const-string/jumbo v4, "sources"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 846
    move-object v1, p2

    check-cast v1, Ljava/util/Collection;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    const-string v1, "\n"

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    const/16 v9, 0x3e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 847
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v2, Lcom/gunes/tv/CloseLoadResolver$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/gunes/tv/CloseLoadResolver$$ExternalSyntheticLambda0;-><init>()V

    .line 848
    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 849
    new-instance v2, Lcom/gunes/tv/CloseLoadResolver$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/gunes/tv/CloseLoadResolver$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;)V

    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 850
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->distinct(Lkotlin/sequences/Sequence;)Lkotlin/sequences/Sequence;

    move-result-object v0

    const/4 v1, 0x3

    .line 851
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->take(Lkotlin/sequences/Sequence;I)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/CloseLoadResolver$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/gunes/tv/CloseLoadResolver$$ExternalSyntheticLambda2;-><init>()V

    .line 852
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 853
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    .line 854
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "unpacked="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", htmlLen="

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", candidates="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", hints="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static final buildDiagnosticHints$lambda$0(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 848
    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final buildDiagnosticHints$lambda$1(Ljava/util/List;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "line"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 849
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_2

    check-cast p0, Ljava/lang/Iterable;

    .line 991
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 992
    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 849
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final buildDiagnosticHints$lambda$2(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x78

    .line 852
    invoke-static {p0, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final buildHttpRequest(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lokhttp3/Request;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lokhttp3/Request;"
        }
    .end annotation

    .line 781
    const-string v0, "User-Agent"

    invoke-direct {p0, p2, v0}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    .line 782
    :cond_0
    const-string v2, "Referer"

    const/4 v3, 0x0

    if-eqz p3, :cond_2

    move-object v4, p3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "about:blank"

    invoke-static {p3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    move-object p3, v3

    :goto_0
    if-nez p3, :cond_3

    .line 783
    :cond_2
    invoke-direct {p0, p2, v2}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 784
    :cond_3
    const-string v4, "Origin"

    invoke-direct {p0, p2, v4}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_8

    if-eqz p3, :cond_9

    .line 785
    :try_start_0
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 786
    new-instance v5, Ljava/net/URI;

    invoke-direct {v5, p3}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 787
    invoke-virtual {v5}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_6

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v5}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_6

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v5}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "://"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_6
    :goto_1
    move-object v5, v3

    .line 785
    :goto_2
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v5

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v5}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 788
    :goto_3
    invoke-static {v5}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_4

    :cond_7
    move-object v3, v5

    :goto_4
    check-cast v3, Ljava/lang/String;

    goto :goto_5

    :cond_8
    move-object v3, v5

    .line 790
    :cond_9
    :goto_5
    const-string v5, "Cookie"

    invoke-direct {p0, p2, v5}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 792
    new-instance v6, Lokhttp3/Request$Builder;

    invoke-direct {v6}, Lokhttp3/Request$Builder;-><init>()V

    .line 793
    invoke-virtual {v6, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 794
    invoke-virtual {p1, v0, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 795
    const-string v0, "Accept"

    const-string/jumbo v1, "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"

    invoke-virtual {p1, v0, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 796
    const-string v0, "Accept-Language"

    const-string/jumbo v1, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7"

    invoke-virtual {p1, v0, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 798
    move-object v0, p3

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_b

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_6

    :cond_a
    invoke-virtual {p1, v2, p3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 799
    :cond_b
    :goto_6
    move-object p3, v3

    check-cast p3, Ljava/lang/CharSequence;

    if-eqz p3, :cond_d

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_c

    goto :goto_7

    :cond_c
    invoke-virtual {p1, v4, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 800
    :cond_d
    :goto_7
    move-object p3, p2

    check-cast p3, Ljava/lang/CharSequence;

    if-eqz p3, :cond_f

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_e

    goto :goto_8

    :cond_e
    invoke-virtual {p1, v5, p2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 802
    :cond_f
    :goto_8
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method

.method private static final buildRecipeHttpExecutor$lambda$0(Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;)Ljava/lang/String;
    .locals 11

    const-string v0, "Origin"

    const-string v1, "Referer"

    const-string v2, "Cookie"

    const-string v3, "User-Agent"

    const-string/jumbo v4, "spec"

    invoke-static {p2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 861
    sget-object v4, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    const/4 v5, 0x0

    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 862
    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getHeaders()Ljava/util/Map;

    move-result-object v6

    invoke-direct {v4, v6, v3}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_0

    .line 863
    invoke-direct {v4, p0, v3}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_0

    .line 864
    const-string v6, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    .line 865
    :cond_0
    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getHeaders()Ljava/util/Map;

    move-result-object v7

    invoke-direct {v4, v7, v1}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_1

    move-object v7, p1

    .line 867
    :cond_1
    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getHeaders()Ljava/util/Map;

    move-result-object v8

    invoke-direct {v4, v8, v0}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v8, :cond_6

    :try_start_1
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 868
    new-instance v8, Ljava/net/URI;

    invoke-direct {v8, v7}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 869
    invoke-virtual {v8}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    if-eqz v9, :cond_4

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v8}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    if-eqz v9, :cond_4

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v8}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "://"

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_4
    :goto_0
    move-object v8, v5

    .line 867
    :goto_1
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v8

    :try_start_2
    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v8}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 870
    :goto_2
    invoke-static {v8}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    move-object v8, v5

    :cond_5
    check-cast v8, Ljava/lang/String;

    .line 871
    :cond_6
    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getHeaders()Ljava/util/Map;

    move-result-object v9

    invoke-direct {v4, v9, v2}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_8

    .line 872
    invoke-direct {v4, p0, v2}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_7

    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getUrl()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v4, p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->sharesRootDomain(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    goto :goto_3

    :cond_7
    move-object v9, v5

    .line 874
    :cond_8
    :goto_3
    new-instance p0, Lokhttp3/Request$Builder;

    invoke-direct {p0}, Lokhttp3/Request$Builder;-><init>()V

    .line 875
    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    .line 876
    invoke-virtual {p0, v3, v6}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    .line 877
    const-string p1, "Accept"

    const-string v4, "*/*"

    invoke-virtual {p0, p1, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    .line 878
    const-string p1, "Accept-Language"

    const-string/jumbo v4, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7"

    invoke-virtual {p0, p1, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    .line 880
    move-object p1, v7

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_9

    invoke-virtual {p0, v1, v7}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 881
    :cond_9
    move-object p1, v8

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_b

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {p0, v0, v8}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 882
    :cond_b
    :goto_4
    move-object p1, v9

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_d

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_c

    goto :goto_5

    :cond_c
    invoke-virtual {p0, v2, v9}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 884
    :cond_d
    :goto_5
    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getHeaders()Ljava/util/Map;

    move-result-object p1

    .line 994
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 885
    invoke-static {v7, v3, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_e

    .line 886
    invoke-static {v7, v1, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_e

    .line 887
    invoke-static {v7, v0, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_e

    .line 888
    invoke-static {v7, v2, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_e

    .line 890
    invoke-virtual {p0, v7, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_6

    .line 894
    :cond_f
    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getMethod()Ljava/lang/String;

    move-result-object p1

    const-string v0, "POST"

    invoke-static {p1, v0, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 895
    sget-object p1, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getContentType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object p1

    .line 896
    sget-object v0, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getBody()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_10

    const-string v1, ""

    :cond_10
    invoke-virtual {v0, v1, p1}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object p1

    invoke-virtual {p0, p1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    .line 899
    :cond_11
    sget-object p1, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p1

    invoke-virtual {p0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p0

    invoke-virtual {p1, p0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    invoke-interface {p0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p0

    check-cast p0, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :try_start_3
    move-object p1, p0

    check-cast p1, Lokhttp3/Response;

    .line 900
    invoke-virtual {p1}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-nez v0, :cond_13

    :cond_12
    move-object p1, v5

    goto :goto_7

    .line 901
    :cond_13
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 899
    :goto_7
    :try_start_4
    invoke-static {p0, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 861
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_8

    :catchall_1
    move-exception p1

    .line 899
    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    :try_start_6
    invoke-static {p0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception p0

    .line 861
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 903
    :goto_8
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_14

    .line 904
    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getMethod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;->getUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Recipe HTTP hatas\u0131 ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "): "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CloseLoadResolver"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 905
    :cond_14
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    goto :goto_9

    :cond_15
    move-object v5, p0

    :goto_9
    check-cast v5, Ljava/lang/String;

    return-object v5
.end method

.method public static synthetic decodeCloseLoadToken$default(Lcom/gunes/tv/CloseLoadResolver;Ljava/lang/String;IIILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    .line 351
    sget-object p2, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {p2}, Lcom/gunes/tv/RemoteResolverManager;->getCloseLoadConfig()Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result p2

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    .line 352
    sget-object p3, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {p3}, Lcom/gunes/tv/RemoteResolverManager;->getCloseLoadConfig()Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object p3

    invoke-virtual {p3}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result p3

    .line 349
    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/CloseLoadResolver;->decodeCloseLoadToken(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final extractRankedCandidatesFromEmbedHtml$addIfValid(Ljava/util/LinkedHashSet;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 656
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 657
    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static synthetic extractRankedCandidatesFromEmbedHtml$app_release$default(Lcom/gunes/tv/CloseLoadResolver;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Pair;
    .locals 1

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move-object p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move-object p4, v0

    .line 643
    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$app_release(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function1;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method private static final extractSubtitlesFromHtml$addSub(Ljava/lang/String;Ljava/util/LinkedHashSet;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 529
    invoke-static {p3}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->unescapeUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string v1, "\\/"

    const-string v2, "/"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    .line 530
    move-object v0, p3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "chapters"

    const/4 v1, 0x1

    invoke-static {p6, v0, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 531
    :cond_0
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v0, p3, p0}, Lcom/gunes/tv/CloseLoadResolver;->resolveRelativeUrl$app_release(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 532
    const-string p3, "http://"

    invoke-static {p0, p3, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p3

    if-nez p3, :cond_1

    .line 533
    const-string p3, "https://"

    invoke-static {p0, p3, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p3

    if-nez p3, :cond_1

    goto/16 :goto_2

    .line 535
    :cond_1
    invoke-virtual {p1, p0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_2

    .line 537
    :cond_2
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p3, "toLowerCase(...)"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 538
    const-string/jumbo p3, "thumbnails"

    invoke-static {p6, p3, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p6

    if-nez p6, :cond_5

    .line 539
    check-cast p1, Ljava/lang/CharSequence;

    const-string/jumbo p6, "thumb"

    check-cast p6, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p1, p6, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p6

    if-nez p6, :cond_5

    const-string/jumbo p6, "sprite"

    check-cast p6, Ljava/lang/CharSequence;

    invoke-static {p1, p6, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p6

    if-nez p6, :cond_5

    .line 540
    const-string/jumbo p6, "storyboard"

    check-cast p6, Ljava/lang/CharSequence;

    invoke-static {p1, p6, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p6

    if-nez p6, :cond_5

    const-string p6, "preview"

    check-cast p6, Ljava/lang/CharSequence;

    invoke-static {p1, p6, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    .line 550
    :cond_3
    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->unescapeUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 551
    check-cast p5, Ljava/lang/CharSequence;

    invoke-static {p5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    .line 552
    invoke-static {p0, p1, p3}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->guessSubtitleLanguage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlin/Pair;

    move-result-object p3

    invoke-virtual {p3}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-virtual {p3}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 553
    move-object p5, p1

    check-cast p5, Ljava/lang/CharSequence;

    invoke-static {p5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p5

    if-nez p5, :cond_4

    invoke-static {p1}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_4

    goto :goto_0

    :cond_4
    move-object p1, p3

    .line 559
    :goto_0
    new-instance p3, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-direct {p3, p0, p1, p4}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 543
    :cond_5
    :goto_1
    new-instance p1, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-direct {p1, p0, p3, p3}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    :goto_2
    return-void
.end method

.method public static synthetic extractSubtitlesFromHtml$default(Lcom/gunes/tv/CloseLoadResolver;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)Ljava/util/List;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    .line 523
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p3

    .line 520
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/CloseLoadResolver;->extractSubtitlesFromHtml(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final extractUrlFromJsonPayload(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/4 v1, 0x0

    .line 491
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/CloseLoadResolver;

    .line 492
    invoke-static {p1}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 493
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    move-object v2, v1

    goto/16 :goto_4

    .line 494
    :cond_1
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object p1

    .line 495
    const-string v2, "file"

    const-string/jumbo v3, "src"

    const-string/jumbo v4, "stream"

    const-string v5, "playlist"

    const-string/jumbo v6, "tm"

    const-string v7, "cm"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 496
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "getAsString(...)"

    if-eqz v2, :cond_3

    :try_start_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 497
    invoke-virtual {p1, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 498
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 499
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    goto/16 :goto_4

    .line 502
    :cond_3
    const-string/jumbo v0, "sources"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_4
    move-object p1, v1

    :goto_0
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object p1

    goto :goto_1

    :cond_5
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_0

    .line 504
    invoke-virtual {p1}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-string v0, "iterator(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/gson/JsonElement;

    .line 505
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 506
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 507
    const-string v2, "file"

    const-string/jumbo v4, "src"

    const-string/jumbo v5, "url"

    filled-new-array {v2, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 508
    invoke-virtual {v0, v4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v5

    if-eqz v5, :cond_8

    goto :goto_3

    :cond_8
    move-object v4, v1

    :goto_3
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_9

    goto :goto_2

    .line 509
    :cond_9
    invoke-virtual {p0, v4}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    move-object v2, v4

    goto :goto_4

    .line 511
    :cond_a
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 512
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 491
    :goto_4
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 517
    :goto_5
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_6

    :cond_b
    move-object v1, p1

    :goto_6
    check-cast v1, Ljava/lang/String;

    return-object v1
.end method

.method private final fetchHtmlSync(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 806
    const-string v0, "CloseLoadResolver"

    .line 0
    const-string v1, "CloseLoad HTTP "

    const/4 v2, 0x0

    .line 806
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/gunes/tv/CloseLoadResolver;

    .line 807
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/CloseLoadResolver;->buildHttpRequest(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lokhttp3/Request;

    move-result-object p2

    .line 808
    sget-object p3, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {p3}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p3

    invoke-virtual {p3, p2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p2

    invoke-interface {p2}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p2

    check-cast p2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object p3, p2

    check-cast p3, Lokhttp3/Response;

    .line 809
    invoke-virtual {p3}, Lokhttp3/Response;->isSuccessful()Z

    move-result v3

    if-nez v3, :cond_0

    .line 810
    invoke-virtual {p3}, Lokhttp3/Response;->code()I

    move-result p3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ": "

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 813
    :cond_0
    invoke-virtual {p3}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_1
    :goto_0
    move-object p3, v2

    .line 808
    :goto_1
    :try_start_2
    invoke-static {p2, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 806
    invoke-static {p3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception p3

    .line 808
    :try_start_3
    throw p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-static {p2, p3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    .line 806
    sget-object p3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 815
    :goto_2
    invoke-static {p2}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p3

    if-eqz p3, :cond_2

    .line 816
    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "CloseLoad a\u011f hatas\u0131 ("

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 817
    :cond_2
    invoke-static {p2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    move-object v2, p2

    :goto_3
    check-cast v2, Ljava/lang/String;

    return-object v2
.end method

.method private final findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 776
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 989
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/util/Map$Entry;

    .line 776
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v2, p2, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    check-cast v0, Ljava/util/Map$Entry;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 777
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    return-object p1

    :cond_2
    return-object v1
.end method

.method private final parseHostAndPath(Ljava/lang/String;)Lkotlin/Pair;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "https:"

    const/4 v1, 0x0

    .line 296
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/CloseLoadResolver;

    .line 297
    const-string v2, "//"

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {p1, v2, v3, v4, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 298
    :cond_0
    new-instance v0, Ljava/net/URI;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 299
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string/jumbo v2, "toLowerCase(...)"

    if-eqz p1, :cond_1

    :try_start_1
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    move-object p1, v1

    :goto_0
    const-string v3, ""

    if-nez p1, :cond_2

    move-object p1, v3

    .line 300
    :cond_2
    :try_start_2
    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    move-object v4, v1

    goto :goto_3

    .line 301
    :cond_3
    new-instance v4, Lkotlin/Pair;

    invoke-virtual {v0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v0, v1

    :goto_1
    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    move-object v3, v0

    :goto_2
    invoke-direct {v4, p1, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 296
    :goto_3
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 302
    :goto_4
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_5

    :cond_6
    move-object v1, p1

    :goto_5
    check-cast v1, Lkotlin/Pair;

    return-object v1
.end method

.method private final resolveEmbedSync(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v0, p2

    move-object/from16 v8, p3

    .line 913
    invoke-direct {v1, v3, v8, v0}, Lcom/gunes/tv/CloseLoadResolver;->fetchHtmlSync(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x0

    if-nez v2, :cond_0

    return-object v9

    .line 914
    :cond_0
    sget-object v0, Lcom/gunes/tv/DeanEdwardsUnpacker;->INSTANCE:Lcom/gunes/tv/DeanEdwardsUnpacker;

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-static {v0, v2, v4, v5, v9}, Lcom/gunes/tv/DeanEdwardsUnpacker;->unpackAll$default(Lcom/gunes/tv/DeanEdwardsUnpacker;Ljava/lang/String;IILjava/lang/Object;)Ljava/util/List;

    .line 915
    invoke-virtual {v1, v3, v8}, Lcom/gunes/tv/CloseLoadResolver;->buildRecipeHttpExecutor$app_release(Ljava/lang/String;Ljava/util/Map;)Lkotlin/jvm/functions/Function1;

    move-result-object v5

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v4, 0x0

    .line 916
    invoke-static/range {v1 .. v7}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$app_release$default(Lcom/gunes/tv/CloseLoadResolver;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/util/List;

    .line 922
    const-string v5, "User-Agent"

    invoke-direct {v1, v8, v5}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    :cond_1
    move-object v6, v0

    .line 923
    const-string v7, "Cookie"

    invoke-direct {v1, v8, v7}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 924
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/gunes/tv/CloseLoadResolver;

    .line 925
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, v3}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 926
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    if-eqz v10, :cond_4

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    if-eqz v10, :cond_4

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "://"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    :goto_0
    move-object v0, v9

    .line 924
    :goto_1
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 927
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    move-object v0, v9

    :cond_5
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, "https://closeload.filmmakinesi.to"

    .line 928
    :cond_6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 930
    check-cast v2, Ljava/lang/Iterable;

    const/4 v11, 0x4

    invoke-static {v2, v11}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v12, "CloseLoadResolver"

    if-eqz v11, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 931
    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    .line 932
    const-string v14, "Referer"

    invoke-virtual {v13, v14, v10}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 933
    const-string v14, "Origin"

    invoke-virtual {v13, v14, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 934
    invoke-virtual {v13, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 935
    move-object v14, v8

    check-cast v14, Ljava/lang/CharSequence;

    if-eqz v14, :cond_8

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_7

    goto :goto_4

    :cond_7
    sget-object v14, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-direct {v14, v11, v3}, Lcom/gunes/tv/CloseLoadResolver;->sharesRootDomain(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_8

    .line 936
    invoke-virtual {v13, v7, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 939
    :cond_8
    :goto_4
    sget-object v14, Lcom/gunes/tv/StreamProbeValidator;->INSTANCE:Lcom/gunes/tv/StreamProbeValidator;

    check-cast v13, Ljava/util/Map;

    invoke-virtual {v14, v11, v13}, Lcom/gunes/tv/StreamProbeValidator;->probeStreamSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    move-result-object v14

    .line 940
    instance-of v15, v14, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    if-nez v15, :cond_9

    const/16 v0, 0x78

    .line 941
    invoke-static {v11, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u2705 CloseLoad \u00e7\u00f6z\u00fcld\u00fc (do\u011fruland\u0131): "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (altyaz\u0131="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 942
    new-instance v0, Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;

    invoke-direct {v0, v11, v13, v10, v4}, Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;)V

    return-object v0

    .line 949
    :cond_9
    check-cast v14, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    invoke-virtual {v14}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;->getReason()Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0x8c

    invoke-static {v11, v14}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    new-instance v14, Ljava/lang/StringBuilder;

    const-string/jumbo v15, "\u26a0\ufe0f CloseLoad aday elendi ("

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "): "

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    .line 959
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "CloseLoad embed HTML \u00e7\u00f6z\u00fcmlenemedi: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v9
.end method

.method private final resolveRelativeUrlIfRooted(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 749
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 750
    const-string v0, "http://"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 751
    const-string v0, "https://"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 752
    const-string v0, "//"

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 753
    const-string v0, "/"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-object p1

    .line 755
    :cond_1
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/CloseLoadResolver;->resolveRelativeUrl$app_release(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic resolveSync$default(Lcom/gunes/tv/CloseLoadResolver;Ljava/lang/String;Ljava/util/Map;ILjava/lang/Object;)Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 820
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/CloseLoadResolver;->resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;

    move-result-object p0

    return-object p0
.end method

.method private final sharesRootDomain(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 18

    const/4 v1, 0x0

    .line 834
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/CloseLoadResolver;

    .line 835
    new-instance v0, Ljava/net/URI;

    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string/jumbo v2, "toLowerCase(...)"

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    :try_start_1
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    const-string v4, ""

    if-nez v0, :cond_1

    move-object v0, v4

    .line 836
    :cond_1
    :try_start_2
    new-instance v5, Ljava/net/URI;

    move-object/from16 v6, p2

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    move-object v4, v3

    .line 837
    :goto_1
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_7

    move-object v2, v4

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    .line 838
    :cond_4
    move-object v5, v0

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    new-array v6, v2, [C

    const/16 v3, 0x2e

    aput-char v3, v6, v1

    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v7, "."

    const/4 v8, 0x2

    if-lt v6, v8, :cond_5

    :try_start_3
    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/lang/Iterable;

    move-object v10, v7

    check-cast v10, Ljava/lang/CharSequence;

    const/16 v16, 0x3e

    const/16 v17, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v9 .. v17}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 839
    :cond_5
    move-object v9, v4

    check-cast v9, Ljava/lang/CharSequence;

    new-array v10, v2, [C

    aput-char v3, v10, v1

    const/4 v13, 0x6

    const/4 v14, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, v8, :cond_6

    invoke-static {v2, v8}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Ljava/lang/Iterable;

    move-object v9, v7

    check-cast v9, Ljava/lang/CharSequence;

    const/16 v15, 0x3e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 840
    :cond_6
    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    goto :goto_3

    :cond_7
    :goto_2
    move v0, v1

    :goto_3
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 834
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 841
    :goto_4
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    move-object v0, v1

    :cond_8
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private final shiftString(Ljava/lang/String;IIZ)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x1

    .line 285
    invoke-static {p3, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p3

    .line 286
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 287
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    add-int v3, v2, p3

    .line 288
    rem-int v3, p2, v3

    .line 289
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eqz p4, :cond_0

    sub-int/2addr v4, v3

    goto :goto_1

    :cond_0
    add-int/2addr v4, v3

    :goto_1
    and-int/lit16 v3, v4, 0xff

    int-to-char v3, v3

    .line 290
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 286
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method static synthetic shiftString$default(Lcom/gunes/tv/CloseLoadResolver;Ljava/lang/String;IIZILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x1

    .line 284
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/CloseLoadResolver;->shiftString(Ljava/lang/String;IIZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final unescapeHexEscapes$lambda$0(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;
    .locals 2

    const-string v0, "m"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 278
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 279
    invoke-interface {p0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/16 v1, 0x10

    invoke-static {v1}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    int-to-char v0, v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    .line 278
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 280
    :goto_0
    invoke-interface {p0}, Lkotlin/text/MatchResult;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v0, p0

    :cond_0
    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method


# virtual methods
.method public final buildRecipeHttpExecutor$app_release(Ljava/lang/String;Ljava/util/Map;)Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "baseUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initialHeaders"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 860
    new-instance v0, Lcom/gunes/tv/CloseLoadResolver$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2, p1}, Lcom/gunes/tv/CloseLoadResolver$$ExternalSyntheticLambda3;-><init>(Ljava/util/Map;Ljava/lang/String;)V

    return-object v0
.end method

.method public final decodeCloseLoadToken(Ljava/lang/String;II)Ljava/lang/String;
    .locals 10

    const-string/jumbo v0, "token"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 354
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    new-array v1, v0, [C

    fill-array-data v1, :array_0

    invoke-static {p1, v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p1

    .line 355
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xc

    const/4 v3, 0x0

    if-ge v1, v2, :cond_0

    return-object v3

    .line 358
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 359
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    return-object v4

    .line 361
    :cond_1
    invoke-virtual {v2, v1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 362
    invoke-virtual {v2, v4}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    return-object v4

    .line 365
    :cond_2
    invoke-virtual {v2, v1}, Lcom/gunes/tv/CloseLoadResolver;->rot13$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 366
    invoke-virtual {v2, v1}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    return-object v4

    .line 367
    :cond_3
    invoke-virtual {v2, v1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 368
    invoke-virtual {v2, v4}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    return-object v4

    .line 370
    :cond_4
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->reversed(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 371
    invoke-virtual {v2, v1}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    return-object v1

    .line 376
    :cond_5
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->reversed(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 377
    invoke-virtual {p0, v1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 378
    sget-object v4, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v4, v2}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    return-object v2

    .line 380
    :cond_6
    invoke-virtual {p0, v1}, Lcom/gunes/tv/CloseLoadResolver;->rot13$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 381
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    return-object v1

    .line 383
    :cond_7
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->rot13$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->reversed(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 384
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    return-object v1

    .line 388
    :cond_8
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeLatin1$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 389
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->reversed(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 390
    sget-object v4, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v4, v2}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_9

    return-object v5

    .line 392
    :cond_9
    invoke-virtual {v4, v2}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_a

    .line 393
    invoke-virtual {v4, v5}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_a

    return-object v4

    .line 396
    :cond_a
    new-array v4, v0, [Z

    fill-array-data v4, :array_1

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v0, :cond_f

    aget-boolean v6, v4, v5

    .line 397
    sget-object v7, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-direct {v7, v2, p2, p3, v6}, Lcom/gunes/tv/CloseLoadResolver;->shiftString(Ljava/lang/String;IIZ)Ljava/lang/String;

    move-result-object v8

    .line 398
    invoke-virtual {v7, v8}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_b

    return-object v9

    .line 399
    :cond_b
    invoke-virtual {v7, v8}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_c

    .line 400
    invoke-virtual {v7, v8}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_c

    return-object v8

    .line 403
    :cond_c
    invoke-direct {v7, v1, p2, p3, v6}, Lcom/gunes/tv/CloseLoadResolver;->shiftString(Ljava/lang/String;IIZ)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->reversed(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 404
    invoke-virtual {v7, v6}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_d

    return-object v8

    .line 405
    :cond_d
    invoke-virtual {v7, v6}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_e

    .line 406
    invoke-virtual {v7, v6}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_e

    return-object v6

    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 410
    :cond_f
    sget-object p2, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {p2, v2}, Lcom/gunes/tv/CloseLoadResolver;->rot13$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 411
    invoke-virtual {p2, p3}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    return-object v0

    .line 412
    :cond_10
    invoke-virtual {p2, p3}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_11

    .line 413
    invoke-virtual {p2, p3}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_11

    return-object p2

    .line 418
    :cond_11
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->rot13$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_13

    .line 419
    sget-object p2, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {p2, p1}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_12

    return-object p3

    .line 420
    :cond_12
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->reversed(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_13

    .line 421
    invoke-virtual {p2, p1}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_13

    return-object p1

    :cond_13
    return-object v3

    :array_0
    .array-data 2
        0x22s
        0x27s
    .end array-data

    :array_1
    .array-data 1
        0x1t
        0x0t
    .end array-data
.end method

.method public final extractEmbedIframeFromPageHtml(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "html"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "pageUrl"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 327
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    return-object v4

    .line 328
    :cond_0
    sget-object v3, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {v3}, Lcom/gunes/tv/RemoteResolverManager;->getCloseLoadConfig()Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object v3

    .line 329
    invoke-virtual {v3}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getPageIframeRegexObj()Lkotlin/text/Regex;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v3, v1, v5, v6, v4}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v3

    invoke-interface {v3}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string v8, "about:blank"

    const-string v9, ""

    const/4 v10, 0x1

    if-eqz v7, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lkotlin/text/MatchResult;

    .line 330
    invoke-interface {v7}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v7

    invoke-static {v7, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_2

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_2

    const/4 v15, 0x4

    const/16 v16, 0x0

    const-string v12, "\\/"

    const-string v13, "/"

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_2
    move-object v7, v4

    :goto_1
    if-nez v7, :cond_3

    goto :goto_2

    :cond_3
    move-object v9, v7

    .line 331
    :goto_2
    move-object v7, v9

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_1

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v7, v8, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_0

    .line 332
    :cond_4
    invoke-virtual {v0, v9, v2}, Lcom/gunes/tv/CloseLoadResolver;->resolveRelativeUrl$app_release(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 333
    invoke-virtual {v0, v7}, Lcom/gunes/tv/CloseLoadResolver;->isCloseLoadEmbedUrl(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    return-object v7

    .line 338
    :cond_5
    sget-object v3, Lcom/gunes/tv/CloseLoadResolver;->IFRAME_ATTR_FALLBACK_REGEX:Lkotlin/text/Regex;

    invoke-static {v3, v1, v5, v6, v4}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v1

    invoke-interface {v1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/text/MatchResult;

    .line 339
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_7

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_7

    const/4 v15, 0x4

    const/16 v16, 0x0

    const-string v12, "\\/"

    const-string v13, "/"

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_7
    move-object v3, v4

    :goto_4
    if-nez v3, :cond_8

    move-object v3, v9

    .line 340
    :cond_8
    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    move-object v6, v8

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-eqz v5, :cond_9

    goto :goto_3

    .line 341
    :cond_9
    invoke-virtual {v0, v3, v2}, Lcom/gunes/tv/CloseLoadResolver;->resolveRelativeUrl$app_release(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 342
    invoke-virtual {v0, v3}, Lcom/gunes/tv/CloseLoadResolver;->isCloseLoadEmbedUrl(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    return-object v3

    :cond_a
    return-object v4
.end method

.method public final extractEmbedVideoId$app_release(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, "https:"

    const-string v1, "embedUrl"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 614
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/CloseLoadResolver;

    .line 615
    const-string v2, "//"

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {p1, v2, v4, v3, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 616
    :cond_0
    new-instance v0, Ljava/net/URI;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, ""

    .line 617
    :cond_1
    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "/embed/([^/?#]+)"

    sget-object v5, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v2, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v4, v3, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 618
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_2

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x6

    if-lt v0, v2, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, v1

    .line 614
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 619
    :goto_1
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    move-object v1, p1

    :goto_2
    check-cast v1, Ljava/lang/String;

    return-object v1
.end method

.method public final extractFromEmbedHtml(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/CloseLoadResolver$ExtractedEmbed;
    .locals 8

    const-string v0, "html"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "embedUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v6, 0xc

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    .line 743
    invoke-static/range {v1 .. v7}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$app_release$default(Lcom/gunes/tv/CloseLoadResolver;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 744
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 745
    :cond_0
    new-instance v0, Lcom/gunes/tv/CloseLoadResolver$ExtractedEmbed;

    invoke-direct {v0, p2, p1}, Lcom/gunes/tv/CloseLoadResolver$ExtractedEmbed;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v0
.end method

.method public final extractRankedCandidatesFromEmbedHtml$app_release(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function1;)Lkotlin/Pair;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;",
            "Ljava/lang/String;",
            ">;)",
            "Lkotlin/Pair<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;>;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v5, p1

    move-object/from16 v4, p2

    const-string v0, "html"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "embedUrl"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 649
    move-object v0, v5

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lkotlin/Pair;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 650
    :cond_0
    sget-object v0, Lcom/gunes/tv/DeanEdwardsUnpacker;->INSTANCE:Lcom/gunes/tv/DeanEdwardsUnpacker;

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-static {v0, v5, v11, v12, v13}, Lcom/gunes/tv/DeanEdwardsUnpacker;->unpackAll$default(Lcom/gunes/tv/DeanEdwardsUnpacker;Ljava/lang/String;IILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 980
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v2, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 981
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 982
    check-cast v6, Ljava/lang/String;

    .line 650
    sget-object v7, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v7, v6}, Lcom/gunes/tv/CloseLoadResolver;->unescapeHexEscapes$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 982
    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 983
    :cond_1
    move-object v6, v2

    check-cast v6, Ljava/util/List;

    .line 651
    move-object v0, v6

    check-cast v0, Ljava/lang/Iterable;

    .line 984
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 985
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v14, 0x1

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 986
    check-cast v3, Ljava/lang/String;

    .line 651
    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v3, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 986
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 987
    :cond_2
    check-cast v2, Ljava/util/List;

    .line 984
    check-cast v2, Ljava/util/Collection;

    .line 651
    invoke-virtual/range {p0 .. p1}, Lcom/gunes/tv/CloseLoadResolver;->unescapeHexEscapes$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v15

    .line 652
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteResolverManager;->getCloseLoadConfig()Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object v16

    .line 653
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    if-nez p3, :cond_3

    .line 662
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getPipelines()Ljava/util/List;

    move-result-object v0

    goto :goto_2

    :cond_3
    move-object/from16 v0, p3

    .line 663
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_3
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;

    .line 664
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/gunes/tv/CloseLoadResolver;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object v7, v2

    .line 665
    :try_start_1
    sget-object v2, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v9, 0x10

    const/4 v10, 0x0

    move-object v8, v7

    const/4 v7, 0x0

    move-object v14, v8

    move-object/from16 v8, p4

    :try_start_2
    invoke-static/range {v2 .. v10}, Lcom/gunes/tv/DeclarativeRecipeEngine;->execute$default(Lcom/gunes/tv/DeclarativeRecipeEngine;Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;

    move-result-object v0

    .line 664
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v14, v7

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v14, v2

    :goto_4
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 672
    :goto_5
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    move-object v0, v13

    :cond_4
    check-cast v0, Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;

    if-eqz v0, :cond_6

    .line 674
    invoke-virtual {v0}, Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;->getStreamUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    .line 675
    invoke-virtual {v0}, Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;->getStreamUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result v2

    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/gunes/tv/CloseLoadResolver;->decodeCloseLoadToken(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    .line 676
    :cond_5
    invoke-static {v14, v2}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$addIfValid(Ljava/util/LinkedHashSet;Ljava/lang/String;)V

    :cond_6
    move-object v2, v14

    const/4 v14, 0x1

    goto :goto_3

    :cond_7
    move-object v14, v2

    .line 680
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlin/Pair;

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 682
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getDcHelloRegexObj()Lkotlin/text/Regex;

    move-result-object v7

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v7, v3, v11, v12, v13}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v7

    invoke-interface {v7}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v9, ""

    if-eqz v8, :cond_a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkotlin/text/MatchResult;

    .line 683
    invoke-interface {v8}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v8

    const/4 v10, 0x1

    invoke-static {v8, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_9

    goto :goto_7

    :cond_9
    move-object v9, v8

    .line 684
    :goto_7
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result v8

    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result v10

    invoke-virtual {v1, v9, v8, v10}, Lcom/gunes/tv/CloseLoadResolver;->decodeCloseLoadToken(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v14, v8}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$addIfValid(Ljava/util/LinkedHashSet;Ljava/lang/String;)V

    goto :goto_6

    .line 686
    :cond_a
    sget-object v7, Lcom/gunes/tv/CloseLoadResolver;->GENERIC_DECODE_CALL_REGEX:Lkotlin/text/Regex;

    invoke-static {v7, v3, v11, v12, v13}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v7

    invoke-interface {v7}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_8
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkotlin/text/MatchResult;

    .line 687
    invoke-interface {v8}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v8

    const/4 v10, 0x1

    invoke-static {v8, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_b

    move-object v8, v9

    .line 688
    :cond_b
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result v10

    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result v15

    invoke-virtual {v1, v8, v10, v15}, Lcom/gunes/tv/CloseLoadResolver;->decodeCloseLoadToken(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v14, v8}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$addIfValid(Ljava/util/LinkedHashSet;Ljava/lang/String;)V

    goto :goto_8

    .line 692
    :cond_c
    sget-object v7, Lcom/gunes/tv/CloseLoadResolver;->SOURCES_FILE_REGEX:Lkotlin/text/Regex;

    invoke-static {v7, v3, v11, v12, v13}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v7

    invoke-interface {v7}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_9
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkotlin/text/MatchResult;

    .line 693
    invoke-interface {v8}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v8

    const/4 v10, 0x1

    invoke-static {v8, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_d

    move-object v8, v9

    .line 694
    :cond_d
    invoke-direct {v1, v8, v4}, Lcom/gunes/tv/CloseLoadResolver;->resolveRelativeUrlIfRooted(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_e

    .line 695
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result v10

    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result v15

    invoke-virtual {v1, v8, v10, v15}, Lcom/gunes/tv/CloseLoadResolver;->decodeCloseLoadToken(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v10

    .line 696
    :cond_e
    invoke-static {v14, v10}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$addIfValid(Ljava/util/LinkedHashSet;Ljava/lang/String;)V

    goto :goto_9

    .line 700
    :cond_f
    sget-object v7, Lcom/gunes/tv/CloseLoadResolver;->PROP_STREAM_REGEX:Lkotlin/text/Regex;

    invoke-static {v7, v3, v11, v12, v13}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v7

    invoke-interface {v7}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_a
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkotlin/text/MatchResult;

    .line 701
    invoke-interface {v8}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v8

    const/4 v10, 0x1

    invoke-static {v8, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_10

    move-object v8, v9

    .line 702
    :cond_10
    invoke-direct {v1, v8, v4}, Lcom/gunes/tv/CloseLoadResolver;->resolveRelativeUrlIfRooted(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_11

    .line 703
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result v10

    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result v15

    invoke-virtual {v1, v8, v10, v15}, Lcom/gunes/tv/CloseLoadResolver;->decodeCloseLoadToken(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v10

    .line 704
    :cond_11
    invoke-static {v14, v10}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$addIfValid(Ljava/util/LinkedHashSet;Ljava/lang/String;)V

    goto :goto_a

    .line 708
    :cond_12
    sget-object v7, Lcom/gunes/tv/CloseLoadResolver;->WINDOW_ASSIGN_B64_REGEX:Lkotlin/text/Regex;

    invoke-static {v7, v3, v11, v12, v13}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v7

    invoke-interface {v7}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_14

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkotlin/text/MatchResult;

    .line 709
    invoke-interface {v8}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v8

    const/4 v10, 0x1

    invoke-static {v8, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_13

    move-object v8, v9

    .line 710
    :cond_13
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result v10

    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result v15

    invoke-virtual {v1, v8, v10, v15}, Lcom/gunes/tv/CloseLoadResolver;->decodeCloseLoadToken(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v14, v8}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$addIfValid(Ljava/util/LinkedHashSet;Ljava/lang/String;)V

    goto :goto_b

    :cond_14
    if-nez v2, :cond_15

    .line 715
    const-string v2, "atob"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v10, 0x1

    invoke-static {v3, v2, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_15

    .line 716
    const-string v2, "dc_"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_15

    .line 717
    const-string v2, "getSC"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_15

    .line 718
    const-string/jumbo v2, "source"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_15

    .line 719
    const-string v2, "file"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_15

    .line 720
    const-string v2, "jwplayer"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_15

    .line 721
    const-string/jumbo v2, "videojs"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_15

    .line 722
    const-string/jumbo v2, "var "

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v3, v2, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 724
    :cond_15
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->QUOTED_B64_TOKEN_REGEX:Lkotlin/text/Regex;

    invoke-static {v2, v3, v11, v12, v13}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-interface {v2}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_17

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lkotlin/text/MatchResult;

    .line 725
    invoke-interface {v7}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v7

    const/4 v10, 0x1

    invoke-static {v7, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_16

    move-object v7, v9

    .line 726
    :cond_16
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftMod()I

    move-result v8

    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getShiftOffset()I

    move-result v10

    invoke-virtual {v1, v7, v8, v10}, Lcom/gunes/tv/CloseLoadResolver;->decodeCloseLoadToken(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v14, v7}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$addIfValid(Ljava/util/LinkedHashSet;Ljava/lang/String;)V

    goto :goto_c

    .line 731
    :cond_17
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->DIRECT_STREAM_REGEX:Lkotlin/text/Regex;

    invoke-static {v2, v3, v11, v12, v13}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-interface {v2}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/text/MatchResult;

    .line 732
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    const/4 v10, 0x1

    invoke-static {v3, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_18

    move-object v3, v9

    .line 733
    :cond_18
    invoke-virtual {v1, v3}, Lcom/gunes/tv/CloseLoadResolver;->normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/gunes/tv/CloseLoadResolver;->extractRankedCandidatesFromEmbedHtml$addIfValid(Ljava/util/LinkedHashSet;Ljava/lang/String;)V

    goto :goto_d

    .line 737
    :cond_19
    move-object v2, v14

    check-cast v2, Ljava/lang/Iterable;

    .line 988
    new-instance v0, Lcom/gunes/tv/CloseLoadResolver$extractRankedCandidatesFromEmbedHtml$$inlined$sortedByDescending$1;

    invoke-direct {v0, v4}, Lcom/gunes/tv/CloseLoadResolver$extractRankedCandidatesFromEmbedHtml$$inlined$sortedByDescending$1;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 738
    invoke-virtual {v1, v5, v4, v6}, Lcom/gunes/tv/CloseLoadResolver;->extractSubtitlesFromHtml(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 739
    new-instance v3, Lkotlin/Pair;

    invoke-direct {v3, v0, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3
.end method

.method public final extractSubtitlesFromHtml(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    const-string v2, "html"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "baseUrl"

    move-object/from16 v3, p2

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v2, "unpackedScripts"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 525
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v5, v2

    check-cast v5, Ljava/util/List;

    .line 526
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    .line 569
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->TRACK_TAG_REGEX:Lkotlin/text/Regex;

    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static {v2, v6, v10, v11, v12}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-interface {v2}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v13, 0x1

    const-string v14, ""

    if-eqz v6, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lkotlin/text/MatchResult;

    .line 570
    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    invoke-static {v6, v13}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_0

    move-object v6, v14

    .line 575
    :cond_0
    sget-object v7, Lcom/gunes/tv/CloseLoadResolver;->ATTR_REGEX:Lkotlin/text/Regex;

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v7, v6, v10, v11, v12}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v6

    invoke-interface {v6}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v7, v14

    move-object v8, v7

    move-object v9, v8

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lkotlin/text/MatchResult;

    .line 576
    invoke-interface {v15}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v13, "toLowerCase(...)"

    invoke-static {v10, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 577
    invoke-interface {v15}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v13

    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->length()I

    move-result v16

    if-nez v16, :cond_1

    invoke-interface {v15}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v13

    const/4 v15, 0x3

    invoke-interface {v13, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    :cond_1
    check-cast v13, Ljava/lang/String;

    .line 578
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v15

    sparse-switch v15, :sswitch_data_0

    goto :goto_3

    :sswitch_0
    const-string v15, "label"

    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    goto :goto_2

    :cond_2
    move-object v7, v13

    goto :goto_3

    :sswitch_1
    const-string v15, "kind"

    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    goto :goto_2

    :cond_3
    move-object v9, v13

    goto :goto_3

    :sswitch_2
    const-string/jumbo v15, "src"

    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    goto :goto_2

    :cond_4
    move-object v14, v13

    goto :goto_3

    :sswitch_3
    const-string/jumbo v15, "srclang"

    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    :goto_2
    goto :goto_3

    :cond_5
    move-object v8, v13

    :goto_3
    const/4 v10, 0x0

    const/4 v13, 0x1

    goto :goto_1

    .line 585
    :cond_6
    move-object v6, v14

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    move-object v6, v14

    .line 586
    invoke-static/range {v3 .. v9}, Lcom/gunes/tv/CloseLoadResolver;->extractSubtitlesFromHtml$addSub(Ljava/lang/String;Ljava/util/LinkedHashSet;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    move-object/from16 v3, p2

    const/4 v10, 0x0

    goto/16 :goto_0

    .line 591
    :cond_8
    check-cast v1, Ljava/util/Collection;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v1, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 592
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 593
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->JS_SUB_OBJECT_REGEX:Lkotlin/text/Regex;

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    invoke-static {v2, v1, v3, v11, v12}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-interface {v2}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/text/MatchResult;

    .line 594
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getValue()Ljava/lang/String;

    move-result-object v6

    .line 595
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    const/4 v7, 0x1

    invoke-static {v3, v7}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_a

    move-object v3, v14

    .line 596
    :cond_a
    new-instance v7, Lkotlin/text/Regex;

    const-string v8, "[\"\']?label[\"\']?\\s*:\\s*[\"\']([^\"\']+)[\"\']"

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v7, v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 597
    check-cast v6, Ljava/lang/CharSequence;

    const/4 v8, 0x0

    invoke-static {v7, v6, v8, v11, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v7

    if-eqz v7, :cond_b

    invoke-interface {v7}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_b

    const/4 v8, 0x1

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    goto :goto_5

    :cond_b
    move-object v7, v12

    :goto_5
    if-nez v7, :cond_c

    move-object v7, v14

    .line 598
    :cond_c
    new-instance v8, Lkotlin/text/Regex;

    const-string v9, "[\"\']?(?:srclang|lang|language)[\"\']?\\s*:\\s*[\"\']([^\"\']+)[\"\']"

    sget-object v10, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v8, v9, v10}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const/4 v9, 0x0

    .line 599
    invoke-static {v8, v6, v9, v11, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v8

    if-eqz v8, :cond_d

    invoke-interface {v8}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v8

    if-eqz v8, :cond_d

    const/4 v9, 0x1

    invoke-static {v8, v9}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    goto :goto_6

    :cond_d
    move-object v8, v12

    :goto_6
    if-nez v8, :cond_e

    move-object v8, v14

    .line 600
    :cond_e
    new-instance v9, Lkotlin/text/Regex;

    const-string v10, "[\"\']?kind[\"\']?\\s*:\\s*[\"\']([^\"\']+)[\"\']"

    sget-object v13, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v9, v10, v13}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const/4 v10, 0x0

    .line 601
    invoke-static {v9, v6, v10, v11, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    if-eqz v6, :cond_f

    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_f

    const/4 v9, 0x1

    invoke-static {v6, v9}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    goto :goto_7

    :cond_f
    move-object v6, v12

    :goto_7
    if-nez v6, :cond_10

    move-object v9, v14

    goto :goto_8

    :cond_10
    move-object v9, v6

    :goto_8
    move-object v6, v3

    move-object/from16 v3, p2

    .line 602
    invoke-static/range {v3 .. v9}, Lcom/gunes/tv/CloseLoadResolver;->extractSubtitlesFromHtml$addSub(Ljava/lang/String;Ljava/util/LinkedHashSet;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 604
    :cond_11
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->JS_SUB_SIMPLE_REGEX:Lkotlin/text/Regex;

    const/4 v10, 0x0

    invoke-static {v2, v1, v10, v11, v12}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v1

    invoke-interface {v1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlin/text/MatchResult;

    .line 605
    invoke-interface {v2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v2

    const/4 v13, 0x1

    invoke-static {v2, v13}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_12

    move-object v6, v14

    goto :goto_a

    :cond_12
    move-object v6, v2

    .line 606
    :goto_a
    const-string v8, ""

    const-string v9, ""

    const-string v7, ""

    move-object/from16 v3, p2

    invoke-static/range {v3 .. v9}, Lcom/gunes/tv/CloseLoadResolver;->extractSubtitlesFromHtml$addSub(Ljava/lang/String;Ljava/util/LinkedHashSet;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    :cond_13
    return-object v5

    :sswitch_data_0
    .sparse-switch
        -0x7465422e -> :sswitch_3
        0x1bde4 -> :sswitch_2
        0x323b94 -> :sswitch_1
        0x61f7ef4 -> :sswitch_0
    .end sparse-switch
.end method

.method public final isCloseLoadEmbedUrl(Ljava/lang/String;)Z
    .locals 11

    .line 306
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 307
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->parseHostAndPath(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object p1

    if-nez p1, :cond_1

    return v1

    :cond_1
    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 308
    sget-object v2, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {v2}, Lcom/gunes/tv/RemoteResolverManager;->getCloseLoadConfig()Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object v2

    .line 309
    invoke-virtual {v2}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getEmbedHostKeywords()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 965
    instance-of v4, v3, Ljava/util/Collection;

    const/4 v5, 0x1

    const-string/jumbo v6, "toLowerCase(...)"

    const/4 v7, 0x0

    const/4 v8, 0x2

    if-eqz v4, :cond_2

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 966
    :cond_2
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 309
    move-object v9, v4

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    move-object v9, v0

    check-cast v9, Ljava/lang/CharSequence;

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v9, v4, v1, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    return v5

    .line 312
    :cond_4
    :goto_0
    invoke-virtual {v2}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getPageDomains()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 968
    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_5

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_1

    .line 969
    :cond_5
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 312
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v4, v3, v1, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 313
    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, "/video/embed/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "/embed/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    :cond_7
    return v5

    :cond_8
    :goto_1
    return v1
.end method

.method public final isFilmMakinesiPageUrl(Ljava/lang/String;)Z
    .locals 6

    .line 317
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 318
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->isCloseLoadEmbedUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 319
    :cond_1
    invoke-direct {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->parseHostAndPath(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object p1

    if-nez p1, :cond_2

    return v1

    :cond_2
    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 320
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteResolverManager;->getCloseLoadConfig()Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object v0

    .line 321
    invoke-virtual {v0}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->getPageDomains()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 971
    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_3

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    return v1

    .line 972
    :cond_3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 321
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v4, "toLowerCase(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v3, v2, v1, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_5
    :goto_0
    return v1
.end method

.method public final isSupportedUrl(Ljava/lang/String;)Z
    .locals 1

    .line 324
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->isCloseLoadEmbedUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->isFilmMakinesiPageUrl(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public final normalizeAndValidateStreamCandidate$app_release(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string/jumbo v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 429
    invoke-static {p1}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->unescapeUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4

    const/4 v6, 0x0

    .line 430
    const-string v2, "\\/"

    const-string v3, "/"

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    .line 432
    new-array v0, v1, [C

    fill-array-data v0, :array_0

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p1

    .line 433
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    return-object v2

    .line 435
    :cond_0
    const-string/jumbo v0, "{"

    const/4 v3, 0x0

    invoke-static {p1, v0, v3, v1, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 436
    invoke-direct {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->extractUrlFromJsonPayload(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 440
    :cond_1
    const-string v0, "//"

    invoke-static {p1, v0, v3, v1, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "https:"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 441
    :cond_2
    const-string v0, "http://"

    const/4 v4, 0x1

    invoke-static {p1, v0, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "https://"

    invoke-static {p1, v0, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    return-object v2

    .line 445
    :cond_4
    :goto_0
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    move v4, v3

    .line 975
    :goto_1
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ge v4, v5, :cond_6

    invoke-interface {v0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0x20

    .line 445
    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v5

    if-gtz v5, :cond_5

    return-object v2

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 447
    :cond_6
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/CloseLoadResolver;

    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    move-object v0, v2

    :cond_7
    check-cast v0, Ljava/net/URI;

    if-nez v0, :cond_8

    return-object v2

    .line 448
    :cond_8
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v4, "toLowerCase(...)"

    if-eqz v0, :cond_9

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    move-object v0, v2

    :goto_3
    if-nez v0, :cond_a

    const-string v0, ""

    .line 449
    :cond_a
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_11

    const/16 v5, 0x2e

    invoke-static {v0, v5, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto/16 :goto_5

    :cond_b
    const/16 v0, 0x3f

    .line 451
    invoke-static {p1, v0, v2, v1, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v5, 0x23

    invoke-static {v0, v5, v2, v1, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 452
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 454
    const-string v6, ".png"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, ".jpg"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, ".jpeg"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    .line 455
    const-string v6, ".webp"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, ".gif"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, ".svg"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    .line 456
    const-string v6, ".css"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, ".js"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, ".vtt"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    .line 457
    const-string v6, ".srt"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, ".ico"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, ".woff"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    .line 458
    const-string v6, ".woff2"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, ".html"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, ".htm"

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_5

    .line 463
    :cond_c
    move-object v0, v5

    check-cast v0, Ljava/lang/CharSequence;

    const-string v6, "/video/embed/"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, "/ad/"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    .line 464
    const-string v6, "doubleclick"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, "googlesyndication"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    .line 465
    const-string v6, "pixel"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, "favicon"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    const-string v6, "preview."

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    .line 466
    sget-object v6, Lcom/gunes/tv/UnifiedNetworkInterceptor;->INSTANCE:Lcom/gunes/tv/UnifiedNetworkInterceptor;

    invoke-virtual {v6, v5}, Lcom/gunes/tv/UnifiedNetworkInterceptor;->isAdOrPreviewMediaUrl(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_11

    .line 467
    sget-object v5, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {v5}, Lcom/gunes/tv/RemoteResolverManager;->getBrowserRules()Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;->getExtraBlockedHosts()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .line 977
    instance-of v6, v5, Ljava/util/Collection;

    if-eqz v6, :cond_d

    move-object v6, v5

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_d

    goto :goto_4

    .line 978
    :cond_d
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 467
    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_e

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    goto/16 :goto_5

    .line 472
    :cond_f
    :goto_4
    const-string v4, ".m3u8"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 473
    const-string v4, ".mpd"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 474
    const-string v4, ".mp4"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 475
    const-string v4, "master.txt"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 476
    const-string v4, "playlist.txt"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 477
    const-string v4, "/hls/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 478
    const-string v4, "/manifest"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 479
    const-string v4, "/stream/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 480
    const-string v4, "/master"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 481
    const-string v4, "/playlist"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 482
    const-string v4, "/video/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 483
    const-string v4, "/play/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 484
    const-string v4, ".mkv"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 485
    const-string v4, ".mov"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_10
    move-object v2, p1

    :cond_11
    :goto_5
    return-object v2

    :array_0
    .array-data 2
        0x22s
        0x27s
    .end array-data
.end method

.method public final resolveRelativeUrl$app_release(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string/jumbo v0, "rawUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "baseUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 762
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 763
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 764
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/CloseLoadResolver;

    .line 765
    new-instance v0, Ljava/net/URI;

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 766
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    const-string p2, "https"

    .line 768
    :cond_1
    const-string v1, "http://"

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "https://"

    invoke-static {p1, v1, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 769
    :cond_2
    const-string v1, "//"

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {p1, v1, v4, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ":"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 770
    :cond_3
    invoke-virtual {v0, p1}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p2

    invoke-virtual {p2}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "toString(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    :goto_0
    move-object p2, p1

    .line 764
    :goto_1
    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 772
    :goto_2
    invoke-static {p2}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_5

    move-object p1, p2

    :cond_5
    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public final resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;"
        }
    .end annotation

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initialHeaders"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 821
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->isSupportedUrl(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 823
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->isFilmMakinesiPageUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 824
    invoke-direct {p0, p1, p2, p1}, Lcom/gunes/tv/CloseLoadResolver;->fetchHtmlSync(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 825
    :cond_1
    invoke-virtual {p0, v0, p1}, Lcom/gunes/tv/CloseLoadResolver;->extractEmbedIframeFromPageHtml(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v1

    .line 826
    :cond_2
    invoke-direct {p0, v0, p1, p2}, Lcom/gunes/tv/CloseLoadResolver;->resolveEmbedSync(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;

    move-result-object p1

    return-object p1

    .line 829
    :cond_3
    const-string v0, "Referer"

    invoke-direct {p0, p2, v0}, Lcom/gunes/tv/CloseLoadResolver;->findHeaderCaseInsensitive(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 830
    invoke-direct {p0, p1, v0, p2}, Lcom/gunes/tv/CloseLoadResolver;->resolveEmbedSync(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/CloseLoadResolver$ResolvedMedia;

    move-result-object p1

    return-object p1
.end method

.method public final rot13$app_release(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 264
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 265
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x61

    if-gt v4, v3, :cond_0

    const/16 v5, 0x7b

    if-ge v3, v5, :cond_0

    add-int/lit8 v3, v3, -0x54

    .line 267
    rem-int/lit8 v3, v3, 0x1a

    :goto_1
    add-int/2addr v3, v4

    int-to-char v3, v3

    goto :goto_2

    :cond_0
    const/16 v4, 0x41

    if-gt v4, v3, :cond_1

    const/16 v5, 0x5b

    if-ge v3, v5, :cond_1

    add-int/lit8 v3, v3, -0x34

    .line 268
    rem-int/lit8 v3, v3, 0x1a

    goto :goto_1

    .line 271
    :cond_1
    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 264
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final safeBase64DecodeBytes$app_release(Ljava/lang/String;)[B
    .locals 16

    move-object/from16 v0, p1

    const-string v1, "input"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 203
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 204
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_3

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 205
    invoke-static {v5}, Lkotlin/text/CharsKt;->isWhitespace(C)Z

    move-result v6

    if-nez v6, :cond_2

    const/16 v6, 0x2d

    if-eq v5, v6, :cond_1

    const/16 v6, 0x5f

    if-eq v5, v6, :cond_0

    .line 209
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    const/16 v5, 0x2f

    .line 208
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    const/16 v5, 0x2b

    .line 207
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 203
    :cond_3
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 214
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/lit8 v1, v1, 0x4

    const/4 v4, 0x1

    if-ne v1, v4, :cond_5

    :goto_2
    return-object v2

    .line 216
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/lit8 v1, v1, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-eq v1, v6, :cond_7

    if-eq v1, v5, :cond_6

    goto :goto_3

    .line 218
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 217
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "=="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 222
    :goto_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x4

    mul-int/2addr v1, v5

    new-array v1, v1, [B

    move v5, v3

    move v6, v5

    .line 225
    :goto_4
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v5, v7, :cond_1a

    .line 226
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    add-int/lit8 v8, v5, 0x1

    .line 227
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    add-int/lit8 v9, v5, 0x2

    .line 228
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    add-int/lit8 v10, v5, 0x3

    .line 229
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/4 v11, -0x1

    const/16 v12, 0x100

    if-ge v7, v12, :cond_8

    .line 231
    sget-object v13, Lcom/gunes/tv/CloseLoadResolver;->BASE64_INV:[I

    aget v7, v13, v7

    goto :goto_5

    :cond_8
    move v7, v11

    :goto_5
    if-ge v8, v12, :cond_9

    .line 232
    sget-object v13, Lcom/gunes/tv/CloseLoadResolver;->BASE64_INV:[I

    aget v8, v13, v8

    goto :goto_6

    :cond_9
    move v8, v11

    :goto_6
    if-ltz v7, :cond_19

    if-gez v8, :cond_a

    goto/16 :goto_f

    :cond_a
    const/16 v13, 0x3d

    if-ne v9, v13, :cond_b

    move v14, v4

    goto :goto_7

    :cond_b
    move v14, v3

    :goto_7
    if-ne v10, v13, :cond_c

    move v13, v4

    goto :goto_8

    :cond_c
    move v13, v3

    :goto_8
    if-eqz v14, :cond_d

    if-nez v13, :cond_d

    return-object v2

    :cond_d
    if-nez v14, :cond_f

    if-eqz v13, :cond_e

    goto :goto_9

    :cond_e
    move-object/from16 p1, v2

    goto :goto_a

    :cond_f
    :goto_9
    add-int/lit8 v15, v5, 0x4

    move-object/from16 p1, v2

    .line 238
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v15, v2, :cond_10

    return-object p1

    :cond_10
    :goto_a
    if-eqz v14, :cond_11

    move v2, v3

    goto :goto_b

    :cond_11
    if-ge v9, v12, :cond_12

    .line 240
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->BASE64_INV:[I

    aget v2, v2, v9

    goto :goto_b

    :cond_12
    move v2, v11

    :goto_b
    if-eqz v13, :cond_13

    move v11, v3

    goto :goto_c

    :cond_13
    if-ge v10, v12, :cond_14

    .line 241
    sget-object v9, Lcom/gunes/tv/CloseLoadResolver;->BASE64_INV:[I

    aget v11, v9, v10

    :cond_14
    :goto_c
    if-ltz v2, :cond_18

    if-gez v11, :cond_15

    goto :goto_e

    :cond_15
    shl-int/lit8 v7, v7, 0x12

    shl-int/lit8 v8, v8, 0xc

    or-int/2addr v7, v8

    shl-int/lit8 v2, v2, 0x6

    or-int/2addr v2, v7

    or-int/2addr v2, v11

    add-int/lit8 v7, v6, 0x1

    shr-int/lit8 v8, v2, 0x10

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    .line 245
    aput-byte v8, v1, v6

    if-nez v14, :cond_16

    add-int/lit8 v6, v6, 0x2

    shr-int/lit8 v8, v2, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    .line 246
    aput-byte v8, v1, v7

    move v7, v6

    :cond_16
    if-nez v13, :cond_17

    add-int/lit8 v6, v7, 0x1

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    .line 247
    aput-byte v2, v1, v7

    goto :goto_d

    :cond_17
    move v6, v7

    :goto_d
    add-int/lit8 v5, v5, 0x4

    move-object/from16 v2, p1

    goto/16 :goto_4

    :cond_18
    :goto_e
    return-object p1

    :cond_19
    :goto_f
    move-object/from16 p1, v2

    return-object p1

    .line 251
    :cond_1a
    invoke-static {v1, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    const-string v1, "copyOf(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final safeBase64DecodeLatin1$app_release(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 260
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeBytes$app_release(Ljava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance v0, Ljava/lang/String;

    .line 261
    sget-object v1, Lkotlin/text/Charsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public final safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 255
    invoke-virtual {p0, p1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeBytes$app_release(Ljava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance v0, Ljava/lang/String;

    .line 256
    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public final scoreStreamCandidate$app_release(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    const-string v0, "candidateUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "embedUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 623
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 625
    invoke-virtual {p0, p2}, Lcom/gunes/tv/CloseLoadResolver;->extractEmbedVideoId$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object p2, v2

    .line 626
    :goto_0
    check-cast p2, Ljava/lang/CharSequence;

    const/4 v1, 0x2

    const/4 v3, 0x0

    if-eqz p2, :cond_2

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4, p2, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/16 p2, 0x64

    goto :goto_2

    :cond_2
    :goto_1
    move p2, v3

    .line 629
    :goto_2
    sget-object v4, Lcom/gunes/tv/UnifiedNetworkInterceptor;->INSTANCE:Lcom/gunes/tv/UnifiedNetworkInterceptor;

    invoke-virtual {v4, p1}, Lcom/gunes/tv/UnifiedNetworkInterceptor;->hasAuthToken(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 630
    move-object p1, v0

    check-cast p1, Ljava/lang/CharSequence;

    const-string v4, "?s="

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {p1, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "&s="

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {p1, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "&o="

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {p1, v4, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    add-int/lit8 p2, p2, 0x28

    .line 634
    :cond_4
    check-cast v0, Ljava/lang/CharSequence;

    const-string p1, "master.txt"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "master.m3u8"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, ".m3u8"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    :cond_5
    add-int/lit8 p2, p2, 0x14

    .line 637
    :cond_6
    const-string p1, "balancehls"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "/hls/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_3

    :cond_7
    return p2

    :cond_8
    :goto_3
    add-int/lit8 p2, p2, 0xa

    return p2
.end method

.method public final unescapeHexEscapes$app_release(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string/jumbo v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 276
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "\\x"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v1, v4, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object p1

    .line 277
    :cond_0
    sget-object p1, Lcom/gunes/tv/CloseLoadResolver;->HEX_ESCAPE_REGEX:Lkotlin/text/Regex;

    new-instance v1, Lcom/gunes/tv/CloseLoadResolver$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/gunes/tv/CloseLoadResolver$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {p1, v0, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
