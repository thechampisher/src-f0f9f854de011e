package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.core.os.EnvironmentCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.ads.AdError;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.messaging.Constants;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.UInt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlin.text.UStringsKt;

/* JADX INFO: compiled from: MediaTrackMemoryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\bÇ\u0002\u0018\u00002\u00020\u0001:\u000212B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0002JG\u0010\u0013\u001a\u00020\u00052\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\n\b\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0019\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\u001aJ*\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\n\b\u0002\u0010\u001f\u001a\u0004\u0018\u00010\u0005J\u0018\u0010 \u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u0005J\u000e\u0010!\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0012J\u0016\u0010\"\u001a\u00020\u001c2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001e\u001a\u00020\u0005J\u001e\u0010#\u001a\u0004\u0018\u00010\u00052\b\u0010$\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u001f\u001a\u0004\u0018\u00010\u0005JL\u0010%\u001a\u00020\u001c2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010&\u001a\u00020'2\n\b\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u001f\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010(\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010)\u001a\u00020*J\u001e\u0010+\u001a\u00020\u001c2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010)\u001a\u00020*J\u0018\u0010,\u001a\u0004\u0018\u00010-2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u0005J\u0010\u0010.\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010/\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0012J\u0016\u00100\u001a\u00020\u001c2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001e\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u00063"}, d2 = {"Lcom/gunes/tv/MediaTrackMemoryManager;", "", "<init>", "()V", "PREFS_NAME", "", "KEY_GLOBAL_AUDIO_LANG", "KEY_GLOBAL_SUBTITLE_LANG", "PREFIX_AUDIO_LANG", "PREFIX_AUDIO_LABEL", "PREFIX_SUB_TYPE", "PREFIX_SUB_LANG", "PREFIX_SUB_LABEL", "PREFIX_SUB_URI", "PREFIX_SUB_DELAY", "prefs", "Landroid/content/SharedPreferences;", "context", "Landroid/content/Context;", "buildContentKey", "vodStreamId", "episodeNumber", "", "channelId", ImagesContract.URL, TvContractCompat.ProgramColumns.COLUMN_TITLE, "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", "saveContentAudio", "", "contentKey", RemoteConfigConstants.RequestFieldKey.LANGUAGE_CODE, Constants.ScionAnalytics.PARAM_LABEL, "getContentAudioLanguage", "getGlobalAudioLanguage", "setGlobalAudioLanguage", "normalizeLanguageCode", "rawCode", "saveContentSubtitle", "type", "Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;", "uriOrUrl", "delayMs", "", "saveContentSubtitleDelay", "getContentSubtitle", "Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;", "getGlobalSubtitleLanguageOrNull", "getGlobalSubtitleLanguage", "setGlobalSubtitleLanguage", "SubtitleType", "SavedSubtitle", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class MediaTrackMemoryManager {
    public static final int $stable = 0;
    public static final MediaTrackMemoryManager INSTANCE = new MediaTrackMemoryManager();
    private static final String KEY_GLOBAL_AUDIO_LANG = "global_preferred_audio_lang";
    private static final String KEY_GLOBAL_SUBTITLE_LANG = "global_preferred_sub_lang";
    private static final String PREFIX_AUDIO_LABEL = "audio_label_";
    private static final String PREFIX_AUDIO_LANG = "audio_lang_";
    private static final String PREFIX_SUB_DELAY = "sub_delay_";
    private static final String PREFIX_SUB_LABEL = "sub_label_";
    private static final String PREFIX_SUB_LANG = "sub_lang_";
    private static final String PREFIX_SUB_TYPE = "sub_type_";
    private static final String PREFIX_SUB_URI = "sub_uri_";
    private static final String PREFS_NAME = "media_track_memory_prefs";

    /* JADX INFO: compiled from: MediaTrackMemoryManager.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0006\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;", "", "<init>", "(Ljava/lang/String;I)V", "OFF", "EMBEDDED", "EXTERNAL", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum SubtitleType {
        OFF,
        EMBEDDED,
        EXTERNAL;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<SubtitleType> getEntries() {
            return $ENTRIES;
        }
    }

    private MediaTrackMemoryManager() {
    }

    /* JADX INFO: compiled from: MediaTrackMemoryManager.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\t\u0010\u0018\u001a\u00020\tHÆ\u0003JA\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u001eHÖ\u0001J\t\u0010\u001f\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000fR\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006 "}, d2 = {"Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;", "", "type", "Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;", RemoteConfigConstants.RequestFieldKey.LANGUAGE_CODE, "", Constants.ScionAnalytics.PARAM_LABEL, "uriOrUrl", "delayMs", "", "<init>", "(Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V", "getType", "()Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;", "getLanguageCode", "()Ljava/lang/String;", "getLabel", "getUriOrUrl", "getDelayMs", "()J", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class SavedSubtitle {
        public static final int $stable = 0;
        private final long delayMs;
        private final String label;
        private final String languageCode;
        private final SubtitleType type;
        private final String uriOrUrl;

        public static /* synthetic */ SavedSubtitle copy$default(SavedSubtitle savedSubtitle, SubtitleType subtitleType, String str, String str2, String str3, long j, int i, Object obj) {
            if ((i & 1) != 0) {
                subtitleType = savedSubtitle.type;
            }
            if ((i & 2) != 0) {
                str = savedSubtitle.languageCode;
            }
            if ((i & 4) != 0) {
                str2 = savedSubtitle.label;
            }
            if ((i & 8) != 0) {
                str3 = savedSubtitle.uriOrUrl;
            }
            if ((i & 16) != 0) {
                j = savedSubtitle.delayMs;
            }
            long j2 = j;
            return savedSubtitle.copy(subtitleType, str, str2, str3, j2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final SubtitleType getType() {
            return this.type;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getLanguageCode() {
            return this.languageCode;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getLabel() {
            return this.label;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getUriOrUrl() {
            return this.uriOrUrl;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final long getDelayMs() {
            return this.delayMs;
        }

        public final SavedSubtitle copy(SubtitleType type, String languageCode, String label, String uriOrUrl, long delayMs) {
            Intrinsics.checkNotNullParameter(type, "type");
            return new SavedSubtitle(type, languageCode, label, uriOrUrl, delayMs);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SavedSubtitle)) {
                return false;
            }
            SavedSubtitle savedSubtitle = (SavedSubtitle) other;
            return this.type == savedSubtitle.type && Intrinsics.areEqual(this.languageCode, savedSubtitle.languageCode) && Intrinsics.areEqual(this.label, savedSubtitle.label) && Intrinsics.areEqual(this.uriOrUrl, savedSubtitle.uriOrUrl) && this.delayMs == savedSubtitle.delayMs;
        }

        public int hashCode() {
            int iHashCode = this.type.hashCode() * 31;
            String str = this.languageCode;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.label;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.uriOrUrl;
            return ((iHashCode3 + (str3 != null ? str3.hashCode() : 0)) * 31) + Long.hashCode(this.delayMs);
        }

        public String toString() {
            return "SavedSubtitle(type=" + this.type + ", languageCode=" + this.languageCode + ", label=" + this.label + ", uriOrUrl=" + this.uriOrUrl + ", delayMs=" + this.delayMs + ")";
        }

        public SavedSubtitle(SubtitleType type, String str, String str2, String str3, long j) {
            Intrinsics.checkNotNullParameter(type, "type");
            this.type = type;
            this.languageCode = str;
            this.label = str2;
            this.uriOrUrl = str3;
            this.delayMs = j;
        }

        public final SubtitleType getType() {
            return this.type;
        }

        public final String getLanguageCode() {
            return this.languageCode;
        }

        public final String getLabel() {
            return this.label;
        }

        public final String getUriOrUrl() {
            return this.uriOrUrl;
        }

        public final long getDelayMs() {
            return this.delayMs;
        }
    }

    private final SharedPreferences prefs(Context context) {
        SharedPreferences sharedPreferences = context.getApplicationContext().getSharedPreferences(PREFS_NAME, 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        return sharedPreferences;
    }

    public static /* synthetic */ String buildContentKey$default(MediaTrackMemoryManager mediaTrackMemoryManager, String str, Integer num, String str2, String str3, String str4, int i, Object obj) {
        if ((i & 1) != 0) {
            str = null;
        }
        if ((i & 2) != 0) {
            num = null;
        }
        if ((i & 4) != 0) {
            str2 = null;
        }
        if ((i & 8) != 0) {
            str3 = null;
        }
        if ((i & 16) != 0) {
            str4 = null;
        }
        return mediaTrackMemoryManager.buildContentKey(str, num, str2, str3, str4);
    }

    public final String buildContentKey(String vodStreamId, Integer episodeNumber, String channelId, String url, String title) {
        String str;
        String str2 = vodStreamId;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            if (episodeNumber == null || episodeNumber.intValue() <= 0) {
                str = "";
            } else {
                str = "_ep" + episodeNumber;
            }
            return "vod_" + StringsKt.trim((CharSequence) str2).toString() + str;
        }
        String str3 = channelId;
        if (str3 != null && !StringsKt.isBlank(str3)) {
            return "ch_" + StringsKt.trim((CharSequence) str3).toString();
        }
        String str4 = title;
        if (str4 != null && !StringsKt.isBlank(str4)) {
            String lowerCase = StringsKt.trim((CharSequence) str4).toString().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            return "title_" + UStringsKt.m12794toStringV7xB4Y4(UInt.m11476constructorimpl(lowerCase.hashCode()), 16);
        }
        String str5 = url;
        if (str5 != null && !StringsKt.isBlank(str5)) {
            return "url_" + UStringsKt.m12794toStringV7xB4Y4(UInt.m11476constructorimpl(StringsKt.trim((CharSequence) StringsKt.substringBefore$default(url, "?", (String) null, 2, (Object) null)).toString().hashCode()), 16);
        }
        return "generic_playback";
    }

    public static /* synthetic */ void saveContentAudio$default(MediaTrackMemoryManager mediaTrackMemoryManager, Context context, String str, String str2, String str3, int i, Object obj) {
        if ((i & 8) != 0) {
            str3 = null;
        }
        mediaTrackMemoryManager.saveContentAudio(context, str, str2, str3);
    }

    public final void saveContentAudio(Context context, String contentKey, String languageCode, String label) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(contentKey, "contentKey");
        Intrinsics.checkNotNullParameter(languageCode, "languageCode");
        if (StringsKt.isBlank(contentKey) || StringsKt.isBlank(languageCode)) {
            return;
        }
        SharedPreferences.Editor editorEdit = prefs(context).edit();
        String str = PREFIX_AUDIO_LANG + contentKey;
        String lowerCase = languageCode.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        SharedPreferences.Editor editorPutString = editorEdit.putString(str, lowerCase);
        String str2 = PREFIX_AUDIO_LABEL + contentKey;
        if (label == null) {
            label = "";
        }
        SharedPreferences.Editor editorPutString2 = editorPutString.putString(str2, label);
        String lowerCase2 = languageCode.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        editorPutString2.putString(KEY_GLOBAL_AUDIO_LANG, lowerCase2).apply();
    }

    public final String getContentAudioLanguage(Context context, String contentKey) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(contentKey, "contentKey");
        if (StringsKt.isBlank(contentKey)) {
            return null;
        }
        return prefs(context).getString(PREFIX_AUDIO_LANG + contentKey, null);
    }

    public final String getGlobalAudioLanguage(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        String string = prefs(context).getString(KEY_GLOBAL_AUDIO_LANG, "tr");
        return string == null ? "tr" : string;
    }

    public final void setGlobalAudioLanguage(Context context, String languageCode) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(languageCode, "languageCode");
        SharedPreferences.Editor editorEdit = prefs(context).edit();
        String lowerCase = languageCode.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        editorEdit.putString(KEY_GLOBAL_AUDIO_LANG, lowerCase).apply();
    }

    public static /* synthetic */ String normalizeLanguageCode$default(MediaTrackMemoryManager mediaTrackMemoryManager, String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        return mediaTrackMemoryManager.normalizeLanguageCode(str, str2);
    }

    /* JADX WARN: Code duplicated, block: B:143:0x01e7 A[PHI: r6
      0x01e7: PHI (r6v103 java.lang.String) = 
      (r6v1 java.lang.String)
      (r6v2 java.lang.String)
      (r6v3 java.lang.String)
      (r6v83 java.lang.String)
      (r6v104 java.lang.String)
      (r6v104 java.lang.String)
      (r6v104 java.lang.String)
      (r6v104 java.lang.String)
     binds: [B:141:0x01e4, B:138:0x01d8, B:135:0x01cc, B:34:0x00a8, B:145:0x01ef, B:147:0x01f2, B:240:0x01e7, B:241:0x01e7] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:144:0x01ea A[PHI: r6
      0x01ea: PHI (r6v104 java.lang.String) = 
      (r6v1 java.lang.String)
      (r6v2 java.lang.String)
      (r6v3 java.lang.String)
      (r6v5 java.lang.String)
      (r6v7 java.lang.String)
      (r6v9 java.lang.String)
      (r6v11 java.lang.String)
      (r6v13 java.lang.String)
      (r6v15 java.lang.String)
      (r6v17 java.lang.String)
      (r6v19 java.lang.String)
      (r6v21 java.lang.String)
      (r6v23 java.lang.String)
      (r6v25 java.lang.String)
      (r6v27 java.lang.String)
      (r6v29 java.lang.String)
      (r6v30 java.lang.String)
      (r6v33 java.lang.String)
      (r6v34 java.lang.String)
      (r6v37 java.lang.String)
      (r6v40 java.lang.String)
      (r6v43 java.lang.String)
      (r6v46 java.lang.String)
      (r6v49 java.lang.String)
      (r6v52 java.lang.String)
      (r6v55 java.lang.String)
      (r6v58 java.lang.String)
      (r6v61 java.lang.String)
      (r6v64 java.lang.String)
      (r6v67 java.lang.String)
      (r6v70 java.lang.String)
      (r6v73 java.lang.String)
      (r6v76 java.lang.String)
      (r6v79 java.lang.String)
      (r6v82 java.lang.String)
      (r6v86 java.lang.String)
      (r6v88 java.lang.String)
      (r6v105 java.lang.String)
     binds: [B:141:0x01e4, B:138:0x01d8, B:135:0x01cc, B:275:?, B:274:?, B:273:?, B:272:?, B:271:?, B:270:?, B:269:?, B:268:?, B:267:?, B:266:?, B:265:?, B:264:?, B:263:?, B:262:?, B:261:?, B:260:?, B:259:?, B:258:?, B:257:?, B:256:?, B:255:?, B:254:?, B:253:?, B:252:?, B:251:?, B:250:?, B:249:?, B:248:?, B:247:?, B:246:?, B:245:?, B:244:?, B:243:?, B:242:?, B:15:0x0068] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:146:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:164:0x023f  */
    /* JADX WARN: Code duplicated, block: B:34:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:9:0x002b  */
    /* JADX WARN: Failed to find 'out' block for switch in B:14:0x0065. Please report as an issue. */
    public final String normalizeLanguageCode(String rawCode, String label) {
        String strReplace$default;
        String str;
        String strReplace$default2;
        String string;
        int length;
        String string2;
        if (rawCode == null || (string2 = StringsKt.trim((CharSequence) rawCode).toString()) == null) {
            strReplace$default = null;
        } else {
            String lowerCase = string2.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (lowerCase != null) {
                strReplace$default = StringsKt.replace$default(lowerCase, '_', '-', false, 4, (Object) null);
            } else {
                strReplace$default = null;
            }
        }
        if (strReplace$default == null) {
            strReplace$default = "";
        }
        String strSubstringBefore$default = StringsKt.substringBefore$default(strReplace$default, '-', (String) null, 2, (Object) null);
        switch (strSubstringBefore$default.hashCode()) {
            case -1038130864:
                str = "";
                if (strSubstringBefore$default.equals(AdError.UNDEFINED_DOMAIN)) {
                    strSubstringBefore$default = null;
                } else {
                    length = strSubstringBefore$default.length();
                    if (2 <= length || length >= 4) {
                        strSubstringBefore$default = null;
                    } else {
                        String str2 = strSubstringBefore$default;
                        for (int i = 0; i < str2.length(); i++) {
                            char cCharAt = str2.charAt(i);
                            if ('a' > cCharAt || cCharAt >= '{') {
                                strSubstringBefore$default = null;
                            }
                        }
                    }
                }
                break;
            case -284840886:
                str = "";
                if (strSubstringBefore$default.equals(EnvironmentCompat.MEDIA_UNKNOWN)) {
                    strSubstringBefore$default = null;
                } else {
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                break;
            case 0:
                str = "";
                if (strSubstringBefore$default.equals(str)) {
                    strSubstringBefore$default = null;
                } else {
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                break;
            case 3121:
                if (!strSubstringBefore$default.equals(TranslateLanguage.ARABIC)) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = TranslateLanguage.ARABIC;
                str = "";
                break;
            case 3201:
                if (!strSubstringBefore$default.equals("de")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "de";
                str = "";
                break;
            case 3241:
                if (!strSubstringBefore$default.equals("en")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "en";
                str = "";
                break;
            case 3246:
                if (!strSubstringBefore$default.equals("es")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "es";
                str = "";
                break;
            case 3276:
                if (!strSubstringBefore$default.equals("fr")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "fr";
                str = "";
                break;
            case 3371:
                if (!strSubstringBefore$default.equals("it")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "it";
                str = "";
                break;
            case 3383:
                if (!strSubstringBefore$default.equals("ja")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "ja";
                str = "";
                break;
            case 3428:
                if (!strSubstringBefore$default.equals(TranslateLanguage.KOREAN)) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = TranslateLanguage.KOREAN;
                str = "";
                break;
            case 3518:
                if (!strSubstringBefore$default.equals("nl")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "nl";
                str = "";
                break;
            case 3580:
                if (!strSubstringBefore$default.equals(TranslateLanguage.POLISH)) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = TranslateLanguage.POLISH;
                str = "";
                break;
            case 3588:
                if (!strSubstringBefore$default.equals("pt")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "pt";
                str = "";
                break;
            case 3651:
                if (!strSubstringBefore$default.equals("ru")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "ru";
                str = "";
                break;
            case 3710:
                if (!strSubstringBefore$default.equals("tr")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "tr";
                str = "";
                break;
            case 3886:
                if (!strSubstringBefore$default.equals(TranslateLanguage.CHINESE)) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = TranslateLanguage.CHINESE;
                str = "";
                break;
            case 96848:
                if (!strSubstringBefore$default.equals("ara")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = TranslateLanguage.ARABIC;
                str = "";
                break;
            case 98468:
                if (!strSubstringBefore$default.equals("chi")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = TranslateLanguage.CHINESE;
                str = "";
                break;
            case 99348:
                if (!strSubstringBefore$default.equals("deu")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "de";
                str = "";
                break;
            case 99843:
                if (!strSubstringBefore$default.equals("dut")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "nl";
                str = "";
                break;
            case 100574:
                if (!strSubstringBefore$default.equals("eng")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "en";
                str = "";
                break;
            case 101653:
                if (!strSubstringBefore$default.equals("fra")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "fr";
                str = "";
                break;
            case 101657:
                if (!strSubstringBefore$default.equals("fre")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "fr";
                str = "";
                break;
            case 102228:
                if (!strSubstringBefore$default.equals("ger")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "de";
                str = "";
                break;
            case 104598:
                if (!strSubstringBefore$default.equals("ita")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "it";
                str = "";
                break;
            case 105448:
                if (!strSubstringBefore$default.equals("jpn")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "ja";
                str = "";
                break;
            case 106382:
                if (!strSubstringBefore$default.equals("kor")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = TranslateLanguage.KOREAN;
                str = "";
                break;
            case 109158:
                if (!strSubstringBefore$default.equals("nld")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "nl";
                str = "";
                break;
            case 111181:
                if (!strSubstringBefore$default.equals("pol")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = TranslateLanguage.POLISH;
                str = "";
                break;
            case 111187:
                if (!strSubstringBefore$default.equals("por")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "pt";
                str = "";
                break;
            case 111697:
                if (!strSubstringBefore$default.equals("qaa")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                    }
                } else {
                    str = "";
                }
                strSubstringBefore$default = null;
                break;
            case 113296:
                if (!strSubstringBefore$default.equals("rus")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "ru";
                str = "";
                break;
            case 114084:
                if (!strSubstringBefore$default.equals("spa")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "es";
                str = "";
                break;
            case 115217:
                if (!strSubstringBefore$default.equals("tur")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = "tr";
                str = "";
                break;
            case 115947:
                if (!strSubstringBefore$default.equals("und")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                    }
                } else {
                    str = "";
                }
                strSubstringBefore$default = null;
                break;
            case 120577:
                if (!strSubstringBefore$default.equals("zho")) {
                    str = "";
                    length = strSubstringBefore$default.length();
                    if (2 <= length) {
                        strSubstringBefore$default = null;
                    } else {
                        strSubstringBefore$default = null;
                    }
                }
                strSubstringBefore$default = TranslateLanguage.CHINESE;
                str = "";
                break;
            default:
                str = "";
                length = strSubstringBefore$default.length();
                if (2 <= length) {
                    strSubstringBefore$default = null;
                } else {
                    strSubstringBefore$default = null;
                }
                break;
        }
        if (strSubstringBefore$default != null) {
            return strSubstringBefore$default;
        }
        if (label == null || (string = StringsKt.trim((CharSequence) label).toString()) == null) {
            strReplace$default2 = null;
        } else {
            String lowerCase2 = string.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            if (lowerCase2 != null) {
                strReplace$default2 = StringsKt.replace$default(lowerCase2, "̇", "", false, 4, (Object) null);
            } else {
                strReplace$default2 = null;
            }
        }
        if (strReplace$default2 == null) {
            strReplace$default2 = str;
        }
        String str3 = strReplace$default2;
        if (StringsKt.isBlank(str3)) {
            return null;
        }
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "türk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "turk", false, 2, (Object) null)) {
            return "tr";
        }
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "english", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "ingiliz", false, 2, (Object) null)) {
            return "en";
        }
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "deutsch", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "german", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "alman", false, 2, (Object) null)) {
            return "de";
        }
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "français", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "francais", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "french", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "fransız", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "fransiz", false, 2, (Object) null)) {
            return "fr";
        }
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "español", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "espanol", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "spanish", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "ispanyol", false, 2, (Object) null)) {
            return "es";
        }
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "portugu", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "portekiz", false, 2, (Object) null)) {
            return "pt";
        }
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "arab", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "arap", false, 2, (Object) null)) {
            return TranslateLanguage.ARABIC;
        }
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "russ", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "rusça", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "rusca", false, 2, (Object) null)) {
            return "ru";
        }
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "italian", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "italyan", false, 2, (Object) null)) {
            return "it";
        }
        return null;
    }

    public static /* synthetic */ void saveContentSubtitle$default(MediaTrackMemoryManager mediaTrackMemoryManager, Context context, String str, SubtitleType subtitleType, String str2, String str3, String str4, long j, int i, Object obj) {
        if ((i & 8) != 0) {
            str2 = null;
        }
        if ((i & 16) != 0) {
            str3 = null;
        }
        if ((i & 32) != 0) {
            str4 = null;
        }
        if ((i & 64) != 0) {
            j = 0;
        }
        mediaTrackMemoryManager.saveContentSubtitle(context, str, subtitleType, str2, str3, str4, j);
    }

    public final void saveContentSubtitle(Context context, String contentKey, SubtitleType type, String languageCode, String label, String uriOrUrl, long delayMs) {
        String str;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(contentKey, "contentKey");
        Intrinsics.checkNotNullParameter(type, "type");
        if (StringsKt.isBlank(contentKey)) {
            return;
        }
        String strNormalizeLanguageCode = normalizeLanguageCode(languageCode, label);
        SharedPreferences.Editor editorPutString = prefs(context).edit().putString(PREFIX_SUB_TYPE + contentKey, type.name());
        String str2 = PREFIX_SUB_LANG + contentKey;
        if (strNormalizeLanguageCode != null) {
            languageCode = strNormalizeLanguageCode;
        } else if (languageCode == null) {
            languageCode = "";
        }
        SharedPreferences.Editor editorPutString2 = editorPutString.putString(str2, languageCode);
        String str3 = PREFIX_SUB_LABEL + contentKey;
        if (label == null) {
            label = "";
        }
        SharedPreferences.Editor editorPutString3 = editorPutString2.putString(str3, label);
        String str4 = PREFIX_SUB_URI + contentKey;
        if (uriOrUrl == null) {
            uriOrUrl = "";
        }
        SharedPreferences.Editor editorPutLong = editorPutString3.putString(str4, uriOrUrl).putLong(PREFIX_SUB_DELAY + contentKey, delayMs);
        if (type != SubtitleType.OFF && (str = strNormalizeLanguageCode) != null && !StringsKt.isBlank(str)) {
            editorPutLong.putString(KEY_GLOBAL_SUBTITLE_LANG, strNormalizeLanguageCode);
        }
        editorPutLong.apply();
    }

    public final void saveContentSubtitleDelay(Context context, String contentKey, long delayMs) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(contentKey, "contentKey");
        if (StringsKt.isBlank(contentKey)) {
            return;
        }
        prefs(context).edit().putLong(PREFIX_SUB_DELAY + contentKey, delayMs).apply();
    }

    public final SavedSubtitle getContentSubtitle(Context context, String contentKey) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(contentKey, "contentKey");
        if (StringsKt.isBlank(contentKey)) {
            return null;
        }
        SharedPreferences sharedPreferencesPrefs = prefs(context);
        String string = sharedPreferencesPrefs.getString(PREFIX_SUB_TYPE + contentKey, null);
        if (string == null) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            MediaTrackMemoryManager mediaTrackMemoryManager = this;
            objM11376constructorimpl = Result.m11376constructorimpl(SubtitleType.valueOf(string));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        SubtitleType subtitleType = SubtitleType.OFF;
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = subtitleType;
        }
        SubtitleType subtitleType2 = (SubtitleType) objM11376constructorimpl;
        String string2 = sharedPreferencesPrefs.getString(PREFIX_SUB_LANG + contentKey, null);
        String str = (string2 == null || StringsKt.isBlank(string2)) ? null : string2;
        String string3 = sharedPreferencesPrefs.getString(PREFIX_SUB_LABEL + contentKey, null);
        String str2 = (string3 == null || StringsKt.isBlank(string3)) ? null : string3;
        String string4 = sharedPreferencesPrefs.getString(PREFIX_SUB_URI + contentKey, null);
        return new SavedSubtitle(subtitleType2, str, str2, (string4 == null || StringsKt.isBlank(string4)) ? null : string4, sharedPreferencesPrefs.getLong(PREFIX_SUB_DELAY + contentKey, 0L));
    }

    public final String getGlobalSubtitleLanguageOrNull(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        String string = prefs(context).getString(KEY_GLOBAL_SUBTITLE_LANG, null);
        if (string == null) {
            return null;
        }
        return normalizeLanguageCode$default(this, string, null, 2, null);
    }

    public final String getGlobalSubtitleLanguage(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        String globalSubtitleLanguageOrNull = getGlobalSubtitleLanguageOrNull(context);
        return globalSubtitleLanguageOrNull == null ? "tr" : globalSubtitleLanguageOrNull;
    }

    public final void setGlobalSubtitleLanguage(Context context, String languageCode) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(languageCode, "languageCode");
        String strNormalizeLanguageCode$default = normalizeLanguageCode$default(this, languageCode, null, 2, null);
        if (strNormalizeLanguageCode$default == null) {
            strNormalizeLanguageCode$default = StringsKt.trim((CharSequence) languageCode).toString().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(strNormalizeLanguageCode$default, "toLowerCase(...)");
        }
        if (StringsKt.isBlank(strNormalizeLanguageCode$default)) {
            return;
        }
        prefs(context).edit().putString(KEY_GLOBAL_SUBTITLE_LANG, strNormalizeLanguageCode$default).apply();
    }
}
