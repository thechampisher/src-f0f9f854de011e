package com.gunes.tv;

import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: PlayerFragmentVodPlayback.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B=\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007\u0012\b\b\u0002\u0010\t\u001a\u00020\n¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\u000f\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\b0\u0007HÆ\u0003J\t\u0010\u0018\u001a\u00020\nHÆ\u0003JC\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u00072\b\b\u0002\u0010\t\u001a\u00020\nHÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u001eHÖ\u0001J\t\u0010\u001f\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0017\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014¨\u0006 "}, d2 = {"Lcom/gunes/tv/DirectStreamResolution;", "", "streamUrl", "", "headers", "", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "format", "Lcom/gunes/tv/MediaSourceType;", "<init>", "(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;)V", "getStreamUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "getSubtitles", "()Ljava/util/List;", "getFormat", "()Lcom/gunes/tv/MediaSourceType;", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class DirectStreamResolution {
    private final MediaSourceType format;
    private final Map<String, String> headers;
    private final String streamUrl;
    private final List<IframeVideoExtractor.ExtractedSubtitle> subtitles;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ DirectStreamResolution copy$default(DirectStreamResolution directStreamResolution, String str, Map map, List list, MediaSourceType mediaSourceType, int i, Object obj) {
        if ((i & 1) != 0) {
            str = directStreamResolution.streamUrl;
        }
        if ((i & 2) != 0) {
            map = directStreamResolution.headers;
        }
        if ((i & 4) != 0) {
            list = directStreamResolution.subtitles;
        }
        if ((i & 8) != 0) {
            mediaSourceType = directStreamResolution.format;
        }
        return directStreamResolution.copy(str, map, list, mediaSourceType);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getStreamUrl() {
        return this.streamUrl;
    }

    public final Map<String, String> component2() {
        return this.headers;
    }

    public final List<IframeVideoExtractor.ExtractedSubtitle> component3() {
        return this.subtitles;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final MediaSourceType getFormat() {
        return this.format;
    }

    public final DirectStreamResolution copy(String streamUrl, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, MediaSourceType format) {
        Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        Intrinsics.checkNotNullParameter(format, "format");
        return new DirectStreamResolution(streamUrl, headers, subtitles, format);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof DirectStreamResolution)) {
            return false;
        }
        DirectStreamResolution directStreamResolution = (DirectStreamResolution) other;
        return Intrinsics.areEqual(this.streamUrl, directStreamResolution.streamUrl) && Intrinsics.areEqual(this.headers, directStreamResolution.headers) && Intrinsics.areEqual(this.subtitles, directStreamResolution.subtitles) && this.format == directStreamResolution.format;
    }

    public int hashCode() {
        return (((((this.streamUrl.hashCode() * 31) + this.headers.hashCode()) * 31) + this.subtitles.hashCode()) * 31) + this.format.hashCode();
    }

    public String toString() {
        return "DirectStreamResolution(streamUrl=" + this.streamUrl + ", headers=" + this.headers + ", subtitles=" + this.subtitles + ", format=" + this.format + ")";
    }

    public DirectStreamResolution(String streamUrl, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, MediaSourceType format) {
        Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        Intrinsics.checkNotNullParameter(format, "format");
        this.streamUrl = streamUrl;
        this.headers = headers;
        this.subtitles = subtitles;
        this.format = format;
    }

    public final String getStreamUrl() {
        return this.streamUrl;
    }

    public final Map<String, String> getHeaders() {
        return this.headers;
    }

    public /* synthetic */ DirectStreamResolution(String str, Map map, List list, MediaSourceType mediaSourceType, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, map, (i & 4) != 0 ? CollectionsKt.emptyList() : list, (i & 8) != 0 ? MediaSourceType.HLS : mediaSourceType);
    }

    public final List<IframeVideoExtractor.ExtractedSubtitle> getSubtitles() {
        return this.subtitles;
    }

    public final MediaSourceType getFormat() {
        return this.format;
    }
}
