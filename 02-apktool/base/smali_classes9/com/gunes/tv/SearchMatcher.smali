.class public final Lcom/gunes/tv/SearchMatcher;
.super Ljava/lang/Object;
.source "SearchMatcher.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SearchMatcher$PreparedQuery;,
        Lcom/gunes/tv/SearchMatcher$RankedItem;,
        Lcom/gunes/tv/SearchMatcher$SearchVariants;,
        Lcom/gunes/tv/SearchMatcher$TokenScore;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSearchMatcher.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SearchMatcher.kt\ncom/gunes/tv/SearchMatcher\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,327:1\n774#2:328\n865#2,2:329\n774#2:331\n865#2,2:332\n774#2:334\n865#2,2:335\n774#2:337\n865#2,2:338\n1617#2,9:340\n1869#2:349\n1870#2:351\n1626#2:352\n1563#2:353\n1634#2,3:354\n1#3:350\n1#3:357\n*S KotlinDebug\n*F\n+ 1 SearchMatcher.kt\ncom/gunes/tv/SearchMatcher\n*L\n69#1:328\n69#1:329,2\n104#1:331\n104#1:332,2\n156#1:334\n156#1:335,2\n187#1:337\n187#1:338,2\n199#1:340,9\n199#1:349\n199#1:351\n199#1:352\n210#1:353\n210#1:354,3\n199#1:350\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0008\u0004\n\u0002\u0010\u001c\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u000f\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u00044567B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rJ\u000e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\rJ\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\rJ\u001d\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u0012\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\r\u00a2\u0006\u0002\u0010\u0016J\u001d\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0015\u001a\u00020\r\u00a2\u0006\u0002\u0010\u0017J\u001e\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00020\r0\u00192\u0006\u0010\u0012\u001a\u00020\r2\u0008\u0008\u0002\u0010\u001a\u001a\u00020\u0014JF\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u0002H\u001c0\u0019\"\u0004\u0008\u0000\u0010\u001c2\u0006\u0010\u0012\u001a\u00020\r2\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u0002H\u001c0\u001e2\u0012\u0010\u001f\u001a\u000e\u0012\u0004\u0012\u0002H\u001c\u0012\u0004\u0012\u00020\r0 2\u0008\u0008\u0002\u0010!\u001a\u00020\u0014J\u0010\u0010\"\u001a\u00020\r2\u0006\u0010#\u001a\u00020\rH\u0002J(\u0010$\u001a\u0004\u0018\u00010%2\u0006\u0010&\u001a\u00020\r2\u000c\u0010\'\u001a\u0008\u0012\u0004\u0012\u00020\r0\u00192\u0006\u0010(\u001a\u00020)H\u0002J\'\u0010*\u001a\u0004\u0018\u00010\u00142\u0006\u0010&\u001a\u00020\r2\u0006\u0010+\u001a\u00020\r2\u0006\u0010,\u001a\u00020\u0014H\u0002\u00a2\u0006\u0002\u0010-J\u0018\u0010.\u001a\u00020)2\u0006\u0010&\u001a\u00020\r2\u0006\u0010+\u001a\u00020\rH\u0002J\u0018\u0010/\u001a\u00020\u00142\u0006\u00100\u001a\u00020\r2\u0006\u0010(\u001a\u00020)H\u0002J \u00101\u001a\u00020\u00142\u0006\u00102\u001a\u00020\r2\u0006\u00103\u001a\u00020\r2\u0006\u0010,\u001a\u00020\u0014H\u0002R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u00068"
    }
    d2 = {
        "Lcom/gunes/tv/SearchMatcher;",
        "",
        "<init>",
        "()V",
        "turkishLocale",
        "Ljava/util/Locale;",
        "kotlin.jvm.PlatformType",
        "whitespaceRegex",
        "Lkotlin/text/Regex;",
        "tokenSeparatorRegex",
        "generateVariants",
        "Lcom/gunes/tv/SearchMatcher$SearchVariants;",
        "term",
        "",
        "normalize",
        "text",
        "prepareQuery",
        "Lcom/gunes/tv/SearchMatcher$PreparedQuery;",
        "query",
        "score",
        "",
        "target",
        "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;",
        "(Lcom/gunes/tv/SearchMatcher$PreparedQuery;Ljava/lang/String;)Ljava/lang/Integer;",
        "generateFuzzySubterms",
        "",
        "maxCount",
        "rank",
        "T",
        "items",
        "",
        "textSelector",
        "Lkotlin/Function1;",
        "limit",
        "compactNormalized",
        "normalized",
        "bestTokenScore",
        "Lcom/gunes/tv/SearchMatcher$TokenScore;",
        "queryToken",
        "targetTokens",
        "allowLooseFuzzy",
        "",
        "fuzzyTokenDistance",
        "targetToken",
        "maxDistance",
        "(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/Integer;",
        "isLooseFuzzyAcceptable",
        "maxDistanceFor",
        "token",
        "boundedLevenshtein",
        "left",
        "right",
        "PreparedQuery",
        "SearchVariants",
        "TokenScore",
        "RankedItem",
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

.field public static final INSTANCE:Lcom/gunes/tv/SearchMatcher;

.field private static final tokenSeparatorRegex:Lkotlin/text/Regex;

.field private static final turkishLocale:Ljava/util/Locale;

.field private static final whitespaceRegex:Lkotlin/text/Regex;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/SearchMatcher;

    invoke-direct {v0}, Lcom/gunes/tv/SearchMatcher;-><init>()V

    sput-object v0, Lcom/gunes/tv/SearchMatcher;->INSTANCE:Lcom/gunes/tv/SearchMatcher;

    .line 8
    const-string/jumbo v0, "tr-TR"

    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/SearchMatcher;->turkishLocale:Ljava/util/Locale;

    .line 9
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "\\s+"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/SearchMatcher;->whitespaceRegex:Lkotlin/text/Regex;

    .line 10
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "[^\\p{L}\\p{Nd}]+"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gunes/tv/SearchMatcher;->tokenSeparatorRegex:Lkotlin/text/Regex;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/SearchMatcher;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final bestTokenScore(Ljava/lang/String;Ljava/util/List;Z)Lcom/gunes/tv/SearchMatcher$TokenScore;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/gunes/tv/SearchMatcher$TokenScore;"
        }
    .end annotation

    .line 224
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    move-object v1, v0

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 226
    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    new-instance v2, Lcom/gunes/tv/SearchMatcher$TokenScore;

    const/16 v3, 0x28a

    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/SearchMatcher$TokenScore;-><init>(IZ)V

    goto :goto_2

    :cond_1
    const/4 v3, 0x2

    .line 227
    invoke-static {v2, p1, v4, v3, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v2, Lcom/gunes/tv/SearchMatcher$TokenScore;

    const/16 v3, 0x230

    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/SearchMatcher$TokenScore;-><init>(IZ)V

    goto :goto_2

    .line 228
    :cond_2
    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    move-object v6, p1

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6, v4, v3, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance v2, Lcom/gunes/tv/SearchMatcher$TokenScore;

    const/16 v3, 0x1c2

    invoke-direct {v2, v3, v4}, Lcom/gunes/tv/SearchMatcher$TokenScore;-><init>(IZ)V

    goto :goto_2

    .line 229
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x3

    if-lt v4, v5, :cond_6

    .line 230
    invoke-direct {p0, p1, p3}, Lcom/gunes/tv/SearchMatcher;->maxDistanceFor(Ljava/lang/String;Z)I

    move-result v4

    .line 231
    invoke-direct {p0, p1, v2, v4}, Lcom/gunes/tv/SearchMatcher;->fuzzyTokenDistance(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 233
    move-object v5, v4

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-lt v5, v3, :cond_5

    sget-object v3, Lcom/gunes/tv/SearchMatcher;->INSTANCE:Lcom/gunes/tv/SearchMatcher;

    invoke-direct {v3, p1, v2}, Lcom/gunes/tv/SearchMatcher;->isLooseFuzzyAcceptable(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    :cond_4
    move-object v4, v0

    :cond_5
    :goto_1
    if-eqz v4, :cond_6

    .line 234
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v2

    new-instance v3, Lcom/gunes/tv/SearchMatcher$TokenScore;

    mul-int/lit8 v2, v2, 0x46

    rsub-int v2, v2, 0x14a

    const/4 v4, 0x1

    invoke-direct {v3, v2, v4}, Lcom/gunes/tv/SearchMatcher$TokenScore;-><init>(IZ)V

    move-object v2, v3

    goto :goto_2

    :cond_6
    move-object v2, v0

    :goto_2
    if-eqz v2, :cond_0

    if-eqz v1, :cond_7

    .line 239
    invoke-virtual {v2}, Lcom/gunes/tv/SearchMatcher$TokenScore;->getScore()I

    move-result v3

    invoke-virtual {v1}, Lcom/gunes/tv/SearchMatcher$TokenScore;->getScore()I

    move-result v4

    if-le v3, v4, :cond_0

    :cond_7
    move-object v1, v2

    goto/16 :goto_0

    :cond_8
    return-object v1
.end method

.method private final boundedLevenshtein(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 17

    move/from16 v0, p3

    .line 286
    invoke-static/range {p1 .. p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 287
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v0, :cond_1

    add-int/2addr v0, v3

    return v0

    .line 289
    :cond_1
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v3

    new-array v4, v1, [I

    move v5, v2

    :goto_0
    if-ge v5, v1, :cond_2

    aput v5, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 290
    :cond_2
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v3

    new-array v1, v1, [I

    .line 292
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v5

    if-gt v3, v5, :cond_7

    move-object v6, v4

    move-object v4, v1

    move-object v1, v6

    move v6, v3

    .line 293
    :goto_1
    aput v6, v4, v2

    .line 296
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v7

    if-gt v3, v7, :cond_4

    move v8, v3

    move v9, v6

    :goto_2
    add-int/lit8 v10, v6, -0x1

    move-object/from16 v11, p1

    .line 297
    invoke-virtual {v11, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    add-int/lit8 v12, v8, -0x1

    move-object/from16 v13, p2

    invoke-virtual {v13, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-ne v10, v14, :cond_3

    move v10, v2

    goto :goto_3

    :cond_3
    move v10, v3

    .line 299
    :goto_3
    aget v14, v4, v12

    add-int/2addr v14, v3

    aget v15, v1, v8

    add-int/2addr v15, v3

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 300
    aget v12, v1, v12

    add-int/2addr v12, v10

    invoke-static {v14, v12}, Ljava/lang/Math;->min(II)I

    move-result v10

    aput v10, v4, v8

    .line 302
    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    if-eq v8, v7, :cond_5

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_4
    move-object/from16 v11, p1

    move-object/from16 v13, p2

    move v9, v6

    :cond_5
    if-le v9, v0, :cond_6

    add-int/2addr v0, v3

    return v0

    :cond_6
    if-eq v6, v5, :cond_8

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v16, v4

    move-object v4, v1

    move-object/from16 v1, v16

    goto :goto_1

    :cond_7
    move-object/from16 v13, p2

    .line 312
    :cond_8
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v0

    aget v0, v4, v0

    return v0
.end method

.method private final compactNormalized(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 214
    check-cast p1, Ljava/lang/CharSequence;

    sget-object v0, Lcom/gunes/tv/SearchMatcher;->tokenSeparatorRegex:Lkotlin/text/Regex;

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final fuzzyTokenDistance(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/Integer;
    .locals 6

    .line 248
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SearchMatcher;->boundedLevenshtein(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-gt v0, p3, :cond_0

    .line 249
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 251
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-le v0, v1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    goto :goto_2

    .line 254
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 255
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    if-ltz v1, :cond_5

    const/4 v3, 0x0

    :goto_0
    add-int v4, v3, v0

    .line 256
    invoke-virtual {p2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "substring(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 257
    invoke-direct {p0, p1, v4, p3}, Lcom/gunes/tv/SearchMatcher;->boundedLevenshtein(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    if-gt v4, p3, :cond_4

    if-eqz v2, :cond_2

    .line 258
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ge v4, v5, :cond_4

    .line 259
    :cond_2
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    return-object v2

    :cond_4
    :goto_1
    if-eq v3, v1, :cond_5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-object v2
.end method

.method public static synthetic generateFuzzySubterms$default(Lcom/gunes/tv/SearchMatcher;Ljava/lang/String;IILjava/lang/Object;)Ljava/util/List;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/16 p2, 0x8

    .line 150
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SearchMatcher;->generateFuzzySubterms(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final isLooseFuzzyAcceptable(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 268
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->firstOrNull(Ljava/lang/CharSequence;)Ljava/lang/Character;

    move-result-object v1

    move-object v2, p2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->firstOrNull(Ljava/lang/CharSequence;)Ljava/lang/Character;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    return v3

    .line 269
    :cond_0
    invoke-static {v0}, Lkotlin/text/StringsKt;->lastOrNull(Ljava/lang/CharSequence;)Ljava/lang/Character;

    move-result-object v0

    invoke-static {v2}, Lkotlin/text/StringsKt;->lastOrNull(Ljava/lang/CharSequence;)Ljava/lang/Character;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v3

    .line 270
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v4, 0x4

    if-lt v0, v4, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lt p2, v4, :cond_2

    const/4 p2, 0x5

    .line 271
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p1, v3, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "substring(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 272
    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x2

    const/4 v0, 0x0

    invoke-static {v2, p1, v1, p2, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v3

    :cond_2
    return v1
.end method

.method private final maxDistanceFor(Ljava/lang/String;Z)I
    .locals 3

    .line 279
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x7

    const/4 v2, 0x2

    if-lt v0, v1, :cond_0

    return v2

    :cond_0
    if-eqz p2, :cond_1

    .line 280
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 p2, 0x4

    if-lt p1, p2, :cond_1

    return v2

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public static synthetic rank$default(Lcom/gunes/tv/SearchMatcher;Ljava/lang/String;Ljava/lang/Iterable;Lkotlin/jvm/functions/Function1;IILjava/lang/Object;)Ljava/util/List;
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/16 p4, 0x64

    .line 190
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SearchMatcher;->rank(Ljava/lang/String;Ljava/lang/Iterable;Lkotlin/jvm/functions/Function1;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final generateFuzzySubterms(Ljava/lang/String;I)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string/jumbo v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 151
    invoke-virtual {p0, p1}, Lcom/gunes/tv/SearchMatcher;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 152
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 155
    :cond_0
    sget-object v0, Lcom/gunes/tv/SearchMatcher;->tokenSeparatorRegex:Lkotlin/text/Regex;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 334
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 335
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x3

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    .line 156
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v3, :cond_1

    .line 335
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 336
    :cond_2
    check-cast v0, Ljava/util/List;

    .line 158
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 161
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x4

    const-string/jumbo v6, "substring(...)"

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 162
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v7, v5, :cond_5

    .line 163
    invoke-virtual {v4, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 164
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x5

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/4 v9, 0x1

    invoke-virtual {v4, v9, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 165
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v7, v8, :cond_4

    .line 166
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v5

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 168
    :cond_4
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x6

    if-lt v7, v8, :cond_5

    .line 169
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    add-int/lit8 v8, v7, -0x1

    add-int/2addr v7, v3

    .line 170
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v4, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 173
    :cond_5
    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->size()I

    move-result v4

    if-lt v4, p2, :cond_3

    .line 177
    :cond_6
    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->size()I

    move-result v2

    if-ge v2, p2, :cond_9

    .line 178
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 179
    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 180
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v5, :cond_8

    .line 181
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 183
    :cond_8
    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->size()I

    move-result v2

    if-lt v2, p2, :cond_7

    .line 187
    :cond_9
    check-cast p1, Ljava/lang/Iterable;

    .line 337
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 338
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 187
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v2, v3, :cond_a

    .line 338
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 339
    :cond_b
    check-cast v0, Ljava/util/List;

    .line 337
    check-cast v0, Ljava/lang/Iterable;

    .line 187
    invoke-static {v0, p2}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final generateVariants(Ljava/lang/String;)Lcom/gunes/tv/SearchMatcher$SearchVariants;
    .locals 8

    const-string/jumbo v0, "term"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 27
    sget-object v0, Lcom/gunes/tv/SearchMatcher;->turkishLocale:Ljava/util/Locale;

    const-string/jumbo v1, "turkishLocale"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 29
    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v6, "substring(...)"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v7, "toUpperCase(...)"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 30
    :cond_0
    const-string v0, ""

    .line 31
    :goto_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/SearchMatcher;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 32
    new-instance v3, Lcom/gunes/tv/SearchMatcher$SearchVariants;

    invoke-direct {v3, p1, v2, v0, v1}, Lcom/gunes/tv/SearchMatcher$SearchVariants;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method

.method public final normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 14

    const-string/jumbo v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 39
    :cond_0
    sget-object v0, Lcom/gunes/tv/SearchMatcher;->turkishLocale:Ljava/util/Locale;

    const-string/jumbo v1, "turkishLocale"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo p1, "toLowerCase(...)"

    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/16 v3, 0x131

    const/16 v4, 0x69

    const/4 v5, 0x0

    .line 40
    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/16 v9, 0x11f

    const/16 v10, 0x67

    const/4 v11, 0x0

    .line 41
    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/16 v1, 0xfc

    const/16 v2, 0x75

    const/4 v3, 0x0

    .line 42
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/16 v7, 0x15f

    const/16 v8, 0x73

    const/4 v9, 0x0

    .line 43
    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xf6

    const/16 v2, 0x6f

    .line 44
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xe7

    const/16 v8, 0x63

    .line 45
    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 47
    check-cast p1, Ljava/lang/CharSequence;

    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p1, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p1

    .line 48
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 49
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 51
    invoke-static {v3}, Ljava/lang/Character;->getType(C)I

    move-result v4

    const/4 v5, 0x6

    if-ne v4, v5, :cond_1

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1

    .line 52
    :cond_1
    invoke-static {v3}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const/16 v3, 0x20

    .line 53
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 48
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 58
    check-cast p1, Ljava/lang/CharSequence;

    .line 59
    sget-object v0, Lcom/gunes/tv/SearchMatcher;->whitespaceRegex:Lkotlin/text/Regex;

    const-string v1, " "

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 60
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final prepareQuery(Ljava/lang/String;)Lcom/gunes/tv/SearchMatcher$PreparedQuery;
    .locals 5

    const-string/jumbo v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0, p1}, Lcom/gunes/tv/SearchMatcher;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 65
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return-object v2

    .line 68
    :cond_0
    sget-object v1, Lcom/gunes/tv/SearchMatcher;->tokenSeparatorRegex:Lkotlin/text/Regex;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 328
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 329
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 69
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 329
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 330
    :cond_2
    check-cast v1, Ljava/util/List;

    .line 71
    invoke-direct {p0, p1}, Lcom/gunes/tv/SearchMatcher;->compactNormalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 72
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    .line 74
    :cond_3
    new-instance v2, Lcom/gunes/tv/SearchMatcher$PreparedQuery;

    invoke-direct {v2, p1, v0, v1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_4
    :goto_1
    return-object v2
.end method

.method public final rank(Ljava/lang/String;Ljava/lang/Iterable;Lkotlin/jvm/functions/Function1;I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Iterable<",
            "+TT;>;",
            "Lkotlin/jvm/functions/Function1<",
            "-TT;",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    const-string/jumbo v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "items"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "textSelector"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0, p1}, Lcom/gunes/tv/SearchMatcher;->prepareQuery(Ljava/lang/String;)Lcom/gunes/tv/SearchMatcher$PreparedQuery;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 340
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 349
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 200
    invoke-interface {p3, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 201
    sget-object v3, Lcom/gunes/tv/SearchMatcher;->INSTANCE:Lcom/gunes/tv/SearchMatcher;

    invoke-virtual {v3, p1, v2}, Lcom/gunes/tv/SearchMatcher;->score(Lcom/gunes/tv/SearchMatcher$PreparedQuery;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 202
    new-instance v4, Lcom/gunes/tv/SearchMatcher$RankedItem;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    invoke-direct {v4, v1, v3, v5, v2}, Lcom/gunes/tv/SearchMatcher$RankedItem;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_1

    .line 348
    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 352
    :cond_3
    check-cast v0, Ljava/util/List;

    .line 340
    check-cast v0, Ljava/lang/Iterable;

    .line 205
    new-instance p1, Lcom/gunes/tv/SearchMatcher$rank$$inlined$compareByDescending$1;

    invoke-direct {p1}, Lcom/gunes/tv/SearchMatcher$rank$$inlined$compareByDescending$1;-><init>()V

    check-cast p1, Ljava/util/Comparator;

    .line 206
    new-instance p2, Lcom/gunes/tv/SearchMatcher$rank$$inlined$thenBy$1;

    invoke-direct {p2, p1}, Lcom/gunes/tv/SearchMatcher$rank$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;)V

    check-cast p2, Ljava/util/Comparator;

    .line 207
    new-instance p1, Lcom/gunes/tv/SearchMatcher$rank$$inlined$thenBy$2;

    invoke-direct {p1, p2}, Lcom/gunes/tv/SearchMatcher$rank$$inlined$thenBy$2;-><init>(Ljava/util/Comparator;)V

    check-cast p1, Ljava/util/Comparator;

    .line 204
    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 209
    invoke-static {p1, p4}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 353
    new-instance p2, Ljava/util/ArrayList;

    const/16 p3, 0xa

    invoke-static {p1, p3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p2, Ljava/util/Collection;

    .line 354
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 355
    check-cast p3, Lcom/gunes/tv/SearchMatcher$RankedItem;

    .line 210
    invoke-virtual {p3}, Lcom/gunes/tv/SearchMatcher$RankedItem;->getItem()Ljava/lang/Object;

    move-result-object p3

    .line 355
    invoke-interface {p2, p3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 356
    :cond_4
    check-cast p2, Ljava/util/List;

    return-object p2
.end method

.method public final score(Lcom/gunes/tv/SearchMatcher$PreparedQuery;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 13

    const-string/jumbo v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "target"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    invoke-virtual {p0, p2}, Lcom/gunes/tv/SearchMatcher;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 88
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v6, 0x0

    if-eqz v1, :cond_0

    return-object v6

    .line 90
    :cond_0
    invoke-direct {p0, p2}, Lcom/gunes/tv/SearchMatcher;->compactNormalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 92
    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getNormalized()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v1

    const/16 v2, 0x1f4

    const/16 v3, 0xc8

    if-ltz v1, :cond_1

    .line 94
    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p1

    rsub-int p1, p1, 0x2710

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {p2, v3}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p2

    sub-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 97
    :cond_1
    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getCompact()Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v1

    if-ltz v1, :cond_2

    .line 99
    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p1

    rsub-int p1, p1, 0x251c

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {p2, v3}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p2

    sub-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 103
    :cond_2
    sget-object v1, Lcom/gunes/tv/SearchMatcher;->tokenSeparatorRegex:Lkotlin/text/Regex;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 331
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 332
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 104
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 332
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 333
    :cond_4
    check-cast v1, Ljava/util/List;

    .line 106
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    return-object v6

    .line 113
    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getTokens()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v4, 0x1

    if-gt v0, v4, :cond_7

    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getCompact()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v5, 0x6

    if-lt v0, v5, :cond_6

    goto :goto_1

    :cond_6
    move v0, v2

    goto :goto_2

    :cond_7
    :goto_1
    move v0, v4

    .line 115
    :goto_2
    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getTokens()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/16 v7, 0x1b58

    move v8, v2

    move v9, v7

    move v7, v8

    :cond_8
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 116
    invoke-direct {p0, v10, v1, v0}, Lcom/gunes/tv/SearchMatcher;->bestTokenScore(Ljava/lang/String;Ljava/util/List;Z)Lcom/gunes/tv/SearchMatcher$TokenScore;

    move-result-object v10

    if-eqz v10, :cond_8

    .line 118
    invoke-virtual {v10}, Lcom/gunes/tv/SearchMatcher$TokenScore;->getScore()I

    move-result v11

    add-int/2addr v9, v11

    add-int/lit8 v2, v2, 0x1

    .line 120
    invoke-virtual {v10}, Lcom/gunes/tv/SearchMatcher$TokenScore;->isFuzzy()Z

    move-result v10

    if-eqz v10, :cond_9

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_9
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 129
    :cond_a
    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getTokens()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_b

    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getTokens()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_4

    :cond_b
    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getTokens()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v4

    :goto_4
    if-ge v2, v0, :cond_c

    return-object v6

    .line 134
    :cond_c
    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getTokens()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v4, :cond_d

    if-lez v7, :cond_d

    add-int/lit16 v9, v9, 0xfa

    .line 138
    :cond_d
    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getTokens()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v8, v0, :cond_e

    invoke-virtual {p1}, Lcom/gunes/tv/SearchMatcher$PreparedQuery;->getCompact()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x4

    if-ge p1, v0, :cond_e

    return-object v6

    .line 142
    :cond_e
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    invoke-static {p1, v3}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p1

    sub-int/2addr v9, p1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public final score(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1

    const-string/jumbo v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "target"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    invoke-virtual {p0, p1}, Lcom/gunes/tv/SearchMatcher;->prepareQuery(Ljava/lang/String;)Lcom/gunes/tv/SearchMatcher$PreparedQuery;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 83
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SearchMatcher;->score(Lcom/gunes/tv/SearchMatcher$PreparedQuery;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
