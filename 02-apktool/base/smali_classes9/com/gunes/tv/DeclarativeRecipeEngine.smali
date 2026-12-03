.class public final Lcom/gunes/tv/DeclarativeRecipeEngine;
.super Ljava/lang/Object;
.source "DeclarativeRecipeEngine.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;,
        Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;,
        Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;,
        Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDeclarativeRecipeEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeclarativeRecipeEngine.kt\ncom/gunes/tv/DeclarativeRecipeEngine\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,592:1\n1#2:593\n1869#3,2:594\n543#3,6:596\n774#3:604\n865#3,2:605\n216#4,2:602\n*S KotlinDebug\n*F\n+ 1 DeclarativeRecipeEngine.kt\ncom/gunes/tv/DeclarativeRecipeEngine\n*L\n126#1:594,2\n207#1:596,6\n565#1:604\n565#1:605,2\n367#1:602,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000t\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u001a\n\u0002\u0010\u0012\n\u0002\u0008\u0013\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0004VWXYB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u000cJ\u0016\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000e2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u000cJ\u001b\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e2\u0006\u0010\u0014\u001a\u00020\u0015H\u0000\u00a2\u0006\u0002\u0008\u0016J\u001b\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000e2\u0006\u0010\u0014\u001a\u00020\u0015H\u0000\u00a2\u0006\u0002\u0008\u0018J\u0016\u0010\u0019\u001a\u0004\u0018\u00010\u000c*\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u000cH\u0002J\u001c\u0010\u001c\u001a\u00020\u0005*\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u000c2\u0006\u0010\u001d\u001a\u00020\u0005H\u0002J\u001c\u0010\u001e\u001a\u00020\u001f*\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u000c2\u0006\u0010\u001d\u001a\u00020\u001fH\u0002J\u001c\u0010 \u001a\u00020!*\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u000c2\u0006\u0010\u001d\u001a\u00020!H\u0002J`\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u000f2\u0006\u0010%\u001a\u00020\u000c2\u0006\u0010&\u001a\u00020\u000c2\u000e\u0008\u0002\u0010\'\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000e2\u0014\u0008\u0002\u0010(\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0)2\u0018\u0008\u0002\u0010*\u001a\u0012\u0012\u0004\u0012\u00020,\u0012\u0006\u0012\u0004\u0018\u00010\u000c\u0018\u00010+J)\u0010-\u001a\u00020\u000c2\u0006\u0010.\u001a\u00020\u000c2\u0012\u0010/\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0)H\u0000\u00a2\u0006\u0002\u00080J$\u00101\u001a\u00020\u000c2\u0006\u00102\u001a\u00020\u000c2\u0012\u0010/\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0)H\u0002JG\u00103\u001a\u00020\u000c2\u0006\u00104\u001a\u00020\u000c2\u0008\u0008\u0002\u00105\u001a\u00020\u001f2\u0008\u0008\u0002\u00106\u001a\u00020\u001f2\u0008\u0008\u0002\u00107\u001a\u00020\u00052\u0008\u0008\u0002\u00108\u001a\u00020\u000c2\u0008\u0008\u0002\u00109\u001a\u00020\u000cH\u0000\u00a2\u0006\u0002\u0008:J=\u0010;\u001a\u00020\u000c2\u0006\u00104\u001a\u00020\u000c2\u0006\u0010<\u001a\u00020\u000c2\u0006\u0010=\u001a\u00020\u00052\u0006\u0010>\u001a\u00020\u00052\u0006\u0010\u001b\u001a\u00020\u000c2\u0006\u0010?\u001a\u00020!H\u0000\u00a2\u0006\u0002\u0008@J=\u0010A\u001a\u0004\u0018\u00010\u000c2\u0006\u00104\u001a\u00020\u000c2\u0006\u0010\u001b\u001a\u00020\u000c2\u0008\u0008\u0002\u0010B\u001a\u00020\u000c2\u0008\u0008\u0002\u0010C\u001a\u00020\u000c2\u0008\u0008\u0002\u0010D\u001a\u00020\u000cH\u0000\u00a2\u0006\u0002\u0008EJ\u001a\u0010F\u001a\u0004\u0018\u00010G2\u0006\u0010H\u001a\u00020\u000c2\u0006\u0010I\u001a\u00020\u000cH\u0002J\u0012\u0010J\u001a\u0004\u0018\u00010G2\u0006\u0010H\u001a\u00020\u000cH\u0002J\u0010\u0010K\u001a\u00020\u000c2\u0006\u0010L\u001a\u00020GH\u0002J\u001a\u0010M\u001a\u0004\u0018\u00010\u000c2\u0006\u00104\u001a\u00020\u000c2\u0006\u0010N\u001a\u00020\u000cH\u0002J\u0015\u0010O\u001a\u00020\u000c2\u0006\u0010L\u001a\u00020GH\u0000\u00a2\u0006\u0002\u0008PJ\u001f\u0010Q\u001a\u0004\u0018\u00010\u000c2\u0006\u0010R\u001a\u00020\u000c2\u0006\u0010S\u001a\u00020\u000cH\u0000\u00a2\u0006\u0002\u0008TJ\u0010\u0010U\u001a\u00020\u000c2\u0006\u0010H\u001a\u00020\u000cH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006Z"
    }
    d2 = {
        "Lcom/gunes/tv/DeclarativeRecipeEngine;",
        "",
        "<init>",
        "()V",
        "MAX_STEPS",
        "",
        "MAX_HTTP_CALLS",
        "MAX_FNV_ROUNDS",
        "PLACEHOLDER_REGEX",
        "Lkotlin/text/Regex;",
        "UNICODE_ESCAPE_REGEX",
        "BASE64_ALPHABET",
        "",
        "parsePipelinesFromJsonArray",
        "",
        "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
        "rawArrayJson",
        "parseStepsFromJsonArray",
        "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;",
        "parsePipelines",
        "arr",
        "Lcom/google/gson/JsonArray;",
        "parsePipelines$app_release",
        "parseSteps",
        "parseSteps$app_release",
        "str",
        "Lcom/google/gson/JsonObject;",
        "key",
        "int",
        "def",
        "long",
        "",
        "bool",
        "",
        "execute",
        "Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;",
        "pipeline",
        "pageUrl",
        "html",
        "unpackedScripts",
        "extraVars",
        "",
        "httpExecutor",
        "Lkotlin/Function1;",
        "Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;",
        "renderTemplate",
        "template",
        "vars",
        "renderTemplate$app_release",
        "resolveInput",
        "inputRef",
        "computeFnv1a32",
        "input",
        "seed",
        "prime",
        "rounds",
        "roundMode",
        "format",
        "computeFnv1a32$app_release",
        "applyCharShift",
        "mode",
        "mod",
        "offset",
        "subtract",
        "applyCharShift$app_release",
        "applyXor",
        "inputEncoding",
        "keyEncoding",
        "outputFormat",
        "applyXor$app_release",
        "decodeBytes",
        "",
        "raw",
        "encoding",
        "hexToBytes",
        "bytesToHex",
        "bytes",
        "digestHex",
        "algorithm",
        "base64Encode",
        "base64Encode$app_release",
        "extractJsonPath",
        "rawJson",
        "path",
        "extractJsonPath$app_release",
        "unescapeUnicode",
        "RecipeStep",
        "RecipePipeline",
        "HttpSpec",
        "ExecutionResult",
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

.field private static final BASE64_ALPHABET:Ljava/lang/String; = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

.field public static final INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

.field private static final MAX_FNV_ROUNDS:I = 0x40

.field private static final MAX_HTTP_CALLS:I = 0x4

.field private static final MAX_STEPS:I = 0x20

.field private static final PLACEHOLDER_REGEX:Lkotlin/text/Regex;

.field private static final UNICODE_ESCAPE_REGEX:Lkotlin/text/Regex;


# direct methods
.method public static synthetic $r8$lambda$9iSEUOeXB972Mqaf2SSI79puzc0(Ljava/util/Map;Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$lambda$0(Ljava/util/Map;Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qrRoj-xY42jdAAZFU7Pu2N5VjFo(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/DeclarativeRecipeEngine;->unescapeUnicode$lambda$0(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-direct {v0}, Lcom/gunes/tv/DeclarativeRecipeEngine;-><init>()V

    sput-object v0, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    .line 25
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "\\{([a-zA-Z0-9_]+)\\}"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/DeclarativeRecipeEngine;->PLACEHOLDER_REGEX:Lkotlin/text/Regex;

    .line 26
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "\\\\u([0-9a-fA-F]{4})"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/DeclarativeRecipeEngine;->UNICODE_ESCAPE_REGEX:Lkotlin/text/Regex;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/DeclarativeRecipeEngine;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic applyXor$app_release$default(Lcom/gunes/tv/DeclarativeRecipeEngine;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    .locals 1

    and-int/lit8 p7, p6, 0x4

    .line 483
    const-string/jumbo v0, "text"

    if-eqz p7, :cond_0

    move-object p3, v0

    :cond_0
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_1

    move-object p4, v0

    :cond_1
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_2

    move-object p5, v0

    :cond_2
    invoke-virtual/range {p0 .. p5}, Lcom/gunes/tv/DeclarativeRecipeEngine;->applyXor$app_release(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final bool(Lcom/google/gson/JsonObject;Ljava/lang/String;Z)Z
    .locals 1

    .line 179
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p1, p2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result p1

    goto :goto_1

    :cond_1
    move p1, p3

    :goto_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_2
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    move-object p1, p2

    :cond_2
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method private final bytesToHex([B)Ljava/lang/String;
    .locals 6

    .line 528
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 529
    array-length v0, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget-byte v3, p1, v2

    and-int/lit16 v4, v3, 0xff

    ushr-int/lit8 v4, v4, 0x4

    const/16 v5, 0x10

    .line 531
    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    .line 532
    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 528
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic computeFnv1a32$app_release$default(Lcom/gunes/tv/DeclarativeRecipeEngine;Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    .locals 7

    and-int/lit8 v0, p9, 0x2

    if-eqz v0, :cond_0

    const-wide v0, 0x811c9dc5L

    goto :goto_0

    :cond_0
    move-wide v0, p2

    :goto_0
    and-int/lit8 v2, p9, 0x4

    if-eqz v2, :cond_1

    const-wide/32 v2, 0x1000193

    goto :goto_1

    :cond_1
    move-wide v2, p4

    :goto_1
    and-int/lit8 v4, p9, 0x8

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    move v4, p6

    :goto_2
    and-int/lit8 v5, p9, 0x10

    if-eqz v5, :cond_3

    .line 424
    const-string/jumbo v5, "repeat_input"

    goto :goto_3

    :cond_3
    move-object v5, p7

    :goto_3
    and-int/lit8 v6, p9, 0x20

    if-eqz v6, :cond_4

    .line 425
    const-string v6, "hex"

    move-object/from16 p10, v6

    goto :goto_4

    :cond_4
    move-object/from16 p10, p8

    :goto_4
    move-object p2, p0

    move-object p3, p1

    move-wide p4, v0

    move-wide p6, v2

    move p8, v4

    move-object/from16 p9, v5

    .line 419
    invoke-virtual/range {p2 .. p10}, Lcom/gunes/tv/DeclarativeRecipeEngine;->computeFnv1a32$app_release(Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final decodeBytes(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 3

    .line 507
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x533862b1

    const-string v2, "getBytes(...)"

    if-eq v0, v1, :cond_3

    const v1, -0x42276253

    if-eq v0, v1, :cond_1

    const v1, 0x1931b

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "hex"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 508
    invoke-direct {p0, p1}, Lcom/gunes/tv/DeclarativeRecipeEngine;->hexToBytes(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1

    .line 507
    :cond_1
    const-string v0, "latin1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    .line 510
    :cond_2
    sget-object p2, Lkotlin/text/Charsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 507
    :cond_3
    const-string v0, "base64"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    .line 511
    :cond_4
    :goto_0
    sget-object p2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 509
    :cond_5
    sget-object p2, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {p2, p1}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeBytes$app_release(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

.method private final digestHex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 536
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/DeclarativeRecipeEngine;

    .line 537
    invoke-static {p2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p2

    .line 538
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string v0, "getBytes(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    const-string p2, "digest(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/gunes/tv/DeclarativeRecipeEngine;->bytesToHex([B)Ljava/lang/String;

    move-result-object p1

    .line 536
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 539
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic execute$default(Lcom/gunes/tv/DeclarativeRecipeEngine;Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;
    .locals 7

    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_0

    .line 185
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p4

    :cond_0
    move-object v4, p4

    and-int/lit8 p4, p7, 0x10

    if-eqz p4, :cond_1

    .line 186
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p5

    :cond_1
    move-object v5, p5

    and-int/lit8 p4, p7, 0x20

    if-eqz p4, :cond_2

    const/4 p6, 0x0

    :cond_2
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v6, p6

    .line 181
    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/DeclarativeRecipeEngine;->execute(Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;

    move-result-object p0

    return-object p0
.end method

.method private final hexToBytes(Ljava/lang/String;)[B
    .locals 7

    .line 516
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string v1, " "

    const-string v2, ""

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 517
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 518
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v2, v0, [B

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_3

    mul-int/lit8 v4, v3, 0x2

    .line 520
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    add-int/lit8 v4, v4, 0x1

    .line 521
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4, v6}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    if-ltz v5, :cond_2

    if-gez v4, :cond_1

    goto :goto_1

    :cond_1
    shl-int/lit8 v5, v5, 0x4

    or-int/2addr v4, v5

    int-to-byte v4, v4

    .line 523
    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v1

    :cond_3
    return-object v2
.end method

.method private final int(Lcom/google/gson/JsonObject;Ljava/lang/String;I)I
    .locals 1

    .line 173
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p1, p2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result p1

    goto :goto_1

    :cond_1
    move p1, p3

    :goto_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_2
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    move-object p1, p2

    :cond_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1
.end method

.method private final long(Lcom/google/gson/JsonObject;Ljava/lang/String;J)J
    .locals 1

    .line 176
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p1, p2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsLong()J

    move-result-wide p1

    goto :goto_1

    :cond_1
    move-wide p1, p3

    :goto_1
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_2
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    move-object p1, p2

    :cond_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    return-wide p1
.end method

.method private static final renderTemplate$lambda$0(Ljava/util/Map;Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;
    .locals 2

    const-string v0, "m"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 409
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 410
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0

    :cond_0
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getValue()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private final resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 415
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/16 v3, 0x7b

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 416
    :cond_0
    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    return-object p1
.end method

.method private final str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 170
    invoke-virtual {p1, p2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p2

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object p1

    :cond_1
    return-object p2
.end method

.method private final unescapeUnicode(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 584
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "\\u"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v1, v4, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object p1

    .line 585
    :cond_0
    sget-object p1, Lcom/gunes/tv/DeclarativeRecipeEngine;->UNICODE_ESCAPE_REGEX:Lkotlin/text/Regex;

    new-instance v1, Lcom/gunes/tv/DeclarativeRecipeEngine$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/gunes/tv/DeclarativeRecipeEngine$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v0, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static final unescapeUnicode$lambda$0(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;
    .locals 2

    const-string v0, "m"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 586
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 587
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

    .line 586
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

    .line 588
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
.method public final applyCharShift$app_release(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)Ljava/lang/String;
    .locals 8

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 469
    invoke-static {p4, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    .line 470
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 471
    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v2, :cond_4

    .line 472
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "toLowerCase(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 473
    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move-object v6, p5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_0

    move v6, v4

    goto :goto_1

    :cond_0
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result v6

    rem-int v6, v5, v6

    invoke-virtual {p5, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    goto :goto_1

    .line 474
    :cond_1
    const-string v7, "const"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    move v6, p4

    goto :goto_1

    :cond_2
    add-int v6, v5, v1

    .line 475
    rem-int v6, p3, v6

    .line 477
    :goto_1
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-eqz p6, :cond_3

    sub-int/2addr v7, v6

    goto :goto_2

    :cond_3
    add-int/2addr v7, v6

    :goto_2
    and-int/lit16 v6, v7, 0xff

    int-to-char v6, v6

    .line 478
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 470
    :cond_4
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final applyXor$app_release(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inputEncoding"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyEncoding"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outputFormat"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 490
    invoke-direct {p0, p1, p3}, Lcom/gunes/tv/DeclarativeRecipeEngine;->decodeBytes(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p1

    const/4 p3, 0x0

    if-nez p1, :cond_0

    return-object p3

    .line 491
    :cond_0
    invoke-direct {p0, p2, p4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->decodeBytes(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p2

    if-nez p2, :cond_1

    return-object p3

    .line 492
    :cond_1
    array-length p4, p2

    if-nez p4, :cond_2

    return-object p3

    .line 494
    :cond_2
    array-length p3, p1

    new-array p3, p3, [B

    .line 495
    array-length p4, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_3

    .line 496
    aget-byte v1, p1, v0

    array-length v2, p2

    rem-int v2, v0, v2

    aget-byte v2, p2, v2

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 498
    :cond_3
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p5, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "toLowerCase(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const p4, -0x533862b1

    if-eq p2, p4, :cond_7

    const p4, -0x42276253

    if-eq p2, p4, :cond_5

    const p4, 0x1931b

    if-eq p2, p4, :cond_4

    goto :goto_1

    :cond_4
    const-string p2, "hex"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 499
    invoke-direct {p0, p3}, Lcom/gunes/tv/DeclarativeRecipeEngine;->bytesToHex([B)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 498
    :cond_5
    const-string p2, "latin1"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_1

    .line 500
    :cond_6
    new-instance p1, Ljava/lang/String;

    .line 501
    sget-object p2, Lkotlin/text/Charsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {p1, p3, p2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1

    .line 498
    :cond_7
    const-string p2, "base64"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    .line 501
    :cond_8
    :goto_1
    new-instance p1, Ljava/lang/String;

    .line 502
    sget-object p2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p3, p2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1

    .line 500
    :cond_9
    invoke-virtual {p0, p3}, Lcom/gunes/tv/DeclarativeRecipeEngine;->base64Encode$app_release([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final base64Encode$app_release([B)Ljava/lang/String;
    .locals 9

    const-string v0, "bytes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 542
    array-length v0, p1

    if-nez v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 543
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p1

    add-int/lit8 v1, v1, 0x2

    div-int/lit8 v1, v1, 0x3

    mul-int/lit8 v1, v1, 0x4

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    .line 545
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_7

    .line 546
    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    .line 547
    array-length v5, p1

    const/4 v6, 0x1

    if-ge v4, v5, :cond_1

    move v5, v6

    goto :goto_1

    :cond_1
    move v5, v1

    :goto_1
    add-int/lit8 v7, v2, 0x2

    .line 548
    array-length v8, p1

    if-ge v7, v8, :cond_2

    goto :goto_2

    :cond_2
    move v6, v1

    :goto_2
    if-eqz v5, :cond_3

    .line 549
    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    goto :goto_3

    :cond_3
    move v4, v1

    :goto_3
    if-eqz v6, :cond_4

    .line 550
    aget-byte v7, p1, v7

    and-int/lit16 v7, v7, 0xff

    goto :goto_4

    :cond_4
    move v7, v1

    :goto_4
    shl-int/lit8 v3, v3, 0x10

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    or-int/2addr v3, v7

    ushr-int/lit8 v4, v3, 0x12

    and-int/lit8 v4, v4, 0x3f

    .line 553
    const-string v7, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    invoke-virtual {v7, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    ushr-int/lit8 v4, v3, 0xc

    and-int/lit8 v4, v4, 0x3f

    .line 554
    invoke-virtual {v7, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v4, 0x3d

    if-eqz v5, :cond_5

    ushr-int/lit8 v5, v3, 0x6

    and-int/lit8 v5, v5, 0x3f

    .line 555
    invoke-virtual {v7, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    goto :goto_5

    :cond_5
    move v5, v4

    :goto_5
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_6

    and-int/lit8 v3, v3, 0x3f

    .line 556
    invoke-virtual {v7, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    :cond_6
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x3

    goto :goto_0

    .line 559
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final computeFnv1a32$app_release(Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p7

    move-object/from16 v2, p8

    const-string v3, "input"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v3, "roundMode"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "format"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v3, 0x40

    const/4 v4, 0x1

    move/from16 v5, p6

    .line 427
    invoke-static {v5, v4, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    move-wide/from16 v5, p4

    long-to-int v5, v5

    move-wide/from16 v6, p2

    long-to-int v6, v6

    .line 432
    const-string v7, "chain_hex"

    invoke-static {v1, v7, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    const/16 v4, 0x30

    const/16 v9, 0x8

    const/16 v10, 0x10

    const/4 v11, 0x0

    const-string/jumbo v12, "toString(...)"

    if-eqz v1, :cond_2

    move v13, v6

    move v1, v11

    :goto_0
    if-ge v1, v3, :cond_1

    .line 435
    move-object v13, v0

    check-cast v13, Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->length()I

    move-result v13

    move v14, v6

    move v15, v11

    :goto_1
    if-ge v15, v13, :cond_0

    .line 436
    invoke-virtual {v0, v15}, Ljava/lang/String;->charAt(I)C

    move-result v16

    xor-int v14, v14, v16

    mul-int/2addr v14, v5

    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    :cond_0
    const-wide p2, 0xffffffffL

    int-to-long v7, v14

    and-long v7, v7, p2

    .line 439
    invoke-static {v10}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v0

    invoke-static {v7, v8, v0}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v9, v4}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    move v13, v14

    goto :goto_0

    :cond_1
    const-wide p2, 0xffffffffL

    goto :goto_4

    :cond_2
    const-wide p2, 0xffffffffL

    move v1, v11

    :goto_2
    if-ge v1, v3, :cond_4

    .line 444
    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    move v8, v11

    :goto_3
    if-ge v8, v7, :cond_3

    .line 445
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v13

    xor-int/2addr v6, v13

    mul-int/2addr v6, v5

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    move v13, v6

    :goto_4
    int-to-long v0, v13

    and-long v0, v0, p2

    .line 452
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_5

    :sswitch_0
    const-string v3, "hex_unpadded"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_5

    .line 453
    :cond_5
    invoke-static {v10}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v2

    invoke-static {v0, v1, v2}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 452
    :sswitch_1
    const-string v3, "decimal"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_5

    :sswitch_2
    const-string v3, "dec"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_5

    :cond_6
    const/16 v2, 0xa

    .line 455
    invoke-static {v2}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v2

    invoke-static {v0, v1, v2}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 452
    :sswitch_3
    const-string v3, "base36"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    goto :goto_5

    :cond_7
    const/16 v2, 0x24

    .line 456
    invoke-static {v2}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v2

    invoke-static {v0, v1, v2}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 452
    :sswitch_4
    const-string v3, "hex_upper"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_5

    .line 454
    :cond_8
    invoke-static {v10}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v2

    invoke-static {v0, v1, v2}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v9, v4}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toUpperCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 457
    :goto_5
    invoke-static {v10}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v2

    invoke-static {v0, v1, v2}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v9, v4}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x53aeb182 -> :sswitch_4
        -0x5338630c -> :sswitch_3
        0x18402 -> :sswitch_2
        0x5bed1351 -> :sswitch_1
        0x5fb38b0d -> :sswitch_0
    .end sparse-switch
.end method

.method public final execute(Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;
    .locals 36
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v10, p2

    move-object/from16 v0, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v11, p6

    const-string v12, ""

    const-string v4, "pipeline"

    move-object/from16 v13, p1

    invoke-static {v13, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "pageUrl"

    invoke-static {v10, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "html"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v5, "unpackedScripts"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "extraVars"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    invoke-virtual {v13}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;->getSteps()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    const/4 v14, 0x0

    if-eqz v5, :cond_0

    return-object v14

    .line 191
    :cond_0
    new-instance v15, Ljava/util/LinkedHashMap;

    invoke-direct {v15}, Ljava/util/LinkedHashMap;-><init>()V

    .line 192
    move-object v8, v15

    check-cast v8, Ljava/util/Map;

    const-string v5, "page_url"

    invoke-interface {v8, v5, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    invoke-interface {v8, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    move-object v0, v2

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const-string v16, "\n"

    if-nez v0, :cond_1

    .line 195
    move-object/from16 v17, v2

    check-cast v17, Ljava/lang/Iterable;

    move-object/from16 v18, v16

    check-cast v18, Ljava/lang/CharSequence;

    const/16 v24, 0x3e

    const/16 v25, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v17 .. v25}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "unpacked"

    invoke-interface {v8, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const/4 v9, 0x1

    .line 197
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/gunes/tv/DeclarativeRecipeEngine;

    .line 198
    new-instance v0, Ljava/net/URI;

    move-object v4, v10

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 199
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    const-string v4, "https"

    .line 200
    :cond_2
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_3

    move-object v5, v12

    .line 201
    :cond_3
    invoke-virtual {v0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    move-object v0, v12

    .line 202
    :cond_4
    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 203
    move-object v6, v15

    check-cast v6, Ljava/util/Map;

    const-string v7, "host"

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    move-object v6, v15

    check-cast v6, Ljava/util/Map;

    const-string v7, "origin"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 p3, 0x0

    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "://"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v6, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_5
    const/16 p3, 0x0

    .line 206
    :goto_0
    move-object v2, v15

    check-cast v2, Ljava/util/Map;

    const-string v4, "path"

    invoke-interface {v2, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/CharSequence;

    new-array v0, v9, [C

    const/16 v2, 0x2f

    aput-char v2, v0, p3

    const/16 v21, 0x6

    const/16 v22, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v18, v0

    invoke-static/range {v17 .. v22}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 596
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 597
    :cond_6
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 598
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    .line 599
    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    .line 207
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_1

    :cond_7
    move-object v2, v14

    .line 601
    :goto_1
    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_8

    move-object v2, v12

    .line 208
    :cond_8
    move-object v0, v2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 209
    move-object v0, v15

    check-cast v0, Ljava/util/Map;

    const-string v4, "embed_id"

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    :cond_9
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 197
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    const/16 p3, 0x0

    :goto_2
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    :goto_3
    invoke-virtual {v15, v3}, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V

    .line 215
    invoke-virtual {v13}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;->getSteps()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    const/16 v2, 0x20

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    move/from16 v2, p3

    :goto_4
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;

    .line 216
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getOp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const-string v4, "UTF-8"

    const-string v5, "latin1"

    const/4 v6, 0x2

    const-string v7, "http_post"

    sparse-switch v3, :sswitch_data_0

    :goto_5
    move/from16 v27, p3

    move/from16 v26, v2

    :goto_6
    move/from16 v19, v9

    move-object/from16 v25, v14

    :goto_7
    move-object v14, v8

    goto/16 :goto_2c

    :sswitch_0
    const-string/jumbo v3, "unicode_unescape"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_5

    .line 278
    :cond_a
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/gunes/tv/DeclarativeRecipeEngine;->unescapeUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const/16 v23, 0x4

    const/16 v24, 0x0

    const-string v20, "\\/"

    const-string v21, "/"

    const/16 v22, 0x0

    invoke-static/range {v19 .. v24}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    .line 216
    :sswitch_1
    const-string v3, "hex_unescape"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_5

    .line 274
    :cond_b
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/gunes/tv/CloseLoadResolver;->unescapeHexEscapes$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_8
    move/from16 v27, p3

    move/from16 v19, v9

    move-object/from16 v25, v14

    goto/16 :goto_1c

    .line 216
    :sswitch_2
    const-string v3, "char_shift"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_5

    .line 290
    :cond_c
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 291
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getKey()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_d

    sget-object v4, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v4, v3, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    goto :goto_9

    :cond_d
    move-object v3, v14

    :goto_9
    if-nez v3, :cond_e

    move-object v6, v12

    goto :goto_a

    :cond_e
    move-object v6, v3

    .line 292
    :goto_a
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getMode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getMod()I

    move-result v4

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getOffset()I

    move-result v5

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getSubtract()Z

    move-result v7

    move/from16 v26, v2

    move-object v2, v0

    invoke-virtual/range {v1 .. v7}, Lcom/gunes/tv/DeclarativeRecipeEngine;->applyCharShift$app_release(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    :sswitch_3
    move/from16 v26, v2

    .line 216
    const-string/jumbo v2, "reverse"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_12

    .line 282
    :cond_f
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->reversed(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_b
    move/from16 v19, v9

    move-object/from16 v25, v14

    move/from16 v2, v26

    const/16 v27, 0x0

    goto/16 :goto_1c

    :sswitch_4
    move/from16 v26, v2

    .line 216
    const-string/jumbo v2, "replace"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_12

    .line 239
    :cond_10
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    .line 240
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getPattern()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    sget-object v3, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v3, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_11
    move-object v0, v14

    :goto_c
    if-nez v0, :cond_12

    move-object v3, v12

    goto :goto_d

    :cond_12
    move-object v3, v0

    .line 241
    :goto_d
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getReplacement()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    sget-object v4, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v4, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_13
    move-object v0, v14

    :goto_e
    if-nez v0, :cond_14

    move-object v4, v12

    goto :goto_f

    :cond_14
    move-object v4, v0

    .line 242
    :goto_f
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_15

    move-object v0, v2

    goto :goto_b

    :cond_15
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->isRegex()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 243
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/gunes/tv/DeclarativeRecipeEngine;

    new-instance v0, Lkotlin/text/Regex;

    invoke-direct {v0, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_10

    :catchall_2
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_10
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    move-object v0, v14

    :cond_16
    check-cast v0, Ljava/lang/String;

    goto :goto_b

    :cond_17
    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    .line 245
    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_b

    :sswitch_5
    move/from16 v26, v2

    .line 216
    const-string v2, "base64_encode"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_12

    .line 264
    :cond_18
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 265
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getCharset()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    const-string v3, "getBytes(...)"

    if-eqz v2, :cond_19

    .line 266
    sget-object v2, Lkotlin/text/Charsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_11

    .line 268
    :cond_19
    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 270
    :goto_11
    invoke-virtual {v1, v0}, Lcom/gunes/tv/DeclarativeRecipeEngine;->base64Encode$app_release([B)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_b

    :sswitch_6
    move/from16 v26, v2

    .line 216
    const-string v2, "base64_decode"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    :goto_12
    goto :goto_13

    .line 255
    :cond_1a
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 256
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getCharset()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 257
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeLatin1$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_b

    .line 259
    :cond_1b
    sget-object v2, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/CloseLoadResolver;->safeBase64DecodeUtf8$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_b

    :sswitch_7
    move/from16 v26, v2

    .line 216
    const-string/jumbo v2, "unpack_packer"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    :goto_13
    move/from16 v19, v9

    move-object/from16 v25, v14

    const/16 v27, 0x0

    goto/16 :goto_7

    .line 218
    :cond_1c
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 219
    sget-object v2, Lcom/gunes/tv/DeanEdwardsUnpacker;->INSTANCE:Lcom/gunes/tv/DeanEdwardsUnpacker;

    const/4 v3, 0x0

    invoke-static {v2, v0, v3, v6, v14}, Lcom/gunes/tv/DeanEdwardsUnpacker;->unpackAll$default(Lcom/gunes/tv/DeanEdwardsUnpacker;Ljava/lang/String;IILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 220
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1e

    :cond_1d
    :goto_14
    move/from16 v27, v3

    move/from16 v19, v9

    move-object v0, v14

    move-object/from16 v25, v0

    goto/16 :goto_1b

    :cond_1e
    move-object/from16 v27, v0

    check-cast v27, Ljava/lang/Iterable;

    move-object/from16 v28, v16

    check-cast v28, Ljava/lang/CharSequence;

    const/16 v34, 0x3e

    const/16 v35, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    invoke-static/range {v27 .. v35}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_19

    :sswitch_8
    move/from16 v3, p3

    move/from16 v26, v2

    .line 216
    const-string v2, "closeload_decode"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    goto/16 :goto_18

    .line 346
    :cond_1f
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    .line 347
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    .line 348
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getMod()I

    move-result v4

    .line 349
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getOffset()I

    move-result v5

    .line 346
    invoke-virtual {v0, v2, v4, v5}, Lcom/gunes/tv/CloseLoadResolver;->decodeCloseLoadToken(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_19

    :sswitch_9
    move/from16 v3, p3

    move/from16 v26, v2

    .line 216
    const-string/jumbo v2, "uppercase"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    goto/16 :goto_1d

    .line 343
    :cond_20
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "toUpperCase(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_19

    :sswitch_a
    move/from16 v3, p3

    move/from16 v26, v2

    .line 216
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    goto/16 :goto_18

    :cond_21
    move/from16 v27, v3

    goto/16 :goto_21

    :sswitch_b
    move/from16 v3, p3

    move/from16 v26, v2

    const-string/jumbo v2, "rot13"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    goto/16 :goto_1d

    .line 286
    :cond_22
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/gunes/tv/CloseLoadResolver;->rot13$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_19

    :sswitch_c
    move/from16 v3, p3

    move/from16 v26, v2

    .line 216
    const-string/jumbo v2, "regex"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    goto/16 :goto_18

    .line 224
    :cond_23
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getPattern()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_24

    sget-object v2, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v2, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_24
    move-object v0, v14

    .line 225
    :goto_15
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_1d

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_25

    goto/16 :goto_14

    .line 228
    :cond_25
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    .line 229
    :try_start_3
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, v1

    check-cast v4, Lcom/gunes/tv/DeclarativeRecipeEngine;

    .line 230
    new-instance v4, Lkotlin/text/Regex;

    sget-object v5, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v4, v0, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 231
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v4, v2, v3, v6, v14}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    .line 232
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getIndex()I

    move-result v2

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/text/MatchResult;

    if-eqz v0, :cond_26

    .line 233
    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_26

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getGroup()I

    move-result v2

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_16

    :cond_26
    move-object v0, v14

    .line 229
    :goto_16
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_17

    :catchall_3
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 234
    :goto_17
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    move-object v0, v14

    :cond_27
    check-cast v0, Ljava/lang/String;

    goto :goto_19

    :sswitch_d
    move/from16 v3, p3

    move/from16 v26, v2

    .line 216
    const-string/jumbo v2, "trim"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    :goto_18
    goto :goto_1d

    .line 341
    :cond_28
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_19
    move/from16 v27, v3

    :goto_1a
    move/from16 v19, v9

    move-object/from16 v25, v14

    :goto_1b
    move/from16 v2, v26

    :goto_1c
    move-object v14, v8

    goto/16 :goto_2e

    :sswitch_e
    move/from16 v3, p3

    move/from16 v26, v2

    .line 216
    const-string/jumbo v2, "xor"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    :goto_1d
    move/from16 v27, v3

    goto/16 :goto_6

    .line 296
    :cond_29
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    .line 297
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getKey()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2a

    sget-object v4, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v4, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1e

    :cond_2a
    move-object v0, v14

    :goto_1e
    if-nez v0, :cond_2b

    move-object v0, v12

    .line 298
    :cond_2b
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInputEncoding()Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getKeyEncoding()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getFormat()Ljava/lang/String;

    move-result-object v6

    move/from16 v27, v3

    move-object v3, v0

    invoke-virtual/range {v1 .. v6}, Lcom/gunes/tv/DeclarativeRecipeEngine;->applyXor$app_release(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1a

    :sswitch_f
    move/from16 v27, p3

    move/from16 v26, v2

    .line 216
    const-string v2, "md5"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    goto :goto_20

    .line 323
    :cond_2c
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2d

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    :cond_2d
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 324
    :goto_1f
    const-string v2, "MD5"

    invoke-direct {v1, v0, v2}, Lcom/gunes/tv/DeclarativeRecipeEngine;->digestHex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1a

    :sswitch_10
    move/from16 v27, p3

    move/from16 v26, v2

    .line 216
    const-string v2, "http_get"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    :goto_20
    goto/16 :goto_6

    :cond_2e
    :goto_21
    if-eqz v11, :cond_36

    const/4 v0, 0x4

    move/from16 v2, v26

    if-lt v2, v0, :cond_2f

    goto/16 :goto_25

    .line 357
    :cond_2f
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_30

    sget-object v3, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v3, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_31

    .line 358
    :cond_30
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 359
    :cond_31
    sget-object v3, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v3, v0, v10}, Lcom/gunes/tv/CloseLoadResolver;->resolveRelativeUrl$app_release(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 360
    const-string v3, "http://"

    invoke-static {v0, v3, v9}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_32

    .line 361
    const-string v3, "https://"

    invoke-static {v0, v3, v9}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_32

    move/from16 v19, v9

    move-object v0, v14

    move-object/from16 v25, v0

    goto/16 :goto_1c

    :cond_32
    add-int/lit8 v2, v2, 0x1

    .line 366
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 367
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getHeaders()Ljava/util/Map;

    move-result-object v4

    .line 602
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_22
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_33

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 368
    move-object v9, v3

    check-cast v9, Ljava/util/Map;

    move-object/from16 v25, v14

    sget-object v14, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v14, v5, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v9, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v14, v25

    const/4 v9, 0x1

    goto :goto_22

    :cond_33
    move-object/from16 v25, v14

    .line 370
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getBody()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_34

    sget-object v5, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v5, v4, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v23, v4

    goto :goto_23

    :cond_34
    move-object/from16 v23, v25

    .line 371
    :goto_23
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getOp()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_35

    const-string v4, "POST"

    goto :goto_24

    :cond_35
    const-string v4, "GET"

    :goto_24
    move-object/from16 v20, v4

    .line 373
    new-instance v19, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;

    .line 376
    move-object/from16 v22, v3

    check-cast v22, Ljava/util/Map;

    .line 378
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getContentType()Ljava/lang/String;

    move-result-object v24

    move-object/from16 v21, v0

    .line 373
    invoke-direct/range {v19 .. v24}, Lcom/gunes/tv/DeclarativeRecipeEngine$HttpSpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v19

    .line 372
    invoke-interface {v11, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move-object v14, v8

    goto :goto_26

    :cond_36
    move/from16 v2, v26

    :goto_25
    move-object/from16 v25, v14

    move-object v14, v8

    move-object/from16 v0, v25

    :goto_26
    const/16 v19, 0x1

    goto/16 :goto_2e

    :sswitch_11
    move/from16 v27, p3

    move-object/from16 v25, v14

    .line 216
    const-string v3, "fnv1a_32"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    move/from16 v26, v2

    move-object v14, v8

    const/16 v19, 0x1

    goto/16 :goto_2c

    .line 302
    :cond_37
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_38

    .line 303
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    goto :goto_27

    .line 305
    :cond_38
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 309
    :goto_27
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getSeed()J

    move-result-wide v3

    .line 310
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getPrime()J

    move-result-wide v5

    .line 311
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getRounds()I

    move-result v7

    move-object v9, v8

    .line 312
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getRoundMode()Ljava/lang/String;

    move-result-object v8

    move-object v14, v9

    .line 313
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getFormat()Ljava/lang/String;

    move-result-object v9

    move/from16 v26, v2

    const/16 v19, 0x1

    move-object v2, v0

    .line 307
    invoke-virtual/range {v1 .. v9}, Lcom/gunes/tv/DeclarativeRecipeEngine;->computeFnv1a32$app_release(Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2d

    :sswitch_12
    move/from16 v27, p3

    move/from16 v26, v2

    move/from16 v19, v9

    move-object/from16 v25, v14

    move-object v14, v8

    .line 216
    const-string v2, "lowercase"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    goto/16 :goto_2c

    .line 342
    :cond_39
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v14}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_2d

    :sswitch_13
    move/from16 v27, p3

    move/from16 v26, v2

    move/from16 v19, v9

    move-object/from16 v25, v14

    move-object v14, v8

    .line 216
    const-string/jumbo v2, "url_encode"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    goto/16 :goto_2c

    .line 334
    :cond_3a
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    move-object v2, v15

    check-cast v2, Ljava/util/Map;

    invoke-direct {v1, v0, v2}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_28

    :catchall_4
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_28
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3b

    move-object/from16 v0, v25

    :cond_3b
    check-cast v0, Ljava/lang/String;

    goto/16 :goto_2d

    :sswitch_14
    move/from16 v27, p3

    move/from16 v26, v2

    move/from16 v19, v9

    move-object/from16 v25, v14

    move-object v14, v8

    .line 216
    const-string/jumbo v2, "url_decode"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c

    goto/16 :goto_2c

    .line 338
    :cond_3c
    :try_start_5
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    move-object v2, v15

    check-cast v2, Ljava/util/Map;

    invoke-direct {v1, v0, v2}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_29

    :catchall_5
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_29
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    move-object/from16 v0, v25

    :cond_3d
    check-cast v0, Ljava/lang/String;

    goto/16 :goto_2d

    :sswitch_15
    move/from16 v27, p3

    move/from16 v26, v2

    move/from16 v19, v9

    move-object/from16 v25, v14

    move-object v14, v8

    .line 216
    const-string/jumbo v2, "sha256"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    goto/16 :goto_2c

    .line 318
    :cond_3e
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3f

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v14}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2a

    :cond_3f
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v14}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 319
    :goto_2a
    const-string v2, "SHA-256"

    invoke-direct {v1, v0, v2}, Lcom/gunes/tv/DeclarativeRecipeEngine;->digestHex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2d

    :sswitch_16
    move/from16 v27, p3

    move/from16 v26, v2

    move/from16 v19, v9

    move-object/from16 v25, v14

    move-object v14, v8

    .line 216
    const-string v2, "json_path"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40

    goto :goto_2c

    .line 328
    :cond_40
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getInput()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v14}, Lcom/gunes/tv/DeclarativeRecipeEngine;->resolveInput(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 329
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getPath()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_41

    sget-object v3, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;

    invoke-virtual {v3, v2, v14}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2b

    :cond_41
    move-object/from16 v2, v25

    .line 330
    :goto_2b
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_45

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_42

    goto :goto_2c

    :cond_42
    invoke-virtual {v1, v0, v2}, Lcom/gunes/tv/DeclarativeRecipeEngine;->extractJsonPath$app_release(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2d

    :sswitch_17
    move/from16 v27, p3

    move/from16 v26, v2

    move/from16 v19, v9

    move-object/from16 v25, v14

    move-object v14, v8

    .line 216
    const-string/jumbo v2, "template"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    goto :goto_2c

    .line 250
    :cond_43
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getValue()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_44

    move-object v0, v12

    .line 251
    :cond_44
    invoke-virtual {v1, v0, v14}, Lcom/gunes/tv/DeclarativeRecipeEngine;->renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2d

    :cond_45
    :goto_2c
    move-object/from16 v0, v25

    :goto_2d
    move/from16 v2, v26

    .line 388
    :goto_2e
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_47

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_46

    goto :goto_2f

    .line 391
    :cond_46
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getOut()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v14, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_30

    .line 389
    :cond_47
    :goto_2f
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->getRequired()Z

    move-result v0

    if-eqz v0, :cond_48

    return-object v25

    :cond_48
    :goto_30
    move-object v8, v14

    move/from16 v9, v19

    move-object/from16 v14, v25

    move/from16 p3, v27

    goto/16 :goto_4

    :cond_49
    move-object/from16 v25, v14

    move-object v14, v8

    .line 395
    invoke-virtual {v13}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;->getResultVar()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_4a

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    :cond_4a
    move-object/from16 v0, v25

    :goto_31
    if-nez v0, :cond_4b

    goto :goto_32

    :cond_4b
    move-object v12, v0

    .line 396
    :goto_32
    move-object v0, v12

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4c

    return-object v25

    .line 397
    :cond_4c
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v0, v12, v10}, Lcom/gunes/tv/CloseLoadResolver;->resolveRelativeUrl$app_release(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 398
    invoke-virtual {v13}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;->getRefererVar()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4d

    invoke-virtual {v15, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_4d

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4d

    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4d

    move-object/from16 v25, v2

    :cond_4d
    move-object/from16 v2, v25

    .line 399
    new-instance v3, Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;

    invoke-direct {v3, v0, v2, v14}, Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-object v3

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4ec53386 -> :sswitch_17
        -0x408afee4 -> :sswitch_16
        -0x35dc49d9 -> :sswitch_15
        -0x2f246142 -> :sswitch_14
        -0x2cf0b51a -> :sswitch_13
        -0x1eaac24f -> :sswitch_12
        -0x151ecd40 -> :sswitch_11
        -0x7e9bce1 -> :sswitch_10
        0x1a57e -> :sswitch_f
        0x1d05b -> :sswitch_e
        0x367422 -> :sswitch_d
        0x675f047 -> :sswitch_c
        0x67aa639 -> :sswitch_b
        0xab65df7 -> :sswitch_a
        0xd52b2d2 -> :sswitch_9
        0x111fd26f -> :sswitch_8
        0x2bc21133 -> :sswitch_7
        0x2e2d2ade -> :sswitch_6
        0x3060d706 -> :sswitch_5
        0x413cb2b4 -> :sswitch_4
        0x418e52e2 -> :sswitch_3
        0x47ae0a59 -> :sswitch_2
        0x4deb64fe -> :sswitch_1
        0x6204177c -> :sswitch_0
    .end sparse-switch
.end method

.method public final extractJsonPath$app_release(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string/jumbo v0, "rawJson"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 563
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/DeclarativeRecipeEngine;

    .line 564
    invoke-static {p1}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    const-string v0, "parseString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 565
    move-object v2, p2

    check-cast v2, Ljava/lang/CharSequence;

    const/4 p2, 0x1

    new-array v3, p2, [C

    const/4 p2, 0x0

    const/16 v0, 0x2e

    aput-char v0, v3, p2

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    .line 604
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 605
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    .line 565
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 605
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 606
    :cond_1
    check-cast v0, Ljava/util/List;

    .line 566
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 568
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_2

    .line 569
    :cond_3
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 570
    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 571
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object p1

    if-ltz v0, :cond_5

    .line 572
    invoke-virtual {p1}, Lcom/google/gson/JsonArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_5

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 569
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_1

    .line 577
    :cond_4
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result p2

    if-eqz p2, :cond_6

    :cond_5
    :goto_2
    move-object p1, v1

    goto :goto_3

    .line 578
    :cond_6
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    .line 579
    :cond_7
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object p1

    .line 563
    :goto_3
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 580
    :goto_4
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8

    goto :goto_5

    :cond_8
    move-object v1, p1

    :goto_5
    check-cast v1, Ljava/lang/String;

    return-object v1
.end method

.method public final parsePipelines$app_release(Lcom/google/gson/JsonArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/gson/JsonArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
            ">;"
        }
    .end annotation

    const-string v0, "arr"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 101
    invoke-virtual {p1}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-string v1, "iterator(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/gson/JsonElement;

    .line 102
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 103
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    .line 104
    const-string/jumbo v2, "steps"

    invoke-virtual {v1, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 105
    :cond_2
    invoke-virtual {p0, v2}, Lcom/gunes/tv/DeclarativeRecipeEngine;->parseSteps$app_release(Lcom/google/gson/JsonArray;)Ljava/util/List;

    move-result-object v2

    .line 106
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 108
    new-instance v3, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;

    .line 109
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v4, "id"

    invoke-direct {p0, v1, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "pipeline_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 111
    :cond_3
    const-string/jumbo v5, "result_var"

    invoke-direct {p0, v1, v5}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_4

    const-string/jumbo v5, "stream_url"

    .line 112
    :cond_4
    const-string/jumbo v6, "referer_var"

    invoke-direct {p0, v1, v6}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 108
    invoke-direct {v3, v4, v2, v5, v1}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method public final parsePipelinesFromJsonArray(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
            ">;"
        }
    .end annotation

    .line 82
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 83
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/DeclarativeRecipeEngine;

    .line 84
    invoke-static {p1}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 85
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 86
    :cond_1
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object p1

    const-string v0, "getAsJsonArray(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/DeclarativeRecipeEngine;->parsePipelines$app_release(Lcom/google/gson/JsonArray;)Ljava/util/List;

    move-result-object p1

    .line 83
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

    .line 87
    :goto_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move-object p1, v0

    :cond_2
    check-cast p1, Ljava/util/List;

    return-object p1

    .line 82
    :cond_3
    :goto_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final parseSteps$app_release(Lcom/google/gson/JsonArray;)Ljava/util/List;
    .locals 40
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/gson/JsonArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "arr"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 121
    invoke-virtual {v2}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-string v3, "iterator(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/gson/JsonElement;

    .line 122
    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 123
    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v3

    .line 124
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v4, "op"

    invoke-direct {v0, v3, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_e

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v4, "toLowerCase(...)"

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez v7, :cond_1

    goto/16 :goto_5

    .line 125
    :cond_1
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 126
    const-string v5, "headers"

    invoke-virtual {v3, v5}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lcom/google/gson/JsonObject;->entrySet()Ljava/util/Set;

    move-result-object v5

    if-eqz v5, :cond_4

    check-cast v5, Ljava/lang/Iterable;

    .line 594
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/gson/JsonElement;

    .line 127
    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v9

    if-eqz v9, :cond_3

    .line 128
    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v6

    const-string v9, "getAsString(...)"

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 129
    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    move-object v9, v4

    check-cast v9, Ljava/util/Map;

    invoke-interface {v9, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 133
    :cond_4
    new-instance v6, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;

    .line 135
    const-string v5, "input"

    invoke-direct {v0, v3, v5}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_5

    const-string v5, "html"

    :cond_5
    move-object v8, v5

    .line 136
    const-string v5, "out"

    invoke-direct {v0, v3, v5}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_6

    const-string/jumbo v5, "result"

    :cond_6
    move-object v9, v5

    .line 137
    const-string v5, "pattern"

    invoke-direct {v0, v3, v5}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 138
    const-string/jumbo v5, "replacement"

    invoke-direct {v0, v3, v5}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 139
    const-string v5, "group"

    const/4 v12, 0x1

    invoke-direct {v0, v3, v5, v12}, Lcom/gunes/tv/DeclarativeRecipeEngine;->int(Lcom/google/gson/JsonObject;Ljava/lang/String;I)I

    move-result v5

    .line 140
    const-string/jumbo v13, "value"

    invoke-direct {v0, v3, v13}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 141
    const-string v14, "charset"

    invoke-direct {v0, v3, v14}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_7

    const-string/jumbo v14, "utf8"

    .line 142
    :cond_7
    const-string v15, "mode"

    invoke-direct {v0, v3, v15}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v12, "mod"

    if-nez v15, :cond_8

    move-object v15, v12

    :cond_8
    move-object/from16 v37, v2

    const v2, 0x3cff81

    .line 143
    invoke-direct {v0, v3, v12, v2}, Lcom/gunes/tv/DeclarativeRecipeEngine;->int(Lcom/google/gson/JsonObject;Ljava/lang/String;I)I

    move-result v16

    .line 144
    const-string v2, "offset"

    const/4 v12, 0x5

    invoke-direct {v0, v3, v2, v12}, Lcom/gunes/tv/DeclarativeRecipeEngine;->int(Lcom/google/gson/JsonObject;Ljava/lang/String;I)I

    move-result v17

    .line 145
    const-string v2, "key"

    invoke-direct {v0, v3, v2}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 146
    const-string/jumbo v2, "subtract"

    const/4 v12, 0x1

    invoke-direct {v0, v3, v2, v12}, Lcom/gunes/tv/DeclarativeRecipeEngine;->bool(Lcom/google/gson/JsonObject;Ljava/lang/String;Z)Z

    move-result v19

    .line 147
    const-string/jumbo v2, "seed"

    move-object/from16 v20, v13

    const-wide v12, 0x811c9dc5L

    invoke-direct {v0, v3, v2, v12, v13}, Lcom/gunes/tv/DeclarativeRecipeEngine;->long(Lcom/google/gson/JsonObject;Ljava/lang/String;J)J

    move-result-wide v12

    .line 148
    const-string v2, "prime"

    move-object/from16 v21, v4

    move/from16 v22, v5

    const-wide/32 v4, 0x1000193

    invoke-direct {v0, v3, v2, v4, v5}, Lcom/gunes/tv/DeclarativeRecipeEngine;->long(Lcom/google/gson/JsonObject;Ljava/lang/String;J)J

    move-result-wide v4

    .line 149
    const-string/jumbo v2, "rounds"

    move-wide/from16 v23, v4

    const/4 v4, 0x1

    invoke-direct {v0, v3, v2, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->int(Lcom/google/gson/JsonObject;Ljava/lang/String;I)I

    move-result v2

    .line 150
    const-string v4, "format"

    invoke-direct {v0, v3, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_9

    const-string v4, "hex"

    :cond_9
    move-object/from16 v25, v4

    .line 151
    const-string/jumbo v4, "round_mode"

    invoke-direct {v0, v3, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_a

    const-string/jumbo v4, "repeat_input"

    :cond_a
    move-object/from16 v26, v4

    .line 152
    const-string v4, "input_encoding"

    invoke-direct {v0, v3, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "text"

    if-nez v4, :cond_b

    move-object/from16 v27, v5

    goto :goto_3

    :cond_b
    move-object/from16 v27, v4

    .line 153
    :goto_3
    const-string v4, "key_encoding"

    invoke-direct {v0, v3, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_c

    move-object/from16 v28, v5

    goto :goto_4

    :cond_c
    move-object/from16 v28, v4

    .line 154
    :goto_4
    const-string v4, "path"

    invoke-direct {v0, v3, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    .line 155
    const-string/jumbo v4, "url"

    invoke-direct {v0, v3, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v30

    .line 156
    const-string v4, "body"

    invoke-direct {v0, v3, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v31

    .line 157
    const-string v4, "content_type"

    invoke-direct {v0, v3, v4}, Lcom/gunes/tv/DeclarativeRecipeEngine;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_d

    const-string v4, "application/x-www-form-urlencoded"

    :cond_d
    move-object/from16 v32, v4

    .line 158
    move-object/from16 v33, v21

    check-cast v33, Ljava/util/Map;

    .line 159
    const-string/jumbo v4, "required"

    const/4 v5, 0x1

    invoke-direct {v0, v3, v4, v5}, Lcom/gunes/tv/DeclarativeRecipeEngine;->bool(Lcom/google/gson/JsonObject;Ljava/lang/String;Z)Z

    move-result v34

    .line 160
    const-string v4, "is_regex"

    invoke-direct {v0, v3, v4, v5}, Lcom/gunes/tv/DeclarativeRecipeEngine;->bool(Lcom/google/gson/JsonObject;Ljava/lang/String;Z)Z

    move-result v35

    .line 161
    const-string v4, "index"

    const/4 v5, 0x0

    invoke-direct {v0, v3, v4, v5}, Lcom/gunes/tv/DeclarativeRecipeEngine;->int(Lcom/google/gson/JsonObject;Ljava/lang/String;I)I

    move-result v36

    move-wide/from16 v38, v12

    move-object/from16 v13, v20

    move-wide/from16 v20, v38

    move/from16 v12, v22

    move-wide/from16 v22, v23

    move/from16 v24, v2

    .line 133
    invoke-direct/range {v6 .. v36}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZI)V

    .line 132
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x20

    if-lt v2, v3, :cond_f

    goto :goto_6

    :cond_e
    :goto_5
    move-object/from16 v37, v2

    :cond_f
    move-object/from16 v2, v37

    goto/16 :goto_0

    :cond_10
    :goto_6
    return-object v1
.end method

.method public final parseStepsFromJsonArray(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;",
            ">;"
        }
    .end annotation

    .line 91
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 92
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/DeclarativeRecipeEngine;

    .line 93
    invoke-static {p1}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 94
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 95
    :cond_1
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object p1

    const-string v0, "getAsJsonArray(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/DeclarativeRecipeEngine;->parseSteps$app_release(Lcom/google/gson/JsonArray;)Ljava/util/List;

    move-result-object p1

    .line 92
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

    .line 96
    :goto_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move-object p1, v0

    :cond_2
    check-cast p1, Ljava/util/List;

    return-object p1

    .line 91
    :cond_3
    :goto_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final renderTemplate$app_release(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string/jumbo v0, "template"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "vars"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 407
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/16 v3, 0x7b

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object p1

    .line 408
    :cond_0
    sget-object p1, Lcom/gunes/tv/DeclarativeRecipeEngine;->PLACEHOLDER_REGEX:Lkotlin/text/Regex;

    new-instance v1, Lcom/gunes/tv/DeclarativeRecipeEngine$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2}, Lcom/gunes/tv/DeclarativeRecipeEngine$$ExternalSyntheticLambda1;-><init>(Ljava/util/Map;)V

    invoke-virtual {p1, v0, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
