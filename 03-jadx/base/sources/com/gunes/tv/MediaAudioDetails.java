package com.gunes.tv;

import java.util.ArrayList;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: PlayerMediaInfoHelper.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B7\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u0007\u0010\bJ\u0006\u0010\u000e\u001a\u00020\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J9\u0010\u0013\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/MediaAudioDetails;", "", "codecLabel", "", "channelsLabel", "sampleRateLabel", "languageLabel", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getCodecLabel", "()Ljava/lang/String;", "getChannelsLabel", "getSampleRateLabel", "getLanguageLabel", "toDisplayText", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class MediaAudioDetails {
    public static final int $stable = 0;
    private final String channelsLabel;
    private final String codecLabel;
    private final String languageLabel;
    private final String sampleRateLabel;

    public MediaAudioDetails() {
        this(null, null, null, null, 15, null);
    }

    public static /* synthetic */ MediaAudioDetails copy$default(MediaAudioDetails mediaAudioDetails, String str, String str2, String str3, String str4, int i, Object obj) {
        if ((i & 1) != 0) {
            str = mediaAudioDetails.codecLabel;
        }
        if ((i & 2) != 0) {
            str2 = mediaAudioDetails.channelsLabel;
        }
        if ((i & 4) != 0) {
            str3 = mediaAudioDetails.sampleRateLabel;
        }
        if ((i & 8) != 0) {
            str4 = mediaAudioDetails.languageLabel;
        }
        return mediaAudioDetails.copy(str, str2, str3, str4);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getCodecLabel() {
        return this.codecLabel;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getChannelsLabel() {
        return this.channelsLabel;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getSampleRateLabel() {
        return this.sampleRateLabel;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getLanguageLabel() {
        return this.languageLabel;
    }

    public final MediaAudioDetails copy(String codecLabel, String channelsLabel, String sampleRateLabel, String languageLabel) {
        return new MediaAudioDetails(codecLabel, channelsLabel, sampleRateLabel, languageLabel);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MediaAudioDetails)) {
            return false;
        }
        MediaAudioDetails mediaAudioDetails = (MediaAudioDetails) other;
        return Intrinsics.areEqual(this.codecLabel, mediaAudioDetails.codecLabel) && Intrinsics.areEqual(this.channelsLabel, mediaAudioDetails.channelsLabel) && Intrinsics.areEqual(this.sampleRateLabel, mediaAudioDetails.sampleRateLabel) && Intrinsics.areEqual(this.languageLabel, mediaAudioDetails.languageLabel);
    }

    public int hashCode() {
        String str = this.codecLabel;
        int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
        String str2 = this.channelsLabel;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.sampleRateLabel;
        int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.languageLabel;
        return iHashCode3 + (str4 != null ? str4.hashCode() : 0);
    }

    public String toString() {
        return "MediaAudioDetails(codecLabel=" + this.codecLabel + ", channelsLabel=" + this.channelsLabel + ", sampleRateLabel=" + this.sampleRateLabel + ", languageLabel=" + this.languageLabel + ")";
    }

    public MediaAudioDetails(String str, String str2, String str3, String str4) {
        this.codecLabel = str;
        this.channelsLabel = str2;
        this.sampleRateLabel = str3;
        this.languageLabel = str4;
    }

    public /* synthetic */ MediaAudioDetails(String str, String str2, String str3, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : str4);
    }

    public final String getCodecLabel() {
        return this.codecLabel;
    }

    public final String getChannelsLabel() {
        return this.channelsLabel;
    }

    public final String getSampleRateLabel() {
        return this.sampleRateLabel;
    }

    public final String getLanguageLabel() {
        return this.languageLabel;
    }

    public final String toDisplayText() {
        ArrayList arrayList = new ArrayList();
        String str = this.codecLabel;
        if (str != null && str.length() != 0) {
            arrayList.add(this.codecLabel);
        }
        String str2 = this.channelsLabel;
        if (str2 != null && str2.length() != 0) {
            arrayList.add(this.channelsLabel);
        }
        String str3 = this.sampleRateLabel;
        if (str3 != null && str3.length() != 0) {
            arrayList.add(this.sampleRateLabel);
        }
        String str4 = this.languageLabel;
        if (str4 != null && str4.length() != 0) {
            String str5 = this.languageLabel;
            Locale locale = Locale.getDefault();
            Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
            String upperCase = str5.toUpperCase(locale);
            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
            arrayList.add(upperCase);
        }
        return CollectionsKt.joinToString$default(arrayList, " • ", null, null, 0, null, null, 62, null);
    }
}
