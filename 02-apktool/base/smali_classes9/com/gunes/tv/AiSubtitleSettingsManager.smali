.class public final Lcom/gunes/tv/AiSubtitleSettingsManager;
.super Ljava/lang/Object;
.source "AiSubtitleSettingsManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;,
        Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;,
        Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;,
        Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;,
        Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;,
        Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;,
        Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;,
        Lcom/gunes/tv/AiSubtitleSettingsManager$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAiSubtitleSettingsManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiSubtitleSettingsManager.kt\ncom/gunes/tv/AiSubtitleSettingsManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,471:1\n1761#2,3:472\n295#2,2:475\n1869#2,2:478\n1869#2,2:480\n295#2,2:482\n295#2,2:484\n1563#2:486\n1634#2,3:487\n1#3:477\n*S KotlinDebug\n*F\n+ 1 AiSubtitleSettingsManager.kt\ncom/gunes/tv/AiSubtitleSettingsManager\n*L\n245#1:472,3\n249#1:475,2\n284#1:478,2\n299#1:480,2\n311#1:482,2\n317#1:484,2\n457#1:486\n457#1:487,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0092\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u000b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0007XYZ[\\]^B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0019J\u000e\u0010\u001f\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0019J\u0018\u0010 \u001a\n \"*\u0004\u0018\u00010!0!2\u0006\u0010#\u001a\u00020$H\u0002J\u0010\u0010%\u001a\u00020&2\u0006\u0010#\u001a\u00020$H\u0002J\u000e\u0010\'\u001a\u00020(2\u0006\u0010#\u001a\u00020$J\u0016\u0010)\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010*\u001a\u00020(J\u000e\u0010+\u001a\u00020,2\u0006\u0010#\u001a\u00020$J\u0016\u0010-\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010.\u001a\u00020,J\u000e\u0010/\u001a\u00020\u00052\u0006\u0010#\u001a\u00020$J\u0016\u00100\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u00101\u001a\u00020\u0005J\u000e\u00102\u001a\u00020\u00052\u0006\u0010#\u001a\u00020$J\u0016\u00103\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u00101\u001a\u00020\u0005J\u000e\u00104\u001a\u0002052\u0006\u0010#\u001a\u00020$J\u0016\u00106\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u00107\u001a\u000205J\u000e\u00108\u001a\u0002092\u0006\u0010#\u001a\u00020$J\u0016\u0010:\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010;\u001a\u000209J\u0010\u0010<\u001a\u0004\u0018\u00010\u00052\u0006\u0010#\u001a\u00020$J\u0018\u0010=\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0008\u0010>\u001a\u0004\u0018\u00010\u0005J\u0010\u0010?\u001a\u0004\u0018\u00010\u00052\u0006\u0010#\u001a\u00020$J\u0018\u0010@\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0008\u0010>\u001a\u0004\u0018\u00010\u0005J\u0010\u0010A\u001a\u00020\u00052\u0008\u0010B\u001a\u0004\u0018\u00010\u0005J\u000e\u0010C\u001a\u00020\u00122\u0006\u00101\u001a\u00020\u0005J\u000e\u0010D\u001a\u00020\u00122\u0006\u00101\u001a\u00020\u0005J\u001e\u0010E\u001a\u0004\u0018\u00010\u00052\u0008\u0010F\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010\u0005J\u001a\u0010H\u001a\u0004\u0018\u00010I2\u0006\u0010J\u001a\u00020K2\u0006\u0010L\u001a\u000205H\u0007J \u0010M\u001a\u00020N2\u0006\u0010#\u001a\u00020$2\u0006\u0010O\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u0005H\u0002J \u0010Q\u001a\u0004\u0018\u00010R2\u0006\u0010#\u001a\u00020$2\u0006\u0010O\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u0005J:\u0010S\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010O\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u00052\u000c\u0010T\u001a\u0008\u0012\u0004\u0012\u00020U0\u00112\u000c\u0010V\u001a\u0008\u0012\u0004\u0012\u00020K0\u0011J\u001e\u0010W\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010O\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0017\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0014R\u0014\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00190\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006_"
    }
    d2 = {
        "Lcom/gunes/tv/AiSubtitleSettingsManager;",
        "",
        "<init>",
        "()V",
        "PREFS_NAME",
        "",
        "SECURE_PREFS_NAME",
        "SECURE_KEY_ALIAS",
        "KEY_PROVIDER",
        "KEY_GEMINI_MODEL",
        "KEY_SOURCE_LANG",
        "KEY_TARGET_LANG",
        "KEY_DISPLAY_MODE",
        "KEY_AUTO_START_VOD",
        "SECURE_KEY_GEMINI_API",
        "SECURE_KEY_GROQ_API",
        "TARGET_LANGUAGES",
        "",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;",
        "getTARGET_LANGUAGES",
        "()Ljava/util/List;",
        "SOURCE_LANGUAGES",
        "getSOURCE_LANGUAGES",
        "apiKeyListeners",
        "Ljava/util/concurrent/CopyOnWriteArraySet;",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;",
        "gson",
        "Lcom/google/gson/Gson;",
        "addApiKeyListener",
        "",
        "listener",
        "removeApiKeyListener",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
        "context",
        "Landroid/content/Context;",
        "secureStore",
        "Lcom/gunes/tv/SecurePreferenceStore;",
        "getProvider",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;",
        "setProvider",
        "provider",
        "getGeminiModel",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;",
        "setGeminiModel",
        "model",
        "getSourceLanguage",
        "setSourceLanguage",
        "code",
        "getTargetLanguage",
        "setTargetLanguage",
        "getDisplayMode",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;",
        "setDisplayMode",
        "mode",
        "isAutoStartVodEnabled",
        "",
        "setAutoStartVodEnabled",
        "enabled",
        "getGeminiApiKey",
        "saveGeminiApiKey",
        "apiKey",
        "getGroqApiKey",
        "saveGroqApiKey",
        "maskApiKey",
        "key",
        "findTargetLanguageOption",
        "findSourceLanguageOption",
        "normalizeSpokenLanguageCode",
        "rawLang",
        "fallbackLabel",
        "buildTimedCue",
        "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;",
        "segment",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;",
        "displayMode",
        "buildCacheFile",
        "Ljava/io/File;",
        "contentKey",
        "targetLang",
        "loadCachedSubtitles",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;",
        "saveCachedSubtitles",
        "coveredRangesMs",
        "Lkotlin/ranges/LongRange;",
        "segments",
        "clearCacheForContent",
        "Provider",
        "GeminiModel",
        "DisplayMode",
        "LanguageOption",
        "AiSubtitleSegment",
        "PersistedAiSubtitleCache",
        "ApiKeyUpdatedListener",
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

.field public static final INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

.field private static final KEY_AUTO_START_VOD:Ljava/lang/String; = "ai_auto_start_vod"

.field private static final KEY_DISPLAY_MODE:Ljava/lang/String; = "ai_display_mode"

.field private static final KEY_GEMINI_MODEL:Ljava/lang/String; = "ai_gemini_model"

.field private static final KEY_PROVIDER:Ljava/lang/String; = "ai_provider"

.field private static final KEY_SOURCE_LANG:Ljava/lang/String; = "ai_source_lang"

.field private static final KEY_TARGET_LANG:Ljava/lang/String; = "ai_target_lang"

.field private static final PREFS_NAME:Ljava/lang/String; = "ai_subtitle_prefs"

.field private static final SECURE_KEY_ALIAS:Ljava/lang/String; = "gunes_tv_ai_subtitle_secure_v1"

.field private static final SECURE_KEY_GEMINI_API:Ljava/lang/String; = "gemini_api_key"

.field private static final SECURE_KEY_GROQ_API:Ljava/lang/String; = "groq_api_key"

.field private static final SECURE_PREFS_NAME:Ljava/lang/String; = "ai_subtitle_secure_prefs"

.field private static final SOURCE_LANGUAGES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;",
            ">;"
        }
    .end annotation
