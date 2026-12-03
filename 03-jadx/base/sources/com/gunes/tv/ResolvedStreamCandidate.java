package com.gunes.tv;

import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: IframeResolverPipeline.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0018\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B]\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b\u0012\u000e\b\u0002\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n\u0012\u0006\u0010\f\u001a\u00020\u0003\u0012\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\bHÆ\u0003J\u000f\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u000b0\nHÆ\u0003J\t\u0010 \u001a\u00020\u0003HÆ\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0003HÆ\u0003Je\u0010\"\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0007\u001a\u00020\b2\u000e\b\u0002\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n2\b\b\u0002\u0010\f\u001a\u00020\u00032\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010#\u001a\u00020$2\b\u0010%\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010&\u001a\u00020'HÖ\u0001J\t\u0010(\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0011R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0011¨\u0006)"}, d2 = {"Lcom/gunes/tv/ResolvedStreamCandidate;", "", "streamUrl", "", "headers", "", "detectedReferer", "detectedFormat", "Lcom/gunes/tv/MediaSourceType;", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "resolverId", "decryptedIframeFallbackUrl", "<init>", "(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V", "getStreamUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "getDetectedReferer", "getDetectedFormat", "()Lcom/gunes/tv/MediaSourceType;", "getSubtitles", "()Ljava/util/List;", "getResolverId", "getDecryptedIframeFallbackUrl", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class ResolvedStreamCandidate {
    public static final int $stable = 8;
    private final String decryptedIframeFallbackUrl;
    private final MediaSourceType detectedFormat;
    private final String detectedReferer;
    private final Map<String, String> headers;
    private final String resolverId;
    private final String streamUrl;
    private final List<IframeVideoExtractor.ExtractedSubtitle> subtitles;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ResolvedStreamCandidate copy$default(ResolvedStreamCandidate resolvedStreamCandidate, String str, Map map, String str2, MediaSourceType mediaSourceType, List list, String str3, String str4, int i, Object obj) {
        if ((i & 1) != 0) {
            str = resolvedStreamCandidate.streamUrl;
        }
        if ((i & 2) != 0) {
            map = resolvedStreamCandidate.headers;
        }
        if ((i & 4) != 0) {
            str2 = resolvedStreamCandidate.detectedReferer;
        }
        if ((i & 8) != 0) {
            mediaSourceType = resolvedStreamCandidate.detectedFormat;
        }
        if ((i & 16) != 0) {
            list = resolvedStreamCandidate.subtitles;
        }
        if ((i & 32) != 0) {
            str3 = resolvedStreamCandidate.resolverId;
        }
        if ((i & 64) != 0) {
            str4 = resolvedStreamCandidate.decryptedIframeFallbackUrl;
        }
        String str5 = str3;
        String str6 = str4;
        List list2 = list;
        String str7 = str2;
        return resolvedStreamCandidate.copy(str, map, str7, mediaSourceType, list2, str5, str6);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getStreamUrl() {
        return this.streamUrl;
    }

    public final Map<String, String> component2() {
        return this.headers;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getDetectedReferer() {
        return this.detectedReferer;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final MediaSourceType getDetectedFormat() {
        return this.detectedFormat;
    }

    public final List<IframeVideoExtractor.ExtractedSubtitle> component5() {
        return this.subtitles;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getResolverId() {
        return this.resolverId;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getDecryptedIframeFallbackUrl() {
        return this.decryptedIframeFallbackUrl;
    }

    public final ResolvedStreamCandidate copy(String streamUrl, Map<String, String> headers, String detectedReferer, MediaSourceType detectedFormat, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, String resolverId, String decryptedIframeFallbackUrl) {
        Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(detectedFormat, "detectedFormat");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        Intrinsics.checkNotNullParameter(resolverId, "resolverId");
        return new ResolvedStreamCandidate(streamUrl, headers, detectedReferer, detectedFormat, subtitles, resolverId, decryptedIframeFallbackUrl);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ResolvedStreamCandidate)) {
            return false;
        }
        ResolvedStreamCandidate resolvedStreamCandidate = (ResolvedStreamCandidate) other;
        return Intrinsics.areEqual(this.streamUrl, resolvedStreamCandidate.streamUrl) && Intrinsics.areEqual(this.headers, resolvedStreamCandidate.headers) && Intrinsics.areEqual(this.detectedReferer, resolvedStreamCandidate.detectedReferer) && this.detectedFormat == resolvedStreamCandidate.detectedFormat && Intrinsics.areEqual(this.subtitles, resolvedStreamCandidate.subtitles) && Intrinsics.areEqual(this.resolverId, resolvedStreamCandidate.resolverId) && Intrinsics.areEqual(this.decryptedIframeFallbackUrl, resolvedStreamCandidate.decryptedIframeFallbackUrl);
    }

    public int hashCode() {
        int iHashCode = ((this.streamUrl.hashCode() * 31) + this.headers.hashCode()) * 31;
        String str = this.detectedReferer;
        int iHashCode2 = (((((((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.detectedFormat.hashCode()) * 31) + this.subtitles.hashCode()) * 31) + this.resolverId.hashCode()) * 31;
        String str2 = this.decryptedIframeFallbackUrl;
        return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
    }

    public String toString() {
        return "ResolvedStreamCandidate(streamUrl=" + this.streamUrl + ", headers=" + this.headers + ", detectedReferer=" + this.detectedReferer + ", detectedFormat=" + this.detectedFormat + ", subtitles=" + this.subtitles + ", resolverId=" + this.resolverId + ", decryptedIframeFallbackUrl=" + this.decryptedIframeFallbackUrl + ")";
    }

    public ResolvedStreamCandidate(String streamUrl, Map<String, String> headers, String str, MediaSourceType detectedFormat, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, String resolverId, String str2) {
        Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(detectedFormat, "detectedFormat");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        Intrinsics.checkNotNullParameter(resolverId, "resolverId");
        this.streamUrl = streamUrl;
        this.headers = headers;
        this.detectedReferer = str;
        this.detectedFormat = detectedFormat;
        this.subtitles = subtitles;
        this.resolverId = resolverId;
        this.decryptedIframeFallbackUrl = str2;
    }

    public final String getStreamUrl() {
        return this.streamUrl;
    }

    public final Map<String, String> getHeaders() {
        return this.headers;
    }

    public final String getDetectedReferer() {
        return this.detectedReferer;
    }

    public /* synthetic */ ResolvedStreamCandidate(String str, Map map, String str2, MediaSourceType mediaSourceType, List list, String str3, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, map, (i & 4) != 0 ? null : str2, (i & 8) != 0 ? MediaSourceType.HLS : mediaSourceType, (i & 16) != 0 ? CollectionsKt.emptyList() : list, str3, (i & 64) != 0 ? null : str4);
    }

    public final MediaSourceType getDetectedFormat() {
        return this.detectedFormat;
    }

    public final List<IframeVideoExtractor.ExtractedSubtitle> getSubtitles() {
        return this.subtitles;
    }

    public final String getResolverId() {
        return this.resolverId;
    }

    public final String getDecryptedIframeFallbackUrl() {
        return this.decryptedIframeFallbackUrl;
    }
}
