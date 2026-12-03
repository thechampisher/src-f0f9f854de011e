package com.gunes.tv;

import java.util.UUID;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProviderModels.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u001f\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001Be\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\n\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0006HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0003HÆ\u0003Jm\u0010\"\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\n\u001a\u00020\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010#\u001a\u00020\u00062\b\u0010$\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010%\u001a\u00020&HÖ\u0001J\t\u0010'\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0012R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0010R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0010R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0010R\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0010R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0010¨\u0006("}, d2 = {"Lcom/gunes/tv/HtmlProvider;", "", "name", "", "source", "isFile", "", "userAgent", "referer", "origin", "stableId", "posterUrl", "epgSource", "<init>", "(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getSource", "()Z", "getUserAgent", "getReferer", "getOrigin", "getStableId", "getPosterUrl", "getEpgSource", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class HtmlProvider {
    public static final int $stable = 0;
    private final String epgSource;
    private final boolean isFile;
    private final String name;
    private final String origin;
    private final String posterUrl;
    private final String referer;
    private final String source;
    private final String stableId;
    private final String userAgent;

    public static /* synthetic */ HtmlProvider copy$default(HtmlProvider htmlProvider, String str, String str2, boolean z, String str3, String str4, String str5, String str6, String str7, String str8, int i, Object obj) {
        if ((i & 1) != 0) {
            str = htmlProvider.name;
        }
        if ((i & 2) != 0) {
            str2 = htmlProvider.source;
        }
        if ((i & 4) != 0) {
            z = htmlProvider.isFile;
        }
        if ((i & 8) != 0) {
            str3 = htmlProvider.userAgent;
        }
        if ((i & 16) != 0) {
            str4 = htmlProvider.referer;
        }
        if ((i & 32) != 0) {
            str5 = htmlProvider.origin;
        }
        if ((i & 64) != 0) {
            str6 = htmlProvider.stableId;
        }
        if ((i & 128) != 0) {
            str7 = htmlProvider.posterUrl;
        }
        if ((i & 256) != 0) {
            str8 = htmlProvider.epgSource;
        }
        String str9 = str7;
        String str10 = str8;
        String str11 = str5;
        String str12 = str6;
        String str13 = str4;
        boolean z2 = z;
        return htmlProvider.copy(str, str2, z2, str3, str13, str11, str12, str9, str10);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getSource() {
        return this.source;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getIsFile() {
        return this.isFile;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getUserAgent() {
        return this.userAgent;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getReferer() {
        return this.referer;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getOrigin() {
        return this.origin;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getStableId() {
        return this.stableId;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getEpgSource() {
        return this.epgSource;
    }

    public final HtmlProvider copy(String name, String source, boolean isFile, String userAgent, String referer, String origin, String stableId, String posterUrl, String epgSource) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(source, "source");
        Intrinsics.checkNotNullParameter(stableId, "stableId");
        return new HtmlProvider(name, source, isFile, userAgent, referer, origin, stableId, posterUrl, epgSource);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof HtmlProvider)) {
            return false;
        }
        HtmlProvider htmlProvider = (HtmlProvider) other;
        return Intrinsics.areEqual(this.name, htmlProvider.name) && Intrinsics.areEqual(this.source, htmlProvider.source) && this.isFile == htmlProvider.isFile && Intrinsics.areEqual(this.userAgent, htmlProvider.userAgent) && Intrinsics.areEqual(this.referer, htmlProvider.referer) && Intrinsics.areEqual(this.origin, htmlProvider.origin) && Intrinsics.areEqual(this.stableId, htmlProvider.stableId) && Intrinsics.areEqual(this.posterUrl, htmlProvider.posterUrl) && Intrinsics.areEqual(this.epgSource, htmlProvider.epgSource);
    }

    public int hashCode() {
        int iHashCode = ((((this.name.hashCode() * 31) + this.source.hashCode()) * 31) + Boolean.hashCode(this.isFile)) * 31;
        String str = this.userAgent;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.referer;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.origin;
        int iHashCode4 = (((iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31) + this.stableId.hashCode()) * 31;
        String str4 = this.posterUrl;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.epgSource;
        return iHashCode5 + (str5 != null ? str5.hashCode() : 0);
    }

    public String toString() {
        return "HtmlProvider(name=" + this.name + ", source=" + this.source + ", isFile=" + this.isFile + ", userAgent=" + this.userAgent + ", referer=" + this.referer + ", origin=" + this.origin + ", stableId=" + this.stableId + ", posterUrl=" + this.posterUrl + ", epgSource=" + this.epgSource + ")";
    }

    public HtmlProvider(String name, String source, boolean z, String str, String str2, String str3, String stableId, String str4, String str5) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(source, "source");
        Intrinsics.checkNotNullParameter(stableId, "stableId");
        this.name = name;
        this.source = source;
        this.isFile = z;
        this.userAgent = str;
        this.referer = str2;
        this.origin = str3;
        this.stableId = stableId;
        this.posterUrl = str4;
        this.epgSource = str5;
    }

    public final String getName() {
        return this.name;
    }

    public final String getSource() {
        return this.source;
    }

    public final boolean isFile() {
        return this.isFile;
    }

    public final String getUserAgent() {
        return this.userAgent;
    }

    public final String getReferer() {
        return this.referer;
    }

    public final String getOrigin() {
        return this.origin;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ HtmlProvider(String str, String str2, boolean z, String str3, String str4, String str5, String str6, String str7, String str8, int i, DefaultConstructorMarker defaultConstructorMarker) {
        str3 = (i & 8) != 0 ? null : str3;
        str4 = (i & 16) != 0 ? null : str4;
        str5 = (i & 32) != 0 ? null : str5;
        if ((i & 64) != 0) {
            str6 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(str6, "toString(...)");
        }
        this(str, str2, z, str3, str4, str5, str6, (i & 128) != 0 ? null : str7, (i & 256) != 0 ? null : str8);
    }

    public final String getStableId() {
        return this.stableId;
    }

    public final String getPosterUrl() {
        return this.posterUrl;
    }

    public final String getEpgSource() {
        return this.epgSource;
    }
}
