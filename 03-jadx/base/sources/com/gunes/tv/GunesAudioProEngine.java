package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.media3.common.audio.AudioProcessor;
import androidx.media3.common.audio.BaseAudioProcessor;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.cast.MediaTrack;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Iterator;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.collections.ArraysKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: GunesAudioProEngine.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000x\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u0007\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0015\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000b\bÇ\u0002\u0018\u00002\u00020\u0001:\u0007XYZ[\\]^B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u00104\u001a\u00020 J\u0006\u00105\u001a\u000206J\u001a\u00107\u001a\u0004\u0018\u00010\u00072\u0006\u00108\u001a\u0002092\b\u0010:\u001a\u0004\u0018\u00010\u0005J\"\u0010;\u001a\u00020<2\u0006\u00108\u001a\u0002092\b\u0010:\u001a\u0004\u0018\u00010\u00052\b\u0010=\u001a\u0004\u0018\u00010\u0007J1\u0010>\u001a\u00020\u00072\u0006\u0010?\u001a\u00020 2\u0006\u0010@\u001a\u00020 2\b\u0010A\u001a\u0004\u0018\u00010\u00052\b\u0010B\u001a\u0004\u0018\u00010\u0005H\u0000¢\u0006\u0002\bCJG\u0010D\u001a\u00020\u00172\u0006\u0010=\u001a\u00020\u00072\b\b\u0002\u0010E\u001a\u00020%2\b\b\u0002\u0010F\u001a\u00020%2\b\b\u0002\u0010G\u001a\u00020%2\b\b\u0002\u0010H\u001a\u00020%2\b\b\u0002\u0010I\u001a\u00020%H\u0000¢\u0006\u0002\bJJ\u001d\u0010K\u001a\u00020\u00172\u0006\u0010L\u001a\u00020\u00172\u0006\u0010M\u001a\u00020\rH\u0000¢\u0006\u0002\bNJF\u0010O\u001a\u00020<2\u0006\u00108\u001a\u0002092\b\b\u0002\u0010?\u001a\u00020 2\b\b\u0002\u0010@\u001a\u00020 2\n\b\u0002\u0010:\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010A\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010B\u001a\u0004\u0018\u00010\u0005J\u001e\u0010P\u001a\u00020<2\u0006\u00108\u001a\u0002092\u0006\u0010Q\u001a\u00020R2\u0006\u0010@\u001a\u00020 J\u000e\u0010S\u001a\u00020T2\u0006\u00108\u001a\u000209J\u0015\u0010U\u001a\u00020+2\u0006\u0010V\u001a\u00020+H\u0000¢\u0006\u0002\bWR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u001e\u0010\b\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u0007@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u001e\u0010\u000b\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u0007@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u001e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\r@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u001c\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0013\u0010\u0014\"\u0004\b\u0015\u0010\u0016R\u001e\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0006\u001a\u00020\u0017@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u001e\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\u0006\u001a\u00020\u001b@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001eR\u001a\u0010\u001f\u001a\u00020 X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b!\u0010\"\"\u0004\b#\u0010$R\u001e\u0010&\u001a\u00020%2\u0006\u0010\u0006\u001a\u00020%@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b'\u0010(R\u001e\u0010)\u001a\u00020%2\u0006\u0010\u0006\u001a\u00020%@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b*\u0010(R\u001e\u0010,\u001a\u00020+2\u0006\u0010\u0006\u001a\u00020+@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b-\u0010.R\u000e\u0010/\u001a\u00020 X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020 X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006_"}, d2 = {"Lcom/gunes/tv/GunesAudioProEngine;", "", "<init>", "()V", "PREFS_CHANNEL_AUDIO", "", "value", "Lcom/gunes/tv/GunesAudioProEngine$Preset;", "selectedPreset", "getSelectedPreset", "()Lcom/gunes/tv/GunesAudioProEngine$Preset;", "resolvedEffectivePreset", "getResolvedEffectivePreset", "Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;", "activeBoosters", "getActiveBoosters", "()Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;", "livePcmTapListener", "Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;", "getLivePcmTapListener", "()Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;", "setLivePcmTapListener", "(Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;)V", "Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;", "activeParams", "getActiveParams", "()Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;", "", "paramsGeneration", "getParamsGeneration", "()J", "compareRawBypassActive", "", "getCompareRawBypassActive", "()Z", "setCompareRawBypassActive", "(Z)V", "", "activeSampleRateHz", "getActiveSampleRateHz", "()I", "activeChannelCount", "getActiveChannelCount", "", "currentCompressionDb", "getCurrentCompressionDb", "()F", "lastIsLive", "lastIsRadio", "lastChannelId", "lastTitleHint", "lastCategoryHint", "isProcessingActive", "createRealtimeDspProcessor", "Landroidx/media3/common/audio/AudioProcessor;", "getChannelPinnedPreset", "ctx", "Landroid/content/Context;", "channelId", "setChannelPinnedPreset", "", "preset", "classifyAutoAudioPreset", "isLive", "isRadio", TvContractCompat.ProgramColumns.COLUMN_TITLE, "category", "classifyAutoAudioPreset$app_release", "paramsForPreset", "customBassPct", "customTreblePct", "customVocalPct", "customSurroundPct", "customNightPct", "paramsForPreset$app_release", "combineWithBoosters", TtmlNode.RUBY_BASE, "boosters", "combineWithBoosters$app_release", "syncAndApply", "onChannelSwitchedZeroOverhead", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "snapshotTelemetry", "Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;", "softLimitSample", "x", "softLimitSample$app_release", "Preset", "AudioDspParams", "ExtraAudioBoosters", "AudioTelemetry", "LivePcmTapListener", "BiquadCoeffs", "RealtimeStudioAudioProcessor", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class GunesAudioProEngine {
    public static final int $stable;
    public static final GunesAudioProEngine INSTANCE;
    private static final String PREFS_CHANNEL_AUDIO = "gunes_audio_channel_memory";
    private static volatile ExtraAudioBoosters activeBoosters;
    private static volatile int activeChannelCount;
    private static volatile AudioDspParams activeParams;
    private static volatile int activeSampleRateHz;
    private static volatile boolean compareRawBypassActive;
    private static volatile float currentCompressionDb;
    private static volatile String lastCategoryHint;
    private static volatile String lastChannelId;
    private static volatile boolean lastIsLive;
    private static volatile boolean lastIsRadio;
    private static volatile String lastTitleHint;
    private static volatile LivePcmTapListener livePcmTapListener;
    private static volatile long paramsGeneration;
    private static volatile Preset resolvedEffectivePreset;
    private static volatile Preset selectedPreset;

    /* JADX INFO: compiled from: GunesAudioProEngine.kt */
    @Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\b\n\u0000\bf\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H&¨\u0006\bÀ\u0006\u0003"}, d2 = {"Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;", "", "onRawPcmFrame", "", "monoSample", "", "sampleRateHz", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public interface LivePcmTapListener {
        void onRawPcmFrame(float monoSample, int sampleRateHz);
    }

    /* JADX INFO: compiled from: GunesAudioProEngine.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[Preset.values().length];
            try {
                iArr[Preset.OFF.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[Preset.AUTO_AI.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[Preset.DIALOGUE_CRYSTAL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[Preset.NIGHT_CINEMA.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[Preset.CINEMA_3D_FX.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[Preset.MUSIC_INSTRUMENT_HIFI.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr[Preset.VOCAL_STAGE.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr[Preset.STADIUM_ARENA.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr[Preset.CUSTOM_MIXER.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    private GunesAudioProEngine() {
    }

    /* JADX INFO: compiled from: GunesAudioProEngine.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0015\b\u0086\u0081\u0002\u0018\u0000 \u00172\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0017B)\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\nj\u0002\b\u000ej\u0002\b\u000fj\u0002\b\u0010j\u0002\b\u0011j\u0002\b\u0012j\u0002\b\u0013j\u0002\b\u0014j\u0002\b\u0015j\u0002\b\u0016¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/GunesAudioProEngine$Preset;", "", "id", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "shortChip", MediaTrack.ROLE_SUBTITLE, "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getTitle", "getShortChip", "getSubtitle", "OFF", "AUTO_AI", "DIALOGUE_CRYSTAL", "NIGHT_CINEMA", "CINEMA_3D_FX", "MUSIC_INSTRUMENT_HIFI", "VOCAL_STAGE", "STADIUM_ARENA", "CUSTOM_MIXER", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum Preset {
        OFF("off", "Kapalı (Orijinal Ses)", "⚪ Kapalı", "İşlenmemiş ham yayın sesi"),
        AUTO_AI("auto_ai", "Akıllı Otomatik (AI Ses)", "🤖 AI Ses", "Film, Maç, Haber ve Müzik/Radyo içeriğine göre otomatik seçer"),
        DIALOGUE_CRYSTAL("dialogue_crystal", "Kristal Konuşma & Spiker", "🗣️ Net Konuşma", "İnsan sesini öne çıkarır, uğultu ve arka plan karmaşasını temizler"),
        NIGHT_CINEMA("night_cinema", "Gece Modu (Patlama Dengeleyici)", "🌙 Gece Modu", "Patlama ve ani gürültüleri bastırır, fısıltı konuşmaları netleştirir"),
        CINEMA_3D_FX("cinema_3d_fx", "Sinema 3B & Efekt Güçlendirici", "💥 Sinema 3B Efekt", "Çevresel efektleri genişletir, tok bas ve sinema salonu ambiyansı katar"),
        MUSIC_INSTRUMENT_HIFI("music_hifi", "Müzik & Enstrüman Hi-Fi", "🎻 Müzik & Enstrüman", "Berrak enstrüman ayrımı, dolgun bas ve ipeksi tiz dengesi"),
        VOCAL_STAGE("vocal_stage", "Vokal & Akustik Sahne", "🎤 Vokal Güçlü", "Solist sesini parlatır, sıcak akustik sahne derinliği verir"),
        STADIUM_ARENA("stadium_arena", "Stadyum & Tribün Atmosferi", "🏟️ Stadyum", "Spiker sesini net tutarken tribün coşkusunu 3B genişletir"),
        CUSTOM_MIXER("custom_mixer", "Özel Ekolayzır & Ambians", "🎛️ Özel Mikser", "Kendi Bas, Tiz, Vokal, 3B Efekt ve Gece Dengeleyici ayarınız");

        private final String id;
        private final String shortChip;
        private final String subtitle;
        private final String title;
        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
        public static final Companion INSTANCE = new Companion(null);

        public static EnumEntries<Preset> getEntries() {
            return $ENTRIES;
        }

        Preset(String str, String str2, String str3, String str4) {
            this.id = str;
            this.title = str2;
            this.shortChip = str3;
            this.subtitle = str4;
        }

        public final String getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getShortChip() {
            return this.shortChip;
        }

        public final String getSubtitle() {
            return this.subtitle;
        }

        /* JADX INFO: compiled from: GunesAudioProEngine.kt */
        @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/GunesAudioProEngine$Preset$Companion;", "", "<init>", "()V", "fromId", "Lcom/gunes/tv/GunesAudioProEngine$Preset;", "id", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class Companion {
            public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
                this();
            }

            private Companion() {
            }

            public final Preset fromId(String id) {
                Preset next;
                Iterator<Preset> it = Preset.getEntries().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!Intrinsics.areEqual(next.getId(), id));
                Preset preset = next;
                return preset == null ? Preset.OFF : preset;
            }
        }
    }

    /* JADX INFO: compiled from: GunesAudioProEngine.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\b\"\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001BW\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u0012\u0006\u0010\f\u001a\u00020\u0003¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0003HÆ\u0003J\t\u0010!\u001a\u00020\u0003HÆ\u0003J\t\u0010\"\u001a\u00020\u0003HÆ\u0003J\t\u0010#\u001a\u00020\u0003HÆ\u0003Jm\u0010$\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\b\b\u0002\u0010\n\u001a\u00020\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00032\b\b\u0002\u0010\f\u001a\u00020\u0003HÆ\u0001J\u0013\u0010%\u001a\u00020&2\b\u0010'\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010(\u001a\u00020)HÖ\u0001J\t\u0010*\u001a\u00020+HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0010R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0010R\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0010R\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R\u0011\u0010\u000b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0010R\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0010¨\u0006,"}, d2 = {"Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;", "", "bassDb", "", "antiMudCutDb", "vocalPresenceDb", "trebleAirDb", "subRumbleCut", "centerVocalFocus", "surroundWidth", "roomAmbience", "nightLeveler", "makeupGain", "<init>", "(FFFFFFFFFF)V", "getBassDb", "()F", "getAntiMudCutDb", "getVocalPresenceDb", "getTrebleAirDb", "getSubRumbleCut", "getCenterVocalFocus", "getSurroundWidth", "getRoomAmbience", "getNightLeveler", "getMakeupGain", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class AudioDspParams {
        public static final int $stable = 0;
        private final float antiMudCutDb;
        private final float bassDb;
        private final float centerVocalFocus;
        private final float makeupGain;
        private final float nightLeveler;
        private final float roomAmbience;
        private final float subRumbleCut;
        private final float surroundWidth;
        private final float trebleAirDb;
        private final float vocalPresenceDb;

        public static /* synthetic */ AudioDspParams copy$default(AudioDspParams audioDspParams, float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8, float f9, float f10, int i, Object obj) {
            if ((i & 1) != 0) {
                f = audioDspParams.bassDb;
            }
            if ((i & 2) != 0) {
                f2 = audioDspParams.antiMudCutDb;
            }
            if ((i & 4) != 0) {
                f3 = audioDspParams.vocalPresenceDb;
            }
            if ((i & 8) != 0) {
                f4 = audioDspParams.trebleAirDb;
            }
            if ((i & 16) != 0) {
                f5 = audioDspParams.subRumbleCut;
            }
            if ((i & 32) != 0) {
                f6 = audioDspParams.centerVocalFocus;
            }
            if ((i & 64) != 0) {
                f7 = audioDspParams.surroundWidth;
            }
            if ((i & 128) != 0) {
                f8 = audioDspParams.roomAmbience;
            }
            if ((i & 256) != 0) {
                f9 = audioDspParams.nightLeveler;
            }
            if ((i & 512) != 0) {
                f10 = audioDspParams.makeupGain;
            }
            float f11 = f9;
            float f12 = f10;
            float f13 = f7;
            float f14 = f8;
            float f15 = f5;
            float f16 = f6;
            return audioDspParams.copy(f, f2, f3, f4, f15, f16, f13, f14, f11, f12);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final float getBassDb() {
            return this.bassDb;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final float getMakeupGain() {
            return this.makeupGain;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final float getAntiMudCutDb() {
            return this.antiMudCutDb;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final float getVocalPresenceDb() {
            return this.vocalPresenceDb;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final float getTrebleAirDb() {
            return this.trebleAirDb;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final float getSubRumbleCut() {
            return this.subRumbleCut;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final float getCenterVocalFocus() {
            return this.centerVocalFocus;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final float getSurroundWidth() {
            return this.surroundWidth;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final float getRoomAmbience() {
            return this.roomAmbience;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final float getNightLeveler() {
            return this.nightLeveler;
        }

        public final AudioDspParams copy(float bassDb, float antiMudCutDb, float vocalPresenceDb, float trebleAirDb, float subRumbleCut, float centerVocalFocus, float surroundWidth, float roomAmbience, float nightLeveler, float makeupGain) {
            return new AudioDspParams(bassDb, antiMudCutDb, vocalPresenceDb, trebleAirDb, subRumbleCut, centerVocalFocus, surroundWidth, roomAmbience, nightLeveler, makeupGain);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof AudioDspParams)) {
                return false;
            }
            AudioDspParams audioDspParams = (AudioDspParams) other;
            return Float.compare(this.bassDb, audioDspParams.bassDb) == 0 && Float.compare(this.antiMudCutDb, audioDspParams.antiMudCutDb) == 0 && Float.compare(this.vocalPresenceDb, audioDspParams.vocalPresenceDb) == 0 && Float.compare(this.trebleAirDb, audioDspParams.trebleAirDb) == 0 && Float.compare(this.subRumbleCut, audioDspParams.subRumbleCut) == 0 && Float.compare(this.centerVocalFocus, audioDspParams.centerVocalFocus) == 0 && Float.compare(this.surroundWidth, audioDspParams.surroundWidth) == 0 && Float.compare(this.roomAmbience, audioDspParams.roomAmbience) == 0 && Float.compare(this.nightLeveler, audioDspParams.nightLeveler) == 0 && Float.compare(this.makeupGain, audioDspParams.makeupGain) == 0;
        }

        public int hashCode() {
            return (((((((((((((((((Float.hashCode(this.bassDb) * 31) + Float.hashCode(this.antiMudCutDb)) * 31) + Float.hashCode(this.vocalPresenceDb)) * 31) + Float.hashCode(this.trebleAirDb)) * 31) + Float.hashCode(this.subRumbleCut)) * 31) + Float.hashCode(this.centerVocalFocus)) * 31) + Float.hashCode(this.surroundWidth)) * 31) + Float.hashCode(this.roomAmbience)) * 31) + Float.hashCode(this.nightLeveler)) * 31) + Float.hashCode(this.makeupGain);
        }

        public String toString() {
            return "AudioDspParams(bassDb=" + this.bassDb + ", antiMudCutDb=" + this.antiMudCutDb + ", vocalPresenceDb=" + this.vocalPresenceDb + ", trebleAirDb=" + this.trebleAirDb + ", subRumbleCut=" + this.subRumbleCut + ", centerVocalFocus=" + this.centerVocalFocus + ", surroundWidth=" + this.surroundWidth + ", roomAmbience=" + this.roomAmbience + ", nightLeveler=" + this.nightLeveler + ", makeupGain=" + this.makeupGain + ")";
        }

        public AudioDspParams(float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8, float f9, float f10) {
            this.bassDb = f;
            this.antiMudCutDb = f2;
            this.vocalPresenceDb = f3;
            this.trebleAirDb = f4;
            this.subRumbleCut = f5;
            this.centerVocalFocus = f6;
            this.surroundWidth = f7;
            this.roomAmbience = f8;
            this.nightLeveler = f9;
            this.makeupGain = f10;
        }

        public final float getBassDb() {
            return this.bassDb;
        }

        public final float getAntiMudCutDb() {
            return this.antiMudCutDb;
        }

        public final float getVocalPresenceDb() {
            return this.vocalPresenceDb;
        }

        public final float getTrebleAirDb() {
            return this.trebleAirDb;
        }

        public final float getSubRumbleCut() {
            return this.subRumbleCut;
        }

        public final float getCenterVocalFocus() {
            return this.centerVocalFocus;
        }

        public final float getSurroundWidth() {
            return this.surroundWidth;
        }

        public final float getRoomAmbience() {
            return this.roomAmbience;
        }

        public final float getNightLeveler() {
            return this.nightLeveler;
        }

        public final float getMakeupGain() {
            return this.makeupGain;
        }
    }

    /* JADX INFO: compiled from: GunesAudioProEngine.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000b\n\u0002\u0010\b\n\u0002\b\u000b\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B/\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J1\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00032\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u000fHÖ\u0001J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\nR\u0011\u0010\u000e\u001a\u00020\u000f8F¢\u0006\u0006\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;", "", "dialoguePlus", "", "nightExplosionGuard", "surround3dPlus", "deepBassPlus", "<init>", "(ZZZZ)V", "getDialoguePlus", "()Z", "getNightExplosionGuard", "getSurround3dPlus", "getDeepBassPlus", "activeCount", "", "getActiveCount", "()I", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ExtraAudioBoosters {
        public static final int $stable = 0;
        private final boolean deepBassPlus;
        private final boolean dialoguePlus;
        private final boolean nightExplosionGuard;
        private final boolean surround3dPlus;

        public ExtraAudioBoosters() {
            this(false, false, false, false, 15, null);
        }

        public static /* synthetic */ ExtraAudioBoosters copy$default(ExtraAudioBoosters extraAudioBoosters, boolean z, boolean z2, boolean z3, boolean z4, int i, Object obj) {
            if ((i & 1) != 0) {
                z = extraAudioBoosters.dialoguePlus;
            }
            if ((i & 2) != 0) {
                z2 = extraAudioBoosters.nightExplosionGuard;
            }
            if ((i & 4) != 0) {
                z3 = extraAudioBoosters.surround3dPlus;
            }
            if ((i & 8) != 0) {
                z4 = extraAudioBoosters.deepBassPlus;
            }
            return extraAudioBoosters.copy(z, z2, z3, z4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final boolean getDialoguePlus() {
            return this.dialoguePlus;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final boolean getNightExplosionGuard() {
            return this.nightExplosionGuard;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final boolean getSurround3dPlus() {
            return this.surround3dPlus;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final boolean getDeepBassPlus() {
            return this.deepBassPlus;
        }

        public final ExtraAudioBoosters copy(boolean dialoguePlus, boolean nightExplosionGuard, boolean surround3dPlus, boolean deepBassPlus) {
            return new ExtraAudioBoosters(dialoguePlus, nightExplosionGuard, surround3dPlus, deepBassPlus);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ExtraAudioBoosters)) {
                return false;
            }
            ExtraAudioBoosters extraAudioBoosters = (ExtraAudioBoosters) other;
            return this.dialoguePlus == extraAudioBoosters.dialoguePlus && this.nightExplosionGuard == extraAudioBoosters.nightExplosionGuard && this.surround3dPlus == extraAudioBoosters.surround3dPlus && this.deepBassPlus == extraAudioBoosters.deepBassPlus;
        }

        public int hashCode() {
            return (((((Boolean.hashCode(this.dialoguePlus) * 31) + Boolean.hashCode(this.nightExplosionGuard)) * 31) + Boolean.hashCode(this.surround3dPlus)) * 31) + Boolean.hashCode(this.deepBassPlus);
        }

        public String toString() {
            return "ExtraAudioBoosters(dialoguePlus=" + this.dialoguePlus + ", nightExplosionGuard=" + this.nightExplosionGuard + ", surround3dPlus=" + this.surround3dPlus + ", deepBassPlus=" + this.deepBassPlus + ")";
        }

        public ExtraAudioBoosters(boolean z, boolean z2, boolean z3, boolean z4) {
            this.dialoguePlus = z;
            this.nightExplosionGuard = z2;
            this.surround3dPlus = z3;
            this.deepBassPlus = z4;
        }

        public /* synthetic */ ExtraAudioBoosters(boolean z, boolean z2, boolean z3, boolean z4, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? false : z, (i & 2) != 0 ? false : z2, (i & 4) != 0 ? false : z3, (i & 8) != 0 ? false : z4);
        }

        public final boolean getDialoguePlus() {
            return this.dialoguePlus;
        }

        public final boolean getNightExplosionGuard() {
            return this.nightExplosionGuard;
        }

        public final boolean getSurround3dPlus() {
            return this.surround3dPlus;
        }

        public final boolean getDeepBassPlus() {
            return this.deepBassPlus;
        }

        public final int getActiveCount() {
            return (this.dialoguePlus ? 1 : 0) + (this.nightExplosionGuard ? 1 : 0) + (this.surround3dPlus ? 1 : 0) + (this.deepBassPlus ? 1 : 0);
        }
    }

    /* JADX INFO: compiled from: GunesAudioProEngine.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u001d\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001BG\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0006\u0010\t\u001a\u00020\b\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\u0006\u0010\f\u001a\u00020\r\u0012\u0006\u0010\u000e\u001a\u00020\r¢\u0006\u0004\b\u000f\u0010\u0010J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0006HÆ\u0003J\t\u0010!\u001a\u00020\bHÆ\u0003J\t\u0010\"\u001a\u00020\bHÆ\u0003J\t\u0010#\u001a\u00020\u000bHÆ\u0003J\t\u0010$\u001a\u00020\rHÆ\u0003J\t\u0010%\u001a\u00020\rHÆ\u0003JY\u0010&\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\b2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u000e\u001a\u00020\rHÆ\u0001J\u0013\u0010'\u001a\u00020\r2\b\u0010(\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010)\u001a\u00020\bHÖ\u0001J\t\u0010*\u001a\u00020+HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0011\u0010\t\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0017R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u0011\u0010\f\u001a\u00020\r¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0011\u0010\u000e\u001a\u00020\r¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001c¨\u0006,"}, d2 = {"Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;", "", "selectedPreset", "Lcom/gunes/tv/GunesAudioProEngine$Preset;", "resolvedPreset", "boosters", "Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;", "sampleRateHz", "", "channelCount", "liveGainReductionDb", "", "hasChannelPin", "", "abCompareRawHold", "<init>", "(Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;IIFZZ)V", "getSelectedPreset", "()Lcom/gunes/tv/GunesAudioProEngine$Preset;", "getResolvedPreset", "getBoosters", "()Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;", "getSampleRateHz", "()I", "getChannelCount", "getLiveGainReductionDb", "()F", "getHasChannelPin", "()Z", "getAbCompareRawHold", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class AudioTelemetry {
        public static final int $stable = 0;
        private final boolean abCompareRawHold;
        private final ExtraAudioBoosters boosters;
        private final int channelCount;
        private final boolean hasChannelPin;
        private final float liveGainReductionDb;
        private final Preset resolvedPreset;
        private final int sampleRateHz;
        private final Preset selectedPreset;

        public static /* synthetic */ AudioTelemetry copy$default(AudioTelemetry audioTelemetry, Preset preset, Preset preset2, ExtraAudioBoosters extraAudioBoosters, int i, int i2, float f, boolean z, boolean z2, int i3, Object obj) {
            if ((i3 & 1) != 0) {
                preset = audioTelemetry.selectedPreset;
            }
            if ((i3 & 2) != 0) {
                preset2 = audioTelemetry.resolvedPreset;
            }
            if ((i3 & 4) != 0) {
                extraAudioBoosters = audioTelemetry.boosters;
            }
            if ((i3 & 8) != 0) {
                i = audioTelemetry.sampleRateHz;
            }
            if ((i3 & 16) != 0) {
                i2 = audioTelemetry.channelCount;
            }
            if ((i3 & 32) != 0) {
                f = audioTelemetry.liveGainReductionDb;
            }
            if ((i3 & 64) != 0) {
                z = audioTelemetry.hasChannelPin;
            }
            if ((i3 & 128) != 0) {
                z2 = audioTelemetry.abCompareRawHold;
            }
            boolean z3 = z;
            boolean z4 = z2;
            int i4 = i2;
            float f2 = f;
            return audioTelemetry.copy(preset, preset2, extraAudioBoosters, i, i4, f2, z3, z4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Preset getSelectedPreset() {
            return this.selectedPreset;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Preset getResolvedPreset() {
            return this.resolvedPreset;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final ExtraAudioBoosters getBoosters() {
            return this.boosters;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getSampleRateHz() {
            return this.sampleRateHz;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final int getChannelCount() {
            return this.channelCount;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final float getLiveGainReductionDb() {
            return this.liveGainReductionDb;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final boolean getHasChannelPin() {
            return this.hasChannelPin;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final boolean getAbCompareRawHold() {
            return this.abCompareRawHold;
        }

        public final AudioTelemetry copy(Preset selectedPreset, Preset resolvedPreset, ExtraAudioBoosters boosters, int sampleRateHz, int channelCount, float liveGainReductionDb, boolean hasChannelPin, boolean abCompareRawHold) {
            Intrinsics.checkNotNullParameter(selectedPreset, "selectedPreset");
            Intrinsics.checkNotNullParameter(resolvedPreset, "resolvedPreset");
            Intrinsics.checkNotNullParameter(boosters, "boosters");
            return new AudioTelemetry(selectedPreset, resolvedPreset, boosters, sampleRateHz, channelCount, liveGainReductionDb, hasChannelPin, abCompareRawHold);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof AudioTelemetry)) {
                return false;
            }
            AudioTelemetry audioTelemetry = (AudioTelemetry) other;
            return this.selectedPreset == audioTelemetry.selectedPreset && this.resolvedPreset == audioTelemetry.resolvedPreset && Intrinsics.areEqual(this.boosters, audioTelemetry.boosters) && this.sampleRateHz == audioTelemetry.sampleRateHz && this.channelCount == audioTelemetry.channelCount && Float.compare(this.liveGainReductionDb, audioTelemetry.liveGainReductionDb) == 0 && this.hasChannelPin == audioTelemetry.hasChannelPin && this.abCompareRawHold == audioTelemetry.abCompareRawHold;
        }

        public int hashCode() {
            return (((((((((((((this.selectedPreset.hashCode() * 31) + this.resolvedPreset.hashCode()) * 31) + this.boosters.hashCode()) * 31) + Integer.hashCode(this.sampleRateHz)) * 31) + Integer.hashCode(this.channelCount)) * 31) + Float.hashCode(this.liveGainReductionDb)) * 31) + Boolean.hashCode(this.hasChannelPin)) * 31) + Boolean.hashCode(this.abCompareRawHold);
        }

        public String toString() {
            return "AudioTelemetry(selectedPreset=" + this.selectedPreset + ", resolvedPreset=" + this.resolvedPreset + ", boosters=" + this.boosters + ", sampleRateHz=" + this.sampleRateHz + ", channelCount=" + this.channelCount + ", liveGainReductionDb=" + this.liveGainReductionDb + ", hasChannelPin=" + this.hasChannelPin + ", abCompareRawHold=" + this.abCompareRawHold + ")";
        }

        public AudioTelemetry(Preset selectedPreset, Preset resolvedPreset, ExtraAudioBoosters boosters, int i, int i2, float f, boolean z, boolean z2) {
            Intrinsics.checkNotNullParameter(selectedPreset, "selectedPreset");
            Intrinsics.checkNotNullParameter(resolvedPreset, "resolvedPreset");
            Intrinsics.checkNotNullParameter(boosters, "boosters");
            this.selectedPreset = selectedPreset;
            this.resolvedPreset = resolvedPreset;
            this.boosters = boosters;
            this.sampleRateHz = i;
            this.channelCount = i2;
            this.liveGainReductionDb = f;
            this.hasChannelPin = z;
            this.abCompareRawHold = z2;
        }

        public final Preset getSelectedPreset() {
            return this.selectedPreset;
        }

        public final Preset getResolvedPreset() {
            return this.resolvedPreset;
        }

        public final ExtraAudioBoosters getBoosters() {
            return this.boosters;
        }

        public final int getSampleRateHz() {
            return this.sampleRateHz;
        }

        public final int getChannelCount() {
            return this.channelCount;
        }

        public final float getLiveGainReductionDb() {
            return this.liveGainReductionDb;
        }

        public final boolean getHasChannelPin() {
            return this.hasChannelPin;
        }

        public final boolean getAbCompareRawHold() {
            return this.abCompareRawHold;
        }
    }

    static {
        GunesAudioProEngine gunesAudioProEngine = new GunesAudioProEngine();
        INSTANCE = gunesAudioProEngine;
        selectedPreset = Preset.OFF;
        resolvedEffectivePreset = Preset.OFF;
        activeBoosters = new ExtraAudioBoosters(false, false, false, false, 15, null);
        activeParams = paramsForPreset$app_release$default(gunesAudioProEngine, Preset.OFF, 0, 0, 0, 0, 0, 62, null);
        paramsGeneration = 1L;
        lastIsLive = true;
        lastTitleHint = "";
        lastCategoryHint = "";
        $stable = 8;
    }

    public final Preset getSelectedPreset() {
        return selectedPreset;
    }

    public final Preset getResolvedEffectivePreset() {
        return resolvedEffectivePreset;
    }

    public final ExtraAudioBoosters getActiveBoosters() {
        return activeBoosters;
    }

    public final LivePcmTapListener getLivePcmTapListener() {
        return livePcmTapListener;
    }

    public final void setLivePcmTapListener(LivePcmTapListener livePcmTapListener2) {
        livePcmTapListener = livePcmTapListener2;
    }

    public final AudioDspParams getActiveParams() {
        return activeParams;
    }

    public final long getParamsGeneration() {
        return paramsGeneration;
    }

    public final boolean getCompareRawBypassActive() {
        return compareRawBypassActive;
    }

    public final void setCompareRawBypassActive(boolean z) {
        compareRawBypassActive = z;
    }

    public final int getActiveSampleRateHz() {
        return activeSampleRateHz;
    }

    public final int getActiveChannelCount() {
        return activeChannelCount;
    }

    public final float getCurrentCompressionDb() {
        return currentCompressionDb;
    }

    public final boolean isProcessingActive() {
        return resolvedEffectivePreset != Preset.OFF || activeBoosters.getActiveCount() > 0;
    }

    public final AudioProcessor createRealtimeDspProcessor() {
        return new RealtimeStudioAudioProcessor();
    }

    public final Preset getChannelPinnedPreset(Context ctx, String channelId) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String str = channelId;
        Preset preset = null;
        if (str == null || StringsKt.isBlank(str)) {
            return null;
        }
        String string = ctx.getSharedPreferences(PREFS_CHANNEL_AUDIO, 0).getString("aud_ch_" + channelId, null);
        if (string == null) {
            return null;
        }
        for (Preset preset2 : Preset.getEntries()) {
            if (Intrinsics.areEqual(preset2.getId(), string)) {
                preset = preset2;
                break;
            }
        }
        return preset;
    }

    public final void setChannelPinnedPreset(Context ctx, String channelId, Preset preset) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String str = channelId;
        if (str == null || StringsKt.isBlank(str)) {
            return;
        }
        SharedPreferences.Editor editorEdit = ctx.getSharedPreferences(PREFS_CHANNEL_AUDIO, 0).edit();
        if (preset == null) {
            editorEdit.remove("aud_ch_" + channelId);
        } else {
            editorEdit.putString("aud_ch_" + channelId, preset.getId());
        }
        editorEdit.apply();
    }

    public final Preset classifyAutoAudioPreset$app_release(boolean isLive, boolean isRadio, String title, String category) {
        if (title == null) {
            title = "";
        }
        if (category == null) {
            category = "";
        }
        String str = title + " " + category;
        Locale localeForLanguageTag = Locale.forLanguageTag("tr");
        Intrinsics.checkNotNullExpressionValue(localeForLanguageTag, "forLanguageTag(...)");
        String lowerCase = str.toLowerCase(localeForLanguageTag);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (!isRadio) {
            String str2 = lowerCase;
            if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "müzik", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "muzik", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) YouTubeLibraryManager.CATEGORY_MUSIC, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "kral", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "power", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "nr1", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "dream türk", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "radyo", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "konser", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "concert", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "mtv", false, 2, (Object) null)) {
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "spor", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "sport", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "bein", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "s sport", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ssport", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "tivibu spor", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "futbol", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "maç", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "eurosport", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ht spor", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "a spor", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "tabii spor", false, 2, (Object) null)) {
                    return Preset.STADIUM_ARENA;
                }
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "haber", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "cnn", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ntv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "sözcü", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "sozcu", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "halk tv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "habertürk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "haberturk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "tv100", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "bloomberg", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "belgesel", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "tartışma", false, 2, (Object) null)) {
                    return Preset.DIALOGUE_CRYSTAL;
                }
                if (!isLive || StringsKt.contains$default((CharSequence) str2, (CharSequence) "sinema", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "film", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "movie", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "dizi", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "aksiyon", false, 2, (Object) null)) {
                    return Preset.CINEMA_3D_FX;
                }
                return Preset.DIALOGUE_CRYSTAL;
            }
        }
        return Preset.MUSIC_INSTRUMENT_HIFI;
    }

    public static /* synthetic */ AudioDspParams paramsForPreset$app_release$default(GunesAudioProEngine gunesAudioProEngine, Preset preset, int i, int i2, int i3, int i4, int i5, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            i = 55;
        }
        if ((i6 & 4) != 0) {
            i2 = 55;
        }
        if ((i6 & 8) != 0) {
            i3 = 60;
        }
        if ((i6 & 16) != 0) {
            i4 = 50;
        }
        if ((i6 & 32) != 0) {
            i5 = 0;
        }
        return gunesAudioProEngine.paramsForPreset$app_release(preset, i, i2, i3, i4, i5);
    }

    public final AudioDspParams paramsForPreset$app_release(Preset preset, int customBassPct, int customTreblePct, int customVocalPct, int customSurroundPct, int customNightPct) {
        Intrinsics.checkNotNullParameter(preset, "preset");
        switch (WhenMappings.$EnumSwitchMapping$0[preset.ordinal()]) {
            case 1:
            case 2:
                return new AudioDspParams(0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f);
            case 3:
                return new AudioDspParams(-1.8f, -3.4f, 6.2f, 2.6f, 0.85f, 0.72f, 0.0f, 0.0f, 0.28f, 1.12f);
            case 4:
                return new AudioDspParams(-3.2f, -3.0f, 5.4f, 1.8f, 1.0f, 0.65f, 0.12f, 0.06f, 0.92f, 1.18f);
            case 5:
                return new AudioDspParams(5.2f, -2.4f, 2.8f, 4.6f, 0.0f, 0.22f, 0.78f, 0.58f, 0.0f, 1.04f);
            case 6:
                return new AudioDspParams(4.8f, -2.8f, 2.2f, 5.4f, 0.0f, 0.0f, 0.46f, 0.34f, 0.0f, 1.02f);
            case 7:
                return new AudioDspParams(2.2f, -3.2f, 5.8f, 3.8f, 0.35f, 0.54f, 0.32f, 0.42f, 0.15f, 1.08f);
            case 8:
                return new AudioDspParams(3.2f, -2.2f, 4.2f, 3.6f, 0.25f, 0.38f, 0.82f, 0.65f, 0.18f, 1.06f);
            case 9:
                float f = (customTreblePct - 50) / 50.0f;
                float f2 = (customVocalPct - 50) / 50.0f;
                float fCoerceIn = RangesKt.coerceIn(customSurroundPct / 100.0f, 0.0f, 1.0f);
                float fCoerceIn2 = RangesKt.coerceIn(customNightPct / 100.0f, 0.0f, 1.0f);
                return new AudioDspParams(RangesKt.coerceIn(((customBassPct - 50) / 50.0f) * 7.5f, -6.0f, 8.5f), RangesKt.coerceIn((Math.max(0.0f, f2) * (-2.6f)) - (Math.max(0.0f, f) * 1.2f), -3.8f, 0.0f), RangesKt.coerceIn(7.0f * f2, -3.0f, 7.5f), RangesKt.coerceIn(f * 6.8f, -4.0f, 7.2f), fCoerceIn2 > 0.45f ? fCoerceIn2 : 0.0f, Math.max(0.0f, f2 * 0.7f), RangesKt.coerceIn(0.85f * fCoerceIn, 0.0f, 0.9f), RangesKt.coerceIn(fCoerceIn * 0.62f, 0.0f, 0.7f), fCoerceIn2, (0.14f * fCoerceIn2) + 1.0f + (Math.max(0.0f, f2) * 0.06f));
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    public final AudioDspParams combineWithBoosters$app_release(AudioDspParams base, ExtraAudioBoosters boosters) {
        AudioDspParams audioDspParamsCopy$default;
        Intrinsics.checkNotNullParameter(base, "base");
        Intrinsics.checkNotNullParameter(boosters, "boosters");
        if (boosters.getActiveCount() == 0) {
            return base;
        }
        if (boosters.getDialoguePlus()) {
            audioDspParamsCopy$default = AudioDspParams.copy$default(base, 0.0f, Math.min(base.getAntiMudCutDb(), -2.6f), RangesKt.coerceIn(base.getVocalPresenceDb() + 4.2f, 3.8f, 8.5f), 0.0f, 0.0f, RangesKt.coerceIn(base.getCenterVocalFocus() + 0.45f, 0.45f, 0.85f), 0.0f, 0.0f, 0.0f, Math.max(base.getMakeupGain(), 1.06f), 473, null);
        } else {
            audioDspParamsCopy$default = base;
        }
        if (boosters.getNightExplosionGuard()) {
            audioDspParamsCopy$default = AudioDspParams.copy$default(audioDspParamsCopy$default, Math.min(audioDspParamsCopy$default.getBassDb(), 1.5f), 0.0f, Math.max(audioDspParamsCopy$default.getVocalPresenceDb(), 3.2f), 0.0f, Math.max(audioDspParamsCopy$default.getSubRumbleCut(), 0.8f), 0.0f, 0.0f, 0.0f, RangesKt.coerceIn(audioDspParamsCopy$default.getNightLeveler() + 0.82f, 0.82f, 1.0f), Math.max(audioDspParamsCopy$default.getMakeupGain(), 1.15f), 234, null);
        }
        AudioDspParams audioDspParamsCopy$default2 = audioDspParamsCopy$default;
        if (boosters.getSurround3dPlus()) {
            audioDspParamsCopy$default2 = AudioDspParams.copy$default(audioDspParamsCopy$default2, 0.0f, 0.0f, 0.0f, RangesKt.coerceAtMost(audioDspParamsCopy$default2.getTrebleAirDb() + 1.8f, 7.5f), 0.0f, 0.0f, RangesKt.coerceIn(audioDspParamsCopy$default2.getSurroundWidth() + 0.58f, 0.58f, 0.95f), RangesKt.coerceIn(audioDspParamsCopy$default2.getRoomAmbience() + 0.44f, 0.42f, 0.75f), 0.0f, 0.0f, 823, null);
        }
        AudioDspParams audioDspParams = audioDspParamsCopy$default2;
        if (boosters.getDeepBassPlus()) {
            return AudioDspParams.copy$default(audioDspParams, RangesKt.coerceIn(audioDspParams.getBassDb() + 4.8f, 4.5f, 8.8f), 0.0f, 0.0f, 0.0f, boosters.getNightExplosionGuard() ? 0.45f : 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1006, null);
        }
        return audioDspParams;
    }

    public static /* synthetic */ void syncAndApply$default(GunesAudioProEngine gunesAudioProEngine, Context context, boolean z, boolean z2, String str, String str2, String str3, int i, Object obj) {
        if ((i & 2) != 0) {
            z = lastIsLive;
        }
        boolean z3 = z;
        if ((i & 4) != 0) {
            z2 = lastIsRadio;
        }
        boolean z4 = z2;
        if ((i & 8) != 0) {
            str = lastChannelId;
        }
        String str4 = str;
        if ((i & 16) != 0) {
            str2 = lastTitleHint;
        }
        String str5 = str2;
        if ((i & 32) != 0) {
            str3 = lastCategoryHint;
        }
        gunesAudioProEngine.syncAndApply(context, z3, z4, str4, str5, str3);
    }

    public final void syncAndApply(Context ctx, boolean isLive, boolean isRadio, String channelId, String title, String category) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        lastIsLive = isLive;
        lastIsRadio = isRadio;
        lastChannelId = channelId;
        if (title != null) {
            lastTitleHint = title;
        }
        if (category != null) {
            lastCategoryHint = category;
        }
        Preset channelPinnedPreset = isLive ? getChannelPinnedPreset(ctx, channelId) : null;
        Preset presetFromId = Preset.INSTANCE.fromId(PlayerSettingsManager.INSTANCE.getAudioProMode(ctx));
        if (channelPinnedPreset == null) {
            channelPinnedPreset = presetFromId;
        }
        selectedPreset = channelPinnedPreset;
        if (channelPinnedPreset == Preset.AUTO_AI) {
            channelPinnedPreset = classifyAutoAudioPreset$app_release(isLive, isRadio, lastTitleHint, lastCategoryHint);
        }
        Preset preset = channelPinnedPreset;
        resolvedEffectivePreset = preset;
        ExtraAudioBoosters extraAudioBoosters = new ExtraAudioBoosters(PlayerSettingsManager.INSTANCE.isAudioBoosterEnabled(ctx, PlayerSettingsManager.KEY_AUDIO_BOOST_DIALOGUE), PlayerSettingsManager.INSTANCE.isAudioBoosterEnabled(ctx, PlayerSettingsManager.KEY_AUDIO_BOOST_NIGHT_GUARD), PlayerSettingsManager.INSTANCE.isAudioBoosterEnabled(ctx, PlayerSettingsManager.KEY_AUDIO_BOOST_SURROUND_3D), PlayerSettingsManager.INSTANCE.isAudioBoosterEnabled(ctx, PlayerSettingsManager.KEY_AUDIO_BOOST_DEEP_BASS));
        activeBoosters = extraAudioBoosters;
        activeParams = combineWithBoosters$app_release(paramsForPreset$app_release(preset, PlayerSettingsManager.INSTANCE.getAudioCustomSlider(ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_BASS, 55), PlayerSettingsManager.INSTANCE.getAudioCustomSlider(ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_TREBLE, 55), PlayerSettingsManager.INSTANCE.getAudioCustomSlider(ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_VOCAL, 60), PlayerSettingsManager.INSTANCE.getAudioCustomSlider(ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_SURROUND, 50), PlayerSettingsManager.INSTANCE.getAudioCustomSlider(ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_NIGHT, 0)), extraAudioBoosters);
        if (!isProcessingActive()) {
            compareRawBypassActive = false;
            currentCompressionDb = 0.0f;
        }
        paramsGeneration++;
    }

    public final void onChannelSwitchedZeroOverhead(Context ctx, Channel channel, boolean isRadio) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(channel, "channel");
        syncAndApply(ctx, true, isRadio, channel.getId(), channel.getName(), channel.getCategory());
    }

    public final AudioTelemetry snapshotTelemetry(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return new AudioTelemetry(selectedPreset, resolvedEffectivePreset, activeBoosters, activeSampleRateHz, activeChannelCount, currentCompressionDb, lastIsLive && getChannelPinnedPreset(ctx, lastChannelId) != null, compareRawBypassActive);
    }

    public final float softLimitSample$app_release(float x) {
        float fAbs = Math.abs(x);
        if (fAbs <= 0.82f) {
            return x;
        }
        float f = fAbs - 0.82f;
        float f2 = ((f * 0.168f) / (f + 0.168f)) + 0.82f;
        return x >= 0.0f ? f2 : -f2;
    }

    /* JADX INFO: compiled from: GunesAudioProEngine.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\n\b\u0001\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\u0019\u001a\u00020\u001bJ&\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u0005J&\u0010!\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010\"\u001a\u00020\u0005J&\u0010#\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010\"\u001a\u00020\u0005J&\u0010$\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010\"\u001a\u00020\u0005R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\tR\u001a\u0010\n\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\u0007\"\u0004\b\f\u0010\tR\u001a\u0010\r\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u0007\"\u0004\b\u000f\u0010\tR\u001a\u0010\u0010\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0011\u0010\u0007\"\u0004\b\u0012\u0010\tR\u001a\u0010\u0013\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0007\"\u0004\b\u0015\u0010\tR\u001a\u0010\u0016\u001a\u00020\u0017X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0016\u0010\u0018\"\u0004\b\u0019\u0010\u001a¨\u0006%"}, d2 = {"Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;", "", "<init>", "()V", "b0", "", "getB0", "()F", "setB0", "(F)V", "b1", "getB1", "setB1", "b2", "getB2", "setB2", "a1", "getA1", "setA1", "a2", "getA2", "setA2", "isIdentity", "", "()Z", "setIdentity", "(Z)V", "", "setHighPass", "fs", "freqHz", "q", "mixStrength", "setLowShelf", "gainDb", "setHighShelf", "setPeakingEq", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class BiquadCoeffs {
        public static final int $stable = 8;
        private float a1;
        private float a2;
        private float b1;
        private float b2;
        private float b0 = 1.0f;
        private boolean isIdentity = true;

        public final float getB0() {
            return this.b0;
        }

        public final void setB0(float f) {
            this.b0 = f;
        }

        public final float getB1() {
            return this.b1;
        }

        public final void setB1(float f) {
            this.b1 = f;
        }

        public final float getB2() {
            return this.b2;
        }

        public final void setB2(float f) {
            this.b2 = f;
        }

        public final float getA1() {
            return this.a1;
        }

        public final void setA1(float f) {
            this.a1 = f;
        }

        public final float getA2() {
            return this.a2;
        }

        public final void setA2(float f) {
            this.a2 = f;
        }

        /* JADX INFO: renamed from: isIdentity, reason: from getter */
        public final boolean getIsIdentity() {
            return this.isIdentity;
        }

        public final void setIdentity(boolean z) {
            this.isIdentity = z;
        }

        public final void setIdentity() {
            this.b0 = 1.0f;
            this.b1 = 0.0f;
            this.b2 = 0.0f;
            this.a1 = 0.0f;
            this.a2 = 0.0f;
            this.isIdentity = true;
        }

        public final void setHighPass(float fs, float freqHz, float q, float mixStrength) {
            if (mixStrength <= 0.02f || fs < 8000.0f) {
                setIdentity();
                return;
            }
            double dCoerceIn = (((double) RangesKt.coerceIn(freqHz, 30.0f, 0.42f * fs)) * 6.283185307179586d) / ((double) fs);
            double dCos = Math.cos(dCoerceIn);
            double dSin = Math.sin(dCoerceIn) / (((double) RangesKt.coerceAtLeast(q, 0.2f)) * 2.0d);
            double d = dSin + 1.0d;
            double d2 = dCos + 1.0d;
            double dCoerceIn2 = RangesKt.coerceIn(mixStrength, 0.0f, 1.0f);
            double d3 = ((0.5d * d2) / d) * dCoerceIn2;
            this.b0 = (float) ((1.0d - dCoerceIn2) + d3);
            this.b1 = (float) (((-d2) / d) * dCoerceIn2);
            this.b2 = (float) d3;
            this.a1 = (float) (((dCos * (-2.0d)) / d) * dCoerceIn2);
            this.a2 = (float) (((1.0d - dSin) / d) * dCoerceIn2);
            this.isIdentity = false;
        }

        public final void setLowShelf(float fs, float freqHz, float q, float gainDb) {
            if (Math.abs(gainDb) < 0.15f || fs < 8000.0f) {
                setIdentity();
                return;
            }
            double dPow = Math.pow(10.0d, ((double) gainDb) / 40.0d);
            double dCoerceIn = (((double) RangesKt.coerceIn(freqHz, 35.0f, 0.42f * fs)) * 6.283185307179586d) / ((double) fs);
            double dCos = Math.cos(dCoerceIn);
            double dSqrt = Math.sqrt(dPow) * 2.0d * (Math.sin(dCoerceIn) / (((double) RangesKt.coerceAtLeast(q, 0.25f)) * 2.0d));
            double d = dPow + 1.0d;
            double d2 = dPow - 1.0d;
            double d3 = d2 * dCos;
            double d4 = d + d3;
            double d5 = d4 + dSqrt;
            double d6 = d - d3;
            this.b0 = (float) (((d6 + dSqrt) * dPow) / d5);
            double d7 = d * dCos;
            this.b1 = (float) (((dPow * 2.0d) * (d2 - d7)) / d5);
            this.b2 = (float) ((dPow * (d6 - dSqrt)) / d5);
            this.a1 = (float) (((d2 + d7) * (-2.0d)) / d5);
            this.a2 = (float) ((d4 - dSqrt) / d5);
            this.isIdentity = false;
        }

        public final void setHighShelf(float fs, float freqHz, float q, float gainDb) {
            if (Math.abs(gainDb) < 0.15f || fs < 8000.0f) {
                setIdentity();
                return;
            }
            double dPow = Math.pow(10.0d, ((double) gainDb) / 40.0d);
            double dCoerceIn = (((double) RangesKt.coerceIn(freqHz, 1000.0f, 0.44f * fs)) * 6.283185307179586d) / ((double) fs);
            double dCos = Math.cos(dCoerceIn);
            double dSqrt = Math.sqrt(dPow) * 2.0d * (Math.sin(dCoerceIn) / (((double) RangesKt.coerceAtLeast(q, 0.25f)) * 2.0d));
            double d = dPow + 1.0d;
            double d2 = dPow - 1.0d;
            double d3 = d2 * dCos;
            double d4 = d - d3;
            double d5 = d4 + dSqrt;
            double d6 = d3 + d;
            this.b0 = (float) (((d6 + dSqrt) * dPow) / d5);
            double d7 = d * dCos;
            this.b1 = (float) ((((-2.0d) * dPow) * (d2 + d7)) / d5);
            this.b2 = (float) ((dPow * (d6 - dSqrt)) / d5);
            this.a1 = (float) (((d2 - d7) * 2.0d) / d5);
            this.a2 = (float) ((d4 - dSqrt) / d5);
            this.isIdentity = false;
        }

        public final void setPeakingEq(float fs, float freqHz, float q, float gainDb) {
            if (Math.abs(gainDb) < 0.15f || fs < 8000.0f) {
                setIdentity();
                return;
            }
            double dPow = Math.pow(10.0d, ((double) gainDb) / 40.0d);
            double dCoerceIn = (((double) RangesKt.coerceIn(freqHz, 80.0f, 0.44f * fs)) * 6.283185307179586d) / ((double) fs);
            double dCos = Math.cos(dCoerceIn);
            double dSin = Math.sin(dCoerceIn) / (((double) RangesKt.coerceAtLeast(q, 0.25f)) * 2.0d);
            double d = dSin / dPow;
            double d2 = d + 1.0d;
            double d3 = dSin * dPow;
            this.b0 = (float) ((d3 + 1.0d) / d2);
            float f = (float) ((dCos * (-2.0d)) / d2);
            this.b1 = f;
            this.b2 = (float) ((1.0d - d3) / d2);
            this.a1 = f;
            this.a2 = (float) ((1.0d - d) / d2);
            this.isIdentity = false;
        }
    }

    /* JADX INFO: compiled from: GunesAudioProEngine.kt */
    @Metadata(d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0014\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u0007\n\u0002\b\t\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0002\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020,H\u0014J\u0010\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020\u0005H\u0002J\u0010\u00101\u001a\u00020/2\u0006\u00102\u001a\u00020\u0005H\u0002J \u00103\u001a\u00020/2\u0006\u00102\u001a\u00020\u00052\u0006\u00104\u001a\u0002052\u0006\u00106\u001a\u00020'H\u0002J1\u00107\u001a\u00020\u001d2\u0006\u00108\u001a\u00020\u001d2\u0006\u00109\u001a\u00020\u00052\u0006\u0010:\u001a\u00020\u00122\u0006\u0010;\u001a\u00020\u00072\u0006\u0010<\u001a\u00020\u0007H\u0082\bJ\u0010\u0010=\u001a\u00020/2\u0006\u0010>\u001a\u00020?H\u0016J\b\u0010@\u001a\u00020/H\u0014J\b\u0010A\u001a\u00020/H\u0014R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020'X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006B"}, d2 = {"Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;", "Landroidx/media3/common/audio/BaseAudioProcessor;", "<init>", "()V", "maxCh", "", "z1Hpf", "", "z2Hpf", "z1Bass", "z2Bass", "z1Mud", "z2Mud", "z1Vocal", "z2Vocal", "z1Treble", "z2Treble", "cHpf", "Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;", "cBass", "cMud", "cVocal", "cTreble", "delayRingL", "delayRingR", "delayWritePos", "delayTapSamplesL", "delayTapSamplesR", "ambLpStateL", "", "ambLpStateR", "fastPeakEnv", "slowRmsEnv", "fastAttCoeff", "fastRelCoeff", "slowAttCoeff", "slowRelCoeff", "wetMixCurrent", "cachedGeneration", "", "cachedSampleRate", "frameBuf", "dryBuf", "onConfigure", "Landroidx/media3/common/audio/AudioProcessor$AudioFormat;", "inputAudioFormat", "ensureChannelArrays", "", "chCount", "configureDelayAndEnvelopeRates", "sr", "refreshCoefficientsIfNeeded", "p", "Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;", "gen", "processBiquadChannel", "x", "ch", "c", "z1", "z2", "queueInput", "inputBuffer", "Ljava/nio/ByteBuffer;", "onFlush", "onReset", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final class RealtimeStudioAudioProcessor extends BaseAudioProcessor {
        private float ambLpStateL;
        private float ambLpStateR;
        private int delayWritePos;
        private float fastPeakEnv;
        private float wetMixCurrent;
        private int maxCh = 8;
        private float[] z1Hpf = new float[8];
        private float[] z2Hpf = new float[8];
        private float[] z1Bass = new float[8];
        private float[] z2Bass = new float[8];
        private float[] z1Mud = new float[8];
        private float[] z2Mud = new float[8];
        private float[] z1Vocal = new float[8];
        private float[] z2Vocal = new float[8];
        private float[] z1Treble = new float[8];
        private float[] z2Treble = new float[8];
        private final BiquadCoeffs cHpf = new BiquadCoeffs();
        private final BiquadCoeffs cBass = new BiquadCoeffs();
        private final BiquadCoeffs cMud = new BiquadCoeffs();
        private final BiquadCoeffs cVocal = new BiquadCoeffs();
        private final BiquadCoeffs cTreble = new BiquadCoeffs();
        private float[] delayRingL = new float[2048];
        private float[] delayRingR = new float[2048];
        private int delayTapSamplesL = 520;
        private int delayTapSamplesR = 710;
        private float slowRmsEnv = 0.04f;
        private float fastAttCoeff = 0.1f;
        private float fastRelCoeff = 0.001f;
        private float slowAttCoeff = 0.005f;
        private float slowRelCoeff = 2.0E-4f;
        private long cachedGeneration = -1;
        private int cachedSampleRate = -1;
        private final float[] frameBuf = new float[16];
        private final float[] dryBuf = new float[16];

        @Override // androidx.media3.common.audio.BaseAudioProcessor
        protected AudioProcessor.AudioFormat onConfigure(AudioProcessor.AudioFormat inputAudioFormat) {
            Intrinsics.checkNotNullParameter(inputAudioFormat, "inputAudioFormat");
            int i = inputAudioFormat.encoding;
            if (i != 2 && i != 4) {
                AudioProcessor.AudioFormat NOT_SET = AudioProcessor.AudioFormat.NOT_SET;
                Intrinsics.checkNotNullExpressionValue(NOT_SET, "NOT_SET");
                return NOT_SET;
            }
            int i2 = inputAudioFormat.channelCount;
            if (1 > i2 || i2 >= 9 || inputAudioFormat.sampleRate < 8000) {
                AudioProcessor.AudioFormat NOT_SET2 = AudioProcessor.AudioFormat.NOT_SET;
                Intrinsics.checkNotNullExpressionValue(NOT_SET2, "NOT_SET");
                return NOT_SET2;
            }
            GunesAudioProEngine gunesAudioProEngine = GunesAudioProEngine.INSTANCE;
            GunesAudioProEngine.activeSampleRateHz = inputAudioFormat.sampleRate;
            GunesAudioProEngine gunesAudioProEngine2 = GunesAudioProEngine.INSTANCE;
            GunesAudioProEngine.activeChannelCount = inputAudioFormat.channelCount;
            ensureChannelArrays(inputAudioFormat.channelCount);
            configureDelayAndEnvelopeRates(inputAudioFormat.sampleRate);
            this.cachedSampleRate = -1;
            return inputAudioFormat;
        }

        private final void ensureChannelArrays(int chCount) {
            if (chCount > this.maxCh) {
                this.maxCh = chCount;
                this.z1Hpf = new float[chCount];
                this.z2Hpf = new float[chCount];
                this.z1Bass = new float[chCount];
                this.z2Bass = new float[chCount];
                this.z1Mud = new float[chCount];
                this.z2Mud = new float[chCount];
                this.z1Vocal = new float[chCount];
                this.z2Vocal = new float[chCount];
                this.z1Treble = new float[chCount];
                this.z2Treble = new float[chCount];
            }
        }

        private final void configureDelayAndEnvelopeRates(int sr) {
            float f = sr;
            int iMax = Math.max(2048, Integer.highestOneBit((int) (0.04f * f)) << 1);
            if (this.delayRingL.length != iMax) {
                this.delayRingL = new float[iMax];
                this.delayRingR = new float[iMax];
                this.delayWritePos = 0;
            }
            int i = iMax - 4;
            this.delayTapSamplesL = RangesKt.coerceIn(MathKt.roundToInt(0.0115f * f), 64, i);
            this.delayTapSamplesR = RangesKt.coerceIn(MathKt.roundToInt(0.0148f * f), 80, i);
            double d = f;
            this.fastAttCoeff = (float) (1.0d - Math.exp((-1.0d) / (8.0E-4d * d)));
            this.fastRelCoeff = (float) (1.0d - Math.exp((-1.0d) / (0.14d * d)));
            this.slowAttCoeff = (float) (1.0d - Math.exp((-1.0d) / (0.022d * d)));
            this.slowRelCoeff = (float) (1.0d - Math.exp((-1.0d) / (d * 0.32d)));
        }

        private final void refreshCoefficientsIfNeeded(int sr, AudioDspParams p, long gen) {
            if (gen == this.cachedGeneration && sr == this.cachedSampleRate) {
                return;
            }
            this.cachedGeneration = gen;
            this.cachedSampleRate = sr;
            float f = sr;
            this.cHpf.setHighPass(f, 75.0f, 0.707f, p.getSubRumbleCut());
            this.cBass.setLowShelf(f, 88.0f, 0.72f, p.getBassDb());
            this.cMud.setPeakingEq(f, 295.0f, 1.15f, p.getAntiMudCutDb());
            this.cVocal.setPeakingEq(f, 2650.0f, 0.92f, p.getVocalPresenceDb());
            this.cTreble.setHighShelf(f, 7800.0f, 0.707f, p.getTrebleAirDb());
        }

        private final float processBiquadChannel(float x, int ch, BiquadCoeffs c, float[] z1, float[] z2) {
            if (c.getIsIdentity()) {
                return x;
            }
            float b0 = (c.getB0() * x) + z1[ch];
            z1[ch] = ((c.getB1() * x) - (c.getA1() * b0)) + z2[ch];
            z2[ch] = (c.getB2() * x) - (c.getA2() * b0);
            return b0;
        }

        @Override // androidx.media3.common.audio.AudioProcessor
        public void queueInput(ByteBuffer inputBuffer) {
            float fCoerceIn;
            float fMax;
            float f;
            float f2;
            float fCoerceIn2;
            float fCoerceIn3;
            float fCoerceIn4;
            Intrinsics.checkNotNullParameter(inputBuffer, "inputBuffer");
            int iRemaining = inputBuffer.remaining();
            if (iRemaining == 0) {
                return;
            }
            boolean z = GunesAudioProEngine.INSTANCE.isProcessingActive() && !GunesAudioProEngine.INSTANCE.getCompareRawBypassActive();
            if (!z && this.wetMixCurrent <= 5.0E-4f) {
                this.wetMixCurrent = 0.0f;
                GunesAudioProEngine gunesAudioProEngine = GunesAudioProEngine.INSTANCE;
                GunesAudioProEngine.currentCompressionDb = 0.0f;
                ByteBuffer byteBufferReplaceOutputBuffer = replaceOutputBuffer(iRemaining);
                Intrinsics.checkNotNullExpressionValue(byteBufferReplaceOutputBuffer, "replaceOutputBuffer(...)");
                byteBufferReplaceOutputBuffer.put(inputBuffer);
                byteBufferReplaceOutputBuffer.flip();
                return;
            }
            AudioProcessor.AudioFormat inputAudioFormat = this.inputAudioFormat;
            Intrinsics.checkNotNullExpressionValue(inputAudioFormat, "inputAudioFormat");
            int i = inputAudioFormat.channelCount;
            int i2 = inputAudioFormat.sampleRate;
            boolean z2 = inputAudioFormat.encoding == 4;
            int i3 = (z2 ? 4 : 2) * i;
            int i4 = iRemaining / i3;
            if (i4 <= 0) {
                ByteBuffer byteBufferReplaceOutputBuffer2 = replaceOutputBuffer(iRemaining);
                Intrinsics.checkNotNullExpressionValue(byteBufferReplaceOutputBuffer2, "replaceOutputBuffer(...)");
                byteBufferReplaceOutputBuffer2.put(inputBuffer);
                byteBufferReplaceOutputBuffer2.flip();
                return;
            }
            AudioDspParams activeParams = GunesAudioProEngine.INSTANCE.getActiveParams();
            refreshCoefficientsIfNeeded(i2, activeParams, GunesAudioProEngine.INSTANCE.getParamsGeneration());
            ByteBuffer byteBufferReplaceOutputBuffer3 = replaceOutputBuffer(i3 * i4);
            Intrinsics.checkNotNullExpressionValue(byteBufferReplaceOutputBuffer3, "replaceOutputBuffer(...)");
            byteBufferReplaceOutputBuffer3.order(ByteOrder.nativeOrder());
            inputBuffer.order(ByteOrder.nativeOrder());
            float f3 = 1.0f;
            float f4 = z ? 1.0f : 0.0f;
            float fCoerceAtLeast = 1.0f / RangesKt.coerceAtLeast(i2 * 0.015f, 64.0f);
            int length = this.delayRingL.length - 1;
            if (activeParams.getSubRumbleCut() > 0.5f) {
                fCoerceIn = 1.0f - (activeParams.getSubRumbleCut() * 0.75f);
            } else {
                fCoerceIn = RangesKt.coerceIn((float) Math.pow(10.0f, activeParams.getBassDb() / 20.0f), 0.3f, 2.2f);
            }
            float centerVocalFocus = (activeParams.getCenterVocalFocus() * 0.34f) + f3;
            float surroundWidth = ((activeParams.getSurroundWidth() * 0.78f) + f3) * (f3 - (activeParams.getCenterVocalFocus() * 0.22f));
            float roomAmbience = activeParams.getRoomAmbience() * 0.24f;
            float centerVocalFocus2 = (activeParams.getCenterVocalFocus() * 0.58f) + f3;
            float surroundWidth2 = (activeParams.getSurroundWidth() * 0.5f) + f3;
            int i5 = 0;
            float f5 = f3;
            while (i5 < i4) {
                int i6 = 0;
                while (i6 < i) {
                    if (z2) {
                        fCoerceIn4 = RangesKt.coerceIn(inputBuffer.getFloat(), -1.5f, 1.5f);
                    } else {
                        fCoerceIn4 = inputBuffer.getShort() / 32768.0f;
                    }
                    this.frameBuf[i6] = fCoerceIn4;
                    this.dryBuf[i6] = fCoerceIn4;
                    i6++;
                    activeParams = activeParams;
                    centerVocalFocus = centerVocalFocus;
                }
                AudioDspParams audioDspParams = activeParams;
                float f6 = centerVocalFocus;
                float f7 = this.wetMixCurrent;
                if (f7 < f4) {
                    fMax = Math.min(f4, f7 + fCoerceAtLeast);
                } else {
                    fMax = Math.max(f4, f7 - fCoerceAtLeast);
                }
                this.wetMixCurrent = fMax;
                int i7 = 6;
                int iMin = Math.min(i, 6);
                int i8 = 0;
                while (i8 < iMin) {
                    if (i >= i7 && i8 == 3) {
                        float[] fArr = this.frameBuf;
                        fArr[3] = fArr[3] * fCoerceIn;
                    } else {
                        float f8 = this.frameBuf[i8];
                        BiquadCoeffs biquadCoeffs = this.cHpf;
                        float[] fArr2 = this.z1Hpf;
                        float[] fArr3 = this.z2Hpf;
                        if (!biquadCoeffs.getIsIdentity()) {
                            float b0 = (biquadCoeffs.getB0() * f8) + fArr2[i8];
                            fArr2[i8] = ((biquadCoeffs.getB1() * f8) - (biquadCoeffs.getA1() * b0)) + fArr3[i8];
                            fArr3[i8] = (biquadCoeffs.getB2() * f8) - (biquadCoeffs.getA2() * b0);
                            f8 = b0;
                        }
                        BiquadCoeffs biquadCoeffs2 = this.cBass;
                        float[] fArr4 = this.z1Bass;
                        float[] fArr5 = this.z2Bass;
                        if (!biquadCoeffs2.getIsIdentity()) {
                            float b1 = (biquadCoeffs2.getB0() * f8) + fArr4[i8];
                            fArr4[i8] = ((biquadCoeffs2.getB1() * f8) - (biquadCoeffs2.getA1() * b1)) + fArr5[i8];
                            fArr5[i8] = (biquadCoeffs2.getB2() * f8) - (biquadCoeffs2.getA2() * b1);
                            f8 = b1;
                        }
                        BiquadCoeffs biquadCoeffs3 = this.cMud;
                        float[] fArr6 = this.z1Mud;
                        float[] fArr7 = this.z2Mud;
                        if (!biquadCoeffs3.getIsIdentity()) {
                            float b2 = (biquadCoeffs3.getB0() * f8) + fArr6[i8];
                            fArr6[i8] = ((biquadCoeffs3.getB1() * f8) - (biquadCoeffs3.getA1() * b2)) + fArr7[i8];
                            fArr7[i8] = (biquadCoeffs3.getB2() * f8) - (biquadCoeffs3.getA2() * b2);
                            f8 = b2;
                        }
                        BiquadCoeffs biquadCoeffs4 = this.cVocal;
                        float[] fArr8 = this.z1Vocal;
                        float[] fArr9 = this.z2Vocal;
                        if (!biquadCoeffs4.getIsIdentity()) {
                            float b3 = (biquadCoeffs4.getB0() * f8) + fArr8[i8];
                            fArr8[i8] = ((biquadCoeffs4.getB1() * f8) - (biquadCoeffs4.getA1() * b3)) + fArr9[i8];
                            fArr9[i8] = (biquadCoeffs4.getB2() * f8) - (biquadCoeffs4.getA2() * b3);
                            f8 = b3;
                        }
                        BiquadCoeffs biquadCoeffs5 = this.cTreble;
                        float[] fArr10 = this.z1Treble;
                        float[] fArr11 = this.z2Treble;
                        if (!biquadCoeffs5.getIsIdentity()) {
                            float b4 = (biquadCoeffs5.getB0() * f8) + fArr10[i8];
                            fArr10[i8] = ((biquadCoeffs5.getB1() * f8) - (biquadCoeffs5.getA1() * b4)) + fArr11[i8];
                            fArr11[i8] = (biquadCoeffs5.getB2() * f8) - (biquadCoeffs5.getA2() * b4);
                            f8 = b4;
                        }
                        this.frameBuf[i8] = f8;
                    }
                    i8++;
                    i7 = 6;
                }
                float f9 = 0.02f;
                if (i >= 2) {
                    float[] fArr12 = this.frameBuf;
                    float f10 = fArr12[0];
                    float f11 = fArr12[1];
                    float f12 = (f10 + f11) * 0.5f * f6;
                    float f13 = (f10 - f11) * 0.5f * surroundWidth;
                    float f14 = f12 + f13;
                    float f15 = f12 - f13;
                    if (audioDspParams.getRoomAmbience() > 0.02f) {
                        int i9 = this.delayWritePos;
                        int i10 = (i9 - this.delayTapSamplesL) & length;
                        int i11 = (i9 - this.delayTapSamplesR) & length;
                        float[] fArr13 = this.delayRingL;
                        float f16 = fArr13[i10];
                        float[] fArr14 = this.delayRingR;
                        float f17 = fArr14[i11];
                        float f18 = this.ambLpStateL;
                        float f19 = f18 + ((f10 - f18) * 0.04f);
                        this.ambLpStateL = f19;
                        float f20 = this.ambLpStateR;
                        float f21 = f20 + ((f11 - f20) * 0.04f);
                        this.ambLpStateR = f21;
                        fArr13[i9] = (f10 - f19) + (f17 * 0.16f);
                        fArr14[i9] = (f11 - f21) - (0.16f * f16);
                        this.delayWritePos = (i9 + 1) & length;
                        f14 += f17 * roomAmbience;
                        f15 += f16 * roomAmbience;
                    }
                    float[] fArr15 = this.frameBuf;
                    fArr15[0] = f14;
                    fArr15[1] = f15;
                    if (i >= 6) {
                        fArr15[2] = fArr15[2] * centerVocalFocus2;
                        fArr15[4] = fArr15[4] * surroundWidth2;
                        fArr15[5] = fArr15[5] * surroundWidth2;
                    }
                } else {
                    f9 = 0.02f;
                }
                float makeupGain = audioDspParams.getMakeupGain();
                if (audioDspParams.getNightLeveler() > f9) {
                    float f22 = 0.0f;
                    for (int i12 = 0; i12 < i; i12++) {
                        float fAbs = Math.abs(this.frameBuf[i12]);
                        if (fAbs > f22) {
                            f22 = fAbs;
                        }
                    }
                    float f23 = this.fastPeakEnv;
                    this.fastPeakEnv = f23 + ((f22 > f23 ? this.fastAttCoeff : this.fastRelCoeff) * (f22 - f23));
                    float f24 = this.slowRmsEnv;
                    this.slowRmsEnv = f24 + ((f22 > f24 ? this.slowAttCoeff : this.slowRelCoeff) * (f22 - f24));
                    float nightLeveler = audioDspParams.getNightLeveler();
                    float f25 = this.slowRmsEnv;
                    if (f25 <= 0.0035f || f25 >= 0.2f) {
                        f2 = nightLeveler;
                        fCoerceIn2 = 1.0f;
                    } else {
                        f2 = nightLeveler;
                        fCoerceIn2 = (1.15f * f2 * RangesKt.coerceIn((0.2f - f25) / 0.2f, 0.0f, f3) * RangesKt.coerceIn((this.slowRmsEnv - 0.0035f) / 0.012f, 0.0f, 1.0f)) + 1.0f;
                    }
                    float f26 = this.fastPeakEnv * fCoerceIn2 * makeupGain;
                    if (f26 > 0.25f) {
                        fCoerceIn3 = RangesKt.coerceIn((((f26 - 0.25f) * (1.0f - (f2 * 0.8f))) + 0.25f) / f26, 0.18f, 1.0f);
                        if (fCoerceIn3 < f5) {
                            f5 = fCoerceIn3;
                        }
                    } else {
                        fCoerceIn3 = 1.0f;
                    }
                    makeupGain = fCoerceIn2 * fCoerceIn3 * makeupGain;
                }
                LivePcmTapListener livePcmTapListener = GunesAudioProEngine.INSTANCE.getLivePcmTapListener();
                if (livePcmTapListener == null || GunesAudioProEngine.INSTANCE.getActiveSampleRateHz() <= 0) {
                    f = makeupGain;
                } else {
                    int i13 = 0;
                    float f27 = 0.0f;
                    while (i13 < i) {
                        f27 += this.dryBuf[i13];
                        i13++;
                        makeupGain = makeupGain;
                    }
                    f = makeupGain;
                    livePcmTapListener.onRawPcmFrame(f27 / i, GunesAudioProEngine.INSTANCE.getActiveSampleRateHz());
                }
                float f28 = this.wetMixCurrent;
                f3 = 1.0f;
                float f29 = 1.0f - f28;
                int i14 = 0;
                while (i14 < i) {
                    float f30 = this.dryBuf[i14];
                    float f31 = f28;
                    int i15 = i14;
                    float fSoftLimitSample$app_release = GunesAudioProEngine.INSTANCE.softLimitSample$app_release(this.frameBuf[i15] * f);
                    if (f31 < 0.999f) {
                        fSoftLimitSample$app_release = (fSoftLimitSample$app_release * f31) + (f30 * f29);
                    }
                    if (z2 != 0) {
                        byteBufferReplaceOutputBuffer3.putFloat(fSoftLimitSample$app_release);
                    } else {
                        byteBufferReplaceOutputBuffer3.putShort((short) RangesKt.coerceIn(MathKt.roundToInt(fSoftLimitSample$app_release * 32767.0f), -32768, 32767));
                    }
                    i14 = i15 + 1;
                    f28 = f31;
                }
                i5++;
                activeParams = audioDspParams;
                centerVocalFocus = f6;
            }
            if (f5 < 0.99f) {
                float fCoerceIn5 = RangesKt.coerceIn((float) (Math.log10(f5) * (-20.0d)), 0.0f, 24.0f);
                GunesAudioProEngine gunesAudioProEngine2 = GunesAudioProEngine.INSTANCE;
                GunesAudioProEngine.currentCompressionDb = (GunesAudioProEngine.INSTANCE.getCurrentCompressionDb() * 0.65f) + (fCoerceIn5 * 0.35f);
            } else {
                GunesAudioProEngine gunesAudioProEngine3 = GunesAudioProEngine.INSTANCE;
                GunesAudioProEngine.currentCompressionDb = GunesAudioProEngine.INSTANCE.getCurrentCompressionDb() * 0.82f;
            }
            byteBufferReplaceOutputBuffer3.flip();
        }

        @Override // androidx.media3.common.audio.BaseAudioProcessor
        protected void onFlush() {
            ArraysKt.fill$default(this.z1Hpf, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.z2Hpf, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.z1Bass, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.z2Bass, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.z1Mud, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.z2Mud, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.z1Vocal, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.z2Vocal, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.z1Treble, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.z2Treble, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.delayRingL, 0.0f, 0, 0, 6, (Object) null);
            ArraysKt.fill$default(this.delayRingR, 0.0f, 0, 0, 6, (Object) null);
            this.delayWritePos = 0;
            this.ambLpStateL = 0.0f;
            this.ambLpStateR = 0.0f;
            this.fastPeakEnv = 0.0f;
            this.slowRmsEnv = 0.04f;
            GunesAudioProEngine gunesAudioProEngine = GunesAudioProEngine.INSTANCE;
            GunesAudioProEngine.currentCompressionDb = 0.0f;
        }

        @Override // androidx.media3.common.audio.BaseAudioProcessor
        protected void onReset() {
            onFlush();
            GunesAudioProEngine gunesAudioProEngine = GunesAudioProEngine.INSTANCE;
            GunesAudioProEngine.activeSampleRateHz = 0;
            GunesAudioProEngine gunesAudioProEngine2 = GunesAudioProEngine.INSTANCE;
            GunesAudioProEngine.activeChannelCount = 0;
            this.cachedGeneration = -1L;
            this.cachedSampleRate = -1;
        }
    }
}
