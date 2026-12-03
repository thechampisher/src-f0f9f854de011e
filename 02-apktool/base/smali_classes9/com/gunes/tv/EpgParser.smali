.class public final Lcom/gunes/tv/EpgParser;
.super Ljava/lang/Object;
.source "EpgParser.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/EpgParser$EpgResult;,
        Lcom/gunes/tv/EpgParser$NowNext;,
        Lcom/gunes/tv/EpgParser$ProgramSlot;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEpgParser.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EpgParser.kt\ncom/gunes/tv/EpgParser\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,841:1\n1#2:842\n382#3,7:843\n1056#4:850\n*S KotlinDebug\n*F\n+ 1 EpgParser.kt\ncom/gunes/tv/EpgParser\n*L\n218#1:843,7\n290#1:850\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0007\u0018\u00002\u00020\u0001:\u0003\u001d\u001e\u001fB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J<\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\u00082\u0016\u0008\u0002\u0010\n\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u000b2\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0086@\u00a2\u0006\u0002\u0010\u000eJ\u0016\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00082\u0006\u0010\u0012\u001a\u00020\u0013J\u001c\u0010\u0014\u001a\u0004\u0018\u00010\u00082\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u0016\u001a\u00020\u0017H\u0002J\u0012\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u0008H\u0002J\u0012\u0010\u001b\u001a\u00020\u00082\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0008H\u0002R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006 "
    }
    d2 = {
        "Lcom/gunes/tv/EpgParser;",
        "",
        "<init>",
        "()V",
        "dateFormats",
        "",
        "Ljava/text/SimpleDateFormat;",
        "fetchXmlText",
        "",
        "epgUrl",
        "headers",
        "",
        "context",
        "Landroid/content/Context;",
        "(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parseNowNext",
        "Lcom/gunes/tv/EpgParser$EpgResult;",
        "xmlText",
        "nowMillis",
        "",
        "cleanProgramText",
        "raw",
        "maxLen",
        "",
        "safeParseDate",
        "Ljava/util/Date;",
        "value",
        "normalizeForMatch",
        "input",
        "ProgramSlot",
        "NowNext",
        "EpgResult",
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
.field private final dateFormats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/text/SimpleDateFormat;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyyMMddHHmmss Z"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v1, "UTC"

    invoke-static {v1}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 59
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyyMMddHHmmss XXX"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-static {v1}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 60
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string/jumbo v4, "yyyyMMddHHmmss"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 61
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string/jumbo v5, "yyyyMMddHHmm Z"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-static {v1}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 62
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string/jumbo v5, "yyyyMMddHHmm"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    filled-new-array {v0, v2, v3, v4, v1}, [Ljava/text/SimpleDateFormat;

    move-result-object v0

    .line 57
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/EpgParser;->dateFormats:Ljava/util/List;

    return-void
.end method

.method private final cleanProgramText(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 302
    check-cast p1, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 303
    :cond_0
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "\\s+"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, p1, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 304
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 305
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p2, :cond_2

    add-int/lit8 p2, p2, -0x1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "substring(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "\u2026"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2
    return-object p1

    :cond_3
    :goto_0
    return-object v0
.end method

.method public static synthetic fetchXmlText$default(Lcom/gunes/tv/EpgParser;Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1

    and-int/lit8 p6, p5, 0x2

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_1

    move-object p3, v0

    .line 65
    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/EpgParser;->fetchXmlText(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final normalizeForMatch(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 321
    sget-object v0, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/EpgDataStore;->normalizeForMatch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final safeParseDate(Ljava/lang/String;)Ljava/util/Date;
    .locals 3

    .line 309
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 310
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 311
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/EpgParser;->dateFormats:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/text/SimpleDateFormat;

    .line 313
    :try_start_0
    invoke-virtual {v2, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_1

    return-object v2

    :cond_2
    return-object v1
.end method


# virtual methods
.method public final fetchXmlText(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 69
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/EpgParser$fetchXmlText$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p3, p2, v2}, Lcom/gunes/tv/EpgParser$fetchXmlText$2;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final parseNowNext(Ljava/lang/String;J)Lcom/gunes/tv/EpgParser$EpgResult;
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string/jumbo v2, "xmlText"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    new-instance v2, Ljava/util/Date;

    move-wide/from16 v3, p2

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    .line 124
    new-instance v3, Ljava/util/HashMap;

    const/16 v4, 0x100

    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 125
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 134
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 135
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 136
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 138
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v4

    .line 139
    const-string v9, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v10, 0x0

    invoke-interface {v4, v9, v10}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    .line 140
    new-instance v9, Ljava/io/ByteArrayInputStream;

    sget-object v10, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-string v10, "getBytes(...)"

    invoke-static {v1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v9, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v9, Ljava/io/InputStream;

    const/4 v1, 0x0

    invoke-interface {v4, v9, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 142
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v9

    move-object v10, v1

    move-object v11, v10

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v21, v15

    move-object/from16 v22, v21

    :goto_0
    const/4 v1, 0x1

    if-eq v9, v1, :cond_1a

    .line 156
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    move-object/from16 p2, v3

    const/4 v3, 0x2

    move-object/from16 p3, v5

    .line 157
    const-string v5, "programme"

    move-object/from16 v23, v8

    const-string v8, "channel"

    if-eq v9, v3, :cond_a

    const/4 v3, 0x3

    if-eq v9, v3, :cond_1

    :cond_0
    move-object/from16 v20, v14

    goto/16 :goto_3

    .line 207
    :cond_1
    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    const/4 v13, 0x0

    goto/16 :goto_8

    .line 211
    :cond_2
    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 215
    move-object v1, v10

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_9

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_2

    :cond_3
    if-eqz v11, :cond_9

    if-eqz v12, :cond_9

    if-eqz v15, :cond_4

    .line 216
    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_4

    move-object v15, v1

    goto :goto_1

    :cond_4
    const/4 v15, 0x0

    .line 217
    :goto_1
    new-instance v1, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;

    invoke-direct {v1, v15, v11, v12, v14}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;-><init>(Ljava/lang/String;Ljava/util/Date;Ljava/util/Date;Ljava/lang/String;)V

    .line 218
    move-object/from16 v8, v23

    check-cast v8, Ljava/util/Map;

    .line 843
    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_5

    .line 218
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 846
    invoke-interface {v8, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 844
    :cond_5
    check-cast v3, Ljava/util/List;

    move-object/from16 v20, v14

    .line 220
    new-instance v14, Lcom/gunes/tv/EpgParser$ProgramSlot;

    .line 222
    invoke-virtual {v11}, Ljava/util/Date;->getTime()J

    move-result-wide v16

    .line 223
    invoke-virtual {v12}, Ljava/util/Date;->getTime()J

    move-result-wide v18

    .line 220
    invoke-direct/range {v14 .. v22}, Lcom/gunes/tv/EpgParser$ProgramSlot;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    invoke-interface {v3, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 231
    invoke-virtual {v2, v11}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {v2, v12}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 233
    invoke-virtual {v6, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;

    if-eqz v3, :cond_6

    .line 234
    invoke-virtual {v3}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getStart()Ljava/util/Date;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-virtual {v3}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getStart()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 235
    :cond_6
    move-object v3, v6

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 237
    :cond_7
    invoke-virtual {v11, v2}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 239
    invoke-virtual {v7, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;

    if-eqz v3, :cond_8

    .line 240
    invoke-virtual {v3}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getStart()Ljava/util/Date;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-virtual {v3}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getStart()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 241
    :cond_8
    move-object v3, v7

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    :goto_2
    const/4 v3, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    goto/16 :goto_8

    :cond_a
    move-object/from16 v20, v14

    if-eqz v1, :cond_b

    .line 159
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    :cond_b
    :goto_3
    const/4 v3, 0x0

    goto/16 :goto_7

    :sswitch_0
    const-string v3, "display-name"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_3

    :cond_c
    if-eqz v13, :cond_b

    .line 166
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v1

    .line 167
    invoke-direct {v0, v1}, Lcom/gunes/tv/EpgParser;->normalizeForMatch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 168
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 169
    move-object/from16 v5, p3

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, v1, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 159
    :sswitch_1
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_3

    .line 161
    :cond_d
    const-string v1, "id"

    const/4 v3, 0x0

    invoke-interface {v4, v3, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto/16 :goto_7

    .line 159
    :sswitch_2
    const-string/jumbo v3, "title"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_3

    :cond_e
    if-eqz v10, :cond_b

    .line 183
    move-object v1, v15

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_f

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 184
    :cond_f
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v14, v20

    goto :goto_4

    .line 159
    :sswitch_3
    const-string v3, "category"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    goto :goto_3

    :cond_10
    if-eqz v10, :cond_b

    .line 198
    move-object/from16 v1, v21

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_11

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 199
    :cond_11
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x40

    invoke-direct {v0, v1, v3}, Lcom/gunes/tv/EpgParser;->cleanProgramText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v21

    goto :goto_3

    .line 159
    :sswitch_4
    const-string v3, "desc"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_3

    :cond_12
    if-eqz v10, :cond_b

    .line 188
    move-object/from16 v14, v20

    check-cast v14, Ljava/lang/CharSequence;

    if-eqz v14, :cond_13

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 189
    :cond_13
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x140

    invoke-direct {v0, v1, v3}, Lcom/gunes/tv/EpgParser;->cleanProgramText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    :goto_4
    const/4 v3, 0x0

    goto :goto_8

    .line 159
    :sswitch_5
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_3

    :cond_14
    const/4 v3, 0x0

    .line 174
    invoke-interface {v4, v3, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 175
    const-string/jumbo v1, "start"

    invoke-interface {v4, v3, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_15

    invoke-direct {v0, v1}, Lcom/gunes/tv/EpgParser;->safeParseDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    move-object v11, v1

    goto :goto_5

    :cond_15
    move-object v11, v3

    .line 176
    :goto_5
    const-string/jumbo v1, "stop"

    invoke-interface {v4, v3, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_16

    invoke-direct {v0, v1}, Lcom/gunes/tv/EpgParser;->safeParseDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    move-object v12, v1

    goto :goto_6

    :cond_16
    move-object v12, v3

    :goto_6
    move-object v14, v3

    move-object v15, v14

    move-object/from16 v21, v15

    move-object/from16 v22, v21

    goto :goto_8

    :sswitch_6
    const/4 v3, 0x0

    .line 159
    const-string/jumbo v5, "sub-title"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    goto :goto_7

    :cond_17
    if-eqz v10, :cond_19

    .line 193
    move-object/from16 v1, v22

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_18

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 194
    :cond_18
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v1

    const/16 v5, 0x8c

    invoke-direct {v0, v1, v5}, Lcom/gunes/tv/EpgParser;->cleanProgramText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v22

    :cond_19
    :goto_7
    move-object/from16 v14, v20

    .line 258
    :goto_8
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v9

    move-object/from16 v3, p2

    move-object/from16 v5, p3

    move-object/from16 v8, v23

    goto/16 :goto_0

    :cond_1a
    move-object/from16 p2, v3

    move-object/from16 p3, v5

    move-object/from16 v23, v8

    const/4 v3, 0x0

    .line 264
    new-instance v1, Ljava/util/HashSet;

    invoke-virtual {v6}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v7}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    add-int/2addr v2, v4

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 265
    invoke-virtual {v6}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 266
    invoke-virtual {v7}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 268
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-string v2, "iterator(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v3

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    const-string v5, "next(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/String;

    .line 269
    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;

    .line 270
    invoke-virtual {v7, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;

    if-eqz v5, :cond_1b

    .line 272
    invoke-virtual {v5}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getStop()Ljava/util/Date;

    move-result-object v9

    if-eqz v9, :cond_1b

    invoke-virtual {v9}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move-object v12, v9

    goto :goto_a

    :cond_1b
    move-object v12, v3

    :goto_a
    if-eqz v12, :cond_1d

    if-nez v2, :cond_1c

    move-object v2, v12

    goto :goto_b

    .line 274
    :cond_1c
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-static {v9, v10, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 277
    :cond_1d
    :goto_b
    move-object/from16 v9, p2

    check-cast v9, Ljava/util/Map;

    new-instance v10, Lcom/gunes/tv/EpgParser$NowNext;

    if-eqz v5, :cond_1e

    .line 278
    invoke-virtual {v5}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getTitle()Ljava/lang/String;

    move-result-object v11

    goto :goto_c

    :cond_1e
    move-object v11, v3

    :goto_c
    if-eqz v8, :cond_1f

    .line 280
    invoke-virtual {v8}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getTitle()Ljava/lang/String;

    move-result-object v13

    goto :goto_d

    :cond_1f
    move-object v13, v3

    :goto_d
    if-eqz v5, :cond_20

    .line 281
    invoke-virtual {v5}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getStart()Ljava/util/Date;

    move-result-object v14

    if-eqz v14, :cond_20

    invoke-virtual {v14}, Ljava/util/Date;->getTime()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    goto :goto_e

    :cond_20
    move-object v14, v3

    :goto_e
    if-eqz v5, :cond_21

    .line 282
    invoke-virtual {v5}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getDescription()Ljava/lang/String;

    move-result-object v5

    move-object v15, v5

    goto :goto_f

    :cond_21
    move-object v15, v3

    :goto_f
    if-eqz v8, :cond_22

    .line 283
    invoke-virtual {v8}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getStart()Ljava/util/Date;

    move-result-object v5

    if-eqz v5, :cond_22

    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    move-object/from16 v16, v5

    goto :goto_10

    :cond_22
    move-object/from16 v16, v3

    :goto_10
    if-eqz v8, :cond_23

    .line 284
    invoke-virtual {v8}, Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;->getStop()Ljava/util/Date;

    move-result-object v5

    if-eqz v5, :cond_23

    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    move-object/from16 v17, v5

    goto :goto_11

    :cond_23
    move-object/from16 v17, v3

    .line 277
    :goto_11
    invoke-direct/range {v10 .. v17}, Lcom/gunes/tv/EpgParser$NowNext;-><init>(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;)V

    invoke-interface {v9, v4, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_9

    .line 288
    :cond_24
    new-instance v1, Ljava/util/HashMap;

    invoke-virtual/range {v23 .. v23}, Ljava/util/HashMap;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/HashMap;-><init>(I)V

    .line 289
    move-object/from16 v8, v23

    check-cast v8, Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_12
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 290
    move-object v6, v1

    check-cast v6, Ljava/util/Map;

    check-cast v4, Ljava/lang/Iterable;

    .line 850
    new-instance v7, Lcom/gunes/tv/EpgParser$parseNowNext$$inlined$sortedBy$1;

    invoke-direct {v7}, Lcom/gunes/tv/EpgParser$parseNowNext$$inlined$sortedBy$1;-><init>()V

    check-cast v7, Ljava/util/Comparator;

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v4

    .line 290
    invoke-interface {v6, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    .line 293
    :cond_25
    new-instance v3, Lcom/gunes/tv/EpgParser$EpgResult;

    .line 294
    move-object/from16 v4, p2

    check-cast v4, Ljava/util/Map;

    .line 295
    check-cast v1, Ljava/util/Map;

    .line 296
    move-object/from16 v5, p3

    check-cast v5, Ljava/util/Map;

    .line 293
    invoke-direct {v3, v4, v1, v5, v2}, Lcom/gunes/tv/EpgParser$EpgResult;-><init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/lang/Long;)V

    return-object v3

    nop

    :sswitch_data_0
    .sparse-switch
        -0x57d7bb75 -> :sswitch_6
        -0x39be64e4 -> :sswitch_5
        0x2efe91 -> :sswitch_4
        0x302bcfe -> :sswitch_3
        0x6942258 -> :sswitch_2
        0x2c0b7d03 -> :sswitch_1
        0x5d83acb6 -> :sswitch_0
    .end sparse-switch
.end method