.end field

.field private static final TARGET_LANGUAGES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;",
            ">;"
        }
    .end annotation
.end field

.field private static final apiKeyListeners:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final gson:Lcom/google/gson/Gson;


# direct methods
.method public static synthetic $r8$lambda$AUhyUA9uGppZqkHL3efDSvrqh9E(B)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/AiSubtitleSettingsManager;->buildCacheFile$lambda$0(B)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 28

    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager;

    invoke-direct {v0}, Lcom/gunes/tv/AiSubtitleSettingsManager;-><init>()V

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    const/16 v0, 0x14

    .line 127
    new-array v0, v0, [Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v2, "tr"

    const-string/jumbo v3, "\ud83c\uddf9\ud83c\uddf7"

    const-string v4, "T\u00fcrk\u00e7e"

    const-string v5, "Turkish"

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x0

    aput-object v1, v0, v6

    .line 128
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v7, "de"

    const-string/jumbo v8, "\ud83c\udde9\ud83c\uddea"

    const-string v9, "Deutsch"

    const-string v10, "German"

    invoke-direct {v1, v7, v8, v9, v10}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v11, 0x1

    aput-object v1, v0, v11

    .line 129
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v12, "en"

    const-string/jumbo v13, "\ud83c\uddec\ud83c\udde7"

    const-string v14, "English"

    invoke-direct {v1, v12, v13, v14, v14}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v15, 0x2

    aput-object v1, v0, v15

    .line 130
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move/from16 v16, v6

    const-string v6, "fr"

    move/from16 v17, v11

    const-string/jumbo v11, "\ud83c\uddeb\ud83c\uddf7"

    move/from16 v18, v15

    const-string v15, "Fran\u00e7ais"

    move-object/from16 v19, v0

    const-string v0, "French"

    invoke-direct {v1, v6, v11, v15, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v20, 0x3

    aput-object v1, v19, v20

    .line 131
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move-object/from16 v21, v2

    const-string v2, "Espa\u00f1ol"

    move-object/from16 v22, v3

    const-string v3, "Spanish"

    move-object/from16 v23, v4

    const-string v4, "es"

    move-object/from16 v24, v5

    const-string/jumbo v5, "\ud83c\uddea\ud83c\uddf8"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v19, v2

    .line 132
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v3, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    const-string v5, "Arabic"

    move/from16 v25, v2

    const-string v2, "ar"

    move-object/from16 v26, v4

    const-string/jumbo v4, "\ud83c\uddf8\ud83c\udde6"

    invoke-direct {v1, v2, v4, v3, v5}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    aput-object v1, v19, v2

    .line 133
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v2, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    const-string v3, "Russian"

    const-string/jumbo v4, "ru"

    const-string/jumbo v5, "\ud83c\uddf7\ud83c\uddfa"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    aput-object v1, v19, v2

    .line 134
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v2, "Nederlands"

    const-string v3, "Dutch"

    const-string v4, "nl"

    const-string/jumbo v5, "\ud83c\uddf3\ud83c\uddf1"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x7

    aput-object v1, v19, v2

    .line 135
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v2, "Italiano"

    const-string v3, "Italian"

    const-string v4, "it"

    const-string/jumbo v5, "\ud83c\uddee\ud83c\uddf9"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x8

    aput-object v1, v19, v2

    .line 136
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v3, "Portugu\u00eas"

    const-string v4, "Portuguese"

    const-string/jumbo v5, "pt"

    move/from16 v27, v2

    const-string/jumbo v2, "\ud83c\uddf5\ud83c\uddf9"

    invoke-direct {v1, v5, v2, v3, v4}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x9

    aput-object v1, v19, v2

    .line 137
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v2, "Az\u0259rbaycan dili"

    const-string v3, "Azerbaijani"

    const-string v4, "az"

    const-string/jumbo v5, "\ud83c\udde6\ud83c\uddff"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xa

    aput-object v1, v19, v2

    .line 138
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v2, "\u0423\u043a\u0440\u0430\u0457\u043d\u0441\u044c\u043a\u0430"

    const-string v3, "Ukrainian"

    const-string/jumbo v4, "uk"

    const-string/jumbo v5, "\ud83c\uddfa\ud83c\udde6"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xb

    aput-object v1, v19, v2

    .line 139
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v2, "\u0641\u0627\u0631\u0633\u06cc"

    const-string v3, "Persian"

    const-string v4, "fa"

    const-string/jumbo v5, "\ud83c\uddee\ud83c\uddf7"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xc

    aput-object v1, v19, v2

    .line 140
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v2, "Polski"

    const-string v3, "Polish"

    const-string v4, "pl"

    const-string/jumbo v5, "\ud83c\uddf5\ud83c\uddf1"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xd

    aput-object v1, v19, v2

    .line 141
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v2, "Svenska"

    const-string v3, "Swedish"

    const-string/jumbo v4, "sv"

    const-string/jumbo v5, "\ud83c\uddf8\ud83c\uddea"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xe

    aput-object v1, v19, v2

    .line 142
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v2, "\u0395\u03bb\u03bb\u03b7\u03bd\u03b9\u03ba\u03ac"

    const-string v3, "Greek"

    const-string v4, "el"

    const-string/jumbo v5, "\ud83c\uddec\ud83c\uddf7"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xf

    aput-object v1, v19, v2

    .line 143
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v2, "Rom\u00e2n\u0103"

    const-string v3, "Romanian"

    const-string/jumbo v4, "ro"

    const-string/jumbo v5, "\ud83c\uddf7\ud83c\uddf4"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x10

    aput-object v1, v19, v2

    .line 144
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v2, "\u65e5\u672c\u8a9e"

    const-string v3, "Japanese"

    const-string v4, "ja"

    const-string/jumbo v5, "\ud83c\uddef\ud83c\uddf5"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x11

    aput-object v1, v19, v2

    .line 145
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v2, "\ud55c\uad6d\uc5b4"

    const-string v3, "Korean"

    const-string v4, "ko"

    const-string/jumbo v5, "\ud83c\uddf0\ud83c\uddf7"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x12

    aput-object v1, v19, v2

    .line 146
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v2, "\u4e2d\u6587"

    const-string v3, "Chinese"

    const-string/jumbo v4, "zh"

    const-string/jumbo v5, "\ud83c\udde8\ud83c\uddf3"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x13

    aput-object v1, v19, v2

    .line 126
    invoke-static/range {v19 .. v19}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/gunes/tv/AiSubtitleSettingsManager;->TARGET_LANGUAGES:Ljava/util/List;

    const/16 v1, 0x12

    .line 150
    new-array v1, v1, [Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    new-instance v2, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v3, "Otomatik Alg\u0131la"

    const-string v4, "Auto Detect"

    const-string v5, "auto"

    move-object/from16 v19, v1

    const-string/jumbo v1, "\ud83c\udf10"

    invoke-direct {v2, v5, v1, v3, v4}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v19, v16

    .line 151
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    invoke-direct {v1, v12, v13, v14, v14}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v19, v17

    .line 152
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    invoke-direct {v1, v7, v8, v9, v10}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v19, v18

    .line 153
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    invoke-direct {v1, v6, v11, v15, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v19, v20

    .line 154
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v1, "Espa\u00f1ol"

    const-string v2, "Spanish"

    const-string/jumbo v3, "\ud83c\uddea\ud83c\uddf8"

    move-object/from16 v4, v26

    invoke-direct {v0, v4, v3, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v19, v25

    .line 155
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    move-object/from16 v3, v23

    move-object/from16 v4, v24

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    aput-object v0, v19, v1

    .line 156
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v1, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    const-string v2, "Russian"

    const-string/jumbo v3, "ru"

    const-string/jumbo v4, "\ud83c\uddf7\ud83c\uddfa"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x6

    aput-object v0, v19, v1

    .line 157
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v1, "Italiano"

    const-string v2, "Italian"

    const-string v3, "it"

    const-string/jumbo v4, "\ud83c\uddee\ud83c\uddf9"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x7

    aput-object v0, v19, v1

    .line 158
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v1, "Nederlands"

    const-string v2, "Dutch"

    const-string v3, "nl"

    const-string/jumbo v4, "\ud83c\uddf3\ud83c\uddf1"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v19, v27

    .line 159
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v1, "Portugu\u00eas"

    const-string v2, "Portuguese"

    const-string/jumbo v3, "pt"

    const-string/jumbo v4, "\ud83c\uddf5\ud83c\uddf9"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x9

    aput-object v0, v19, v1

    .line 160
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v1, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    const-string v2, "Arabic"

    const-string v3, "ar"

    const-string/jumbo v4, "\ud83c\uddf8\ud83c\udde6"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xa

    aput-object v0, v19, v1

    .line 161
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v1, "\u0641\u0627\u0631\u0633\u06cc"

    const-string v2, "Persian"

    const-string v3, "fa"

    const-string/jumbo v4, "\ud83c\uddee\ud83c\uddf7"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xb

    aput-object v0, v19, v1

    .line 162
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v1, "\u0423\u043a\u0440\u0430\u0457\u043d\u0441\u044c\u043a\u0430"

    const-string v2, "Ukrainian"

    const-string/jumbo v3, "uk"

    const-string/jumbo v4, "\ud83c\uddfa\ud83c\udde6"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xc

    aput-object v0, v19, v1

    .line 163
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string v1, "Polski"

    const-string v2, "Polish"

    const-string v3, "pl"

    const-string/jumbo v4, "\ud83c\uddf5\ud83c\uddf1"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xd

    aput-object v0, v19, v1

    .line 164
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v1, "\u65e5\u672c\u8a9e"

    const-string v2, "Japanese"

    const-string v3, "ja"

    const-string/jumbo v4, "\ud83c\uddef\ud83c\uddf5"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xe

    aput-object v0, v19, v1

    .line 165
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v1, "\ud55c\uad6d\uc5b4"

    const-string v2, "Korean"

    const-string v3, "ko"

    const-string/jumbo v4, "\ud83c\uddf0\ud83c\uddf7"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xf

    aput-object v0, v19, v1

    .line 166
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v1, "\u4e2d\u6587"

    const-string v2, "Chinese"

    const-string/jumbo v3, "zh"

    const-string/jumbo v4, "\ud83c\udde8\ud83c\uddf3"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x10

    aput-object v0, v19, v1

    .line 167
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    const-string/jumbo v1, "\u0939\u093f\u0928\u094d\u0926\u0940"

    const-string v2, "Hindi"

    const-string v3, "hi"

    const-string/jumbo v4, "\ud83c\uddee\ud83c\uddf3"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x11

    aput-object v0, v19, v1

    .line 149
    invoke-static/range {v19 .. v19}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->SOURCE_LANGUAGES:Ljava/util/List;

    .line 190
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->apiKeyListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 191
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->gson:Lcom/google/gson/Gson;

    sput v27, Lcom/gunes/tv/AiSubtitleSettingsManager;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final buildCacheFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 10

    .line 420
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "ai_subtitles"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 421
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 422
    :cond_0
    const-string p1, "SHA-256"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    .line 423
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p2, "|"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    const-string v1, "getBytes(...)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    const-string p2, "digest(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p2, 0xc

    .line 424
    invoke-static {p1, p2}, Lkotlin/collections/ArraysKt;->take([BI)Ljava/util/List;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .line 425
    const-string p1, ""

    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v7, Lcom/gunes/tv/AiSubtitleSettingsManager$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$$ExternalSyntheticLambda0;-><init>()V

    const/16 v8, 0x1e

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v9}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 426
    new-instance p2, Ljava/io/File;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "ROOT"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "aisub_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p2
.end method

.method private static final buildCacheFile$lambda$0(B)Ljava/lang/CharSequence;
    .locals 1

    .line 425
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%02x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "format(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method public static synthetic normalizeSpokenLanguageCode$default(Lcom/gunes/tv/AiSubtitleSettingsManager;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 324
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AiSubtitleSettingsManager;->normalizeSpokenLanguageCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 202
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "ai_subtitle_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    return-object p1
.end method

.method private final secureStore(Landroid/content/Context;)Lcom/gunes/tv/SecurePreferenceStore;
    .locals 3

    .line 204
    new-instance v0, Lcom/gunes/tv/SecurePreferenceStore;

    .line 205
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "getApplicationContext(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 206
    const-string v1, "ai_subtitle_secure_prefs"

    .line 207
    const-string v2, "gunes_tv_ai_subtitle_secure_v1"

    .line 204
    invoke-direct {v0, p1, v1, v2}, Lcom/gunes/tv/SecurePreferenceStore;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public final addApiKeyListener(Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->apiKeyListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final buildTimedCue(Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;)Lcom/gunes/tv/SubtitleParserHelper$TimedCue;
    .locals 13

    const-string/jumbo v0, "segment"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayMode"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 372
    invoke-virtual {p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getOriginalText()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 373
    invoke-virtual {p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getTranslatedText()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 374
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_0

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 375
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getEndMs()J

    move-result-wide v3

    invoke-virtual {p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getStartMs()J

    move-result-wide v5

    const-wide/16 v7, 0x258

    add-long/2addr v5, v7

    invoke-static {v3, v4, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v10

    .line 377
    sget-object v3, Lcom/gunes/tv/AiSubtitleSettingsManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->ordinal()I

    move-result p2

    aget p2, v3, p2

    const/4 v3, 0x1

    if-eq p2, v3, :cond_8

    const/4 v4, 0x2

    if-eq p2, v4, :cond_6

    const/4 v4, 0x3

    if-ne p2, v4, :cond_5

    .line 381
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    move-object p2, v1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v0, v1, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 382
    :goto_0
    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-nez p2, :cond_3

    goto :goto_1

    :cond_3
    move-object v0, v1

    :goto_1
    check-cast v0, Ljava/lang/CharSequence;

    goto :goto_4

    .line 384
    :cond_4
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 386
    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 387
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    .line 389
    new-instance v2, Landroid/text/style/RelativeSizeSpan;

    const v3, 0x3f51eb85    # 0.82f

    invoke-direct {v2, v3}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    const/4 v3, 0x0

    const/16 v4, 0x21

    .line 388
    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 395
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    const-string v5, "#CBD5E1"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v2, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 394
    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 400
    const-string v1, "\n"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 401
    invoke-virtual {v0, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 384
    check-cast v0, Ljava/lang/CharSequence;

    goto :goto_4

    .line 377
    :cond_5
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 379
    :cond_6
    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-nez p2, :cond_7

    goto :goto_2

    :cond_7
    move-object v0, v1

    :goto_2
    check-cast v0, Ljava/lang/CharSequence;

    goto :goto_4

    .line 378
    :cond_8
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-nez p2, :cond_9

    goto :goto_3

    :cond_9
    move-object v1, v2

    :goto_3
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    .line 407
    :goto_4
    new-instance p2, Landroidx/media3/common/text/Cue$Builder;

    invoke-direct {p2}, Landroidx/media3/common/text/Cue$Builder;-><init>()V

    .line 408
    invoke-virtual {p2, v0}, Landroidx/media3/common/text/Cue$Builder;->setText(Ljava/lang/CharSequence;)Landroidx/media3/common/text/Cue$Builder;

    move-result-object p2

    .line 409
    invoke-virtual {p2}, Landroidx/media3/common/text/Cue$Builder;->build()Landroidx/media3/common/text/Cue;

    move-result-object v12

    const-string p2, "build(...)"

    invoke-static {v12, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 410
    new-instance v7, Lcom/gunes/tv/SubtitleParserHelper$TimedCue;

    .line 411
    invoke-virtual {p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;->getStartMs()J

    move-result-wide p1

    const-wide/16 v0, 0x0

    invoke-static {p1, p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v8

    .line 410
    invoke-direct/range {v7 .. v12}, Lcom/gunes/tv/SubtitleParserHelper$TimedCue;-><init>(JJLandroidx/media3/common/text/Cue;)V

    return-object v7
.end method

.method public final clearCacheForContent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentKey"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "targetLang"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 465
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/AiSubtitleSettingsManager;

    .line 466
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/AiSubtitleSettingsManager;->buildCacheFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 467
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 468
    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 465
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final findSourceLanguageOption(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;
    .locals 5

    const-string v0, "code"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 316
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 317
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->SOURCE_LANGUAGES:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 484
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 317
    invoke-virtual {v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    check-cast v2, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    if-nez v2, :cond_2

    .line 318
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toUpperCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v3, "\ud83c\udf10"

    invoke-direct {v0, p1, v3, v2, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_2
    return-object v2
.end method

.method public final findTargetLanguageOption(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;
    .locals 5

    const-string v0, "code"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 310
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 311
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->TARGET_LANGUAGES:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 482
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 311
    invoke-virtual {v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    check-cast v2, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    if-nez v2, :cond_2

    .line 312
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toUpperCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v3, "\ud83c\udf10"

    invoke-direct {v0, p1, v3, v2, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_2
    return-object v2
.end method

.method public final getDisplayMode(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 257
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->Companion:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode$Companion;

    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "ai_display_mode"

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode$Companion;->fromId(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    move-result-object p1

    return-object p1
.end method

.method public final getGeminiApiKey(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 273
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->secureStore(Landroid/content/Context;)Lcom/gunes/tv/SecurePreferenceStore;

    move-result-object p1

    const-string v0, "gemini_api_key"

    invoke-virtual {p1, v0}, Lcom/gunes/tv/SecurePreferenceStore;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    return-object p1

    :cond_0
    return-object v0
.end method

.method public final getGeminiModel(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->Companion:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel$Companion;

    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "ai_gemini_model"

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel$Companion;->fromId(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    move-result-object p1

    return-object p1
.end method

.method public final getGroqApiKey(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 288
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->secureStore(Landroid/content/Context;)Lcom/gunes/tv/SecurePreferenceStore;

    move-result-object p1

    const-string v0, "groq_api_key"

    invoke-virtual {p1, v0}, Lcom/gunes/tv/SecurePreferenceStore;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    return-object p1

    :cond_0
    return-object v0
.end method

.method public final getProvider(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ai_provider"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 212
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->Companion:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider$Companion;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider$Companion;->fromId(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    move-result-object p1

    return-object p1

    .line 214
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGeminiApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 215
    :cond_1
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GEMINI_API:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    return-object p1

    .line 216
    :cond_2
    :goto_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGroqApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_4

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    .line 217
    :cond_3
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GROQ_WHISPER:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    return-object p1

    .line 219
    :cond_4
    :goto_1
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->FREE_OFFLINE_NO_KEY:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    return-object p1
.end method

.method public final getSOURCE_LANGUAGES()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;",
            ">;"
        }
    .end annotation

    .line 149
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->SOURCE_LANGUAGES:Ljava/util/List;

    return-object v0
.end method

.method public final getSourceLanguage(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 236
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "ai_source_lang"

    const-string v1, "auto"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v1

    :cond_0
    return-object p1
.end method

.method public final getTARGET_LANGUAGES()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;",
            ">;"
        }
    .end annotation

    .line 126
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->TARGET_LANGUAGES:Ljava/util/List;

    return-object v0
.end method

.method public final getTargetLanguage(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "ai_target_lang"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 245
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->TARGET_LANGUAGES:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 472
    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_1

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 473
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 245
    invoke-virtual {v2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getCode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object p1

    .line 248
    :cond_3
    :goto_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "getLanguage(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "ROOT"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 249
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->TARGET_LANGUAGES:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 475
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 249
    invoke-virtual {v3}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object v1, v2

    :cond_5
    check-cast v1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getCode()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_6

    goto :goto_1

    :cond_6
    return-object p1

    :cond_7
    :goto_1
    const-string/jumbo p1, "tr"

    return-object p1
.end method

.method public final isAutoStartVodEnabled(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 265
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "ai_auto_start_vod"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public final loadCachedSubtitles(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentKey"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "targetLang"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 434
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/AiSubtitleSettingsManager;

    .line 435
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/AiSubtitleSettingsManager;->buildCacheFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 436
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p2

    const-wide/16 v1, 0x0

    cmp-long p2, p2, v1

    if-nez p2, :cond_0

    goto :goto_0

    .line 437
    :cond_0
    sget-object p2, Lcom/gunes/tv/AiSubtitleSettingsManager;->gson:Lcom/google/gson/Gson;

    .line 438
    sget-object p3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p1, p3}, Lkotlin/io/FilesKt;->readText(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    .line 439
    new-instance p3, Lcom/gunes/tv/AiSubtitleSettingsManager$loadCachedSubtitles$1$1;

    invoke-direct {p3}, Lcom/gunes/tv/AiSubtitleSettingsManager$loadCachedSubtitles$1$1;-><init>()V

    invoke-virtual {p3}, Lcom/gunes/tv/AiSubtitleSettingsManager$loadCachedSubtitles$1$1;->getType()Ljava/lang/reflect/Type;

    move-result-object p3

    .line 437
    invoke-virtual {p2, p1, p3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;

    .line 434
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    :goto_0
    return-object v0

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 441
    :goto_1
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_2

    :cond_2
    move-object v0, p1

    :goto_2
    check-cast v0, Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;

    return-object v0
.end method

.method public final maskApiKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    .line 303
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

    .line 304
    :cond_1
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_2

    const-string p1, "Girilmedi"

    return-object p1

    .line 305
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa

    if-gt v0, v1, :cond_3

    const-string/jumbo p1, "\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022"

    return-object p1

    :cond_3
    const/4 v0, 0x6

    .line 306
    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-static {p1, v1}, Lkotlin/text/StringsKt;->takeLast(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u2022\u2022\u2022\u2022\u2022\u2022"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final normalizeSpokenLanguageCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 20

    .line 325
    const-string/jumbo v1, "toLowerCase(...)"

    const-string v2, "ROOT"

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz p1, :cond_0

    move-object/from16 v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v6, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v5, :cond_0

    const/16 v6, 0x2d

    invoke-static {v5, v6, v4, v3, v4}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    const/16 v6, 0x5f

    invoke-static {v5, v6, v4, v3, v4}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_0
    move-object v5, v4

    :goto_0
    const-string v6, ""

    if-nez v5, :cond_1

    move-object v5, v6

    .line 326
    :cond_1
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v7

    const-string/jumbo v8, "pt"

    const-string v9, "pl"

    const-string v10, "nl"

    const-string v11, "ko"

    const-string v12, "ja"

    const-string v13, "hi"

    const-string v14, "fa"

    const-string v15, "az"

    const-string/jumbo v3, "tr"

    const-string/jumbo v4, "ru"

    move-object/from16 p1, v6

    const-string v6, "it"

    move/from16 v16, v7

    const-string v7, "fr"

    move-object/from16 v17, v1

    const-string v1, "es"

    const-string v0, "en"

    move-object/from16 v18, v2

    const-string v2, "de"

    move-object/from16 v19, v15

    const-string v15, "ar"

    sparse-switch v16, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string/jumbo v8, "zho"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_1

    :sswitch_1
    const-string/jumbo v8, "ukr"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto/16 :goto_1

    :sswitch_2
    const-string/jumbo v8, "tur"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto/16 :goto_1

    :sswitch_3
    const-string/jumbo v8, "spa"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    goto/16 :goto_1

    :sswitch_4
    const-string/jumbo v8, "rus"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    goto/16 :goto_1

    :sswitch_5
    const-string v9, "por"

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_13

    goto/16 :goto_1

    :sswitch_6
    const-string v8, "pol"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    goto/16 :goto_1

    :sswitch_7
    const-string v8, "per"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e

    goto/16 :goto_1

    :sswitch_8
    const-string v8, "nld"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    goto/16 :goto_1

    :sswitch_9
    const-string v8, "kor"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    goto/16 :goto_1

    :sswitch_a
    const-string v8, "jpn"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    goto/16 :goto_1

    :sswitch_b
    const-string v8, "ita"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    goto/16 :goto_1

    :sswitch_c
    const-string v8, "hin"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    goto/16 :goto_1

    :sswitch_d
    const-string v8, "ger"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    goto/16 :goto_1

    :sswitch_e
    const-string v8, "fre"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    goto/16 :goto_1

    :sswitch_f
    const-string v8, "fra"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    goto/16 :goto_1

    :sswitch_10
    const-string v8, "fas"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e

    goto/16 :goto_1

    :sswitch_11
    const-string v8, "eng"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10

    goto/16 :goto_1

    :sswitch_12
    const-string v8, "dut"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    goto/16 :goto_1

    :sswitch_13
    const-string v8, "deu"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    goto/16 :goto_1

    :sswitch_14
    const-string v8, "cmn"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_1

    :sswitch_15
    const-string v8, "chi"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_1

    :sswitch_16
    const-string v8, "aze"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto/16 :goto_1

    :cond_2
    move-object/from16 v8, v19

    goto/16 :goto_2

    :sswitch_17
    const-string v8, "ara"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    goto/16 :goto_1

    :sswitch_18
    const-string/jumbo v8, "zh"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_1

    .line 342
    :cond_3
    const-string/jumbo v8, "zh"

    goto/16 :goto_2

    .line 326
    :sswitch_19
    const-string/jumbo v8, "uk"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto/16 :goto_1

    .line 338
    :cond_4
    const-string/jumbo v8, "uk"

    goto/16 :goto_2

    .line 326
    :sswitch_1a
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto/16 :goto_1

    :cond_5
    move-object v8, v3

    goto/16 :goto_2

    :sswitch_1b
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    goto/16 :goto_1

    :cond_6
    move-object v8, v4

    goto/16 :goto_2

    :sswitch_1c
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_13

    goto/16 :goto_1

    :sswitch_1d
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    goto/16 :goto_1

    :cond_7
    move-object v8, v9

    goto/16 :goto_2

    :sswitch_1e
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    goto/16 :goto_1

    :cond_8
    move-object v8, v10

    goto/16 :goto_2

    :sswitch_1f
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    goto/16 :goto_1

    :cond_9
    move-object v8, v11

    goto/16 :goto_2

    :sswitch_20
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    goto/16 :goto_1

    :cond_a
    move-object v8, v12

    goto/16 :goto_2

    :sswitch_21
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    goto/16 :goto_1

    :cond_b
    move-object v8, v6

    goto/16 :goto_2

    :sswitch_22
    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    goto :goto_1

    :cond_c
    move-object v8, v13

    goto :goto_2

    :sswitch_23
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    goto :goto_1

    :cond_d
    move-object v8, v7

    goto :goto_2

    :sswitch_24
    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e

    goto :goto_1

    :cond_e
    move-object v8, v14

    goto :goto_2

    :sswitch_25
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    goto :goto_1

    :cond_f
    move-object v8, v1

    goto :goto_2

    :sswitch_26
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10

    goto :goto_1

    :cond_10
    move-object v8, v0

    goto :goto_2

    :sswitch_27
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    goto :goto_1

    :cond_11
    move-object v8, v2

    goto :goto_2

    :sswitch_28
    move-object/from16 v8, v19

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_13

    goto :goto_1

    :sswitch_29
    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    goto :goto_1

    :cond_12
    move-object v8, v15

    goto :goto_2

    :goto_1
    const/4 v8, 0x0

    :cond_13
    :goto_2
    if-eqz v8, :cond_14

    return-object v8

    :cond_14
    if-eqz p2, :cond_15

    .line 348
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v8, v18

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v8, p2

    invoke-virtual {v8, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v8, v17

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_15
    const/4 v5, 0x0

    :goto_3
    if-nez v5, :cond_16

    move-object/from16 v5, p1

    .line 350
    :cond_16
    check-cast v5, Ljava/lang/CharSequence;

    const-string v8, "english"

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    invoke-static {v5, v8, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_25

    const-string v8, "ingiliz"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v5, v8, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_17

    goto/16 :goto_a

    .line 351
    :cond_17
    const-string v0, "deutsch"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    const-string v0, "german"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    const-string v0, "alman"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    goto/16 :goto_9

    .line 352
    :cond_18
    const-string v0, "fran"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    const-string v0, "french"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto/16 :goto_8

    .line 353
    :cond_19
    const-string v0, "espa"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string/jumbo v0, "spanish"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "ispanyol"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_7

    .line 354
    :cond_1a
    const-string/jumbo v0, "t\u00fcrk"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    const-string/jumbo v0, "turkish"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_6

    .line 355
    :cond_1b
    const-string/jumbo v0, "\u0440\u0443\u0441"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string/jumbo v0, "russian"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string/jumbo v0, "rus\u00e7a"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_5

    .line 356
    :cond_1c
    const-string v0, "ital"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    return-object v6

    .line 357
    :cond_1d
    const-string v0, "arab"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    const-string v0, "arap"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_4

    :cond_1e
    return-object v11

    :cond_1f
    :goto_4
    return-object v15

    :cond_20
    :goto_5
    return-object v4

    :cond_21
    :goto_6
    return-object v3

    :cond_22
    :goto_7
    return-object v1

    :cond_23
    :goto_8
    return-object v7

    :cond_24
    :goto_9
    return-object v2

    :cond_25
    :goto_a
    return-object v0

    :sswitch_data_0
    .sparse-switch
        0xc31 -> :sswitch_29
        0xc39 -> :sswitch_28
        0xc81 -> :sswitch_27
        0xca9 -> :sswitch_26
        0xcae -> :sswitch_25
        0xcbb -> :sswitch_24
        0xccc -> :sswitch_23
        0xd01 -> :sswitch_22
        0xd2b -> :sswitch_21
        0xd37 -> :sswitch_20
        0xd64 -> :sswitch_1f
        0xdbe -> :sswitch_1e
        0xdfc -> :sswitch_1d
        0xe04 -> :sswitch_1c
        0xe43 -> :sswitch_1b
        0xe7e -> :sswitch_1a
        0xe96 -> :sswitch_19
        0xf2e -> :sswitch_18
        0x17a50 -> :sswitch_17
        0x17b4c -> :sswitch_16
        0x180a4 -> :sswitch_15
        0x18144 -> :sswitch_14
        0x18414 -> :sswitch_13
        0x18603 -> :sswitch_12
        0x188de -> :sswitch_11
        0x18b18 -> :sswitch_10
        0x18d15 -> :sswitch_f
        0x18d19 -> :sswitch_e
        0x18f54 -> :sswitch_d
        0x1938d -> :sswitch_c
        0x19896 -> :sswitch_b
        0x19be8 -> :sswitch_a
        0x19f8e -> :sswitch_9
        0x1aa66 -> :sswitch_8
        0x1b11d -> :sswitch_7
        0x1b24d -> :sswitch_6
        0x1b253 -> :sswitch_5
        0x1ba90 -> :sswitch_4
        0x1bda4 -> :sswitch_3
        0x1c211 -> :sswitch_2
        0x1c49c -> :sswitch_1
        0x1d701 -> :sswitch_0
    .end sparse-switch
.end method

.method public final removeApiKeyListener(Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->apiKeyListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final saveCachedSubtitles(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lkotlin/ranges/LongRange;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentKey"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "targetLang"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coveredRangesMs"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "segments"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 451
    invoke-interface {p5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 452
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/AiSubtitleSettingsManager;

    .line 453
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/AiSubtitleSettingsManager;->buildCacheFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 457
    check-cast p4, Ljava/lang/Iterable;

    .line 486
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p4, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 487
    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 488
    check-cast v1, Lkotlin/ranges/LongRange;

    .line 457
    invoke-virtual {v1}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v2, v1}, [Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 488
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 489
    :cond_1
    check-cast v0, Ljava/util/List;

    .line 454
    new-instance p4, Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;

    invoke-direct {p4, p2, p3, v0, p5}, Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 460
    sget-object p2, Lcom/gunes/tv/AiSubtitleSettingsManager;->gson:Lcom/google/gson/Gson;

    invoke-virtual {p2, p4}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string/jumbo p3, "toJson(...)"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p1, p2, p3}, Lkotlin/io/FilesKt;->writeText(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    .line 461
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 452
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final saveGeminiApiKey(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 277
    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-nez p2, :cond_1

    const-string p2, ""

    .line 278
    :cond_1
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->secureStore(Landroid/content/Context;)Lcom/gunes/tv/SecurePreferenceStore;

    move-result-object p1

    .line 279
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-string v1, "gemini_api_key"

    if-nez v0, :cond_2

    .line 280
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SecurePreferenceStore;->remove([Ljava/lang/String;)V

    goto :goto_1

    .line 282
    :cond_2
    invoke-virtual {p1, v1, p2}, Lcom/gunes/tv/SecurePreferenceStore;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    :goto_1
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager;->apiKeyListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    check-cast p1, Ljava/lang/Iterable;

    .line 478
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;

    .line 284
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GEMINI_API:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    invoke-interface {p2, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;->onApiKeyUpdated(Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V

    goto :goto_2

    :cond_3
    return-void
.end method

.method public final saveGroqApiKey(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 292
    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-nez p2, :cond_1

    const-string p2, ""

    .line 293
    :cond_1
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->secureStore(Landroid/content/Context;)Lcom/gunes/tv/SecurePreferenceStore;

    move-result-object p1

    .line 294
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-string v1, "groq_api_key"

    if-nez v0, :cond_2

    .line 295
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SecurePreferenceStore;->remove([Ljava/lang/String;)V

    goto :goto_1

    .line 297
    :cond_2
    invoke-virtual {p1, v1, p2}, Lcom/gunes/tv/SecurePreferenceStore;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    :goto_1
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager;->apiKeyListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    check-cast p1, Ljava/lang/Iterable;

    .line 480
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;

    .line 299
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GROQ_WHISPER:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    invoke-interface {p2, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;->onApiKeyUpdated(Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V

    goto :goto_2

    :cond_3
    return-void
.end method

.method public final setAutoStartVodEnabled(Landroid/content/Context;Z)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 269
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "ai_auto_start_vod"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setDisplayMode(Landroid/content/Context;Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 261
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "ai_display_mode"

    invoke-virtual {p2}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setGeminiModel(Landroid/content/Context;Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "model"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 232
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "ai_gemini_model"

    invoke-virtual {p2}, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->getModelId()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setProvider(Landroid/content/Context;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "provider"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 224
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "ai_provider"

    invoke-virtual {p2}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setSourceLanguage(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "code"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 240
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ai_source_lang"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setTargetLanguage(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "code"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 253
    invoke-direct {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ai_target_lang"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
