package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.text.SpannableStringBuilder;
import android.text.style.ForegroundColorSpan;
import android.text.style.RelativeSizeSpan;
import androidx.media3.common.text.Cue;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ServiceSpecificExtraArgs;
import com.google.firebase.messaging.Constants;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.io.File;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CopyOnWriteArraySet;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.LongRange;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0092\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u000b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\n\bÇ\u0002\u0018\u00002\u00020\u0001:\u0007XYZ[\\]^B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0019J\u000e\u0010\u001f\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0019J\u0018\u0010 \u001a\n \"*\u0004\u0018\u00010!0!2\u0006\u0010#\u001a\u00020$H\u0002J\u0010\u0010%\u001a\u00020&2\u0006\u0010#\u001a\u00020$H\u0002J\u000e\u0010'\u001a\u00020(2\u0006\u0010#\u001a\u00020$J\u0016\u0010)\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010*\u001a\u00020(J\u000e\u0010+\u001a\u00020,2\u0006\u0010#\u001a\u00020$J\u0016\u0010-\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010.\u001a\u00020,J\u000e\u0010/\u001a\u00020\u00052\u0006\u0010#\u001a\u00020$J\u0016\u00100\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u00101\u001a\u00020\u0005J\u000e\u00102\u001a\u00020\u00052\u0006\u0010#\u001a\u00020$J\u0016\u00103\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u00101\u001a\u00020\u0005J\u000e\u00104\u001a\u0002052\u0006\u0010#\u001a\u00020$J\u0016\u00106\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u00107\u001a\u000205J\u000e\u00108\u001a\u0002092\u0006\u0010#\u001a\u00020$J\u0016\u0010:\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010;\u001a\u000209J\u0010\u0010<\u001a\u0004\u0018\u00010\u00052\u0006\u0010#\u001a\u00020$J\u0018\u0010=\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\b\u0010>\u001a\u0004\u0018\u00010\u0005J\u0010\u0010?\u001a\u0004\u0018\u00010\u00052\u0006\u0010#\u001a\u00020$J\u0018\u0010@\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\b\u0010>\u001a\u0004\u0018\u00010\u0005J\u0010\u0010A\u001a\u00020\u00052\b\u0010B\u001a\u0004\u0018\u00010\u0005J\u000e\u0010C\u001a\u00020\u00122\u0006\u00101\u001a\u00020\u0005J\u000e\u0010D\u001a\u00020\u00122\u0006\u00101\u001a\u00020\u0005J\u001e\u0010E\u001a\u0004\u0018\u00010\u00052\b\u0010F\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010G\u001a\u0004\u0018\u00010\u0005J\u001a\u0010H\u001a\u0004\u0018\u00010I2\u0006\u0010J\u001a\u00020K2\u0006\u0010L\u001a\u000205H\u0007J \u0010M\u001a\u00020N2\u0006\u0010#\u001a\u00020$2\u0006\u0010O\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u0005H\u0002J \u0010Q\u001a\u0004\u0018\u00010R2\u0006\u0010#\u001a\u00020$2\u0006\u0010O\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u0005J:\u0010S\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010O\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u00052\f\u0010T\u001a\b\u0012\u0004\u0012\u00020U0\u00112\f\u0010V\u001a\b\u0012\u0004\u0012\u00020K0\u0011J\u001e\u0010W\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010O\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0017\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00120\u0011¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0017\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00120\u0011¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0014R\u0014\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00190\u0018X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006_"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager;", "", "<init>", "()V", "PREFS_NAME", "", "SECURE_PREFS_NAME", "SECURE_KEY_ALIAS", "KEY_PROVIDER", "KEY_GEMINI_MODEL", "KEY_SOURCE_LANG", "KEY_TARGET_LANG", "KEY_DISPLAY_MODE", "KEY_AUTO_START_VOD", "SECURE_KEY_GEMINI_API", "SECURE_KEY_GROQ_API", "TARGET_LANGUAGES", "", "Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;", "getTARGET_LANGUAGES", "()Ljava/util/List;", "SOURCE_LANGUAGES", "getSOURCE_LANGUAGES", "apiKeyListeners", "Ljava/util/concurrent/CopyOnWriteArraySet;", "Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;", "gson", "Lcom/google/gson/Gson;", "addApiKeyListener", "", ServiceSpecificExtraArgs.CastExtraArgs.LISTENER, "removeApiKeyListener", "prefs", "Landroid/content/SharedPreferences;", "kotlin.jvm.PlatformType", "context", "Landroid/content/Context;", "secureStore", "Lcom/gunes/tv/SecurePreferenceStore;", "getProvider", "Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;", "setProvider", "provider", "getGeminiModel", "Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;", "setGeminiModel", "model", "getSourceLanguage", "setSourceLanguage", "code", "getTargetLanguage", "setTargetLanguage", "getDisplayMode", "Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;", "setDisplayMode", "mode", "isAutoStartVodEnabled", "", "setAutoStartVodEnabled", "enabled", "getGeminiApiKey", "saveGeminiApiKey", "apiKey", "getGroqApiKey", "saveGroqApiKey", "maskApiKey", "key", "findTargetLanguageOption", "findSourceLanguageOption", "normalizeSpokenLanguageCode", "rawLang", "fallbackLabel", "buildTimedCue", "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;", "segment", "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;", "displayMode", "buildCacheFile", "Ljava/io/File;", "contentKey", "targetLang", "loadCachedSubtitles", "Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;", "saveCachedSubtitles", "coveredRangesMs", "Lkotlin/ranges/LongRange;", "segments", "clearCacheForContent", "Provider", "GeminiModel", "DisplayMode", "LanguageOption", "AiSubtitleSegment", "PersistedAiSubtitleCache", "ApiKeyUpdatedListener", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AiSubtitleSettingsManager {
    private static final String KEY_AUTO_START_VOD = "ai_auto_start_vod";
    private static final String KEY_DISPLAY_MODE = "ai_display_mode";
    private static final String KEY_GEMINI_MODEL = "ai_gemini_model";
    private static final String KEY_PROVIDER = "ai_provider";
    private static final String KEY_SOURCE_LANG = "ai_source_lang";
    private static final String KEY_TARGET_LANG = "ai_target_lang";
    private static final String PREFS_NAME = "ai_subtitle_prefs";
    private static final String SECURE_KEY_ALIAS = "gunes_tv_ai_subtitle_secure_v1";
    private static final String SECURE_KEY_GEMINI_API = "gemini_api_key";
    private static final String SECURE_KEY_GROQ_API = "groq_api_key";
    private static final String SECURE_PREFS_NAME = "ai_subtitle_secure_prefs";
    public static final AiSubtitleSettingsManager INSTANCE = new AiSubtitleSettingsManager();
    private static final List<LanguageOption> TARGET_LANGUAGES = CollectionsKt.listOf((Object[]) new LanguageOption[]{new LanguageOption("tr", "🇹🇷", "Türkçe", "Turkish"), new LanguageOption("de", "🇩🇪", "Deutsch", "German"), new LanguageOption("en", "🇬🇧", "English", "English"), new LanguageOption("fr", "🇫🇷", "Français", "French"), new LanguageOption("es", "🇪🇸", "Español", "Spanish"), new LanguageOption(TranslateLanguage.ARABIC, "🇸🇦", "العربية", "Arabic"), new LanguageOption("ru", "🇷🇺", "Русский", "Russian"), new LanguageOption("nl", "🇳🇱", "Nederlands", "Dutch"), new LanguageOption("it", "🇮🇹", "Italiano", "Italian"), new LanguageOption("pt", "🇵🇹", "Português", "Portuguese"), new LanguageOption(AppLanguageManager.LANGUAGE_AZERBAIJANI, "🇦🇿", "Azərbaycan dili", "Azerbaijani"), new LanguageOption(TranslateLanguage.UKRAINIAN, "🇺🇦", "Українська", "Ukrainian"), new LanguageOption(TranslateLanguage.PERSIAN, "🇮🇷", "فارسی", "Persian"), new LanguageOption(TranslateLanguage.POLISH, "🇵🇱", "Polski", "Polish"), new LanguageOption("sv", "🇸🇪", "Svenska", "Swedish"), new LanguageOption("el", "🇬🇷", "Ελληνικά", "Greek"), new LanguageOption("ro", "🇷🇴", "Română", "Romanian"), new LanguageOption("ja", "🇯🇵", "日本語", "Japanese"), new LanguageOption(TranslateLanguage.KOREAN, "🇰🇷", "한국어", "Korean"), new LanguageOption(TranslateLanguage.CHINESE, "🇨🇳", "中文", "Chinese")});
    private static final List<LanguageOption> SOURCE_LANGUAGES = CollectionsKt.listOf((Object[]) new LanguageOption[]{new LanguageOption("auto", "🌐", "Otomatik Algıla", "Auto Detect"), new LanguageOption("en", "🇬🇧", "English", "English"), new LanguageOption("de", "🇩🇪", "Deutsch", "German"), new LanguageOption("fr", "🇫🇷", "Français", "French"), new LanguageOption("es", "🇪🇸", "Español", "Spanish"), new LanguageOption("tr", "🇹🇷", "Türkçe", "Turkish"), new LanguageOption("ru", "🇷🇺", "Русский", "Russian"), new LanguageOption("it", "🇮🇹", "Italiano", "Italian"), new LanguageOption("nl", "🇳🇱", "Nederlands", "Dutch"), new LanguageOption("pt", "🇵🇹", "Português", "Portuguese"), new LanguageOption(TranslateLanguage.ARABIC, "🇸🇦", "العربية", "Arabic"), new LanguageOption(TranslateLanguage.PERSIAN, "🇮🇷", "فارسی", "Persian"), new LanguageOption(TranslateLanguage.UKRAINIAN, "🇺🇦", "Українська", "Ukrainian"), new LanguageOption(TranslateLanguage.POLISH, "🇵🇱", "Polski", "Polish"), new LanguageOption("ja", "🇯🇵", "日本語", "Japanese"), new LanguageOption(TranslateLanguage.KOREAN, "🇰🇷", "한국어", "Korean"), new LanguageOption(TranslateLanguage.CHINESE, "🇨🇳", "中文", "Chinese"), new LanguageOption(TranslateLanguage.HINDI, "🇮🇳", "हिन्दी", "Hindi")});
    private static final CopyOnWriteArraySet<ApiKeyUpdatedListener> apiKeyListeners = new CopyOnWriteArraySet<>();
    private static final Gson gson = new Gson();
    public static final int $stable = 8;

    /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
    @Metadata(d1 = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\bæ\u0080\u0001\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&¨\u0006\u0006À\u0006\u0003"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;", "", "onApiKeyUpdated", "", "provider", "Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public interface ApiKeyUpdatedListener {
        void onApiKeyUpdated(Provider provider);
    }

    /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[DisplayMode.values().length];
            try {
                iArr[DisplayMode.ORIGINAL_ONLY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[DisplayMode.TRANSLATED_ONLY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[DisplayMode.DUAL_ORIG_TOP.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    private AiSubtitleSettingsManager() {
    }

    /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u000e\b\u0086\u0081\u0002\u0018\u0000 \u00152\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0015B1\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011j\u0002\b\u0012j\u0002\b\u0013j\u0002\b\u0014¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;", "", "id", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "badge", "description", "requiresApiKey", "", "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V", "getId", "()Ljava/lang/String;", "getTitle", "getBadge", "getDescription", "getRequiresApiKey", "()Z", "FREE_OFFLINE_NO_KEY", "GEMINI_API", "GROQ_WHISPER", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum Provider {
        FREE_OFFLINE_NO_KEY("free_offline", "🆓 Ücretsiz Yerleşik AI (API Anahtarsız)", "ÜCRETSİZ", "Kayıt ve API anahtarı istemez! Cihaz içi ses tanıma + ücretsiz çeviri kullanır.", false),
        GEMINI_API("gemini_api", "✨ Google Gemini AI (Yüksek Kalite)", "ÖNERİLEN", "Google AI Studio ücretsiz API anahtarıyla sinema kalitesinde bağlamsal çeviri üretir.", true),
        GROQ_WHISPER("groq_whisper", "⚡ Groq Whisper Turbo (Ultra Hızlı)", "HIZLI", "Ücretsiz Groq Cloud anahtarıyla Whisper Large-v3-Turbo ses tanıma + AI çeviri.", true);

        private final String badge;
        private final String description;
        private final String id;
        private final boolean requiresApiKey;
        private final String title;
        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
        public static final Companion INSTANCE = new Companion(null);

        public static EnumEntries<Provider> getEntries() {
            return $ENTRIES;
        }

        Provider(String str, String str2, String str3, String str4, boolean z) {
            this.id = str;
            this.title = str2;
            this.badge = str3;
            this.description = str4;
            this.requiresApiKey = z;
        }

        public final String getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getBadge() {
            return this.badge;
        }

        public final String getDescription() {
            return this.description;
        }

        public final boolean getRequiresApiKey() {
            return this.requiresApiKey;
        }

        /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
        @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager$Provider$Companion;", "", "<init>", "()V", "fromId", "Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;", "id", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class Companion {
            public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
                this();
            }

            private Companion() {
            }

            public final Provider fromId(String id) {
                Provider next;
                Iterator<Provider> it = Provider.getEntries().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!Intrinsics.areEqual(next.getId(), id));
                Provider provider = next;
                return provider == null ? Provider.FREE_OFFLINE_NO_KEY : provider;
            }
        }
    }

    /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\b\u0086\u0081\u0002\u0018\u0000 \u000e2\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u000eB\u0019\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bj\u0002\b\nj\u0002\b\u000bj\u0002\b\fj\u0002\b\r¨\u0006\u000f"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;", "", "modelId", "", Constants.ScionAnalytics.PARAM_LABEL, "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V", "getModelId", "()Ljava/lang/String;", "getLabel", "AUTO_FLASH", "FLASH_LITE_LATEST", "FLASH_LATEST", "PRO_LATEST", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum GeminiModel {
        AUTO_FLASH("auto-flash", "⚡ Otomatik Akıllı Gemini Flash (Önerilen — Yoğunluk Korumalı)"),
        FLASH_LITE_LATEST("gemini-flash-lite-latest", "🚀 Gemini Flash-Lite (En Hızlı & En Yüksek Ücretsiz Kota)"),
        FLASH_LATEST("gemini-flash-latest", "✨ Gemini Flash (Dengeli Sinema Çevirisi)"),
        PRO_LATEST("gemini-pro-latest", "👑 Gemini Pro (En Üst Kalite — Pro/Ücretli API Önerilir)");

        private final String label;
        private final String modelId;
        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
        public static final Companion INSTANCE = new Companion(null);

        public static EnumEntries<GeminiModel> getEntries() {
            return $ENTRIES;
        }

        GeminiModel(String str, String str2) {
            this.modelId = str;
            this.label = str2;
        }

        public final String getLabel() {
            return this.label;
        }

        public final String getModelId() {
            return this.modelId;
        }

        /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
        @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel$Companion;", "", "<init>", "()V", "fromId", "Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;", "id", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class Companion {
            public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
                this();
            }

            private Companion() {
            }

            public final GeminiModel fromId(String id) {
                if (Intrinsics.areEqual(id, GeminiModel.FLASH_LITE_LATEST.getModelId()) || Intrinsics.areEqual(id, "gemini-2.5-flash-lite")) {
                    return GeminiModel.FLASH_LITE_LATEST;
                }
                if (Intrinsics.areEqual(id, GeminiModel.FLASH_LATEST.getModelId())) {
                    return GeminiModel.FLASH_LATEST;
                }
                return Intrinsics.areEqual(id, GeminiModel.PRO_LATEST.getModelId()) ? GeminiModel.PRO_LATEST : GeminiModel.AUTO_FLASH;
            }
        }
    }

    /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\b\u0086\u0081\u0002\u0018\u0000 \u000f2\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u000fB!\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tj\u0002\b\fj\u0002\b\rj\u0002\b\u000e¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;", "", "id", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "shortBadge", "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getTitle", "getShortBadge", "TRANSLATED_ONLY", "DUAL_ORIG_TOP", "ORIGINAL_ONLY", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum DisplayMode {
        TRANSLATED_ONLY("translated_only", "Tek Dil (Sadece Çevrilen Dil)", "Tek Dil"),
        DUAL_ORIG_TOP("dual_orig_top", "Çift Dil (Üstte Orijinal • Altta Çeviri)", "Çift Dil"),
        ORIGINAL_ONLY("original_only", "Sadece Orijinal Konuşma Dili (Çevirisiz)", "Orijinal");

        private final String id;
        private final String shortBadge;
        private final String title;
        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
        public static final Companion INSTANCE = new Companion(null);

        public static EnumEntries<DisplayMode> getEntries() {
            return $ENTRIES;
        }

        DisplayMode(String str, String str2, String str3) {
            this.id = str;
            this.title = str2;
            this.shortBadge = str3;
        }

        public final String getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getShortBadge() {
            return this.shortBadge;
        }

        /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
        @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode$Companion;", "", "<init>", "()V", "fromId", "Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;", "id", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class Companion {
            public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
                this();
            }

            private Companion() {
            }

            public final DisplayMode fromId(String id) {
                DisplayMode next;
                Iterator<DisplayMode> it = DisplayMode.getEntries().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!Intrinsics.areEqual(next.getId(), id));
                DisplayMode displayMode = next;
                return displayMode == null ? DisplayMode.DUAL_ORIG_TOP : displayMode;
            }
        }
    }

    /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J1\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\nR\u0011\u0010\u000e\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\u000f\u0010\n¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;", "", "code", "", "flag", "nativeName", "englishName", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getCode", "()Ljava/lang/String;", "getFlag", "getNativeName", "getEnglishName", "displayLabel", "getDisplayLabel", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class LanguageOption {
        public static final int $stable = 0;
        private final String code;
        private final String englishName;
        private final String flag;
        private final String nativeName;

        public static /* synthetic */ LanguageOption copy$default(LanguageOption languageOption, String str, String str2, String str3, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = languageOption.code;
            }
            if ((i & 2) != 0) {
                str2 = languageOption.flag;
            }
            if ((i & 4) != 0) {
                str3 = languageOption.nativeName;
            }
            if ((i & 8) != 0) {
                str4 = languageOption.englishName;
            }
            return languageOption.copy(str, str2, str3, str4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getCode() {
            return this.code;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getFlag() {
            return this.flag;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getNativeName() {
            return this.nativeName;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getEnglishName() {
            return this.englishName;
        }

        public final LanguageOption copy(String code, String flag, String nativeName, String englishName) {
            Intrinsics.checkNotNullParameter(code, "code");
            Intrinsics.checkNotNullParameter(flag, "flag");
            Intrinsics.checkNotNullParameter(nativeName, "nativeName");
            Intrinsics.checkNotNullParameter(englishName, "englishName");
            return new LanguageOption(code, flag, nativeName, englishName);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof LanguageOption)) {
                return false;
            }
            LanguageOption languageOption = (LanguageOption) other;
            return Intrinsics.areEqual(this.code, languageOption.code) && Intrinsics.areEqual(this.flag, languageOption.flag) && Intrinsics.areEqual(this.nativeName, languageOption.nativeName) && Intrinsics.areEqual(this.englishName, languageOption.englishName);
        }

        public int hashCode() {
            return (((((this.code.hashCode() * 31) + this.flag.hashCode()) * 31) + this.nativeName.hashCode()) * 31) + this.englishName.hashCode();
        }

        public String toString() {
            return "LanguageOption(code=" + this.code + ", flag=" + this.flag + ", nativeName=" + this.nativeName + ", englishName=" + this.englishName + ")";
        }

        public LanguageOption(String code, String flag, String nativeName, String englishName) {
            Intrinsics.checkNotNullParameter(code, "code");
            Intrinsics.checkNotNullParameter(flag, "flag");
            Intrinsics.checkNotNullParameter(nativeName, "nativeName");
            Intrinsics.checkNotNullParameter(englishName, "englishName");
            this.code = code;
            this.flag = flag;
            this.nativeName = nativeName;
            this.englishName = englishName;
        }

        public final String getCode() {
            return this.code;
        }

        public final String getFlag() {
            return this.flag;
        }

        public final String getNativeName() {
            return this.nativeName;
        }

        public final String getEnglishName() {
            return this.englishName;
        }

        public final String getDisplayLabel() {
            return this.flag + " " + this.nativeName + " (" + this.englishName + ")";
        }
    }

    public final List<LanguageOption> getTARGET_LANGUAGES() {
        return TARGET_LANGUAGES;
    }

    public final List<LanguageOption> getSOURCE_LANGUAGES() {
        return SOURCE_LANGUAGES;
    }

    /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0006HÆ\u0003J1\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000e¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;", "", "startMs", "", "endMs", "originalText", "", "translatedText", "<init>", "(JJLjava/lang/String;Ljava/lang/String;)V", "getStartMs", "()J", "getEndMs", "getOriginalText", "()Ljava/lang/String;", "getTranslatedText", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class AiSubtitleSegment {
        public static final int $stable = 0;
        private final long endMs;
        private final String originalText;
        private final long startMs;
        private final String translatedText;

        public static /* synthetic */ AiSubtitleSegment copy$default(AiSubtitleSegment aiSubtitleSegment, long j, long j2, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                j = aiSubtitleSegment.startMs;
            }
            long j3 = j;
            if ((i & 2) != 0) {
                j2 = aiSubtitleSegment.endMs;
            }
            long j4 = j2;
            if ((i & 4) != 0) {
                str = aiSubtitleSegment.originalText;
            }
            String str3 = str;
            if ((i & 8) != 0) {
                str2 = aiSubtitleSegment.translatedText;
            }
            return aiSubtitleSegment.copy(j3, j4, str3, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getStartMs() {
            return this.startMs;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getEndMs() {
            return this.endMs;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getOriginalText() {
            return this.originalText;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getTranslatedText() {
            return this.translatedText;
        }

        public final AiSubtitleSegment copy(long startMs, long endMs, String originalText, String translatedText) {
            Intrinsics.checkNotNullParameter(originalText, "originalText");
            Intrinsics.checkNotNullParameter(translatedText, "translatedText");
            return new AiSubtitleSegment(startMs, endMs, originalText, translatedText);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof AiSubtitleSegment)) {
                return false;
            }
            AiSubtitleSegment aiSubtitleSegment = (AiSubtitleSegment) other;
            return this.startMs == aiSubtitleSegment.startMs && this.endMs == aiSubtitleSegment.endMs && Intrinsics.areEqual(this.originalText, aiSubtitleSegment.originalText) && Intrinsics.areEqual(this.translatedText, aiSubtitleSegment.translatedText);
        }

        public int hashCode() {
            return (((((Long.hashCode(this.startMs) * 31) + Long.hashCode(this.endMs)) * 31) + this.originalText.hashCode()) * 31) + this.translatedText.hashCode();
        }

        public String toString() {
            return "AiSubtitleSegment(startMs=" + this.startMs + ", endMs=" + this.endMs + ", originalText=" + this.originalText + ", translatedText=" + this.translatedText + ")";
        }

        public AiSubtitleSegment(long j, long j2, String originalText, String translatedText) {
            Intrinsics.checkNotNullParameter(originalText, "originalText");
            Intrinsics.checkNotNullParameter(translatedText, "translatedText");
            this.startMs = j;
            this.endMs = j2;
            this.originalText = originalText;
            this.translatedText = translatedText;
        }

        public final long getStartMs() {
            return this.startMs;
        }

        public final long getEndMs() {
            return this.endMs;
        }

        public final String getOriginalText() {
            return this.originalText;
        }

        public final String getTranslatedText() {
            return this.translatedText;
        }
    }

    /* JADX INFO: compiled from: AiSubtitleSettingsManager.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0012\u0010\u0005\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00070\u00060\u0006\u0012\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\t0\u0006¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u0014\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00070\u00060\u0006HÆ\u0003J\u000f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\t0\u0006HÆ\u0003JC\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\u0014\b\u0002\u0010\u0005\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00070\u00060\u00062\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\t0\u0006HÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u001d\u0010\u0005\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00070\u00060\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0017\u0010\b\u001a\b\u0012\u0004\u0012\u00020\t0\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/AiSubtitleSettingsManager$PersistedAiSubtitleCache;", "", "contentKey", "", "targetLang", "coveredRangesMs", "", "", "segments", "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V", "getContentKey", "()Ljava/lang/String;", "getTargetLang", "getCoveredRangesMs", "()Ljava/util/List;", "getSegments", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class PersistedAiSubtitleCache {
        public static final int $stable = 8;
        private final String contentKey;
        private final List<List<Long>> coveredRangesMs;
        private final List<AiSubtitleSegment> segments;
        private final String targetLang;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ PersistedAiSubtitleCache copy$default(PersistedAiSubtitleCache persistedAiSubtitleCache, String str, String str2, List list, List list2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = persistedAiSubtitleCache.contentKey;
            }
            if ((i & 2) != 0) {
                str2 = persistedAiSubtitleCache.targetLang;
            }
            if ((i & 4) != 0) {
                list = persistedAiSubtitleCache.coveredRangesMs;
            }
            if ((i & 8) != 0) {
                list2 = persistedAiSubtitleCache.segments;
            }
            return persistedAiSubtitleCache.copy(str, str2, list, list2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getContentKey() {
            return this.contentKey;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTargetLang() {
            return this.targetLang;
        }

        public final List<List<Long>> component3() {
            return this.coveredRangesMs;
        }

        public final List<AiSubtitleSegment> component4() {
            return this.segments;
        }

        public final PersistedAiSubtitleCache copy(String contentKey, String targetLang, List<? extends List<Long>> coveredRangesMs, List<AiSubtitleSegment> segments) {
            Intrinsics.checkNotNullParameter(contentKey, "contentKey");
            Intrinsics.checkNotNullParameter(targetLang, "targetLang");
            Intrinsics.checkNotNullParameter(coveredRangesMs, "coveredRangesMs");
            Intrinsics.checkNotNullParameter(segments, "segments");
            return new PersistedAiSubtitleCache(contentKey, targetLang, coveredRangesMs, segments);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PersistedAiSubtitleCache)) {
                return false;
            }
            PersistedAiSubtitleCache persistedAiSubtitleCache = (PersistedAiSubtitleCache) other;
            return Intrinsics.areEqual(this.contentKey, persistedAiSubtitleCache.contentKey) && Intrinsics.areEqual(this.targetLang, persistedAiSubtitleCache.targetLang) && Intrinsics.areEqual(this.coveredRangesMs, persistedAiSubtitleCache.coveredRangesMs) && Intrinsics.areEqual(this.segments, persistedAiSubtitleCache.segments);
        }

        public int hashCode() {
            return (((((this.contentKey.hashCode() * 31) + this.targetLang.hashCode()) * 31) + this.coveredRangesMs.hashCode()) * 31) + this.segments.hashCode();
        }

        public String toString() {
            return "PersistedAiSubtitleCache(contentKey=" + this.contentKey + ", targetLang=" + this.targetLang + ", coveredRangesMs=" + this.coveredRangesMs + ", segments=" + this.segments + ")";
        }

        /* JADX WARN: Multi-variable type inference failed */
        public PersistedAiSubtitleCache(String contentKey, String targetLang, List<? extends List<Long>> coveredRangesMs, List<AiSubtitleSegment> segments) {
            Intrinsics.checkNotNullParameter(contentKey, "contentKey");
            Intrinsics.checkNotNullParameter(targetLang, "targetLang");
            Intrinsics.checkNotNullParameter(coveredRangesMs, "coveredRangesMs");
            Intrinsics.checkNotNullParameter(segments, "segments");
            this.contentKey = contentKey;
            this.targetLang = targetLang;
            this.coveredRangesMs = coveredRangesMs;
            this.segments = segments;
        }

        public final String getContentKey() {
            return this.contentKey;
        }

        public final String getTargetLang() {
            return this.targetLang;
        }

        public final List<List<Long>> getCoveredRangesMs() {
            return this.coveredRangesMs;
        }

        public final List<AiSubtitleSegment> getSegments() {
            return this.segments;
        }
    }

    public final void addApiKeyListener(ApiKeyUpdatedListener listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        apiKeyListeners.add(listener);
    }

    public final void removeApiKeyListener(ApiKeyUpdatedListener listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        apiKeyListeners.remove(listener);
    }

    private final SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS_NAME, 0);
    }

    private final SecurePreferenceStore secureStore(Context context) {
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        return new SecurePreferenceStore(applicationContext, SECURE_PREFS_NAME, SECURE_KEY_ALIAS);
    }

    public final Provider getProvider(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        String string = prefs(context).getString(KEY_PROVIDER, null);
        if (string != null) {
            return Provider.INSTANCE.fromId(string);
        }
        String geminiApiKey = getGeminiApiKey(context);
        if (geminiApiKey != null && !StringsKt.isBlank(geminiApiKey)) {
            return Provider.GEMINI_API;
        }
        String groqApiKey = getGroqApiKey(context);
        if (groqApiKey != null && !StringsKt.isBlank(groqApiKey)) {
            return Provider.GROQ_WHISPER;
        }
        return Provider.FREE_OFFLINE_NO_KEY;
    }

    public final void setProvider(Context context, Provider provider) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(provider, "provider");
        prefs(context).edit().putString(KEY_PROVIDER, provider.getId()).apply();
    }

    public final GeminiModel getGeminiModel(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return GeminiModel.INSTANCE.fromId(prefs(context).getString(KEY_GEMINI_MODEL, null));
    }

    public final void setGeminiModel(Context context, GeminiModel model) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(model, "model");
        prefs(context).edit().putString(KEY_GEMINI_MODEL, model.getModelId()).apply();
    }

    public final String getSourceLanguage(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        String string = prefs(context).getString(KEY_SOURCE_LANG, "auto");
        return string == null ? "auto" : string;
    }

    public final void setSourceLanguage(Context context, String code) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(code, "code");
        SharedPreferences.Editor editorEdit = prefs(context).edit();
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = code.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        editorEdit.putString(KEY_SOURCE_LANG, lowerCase).apply();
    }

    public final String getTargetLanguage(Context context) {
        String code;
        Intrinsics.checkNotNullParameter(context, "context");
        Object obj = null;
        String string = prefs(context).getString(KEY_TARGET_LANG, null);
        String str = string;
        if (str != null && !StringsKt.isBlank(str)) {
            List<LanguageOption> list = TARGET_LANGUAGES;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    if (Intrinsics.areEqual(((LanguageOption) it.next()).getCode(), string)) {
                        return string;
                    }
                }
            }
        }
        String language = Locale.getDefault().getLanguage();
        Intrinsics.checkNotNullExpressionValue(language, "getLanguage(...)");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = language.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        for (Object obj2 : TARGET_LANGUAGES) {
            if (Intrinsics.areEqual(((LanguageOption) obj2).getCode(), lowerCase)) {
                obj = obj2;
                break;
            }
        }
        LanguageOption languageOption = (LanguageOption) obj;
        return (languageOption == null || (code = languageOption.getCode()) == null) ? "tr" : code;
    }

    public final void setTargetLanguage(Context context, String code) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(code, "code");
        SharedPreferences.Editor editorEdit = prefs(context).edit();
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = code.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        editorEdit.putString(KEY_TARGET_LANG, lowerCase).apply();
    }

    public final DisplayMode getDisplayMode(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return DisplayMode.INSTANCE.fromId(prefs(context).getString(KEY_DISPLAY_MODE, null));
    }

    public final void setDisplayMode(Context context, DisplayMode mode) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(mode, "mode");
        prefs(context).edit().putString(KEY_DISPLAY_MODE, mode.getId()).apply();
    }

    public final boolean isAutoStartVodEnabled(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return prefs(context).getBoolean(KEY_AUTO_START_VOD, false);
    }

    public final void setAutoStartVodEnabled(Context context, boolean enabled) {
        Intrinsics.checkNotNullParameter(context, "context");
        prefs(context).edit().putBoolean(KEY_AUTO_START_VOD, enabled).apply();
    }

    public final String getGeminiApiKey(Context context) {
        String string;
        Intrinsics.checkNotNullParameter(context, "context");
        String string2 = secureStore(context).getString(SECURE_KEY_GEMINI_API);
        if (string2 == null || (string = StringsKt.trim((CharSequence) string2).toString()) == null || string.length() <= 0) {
            return null;
        }
        return string;
    }

    public final void saveGeminiApiKey(Context context, String apiKey) {
        Intrinsics.checkNotNullParameter(context, "context");
        String string = apiKey != null ? StringsKt.trim((CharSequence) apiKey).toString() : null;
        if (string == null) {
            string = "";
        }
        SecurePreferenceStore securePreferenceStoreSecureStore = secureStore(context);
        if (string.length() == 0) {
            securePreferenceStoreSecureStore.remove(SECURE_KEY_GEMINI_API);
        } else {
            securePreferenceStoreSecureStore.putString(SECURE_KEY_GEMINI_API, string);
        }
        Iterator<T> it = apiKeyListeners.iterator();
        while (it.hasNext()) {
            ((ApiKeyUpdatedListener) it.next()).onApiKeyUpdated(Provider.GEMINI_API);
        }
    }

    public final String getGroqApiKey(Context context) {
        String string;
        Intrinsics.checkNotNullParameter(context, "context");
        String string2 = secureStore(context).getString(SECURE_KEY_GROQ_API);
        if (string2 == null || (string = StringsKt.trim((CharSequence) string2).toString()) == null || string.length() <= 0) {
            return null;
        }
        return string;
    }

    public final void saveGroqApiKey(Context context, String apiKey) {
        Intrinsics.checkNotNullParameter(context, "context");
        String string = apiKey != null ? StringsKt.trim((CharSequence) apiKey).toString() : null;
        if (string == null) {
            string = "";
        }
        SecurePreferenceStore securePreferenceStoreSecureStore = secureStore(context);
        if (string.length() == 0) {
            securePreferenceStoreSecureStore.remove(SECURE_KEY_GROQ_API);
        } else {
            securePreferenceStoreSecureStore.putString(SECURE_KEY_GROQ_API, string);
        }
        Iterator<T> it = apiKeyListeners.iterator();
        while (it.hasNext()) {
            ((ApiKeyUpdatedListener) it.next()).onApiKeyUpdated(Provider.GROQ_WHISPER);
        }
    }

    public final String maskApiKey(String key) {
        String string = key != null ? StringsKt.trim((CharSequence) key).toString() : null;
        if (string == null) {
            string = "";
        }
        if (string.length() == 0) {
            return "Girilmedi";
        }
        if (string.length() <= 10) {
            return "••••••••";
        }
        return StringsKt.take(string, 6) + "••••••" + StringsKt.takeLast(string, 4);
    }

    public final LanguageOption findTargetLanguageOption(String code) {
        Object next;
        Intrinsics.checkNotNullParameter(code, "code");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = code.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        Iterator<T> it = TARGET_LANGUAGES.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((LanguageOption) next).getCode(), lowerCase));
        LanguageOption languageOption = (LanguageOption) next;
        if (languageOption != null) {
            return languageOption;
        }
        Locale ROOT2 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
        String upperCase = lowerCase.toUpperCase(ROOT2);
        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        Locale ROOT3 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
        String upperCase2 = lowerCase.toUpperCase(ROOT3);
        Intrinsics.checkNotNullExpressionValue(upperCase2, "toUpperCase(...)");
        return new LanguageOption(lowerCase, "🌐", upperCase, upperCase2);
    }

    public final LanguageOption findSourceLanguageOption(String code) {
        Object next;
        Intrinsics.checkNotNullParameter(code, "code");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = code.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        Iterator<T> it = SOURCE_LANGUAGES.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((LanguageOption) next).getCode(), lowerCase));
        LanguageOption languageOption = (LanguageOption) next;
        if (languageOption != null) {
            return languageOption;
        }
        Locale ROOT2 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
        String upperCase = lowerCase.toUpperCase(ROOT2);
        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        Locale ROOT3 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
        String upperCase2 = lowerCase.toUpperCase(ROOT3);
        Intrinsics.checkNotNullExpressionValue(upperCase2, "toUpperCase(...)");
        return new LanguageOption(lowerCase, "🌐", upperCase, upperCase2);
    }

    public static /* synthetic */ String normalizeSpokenLanguageCode$default(AiSubtitleSettingsManager aiSubtitleSettingsManager, String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        return aiSubtitleSettingsManager.normalizeSpokenLanguageCode(str, str2);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:102:0x0191  */
    /* JADX WARN: Code duplicated, block: B:106:0x019c  */
    /* JADX WARN: Code duplicated, block: B:113:0x01af  */
    /* JADX WARN: Code duplicated, block: B:117:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:11:0x0034  */
    /* JADX WARN: Code duplicated, block: B:121:0x01c5  */
    /* JADX WARN: Code duplicated, block: B:125:0x01d0  */
    /* JADX WARN: Code duplicated, block: B:129:0x01db  */
    /* JADX WARN: Code duplicated, block: B:133:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:137:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:141:0x01f7  */
    /* JADX WARN: Code duplicated, block: B:145:0x0200  */
    /* JADX WARN: Code duplicated, block: B:149:0x0209  */
    /* JADX WARN: Code duplicated, block: B:153:0x0212  */
    /* JADX WARN: Code duplicated, block: B:160:0x0224  */
    /* JADX WARN: Code duplicated, block: B:161:0x0226  */
    /* JADX WARN: Code duplicated, block: B:94:0x0174  */
    /* JADX WARN: Code duplicated, block: B:98:0x0184  */
    public final String normalizeSpokenLanguageCode(String rawLang, String fallbackLabel) {
        String strSubstringBefore$default;
        String lowerCase;
        String string;
        String strSubstringBefore$default2;
        if (rawLang == null || (string = StringsKt.trim((CharSequence) rawLang).toString()) == null) {
            strSubstringBefore$default = null;
        } else {
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            String lowerCase2 = string.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            if (lowerCase2 == null || (strSubstringBefore$default2 = StringsKt.substringBefore$default(lowerCase2, '-', (String) null, 2, (Object) null)) == null) {
                strSubstringBefore$default = null;
            } else {
                strSubstringBefore$default = StringsKt.substringBefore$default(strSubstringBefore$default2, '_', (String) null, 2, (Object) null);
            }
        }
        if (strSubstringBefore$default == null) {
            strSubstringBefore$default = "";
        }
        String str = "pt";
        switch (strSubstringBefore$default.hashCode()) {
            case 3121:
                if (!strSubstringBefore$default.equals(TranslateLanguage.ARABIC)) {
                    str = null;
                } else {
                    str = TranslateLanguage.ARABIC;
                }
                break;
            case 3129:
                str = AppLanguageManager.LANGUAGE_AZERBAIJANI;
                if (!strSubstringBefore$default.equals(str)) {
                    str = null;
                }
                break;
            case 3201:
                if (!strSubstringBefore$default.equals("de")) {
                    str = null;
                } else {
                    str = "de";
                }
                break;
            case 3241:
                if (!strSubstringBefore$default.equals("en")) {
                    str = null;
                } else {
                    str = "en";
                }
                break;
            case 3246:
                if (!strSubstringBefore$default.equals("es")) {
                    str = null;
                } else {
                    str = "es";
                }
                break;
            case 3259:
                if (!strSubstringBefore$default.equals(TranslateLanguage.PERSIAN)) {
                    str = null;
                } else {
                    str = TranslateLanguage.PERSIAN;
                }
                break;
            case 3276:
                if (!strSubstringBefore$default.equals("fr")) {
                    str = null;
                } else {
                    str = "fr";
                }
                break;
            case 3329:
                if (!strSubstringBefore$default.equals(TranslateLanguage.HINDI)) {
                    str = null;
                } else {
                    str = TranslateLanguage.HINDI;
                }
                break;
            case 3371:
                if (!strSubstringBefore$default.equals("it")) {
                    str = null;
                } else {
                    str = "it";
                }
                break;
            case 3383:
                if (!strSubstringBefore$default.equals("ja")) {
                    str = null;
                } else {
                    str = "ja";
                }
                break;
            case 3428:
                if (!strSubstringBefore$default.equals(TranslateLanguage.KOREAN)) {
                    str = null;
                } else {
                    str = TranslateLanguage.KOREAN;
                }
                break;
            case 3518:
                if (!strSubstringBefore$default.equals("nl")) {
                    str = null;
                } else {
                    str = "nl";
                }
                break;
            case 3580:
                if (!strSubstringBefore$default.equals(TranslateLanguage.POLISH)) {
                    str = null;
                } else {
                    str = TranslateLanguage.POLISH;
                }
                break;
            case 3588:
                if (!strSubstringBefore$default.equals("pt")) {
                    str = null;
                }
                break;
            case 3651:
                if (!strSubstringBefore$default.equals("ru")) {
                    str = null;
                } else {
                    str = "ru";
                }
                break;
            case 3710:
                if (!strSubstringBefore$default.equals("tr")) {
                    str = null;
                } else {
                    str = "tr";
                }
                break;
            case 3734:
                if (!strSubstringBefore$default.equals(TranslateLanguage.UKRAINIAN)) {
                    str = null;
                } else {
                    str = TranslateLanguage.UKRAINIAN;
                }
                break;
            case 3886:
                if (!strSubstringBefore$default.equals(TranslateLanguage.CHINESE)) {
                    str = null;
                } else {
                    str = TranslateLanguage.CHINESE;
                }
                break;
            case 96848:
                if (!strSubstringBefore$default.equals("ara")) {
                    str = null;
                } else {
                    str = TranslateLanguage.ARABIC;
                }
                break;
            case 97100:
                if (!strSubstringBefore$default.equals("aze")) {
                    str = null;
                } else {
                    str = AppLanguageManager.LANGUAGE_AZERBAIJANI;
                }
                break;
            case 98468:
                if (!strSubstringBefore$default.equals("chi")) {
                    str = null;
                } else {
                    str = TranslateLanguage.CHINESE;
                }
                break;
            case 98628:
                if (!strSubstringBefore$default.equals("cmn")) {
                    str = null;
                } else {
                    str = TranslateLanguage.CHINESE;
                }
                break;
            case 99348:
                if (!strSubstringBefore$default.equals("deu")) {
                    str = null;
                } else {
                    str = "de";
                }
                break;
            case 99843:
                if (!strSubstringBefore$default.equals("dut")) {
                    str = null;
                } else {
                    str = "nl";
                }
                break;
            case 100574:
                if (!strSubstringBefore$default.equals("eng")) {
                    str = null;
                } else {
                    str = "en";
                }
                break;
            case 101144:
                if (!strSubstringBefore$default.equals("fas")) {
                    str = null;
                } else {
                    str = TranslateLanguage.PERSIAN;
                }
                break;
            case 101653:
                if (!strSubstringBefore$default.equals("fra")) {
                    str = null;
                } else {
                    str = "fr";
                }
                break;
            case 101657:
                if (!strSubstringBefore$default.equals("fre")) {
                    str = null;
                } else {
                    str = "fr";
                }
                break;
            case 102228:
                if (!strSubstringBefore$default.equals("ger")) {
                    str = null;
                } else {
                    str = "de";
                }
                break;
            case 103309:
                if (!strSubstringBefore$default.equals("hin")) {
                    str = null;
                } else {
                    str = TranslateLanguage.HINDI;
                }
                break;
            case 104598:
                if (!strSubstringBefore$default.equals("ita")) {
                    str = null;
                } else {
                    str = "it";
                }
                break;
            case 105448:
                if (!strSubstringBefore$default.equals("jpn")) {
                    str = null;
                } else {
                    str = "ja";
                }
                break;
            case 106382:
                if (!strSubstringBefore$default.equals("kor")) {
                    str = null;
                } else {
                    str = TranslateLanguage.KOREAN;
                }
                break;
            case 109158:
                if (!strSubstringBefore$default.equals("nld")) {
                    str = null;
                } else {
                    str = "nl";
                }
                break;
            case 110877:
                if (!strSubstringBefore$default.equals("per")) {
                    str = null;
                } else {
                    str = TranslateLanguage.PERSIAN;
                }
                break;
            case 111181:
                if (!strSubstringBefore$default.equals("pol")) {
                    str = null;
                } else {
                    str = TranslateLanguage.POLISH;
                }
                break;
            case 111187:
                if (!strSubstringBefore$default.equals("por")) {
                    str = null;
                }
                break;
            case 113296:
                if (!strSubstringBefore$default.equals("rus")) {
                    str = null;
                } else {
                    str = "ru";
                }
                break;
            case 114084:
                if (!strSubstringBefore$default.equals("spa")) {
                    str = null;
                } else {
                    str = "es";
                }
                break;
            case 115217:
                if (!strSubstringBefore$default.equals("tur")) {
                    str = null;
                } else {
                    str = "tr";
                }
                break;
            case 115868:
                if (!strSubstringBefore$default.equals("ukr")) {
                    str = null;
                } else {
                    str = TranslateLanguage.UKRAINIAN;
                }
                break;
            case 120577:
                if (!strSubstringBefore$default.equals("zho")) {
                    str = null;
                } else {
                    str = TranslateLanguage.CHINESE;
                }
                break;
            default:
                str = null;
                break;
        }
        if (str != null) {
            return str;
        }
        if (fallbackLabel != null) {
            Locale ROOT2 = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
            lowerCase = fallbackLabel.toLowerCase(ROOT2);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        String str2 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "english", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ingiliz", false, 2, (Object) null)) {
            return "en";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "deutsch", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "german", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "alman", false, 2, (Object) null)) {
            return "de";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "fran", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "french", false, 2, (Object) null)) {
            return "fr";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "espa", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "spanish", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ispanyol", false, 2, (Object) null)) {
            return "es";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "türk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "turkish", false, 2, (Object) null)) {
            return "tr";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "рус", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "russian", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "rusça", false, 2, (Object) null)) {
            return "ru";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "ital", false, 2, (Object) null)) {
            return "it";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "arab", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "arap", false, 2, (Object) null)) {
            return TranslateLanguage.ARABIC;
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0072  */
    /* JADX WARN: Code duplicated, block: B:25:0x007b  */
    public final SubtitleParserHelper.TimedCue buildTimedCue(AiSubtitleSegment segment, DisplayMode displayMode) {
        String str;
        String str2;
        String str3;
        Intrinsics.checkNotNullParameter(segment, "segment");
        Intrinsics.checkNotNullParameter(displayMode, "displayMode");
        String string = StringsKt.trim((CharSequence) segment.getOriginalText()).toString();
        String string2 = StringsKt.trim((CharSequence) segment.getTranslatedText()).toString();
        String str4 = string;
        if (str4.length() == 0 && string2.length() == 0) {
            return null;
        }
        long jCoerceAtLeast = RangesKt.coerceAtLeast(segment.getEndMs(), segment.getStartMs() + 600);
        int i = WhenMappings.$EnumSwitchMapping$0[displayMode.ordinal()];
        if (i == 1) {
            String str5 = string2;
            if (str4.length() != 0) {
                str5 = str4;
            }
            str = str5;
        } else if (i == 2) {
            String str6 = string2;
            String str7 = string;
            if (str6.length() != 0) {
                str7 = str6;
            }
            str = str7;
        } else {
            if (i != 3) {
                throw new NoWhenBranchMatchedException();
            }
            if (str4.length() == 0) {
                str2 = string2;
                str3 = string;
                if (str2.length() != 0) {
                    str3 = str2;
                }
                str = str3;
            } else {
                String str8 = string2;
                if (str8.length() == 0 || StringsKt.equals(string, string2, true)) {
                    str2 = string2;
                    str3 = string;
                    if (str2.length() != 0) {
                        str3 = str2;
                    }
                    str = str3;
                } else {
                    SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
                    spannableStringBuilder.append((CharSequence) str4);
                    int length = spannableStringBuilder.length();
                    spannableStringBuilder.setSpan(new RelativeSizeSpan(0.82f), 0, length, 33);
                    spannableStringBuilder.setSpan(new ForegroundColorSpan(Color.parseColor("#CBD5E1")), 0, length, 33);
                    spannableStringBuilder.append((CharSequence) "\n");
                    spannableStringBuilder.append((CharSequence) str8);
                    str = spannableStringBuilder;
                }
            }
        }
        Cue cueBuild = new Cue.Builder().setText(str).build();
        Intrinsics.checkNotNullExpressionValue(cueBuild, "build(...)");
        return new SubtitleParserHelper.TimedCue(RangesKt.coerceAtLeast(segment.getStartMs(), 0L), jCoerceAtLeast, cueBuild);
    }

    private final File buildCacheFile(Context context, String contentKey, String targetLang) throws NoSuchAlgorithmException {
        File file = new File(context.getApplicationContext().getCacheDir(), "ai_subtitles");
        if (!file.exists()) {
            file.mkdirs();
        }
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        byte[] bytes = (contentKey + "|" + targetLang).getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        byte[] bArrDigest = messageDigest.digest(bytes);
        Intrinsics.checkNotNullExpressionValue(bArrDigest, "digest(...)");
        String strJoinToString$default = CollectionsKt.joinToString$default(ArraysKt.take(bArrDigest, 12), "", null, null, 0, null, new Function1() { // from class: com.gunes.tv.AiSubtitleSettingsManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AiSubtitleSettingsManager.buildCacheFile$lambda$0(((Byte) obj).byteValue());
            }
        }, 30, null);
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = targetLang.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return new File(file, "aisub_" + strJoinToString$default + "_" + lowerCase + ".json");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence buildCacheFile$lambda$0(byte b) {
        String str = String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    public final PersistedAiSubtitleCache loadCachedSubtitles(Context context, String contentKey, String targetLang) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(contentKey, "contentKey");
        Intrinsics.checkNotNullParameter(targetLang, "targetLang");
        try {
            Result.Companion companion = Result.INSTANCE;
            AiSubtitleSettingsManager aiSubtitleSettingsManager = this;
            File fileBuildCacheFile = buildCacheFile(context, contentKey, targetLang);
            if (fileBuildCacheFile.exists() && fileBuildCacheFile.length() != 0) {
                objM11376constructorimpl = Result.m11376constructorimpl((PersistedAiSubtitleCache) gson.fromJson(FilesKt.readText(fileBuildCacheFile, Charsets.UTF_8), new TypeToken<PersistedAiSubtitleCache>() { // from class: com.gunes.tv.AiSubtitleSettingsManager$loadCachedSubtitles$1$1
                }.getType()));
                return (PersistedAiSubtitleCache) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
            }
            return null;
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    public final void saveCachedSubtitles(Context context, String contentKey, String targetLang, List<LongRange> coveredRangesMs, List<AiSubtitleSegment> segments) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(contentKey, "contentKey");
        Intrinsics.checkNotNullParameter(targetLang, "targetLang");
        Intrinsics.checkNotNullParameter(coveredRangesMs, "coveredRangesMs");
        Intrinsics.checkNotNullParameter(segments, "segments");
        if (segments.isEmpty() && coveredRangesMs.isEmpty()) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            AiSubtitleSettingsManager aiSubtitleSettingsManager = this;
            File fileBuildCacheFile = buildCacheFile(context, contentKey, targetLang);
            List<LongRange> list = coveredRangesMs;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            for (LongRange longRange : list) {
                arrayList.add(CollectionsKt.listOf((Object[]) new Long[]{Long.valueOf(longRange.getFirst()), Long.valueOf(longRange.getLast())}));
            }
            String json = gson.toJson(new PersistedAiSubtitleCache(contentKey, targetLang, arrayList, segments));
            Intrinsics.checkNotNullExpressionValue(json, "toJson(...)");
            FilesKt.writeText(fileBuildCacheFile, json, Charsets.UTF_8);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    public final void clearCacheForContent(Context context, String contentKey, String targetLang) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(contentKey, "contentKey");
        Intrinsics.checkNotNullParameter(targetLang, "targetLang");
        try {
            Result.Companion companion = Result.INSTANCE;
            AiSubtitleSettingsManager aiSubtitleSettingsManager = this;
            File fileBuildCacheFile = buildCacheFile(context, contentKey, targetLang);
            if (fileBuildCacheFile.exists()) {
                fileBuildCacheFile.delete();
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }
}
