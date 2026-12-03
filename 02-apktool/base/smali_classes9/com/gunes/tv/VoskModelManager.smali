.class public final Lcom/gunes/tv/VoskModelManager;
.super Ljava/lang/Object;
.source "AiSubtitleProviderClients.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;,
        Lcom/gunes/tv/VoskModelManager$VoskWord;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAiSubtitleProviderClients.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiSubtitleProviderClients.kt\ncom/gunes/tv/VoskModelManager\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1168:1\n3919#2:1169\n4434#2,2:1170\n116#3,11:1172\n1#4:1183\n*S KotlinDebug\n*F\n+ 1 AiSubtitleProviderClients.kt\ncom/gunes/tv/VoskModelManager\n*L\n270#1:1169\n270#1:1170,2\n283#1:1172,11\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000r\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0017\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0006\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u000245B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\r\u001a\u00020\u00052\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0005J\u0016\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u000e\u001a\u00020\u0005J\u0012\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u0015\u001a\u00020\u0014H\u0002J6\u0010\u0016\u001a\u00020\u000c2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u000e\u001a\u00020\u00052\u0016\u0008\u0002\u0010\u0017\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u0018H\u0086@\u00a2\u0006\u0002\u0010\u001aJ\u0018\u0010\u001b\u001a\u00020\u00192\u0006\u0010\u001c\u001a\u00020\u00142\u0006\u0010\u001d\u001a\u00020\u0014H\u0002JT\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020 0\u001f2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020\u00052\u0016\u0008\u0002\u0010(\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u0018H\u0086@\u00a2\u0006\u0002\u0010)J3\u0010*\u001a\u00020\u00192\u0008\u0010+\u001a\u0004\u0018\u00010\u00052\u000c\u0010,\u001a\u0008\u0012\u0004\u0012\u00020.0-2\u000c\u0010/\u001a\u0008\u0012\u0004\u0012\u00020\u00050-H\u0000\u00a2\u0006\u0002\u00080J)\u00101\u001a\u0008\u0012\u0004\u0012\u00020 0\u001f2\u000c\u00102\u001a\u0008\u0012\u0004\u0012\u00020.0\u001f2\u0006\u0010%\u001a\u00020&H\u0000\u00a2\u0006\u0002\u00083R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00066"
    }
    d2 = {
        "Lcom/gunes/tv/VoskModelManager;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "MODEL_URLS",
        "",
        "modelMutex",
        "Lkotlinx/coroutines/sync/Mutex;",
        "loadedLangCode",
        "loadedModel",
        "Lorg/vosk/Model;",
        "resolveSupportedModelLang",
        "langCode",
        "isModelDownloaded",
        "",
        "context",
        "Landroid/content/Context;",
        "findValidExtractedModelRoot",
        "Ljava/io/File;",
        "dir",
        "getOrDownloadModel",
        "onProgress",
        "Lkotlin/Function1;",
        "",
        "(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "unzipSafely",
        "zipFile",
        "destDir",
        "transcribePcm16Mono",
        "",
        "Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;",
        "pcm16Mono",
        "",
        "sampleCount",
        "",
        "chunkStartOffsetMs",
        "",
        "spokenLangCode",
        "onStatus",
        "(Landroid/content/Context;[SIJLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parseVoskResultJson",
        "rawJson",
        "outWords",
        "",
        "Lcom/gunes/tv/VoskModelManager$VoskWord;",
        "outFallbackTexts",
        "parseVoskResultJson$app_release",
        "segmentVoskWordsIntoPhrases",
        "words",
        "segmentVoskWordsIntoPhrases$app_release",
        "VoskWord",
        "RawPhraseSegment",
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

.field public static final INSTANCE:Lcom/gunes/tv/VoskModelManager;

.field private static final MODEL_URLS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "VoskModelManager"

.field private static loadedLangCode:Ljava/lang/String;

.field private static loadedModel:Lorg/vosk/Model;

.field private static final modelMutex:Lkotlinx/coroutines/sync/Mutex;


# direct methods
.method public static synthetic $r8$lambda$Tsi2b3TUhdHHxstPxd4uUgJkMXM(Lcom/gunes/tv/VoskModelManager$VoskWord;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VoskModelManager;->segmentVoskWordsIntoPhrases$flushCurrent$lambda$0(Lcom/gunes/tv/VoskModelManager$VoskWord;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/gunes/tv/VoskModelManager;

    invoke-direct {v0}, Lcom/gunes/tv/VoskModelManager;-><init>()V

    sput-object v0, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    const/16 v0, 0x11

    .line 219
    new-array v0, v0, [Lkotlin/Pair;

    const-string v1, "en"

    const-string v2, "https://alphacephei.com/vosk/models/vosk-model-small-en-us-0.15.zip"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 220
    const-string v1, "de"

    const-string v3, "https://alphacephei.com/vosk/models/vosk-model-small-de-0.15.zip"

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 221
    const-string v1, "fr"

    const-string v4, "https://alphacephei.com/vosk/models/vosk-model-small-fr-0.22.zip"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    .line 222
    const-string v1, "es"

    const-string v4, "https://alphacephei.com/vosk/models/vosk-model-small-es-0.42.zip"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v0, v4

    .line 223
    const-string/jumbo v1, "tr"

    const-string v4, "https://alphacephei.com/vosk/models/vosk-model-small-tr-0.3.zip"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v0, v4

    .line 224
    const-string/jumbo v1, "ru"

    const-string v4, "https://alphacephei.com/vosk/models/vosk-model-small-ru-0.22.zip"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v4, 0x5

    aput-object v1, v0, v4

    .line 225
    const-string v1, "it"

    const-string v4, "https://alphacephei.com/vosk/models/vosk-model-small-it-0.22.zip"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v4, 0x6

    aput-object v1, v0, v4

    .line 226
    const-string v1, "nl"

    const-string v4, "https://alphacephei.com/vosk/models/vosk-model-small-nl-0.22.zip"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v4, 0x7

    aput-object v1, v0, v4

    .line 227
    const-string/jumbo v1, "pt"

    const-string v4, "https://alphacephei.com/vosk/models/vosk-model-small-pt-0.3.zip"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x8

    aput-object v1, v0, v4

    .line 228
    const-string v1, "fa"

    const-string v5, "https://alphacephei.com/vosk/models/vosk-model-small-fa-0.42.zip"

    invoke-static {v1, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x9

    aput-object v1, v0, v5

    .line 229
    const-string/jumbo v1, "uk"

    const-string v5, "https://alphacephei.com/vosk/models/vosk-model-small-uk-v3-nano.zip"

    invoke-static {v1, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xa

    aput-object v1, v0, v5

    .line 230
    const-string v1, "pl"

    const-string v5, "https://alphacephei.com/vosk/models/vosk-model-small-pl-0.22.zip"

    invoke-static {v1, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xb

    aput-object v1, v0, v5

    .line 231
    const-string v1, "ja"

    const-string v5, "https://alphacephei.com/vosk/models/vosk-model-small-ja-0.22.zip"

    invoke-static {v1, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xc

    aput-object v1, v0, v5

    .line 232
    const-string v1, "ko"

    const-string v5, "https://alphacephei.com/vosk/models/vosk-model-small-ko-0.22.zip"

    invoke-static {v1, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xd

    aput-object v1, v0, v5

    .line 233
    const-string/jumbo v1, "zh"

    const-string v5, "https://alphacephei.com/vosk/models/vosk-model-small-cn-0.22.zip"

    invoke-static {v1, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xe

    aput-object v1, v0, v5

    .line 234
    const-string v1, "hi"

    const-string v5, "https://alphacephei.com/vosk/models/vosk-model-small-hi-0.22.zip"

    invoke-static {v1, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xf

    aput-object v1, v0, v5

    .line 235
    const-string v1, "ar"

    const-string v5, "https://alphacephei.com/vosk/models/vosk-model-ar-mgb2-0.4.zip"

    invoke-static {v1, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x10

    aput-object v1, v0, v5

    .line 218
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/VoskModelManager;->MODEL_URLS:Ljava/util/Map;

    const/4 v0, 0x0

    .line 250
    invoke-static {v2, v3, v0}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/VoskModelManager;->modelMutex:Lkotlinx/coroutines/sync/Mutex;

    sput v4, Lcom/gunes/tv/VoskModelManager;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$findValidExtractedModelRoot(Lcom/gunes/tv/VoskModelManager;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 214
    invoke-direct {p0, p1}, Lcom/gunes/tv/VoskModelManager;->findValidExtractedModelRoot(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getLoadedModel$p()Lorg/vosk/Model;
    .locals 1

    .line 214
    sget-object v0, Lcom/gunes/tv/VoskModelManager;->loadedModel:Lorg/vosk/Model;

    return-object v0
.end method

.method public static final synthetic access$getMODEL_URLS$p()Ljava/util/Map;
    .locals 1

    .line 214
    sget-object v0, Lcom/gunes/tv/VoskModelManager;->MODEL_URLS:Ljava/util/Map;

    return-object v0
.end method

.method public static final synthetic access$setLoadedLangCode$p(Ljava/lang/String;)V
    .locals 0

    .line 214
    sput-object p0, Lcom/gunes/tv/VoskModelManager;->loadedLangCode:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setLoadedModel$p(Lorg/vosk/Model;)V
    .locals 0

    .line 214
    sput-object p0, Lcom/gunes/tv/VoskModelManager;->loadedModel:Lorg/vosk/Model;

    return-void
.end method

.method public static final synthetic access$unzipSafely(Lcom/gunes/tv/VoskModelManager;Ljava/io/File;Ljava/io/File;)V
    .locals 0

    .line 214
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/VoskModelManager;->unzipSafely(Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

.method private final findValidExtractedModelRoot(Ljava/io/File;)Ljava/io/File;
    .locals 9

    .line 266
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 267
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v2, "am"

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_7

    new-instance v0, Ljava/io/File;

    const-string v3, "conf"

    invoke-direct {v0, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_7

    new-instance v0, Ljava/io/File;

    const-string v4, "ivector"

    invoke-direct {v0, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 270
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 1169
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1170
    array-length v5, p1

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_3

    aget-object v7, p1, v6

    .line 270
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 1170
    invoke-interface {v0, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1171
    :cond_3
    check-cast v0, Ljava/util/List;

    .line 271
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 272
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_5

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_5

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_4

    :cond_5
    return-object v0

    :cond_6
    return-object v1

    :cond_7
    :goto_1
    return-object p1

    :cond_8
    :goto_2
    return-object v1
.end method

.method public static synthetic getOrDownloadModel$default(Lcom/gunes/tv/VoskModelManager;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p3, 0x0

    .line 279
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/VoskModelManager;->getOrDownloadModel(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static final segmentVoskWordsIntoPhrases$flushCurrent(Ljava/util/List;JLjava/util/List;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VoskModelManager$VoskWord;",
            ">;J",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;",
            ">;)V"
        }
    .end annotation

    .line 485
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 486
    :cond_0
    invoke-static/range {p0 .. p0}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/VoskModelManager$VoskWord;

    invoke-virtual {v0}, Lcom/gunes/tv/VoskModelManager$VoskWord;->getStartSec()D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    double-to-long v0, v0

    add-long v5, p1, v0

    .line 487
    invoke-static/range {p0 .. p0}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/VoskModelManager$VoskWord;

    invoke-virtual {v0}, Lcom/gunes/tv/VoskModelManager$VoskWord;->getEndSec()D

    move-result-wide v0

    mul-double/2addr v0, v2

    double-to-long v0, v0

    add-long v0, p1, v0

    const-wide/16 v2, 0xb4

    add-long/2addr v0, v2

    const-wide/16 v2, 0x2ee

    add-long/2addr v2, v5

    .line 488
    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v7

    .line 489
    move-object/from16 v9, p0

    check-cast v9, Ljava/lang/Iterable;

    const-string v0, " "

    move-object v10, v0

    check-cast v10, Ljava/lang/CharSequence;

    new-instance v15, Lcom/gunes/tv/VoskModelManager$$ExternalSyntheticLambda0;

    invoke-direct {v15}, Lcom/gunes/tv/VoskModelManager$$ExternalSyntheticLambda0;-><init>()V

    const/16 v16, 0x1e

    const/16 v17, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v9 .. v17}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    .line 490
    move-object v0, v9

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 491
    new-instance v4, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;

    invoke-direct/range {v4 .. v9}, Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;-><init>(JJLjava/lang/String;)V

    move-object/from16 v0, p3

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 493
    :cond_1
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private static final segmentVoskWordsIntoPhrases$flushCurrent$lambda$0(Lcom/gunes/tv/VoskModelManager$VoskWord;)Ljava/lang/CharSequence;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 489
    invoke-virtual {p0}, Lcom/gunes/tv/VoskModelManager$VoskWord;->getWord()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method public static synthetic transcribePcm16Mono$default(Lcom/gunes/tv/VoskModelManager;Landroid/content/Context;[SIJLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 10

    and-int/lit8 v0, p9, 0x20

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move-object v8, v0

    goto :goto_0

    :cond_0
    move-object/from16 v8, p7

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    move-object/from16 v7, p6

    move-object/from16 v9, p8

    .line 396
    invoke-virtual/range {v1 .. v9}, Lcom/gunes/tv/VoskModelManager;->transcribePcm16Mono(Landroid/content/Context;[SIJLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final unzipSafely(Ljava/io/File;Ljava/io/File;)V
    .locals 9

    .line 365
    invoke-virtual {p2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 366
    new-instance v1, Ljava/util/zip/ZipInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/InputStream;

    instance-of p1, v2, Ljava/io/BufferedInputStream;

    if-eqz p1, :cond_0

    check-cast v2, Ljava/io/BufferedInputStream;

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/BufferedInputStream;

    const/high16 v3, 0x10000

    invoke-direct {p1, v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    move-object v2, p1

    :goto_0
    check-cast v2, Ljava/io/InputStream;

    invoke-direct {v1, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v1, Ljava/io/Closeable;

    :try_start_0
    move-object p1, v1

    check-cast p1, Ljava/util/zip/ZipInputStream;

    .line 367
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    const v3, 0x8000

    .line 368
    new-array v3, v3, [B

    :goto_1
    const/4 v4, 0x0

    if-eqz v2, :cond_5

    .line 370
    new-instance v5, Ljava/io/File;

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 371
    invoke-virtual {v5}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v6

    .line 372
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static {v6, v0, v8, v7, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 375
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 376
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    goto :goto_3

    .line 378
    :cond_1
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 379
    :cond_2
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v5, v2

    check-cast v5, Ljava/io/FileOutputStream;

    .line 381
    :goto_2
    invoke-virtual {p1, v3}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_3

    .line 383
    invoke-virtual {v5, v3, v8, v6}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_2

    .line 385
    :cond_3
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 379
    :try_start_2
    invoke-static {v2, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 387
    :goto_3
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    .line 388
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 379
    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-static {v2, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    .line 373
    :cond_4
    new-instance p1, Ljava/lang/SecurityException;

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ge\u00e7ersiz ZIP yolu engellendi: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 390
    :cond_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 366
    invoke-static {v1, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-void

    :catchall_2
    move-exception p1

    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception p2

    invoke-static {v1, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public final getOrDownloadModel(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/vosk/Model;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p4, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;

    iget v1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p4, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->label:I

    sub-int/2addr p4, v2

    iput p4, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;

    invoke-direct {v0, p0, p4}, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;-><init>(Lcom/gunes/tv/VoskModelManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 279
    iget v2, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->I$1:I

    iget p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$5:Ljava/lang/Object;

    check-cast p1, Lorg/vosk/Model;

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$4:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$3:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/sync/Mutex;

    iget-object p2, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$2:Ljava/lang/Object;

    check-cast p2, Lkotlin/jvm/functions/Function1;

    iget-object p2, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$1:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    iget-object p2, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$0:Ljava/lang/Object;

    check-cast p2, Landroid/content/Context;

    :try_start_0
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_3

    :catchall_0
    move-exception p2

    goto/16 :goto_5

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->I$0:I

    iget-object p2, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$3:Ljava/lang/Object;

    check-cast p2, Lkotlinx/coroutines/sync/Mutex;

    iget-object p3, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$2:Ljava/lang/Object;

    check-cast p3, Lkotlin/jvm/functions/Function1;

    iget-object v2, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v5, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$0:Ljava/lang/Object;

    check-cast v5, Landroid/content/Context;

    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p4, p3

    move p3, p1

    move-object p1, v5

    goto :goto_1

    :cond_3
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 283
    sget-object p4, Lcom/gunes/tv/VoskModelManager;->modelMutex:Lkotlinx/coroutines/sync/Mutex;

    .line 1177
    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$1:Ljava/lang/Object;

    iput-object p3, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$2:Ljava/lang/Object;

    iput-object p4, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$3:Ljava/lang/Object;

    iput v3, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->I$0:I

    iput v5, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->label:I

    invoke-interface {p4, v6, v0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    goto :goto_2

    :cond_4
    move-object v2, p2

    move-object p2, p4

    move-object p4, p3

    move p3, v3

    .line 284
    :goto_1
    :try_start_1
    sget-object v5, Lcom/gunes/tv/VoskModelManager;->INSTANCE:Lcom/gunes/tv/VoskModelManager;

    invoke-virtual {v5, v2}, Lcom/gunes/tv/VoskModelManager;->resolveSupportedModelLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 285
    sget-object v7, Lcom/gunes/tv/VoskModelManager;->loadedModel:Lorg/vosk/Model;

    if-eqz v7, :cond_5

    .line 286
    sget-object v8, Lcom/gunes/tv/VoskModelManager;->loadedLangCode:Ljava/lang/String;

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_4

    .line 290
    :cond_5
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    check-cast v8, Lkotlin/coroutines/CoroutineContext;

    new-instance v9, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;

    invoke-direct {v9, p1, v5, p4, v6}, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$2$1;-><init>(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$1:Ljava/lang/Object;

    invoke-static {p4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$2:Ljava/lang/Object;

    iput-object p2, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$3:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$4:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->L$5:Ljava/lang/Object;

    iput p3, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->I$0:I

    iput v3, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->I$1:I

    iput v4, v0, Lcom/gunes/tv/VoskModelManager$getOrDownloadModel$1;->label:I

    invoke-static {v8, v9, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne p4, v1, :cond_6

    :goto_2
    return-object v1

    :cond_6
    move-object p1, p2

    .line 279
    :goto_3
    :try_start_2
    move-object v7, p4

    check-cast v7, Lorg/vosk/Model;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object p2, p1

    .line 1181
    :goto_4
    invoke-interface {p2, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v7

    :catchall_1
    move-exception p1

    move-object v10, p2

    move-object p2, p1

    move-object p1, v10

    :goto_5
    invoke-interface {p1, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p2
.end method

.method public final isModelDownloaded(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "langCode"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 260
    invoke-virtual {p0, p2}, Lcom/gunes/tv/VoskModelManager;->resolveSupportedModelLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 261
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v2, "ai_vosk_models"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 262
    invoke-direct {p0, v0}, Lcom/gunes/tv/VoskModelManager;->findValidExtractedModelRoot(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final parseVoskResultJson$app_release(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VoskModelManager$VoskWord;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "outWords"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outFallbackTexts"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 451
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_10

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_b

    .line 452
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/VoskModelManager;

    .line 453
    invoke-static {p1}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object p1

    .line 454
    const-string/jumbo v0, "result"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 455
    const-string v1, ""

    const/4 v2, 0x0

    if-eqz v0, :cond_b

    :try_start_1
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->size()I

    move-result v3

    if-lez v3, :cond_b

    .line 456
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->size()I

    move-result p1

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p1, :cond_f

    .line 457
    invoke-virtual {v0, p3}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v3

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move-object v3, v2

    :goto_1
    if-eqz v3, :cond_a

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v3

    if-nez v3, :cond_2

    goto/16 :goto_8

    .line 458
    :cond_2
    const-string/jumbo v4, "word"

    invoke-virtual {v3, v4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_2

    :cond_3
    move-object v4, v2

    :goto_2
    if-eqz v4, :cond_4

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :cond_4
    move-object v4, v2

    :goto_3
    if-nez v4, :cond_5

    move-object v6, v1

    goto :goto_4

    :cond_5
    move-object v6, v4

    .line 459
    :goto_4
    const-string/jumbo v4, "start"

    invoke-virtual {v3, v4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v4

    const-wide/high16 v7, -0x4010000000000000L    # -1.0

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v5

    if-nez v5, :cond_6

    goto :goto_5

    :cond_6
    move-object v4, v2

    :goto_5
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsDouble()D

    move-result-wide v4

    goto :goto_6

    :cond_7
    move-wide v4, v7

    .line 460
    :goto_6
    const-string v9, "end"

    invoke-virtual {v3, v9}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v9

    if-nez v9, :cond_8

    goto :goto_7

    :cond_8
    move-object v3, v2

    :goto_7
    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsDouble()D

    move-result-wide v7

    :cond_9
    move-wide v9, v7

    .line 461
    move-object v3, v6

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_a

    const-wide/16 v7, 0x0

    cmpl-double v3, v4, v7

    if-ltz v3, :cond_a

    cmpl-double v3, v9, v4

    if-ltz v3, :cond_a

    move-wide v7, v4

    .line 462
    new-instance v5, Lcom/gunes/tv/VoskModelManager$VoskWord;

    invoke-direct/range {v5 .. v10}, Lcom/gunes/tv/VoskModelManager$VoskWord;-><init>(Ljava/lang/String;DD)V

    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    :goto_8
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_0

    .line 466
    :cond_b
    const-string/jumbo p2, "text"

    invoke-virtual {p1, p2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result p2

    if-nez p2, :cond_c

    goto :goto_9

    :cond_c
    move-object p1, v2

    :goto_9
    if-eqz p1, :cond_d

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_d

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_d
    if-nez v2, :cond_e

    goto :goto_a

    :cond_e
    move-object v1, v2

    .line 467
    :goto_a
    move-object p1, v1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_f

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 469
    :cond_f
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 452
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    :goto_b
    return-void
.end method

.method public final resolveSupportedModelLang(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    .line 255
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, ""

    .line 256
    :cond_1
    sget-object v0, Lcom/gunes/tv/VoskModelManager;->MODEL_URLS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p1

    :cond_2
    const-string p1, "en"

    return-object p1
.end method

.method public final segmentVoskWordsIntoPhrases$app_release(Ljava/util/List;J)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VoskModelManager$VoskWord;",
            ">;J)",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;",
            ">;"
        }
    .end annotation

    const-string/jumbo v0, "words"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 480
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 481
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 482
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 496
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/VoskModelManager$VoskWord;

    .line 497
    move-object v3, v1

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 498
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/VoskModelManager$VoskWord;

    invoke-virtual {v3}, Lcom/gunes/tv/VoskModelManager$VoskWord;->getEndSec()D

    move-result-wide v3

    .line 499
    invoke-virtual {v2}, Lcom/gunes/tv/VoskModelManager$VoskWord;->getStartSec()D

    move-result-wide v5

    sub-double/2addr v5, v3

    .line 500
    invoke-virtual {v2}, Lcom/gunes/tv/VoskModelManager$VoskWord;->getEndSec()D

    move-result-wide v3

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gunes/tv/VoskModelManager$VoskWord;

    invoke-virtual {v7}, Lcom/gunes/tv/VoskModelManager$VoskWord;->getStartSec()D

    move-result-wide v7

    sub-double/2addr v3, v7

    .line 501
    move-object v7, v1

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/gunes/tv/VoskModelManager$VoskWord;

    invoke-virtual {v9}, Lcom/gunes/tv/VoskModelManager$VoskWord;->getWord()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    add-int/2addr v8, v9

    goto :goto_1

    :cond_1
    const-wide v9, 0x3fe0a3d70a3d70a4L    # 0.52

    cmpl-double v5, v5, v9

    if-gez v5, :cond_2

    const-wide v5, 0x4010cccccccccccdL    # 4.2

    cmpl-double v3, v3, v5

    if-gez v3, :cond_2

    .line 502
    invoke-virtual {v2}, Lcom/gunes/tv/VoskModelManager$VoskWord;->getWord()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v8, v3

    const/16 v3, 0x38

    if-le v8, v3, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x4

    if-lt v3, v4, :cond_3

    .line 503
    :cond_2
    invoke-static {v1, p2, p3, v0}, Lcom/gunes/tv/VoskModelManager;->segmentVoskWordsIntoPhrases$flushCurrent(Ljava/util/List;JLjava/util/List;)V

    .line 506
    :cond_3
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 508
    :cond_4
    invoke-static {v1, p2, p3, v0}, Lcom/gunes/tv/VoskModelManager;->segmentVoskWordsIntoPhrases$flushCurrent(Ljava/util/List;JLjava/util/List;)V

    return-object v0
.end method

.method public final transcribePcm16Mono(Landroid/content/Context;[SIJLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "[SIJ",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VoskModelManager$RawPhraseSegment;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p8, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;

    if-eqz v0, :cond_0

    move-object v0, p8

    check-cast v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;

    iget v1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p8, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->label:I

    sub-int/2addr p8, v2

    iput p8, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;

    invoke-direct {v0, p0, p8}, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;-><init>(Lcom/gunes/tv/VoskModelManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p8, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 396
    iget v2, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-wide p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->J$0:J

    iget p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$4:Ljava/lang/Object;

    check-cast p1, Lorg/vosk/Model;

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$3:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/functions/Function1;

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$2:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$1:Ljava/lang/Object;

    check-cast p1, [S

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$0:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    invoke-static {p8}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object p8

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-wide p4, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->J$0:J

    iget p3, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$3:Ljava/lang/Object;

    move-object p7, p1

    check-cast p7, Lkotlin/jvm/functions/Function1;

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$2:Ljava/lang/Object;

    move-object p6, p1

    check-cast p6, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$1:Ljava/lang/Object;

    move-object p2, p1

    check-cast p2, [S

    iget-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$0:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    invoke-static {p8}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p8}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 404
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p8

    iput-object p8, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$1:Ljava/lang/Object;

    invoke-static {p6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p8

    iput-object p8, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$2:Ljava/lang/Object;

    invoke-static {p7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p8

    iput-object p8, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$3:Ljava/lang/Object;

    iput p3, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->I$0:I

    iput-wide p4, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->J$0:J

    iput v4, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->label:I

    invoke-virtual {p0, p1, p6, p7, v0}, Lcom/gunes/tv/VoskModelManager;->getOrDownloadModel(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p8

    if-ne p8, v1, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    move-object v2, p6

    move-object v4, p7

    move-object p7, p2

    move p6, p3

    .line 396
    move-object p3, p8

    check-cast p3, Lorg/vosk/Model;

    .line 405
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    move-object v5, p2

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    new-instance p2, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;

    const/4 p8, 0x0

    invoke-direct/range {p2 .. p8}, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$2;-><init>(Lorg/vosk/Model;JI[SLkotlin/coroutines/Continuation;)V

    check-cast p2, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$0:Ljava/lang/Object;

    invoke-static {p7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$1:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$2:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$3:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->L$4:Ljava/lang/Object;

    iput p6, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->I$0:I

    iput-wide p4, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->J$0:J

    iput v3, v0, Lcom/gunes/tv/VoskModelManager$transcribePcm16Mono$1;->label:I

    invoke-static {v5, p2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    :goto_2
    return-object v1

    :cond_5
    return-object p1
.end method
