package com.gunes.tv;

import java.util.UUID;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProviderModels.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u001f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001Bg\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\t\u001a\u00020\u0003\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003Jm\u0010!\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\"\u001a\u00020#2\b\u0010$\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010%\u001a\u00020&HÖ\u0001J\t\u0010'\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000fR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000fR\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000fR\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u000fR\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u000f¨\u0006("}, d2 = {"Lcom/gunes/tv/MediaHubProvider;", "", "name", "", "serverUrl", "catalogId", "userAgent", "referer", "origin", "stableId", "posterUrl", "epgSource", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getServerUrl", "getCatalogId", "getUserAgent", "getReferer", "getOrigin", "getStableId", "getPosterUrl", "getEpgSource", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class MediaHubProvider {
    public static final int $stable = 0;
    private final String catalogId;
    private final String epgSource;
    private final String name;
    private final String origin;
    private final String posterUrl;
    private final String referer;
    private final String serverUrl;
    private final String stableId;
    private final String userAgent;

    public static /* synthetic */ MediaHubProvider copy$default(MediaHubProvider mediaHubProvider, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, int i, Object obj) {
        if ((i & 1) != 0) {
            str = mediaHubProvider.name;
        }
        if ((i & 2) != 0) {
            str2 = mediaHubProvider.serverUrl;
        }
        if ((i & 4) != 0) {
            str3 = mediaHubProvider.catalogId;
        }
        if ((i & 8) != 0) {
            str4 = mediaHubProvider.userAgent;
        }
        if ((i & 16) != 0) {
            str5 = mediaHubProvider.referer;
        }
        if ((i & 32) != 0) {
            str6 = mediaHubProvider.origin;
        }
        if ((i & 64) != 0) {
            str7 = mediaHubProvider.stableId;
        }
        if ((i & 128) != 0) {
            str8 = mediaHubProvider.posterUrl;
        }
        if ((i & 256) != 0) {
            str9 = mediaHubProvider.epgSource;
        }
        String str10 = str8;
        String str11 = str9;
        String str12 = str6;
        String str13 = str7;
        String str14 = str5;
        String str15 = str3;
        return mediaHubProvider.copy(str, str2, str15, str4, str14, str12, str13, str10, str11);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getServerUrl() {
        return this.serverUrl;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getCatalogId() {
        return this.catalogId;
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

    public final MediaHubProvider copy(String name, String serverUrl, String catalogId, String userAgent, String referer, String origin, String stableId, String posterUrl, String epgSource) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(serverUrl, "serverUrl");
        Intrinsics.checkNotNullParameter(catalogId, "catalogId");
        Intrinsics.checkNotNullParameter(stableId, "stableId");
        return new MediaHubProvider(name, serverUrl, catalogId, userAgent, referer, origin, stableId, posterUrl, epgSource);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MediaHubProvider)) {
            return false;
        }
        MediaHubProvider mediaHubProvider = (MediaHubProvider) other;
        return Intrinsics.areEqual(this.name, mediaHubProvider.name) && Intrinsics.areEqual(this.serverUrl, mediaHubProvider.serverUrl) && Intrinsics.areEqual(this.catalogId, mediaHubProvider.catalogId) && Intrinsics.areEqual(this.userAgent, mediaHubProvider.userAgent) && Intrinsics.areEqual(this.referer, mediaHubProvider.referer) && Intrinsics.areEqual(this.origin, mediaHubProvider.origin) && Intrinsics.areEqual(this.stableId, mediaHubProvider.stableId) && Intrinsics.areEqual(this.posterUrl, mediaHubProvider.posterUrl) && Intrinsics.areEqual(this.epgSource, mediaHubProvider.epgSource);
    }

    public int hashCode() {
        int iHashCode = ((((this.name.hashCode() * 31) + this.serverUrl.hashCode()) * 31) + this.catalogId.hashCode()) * 31;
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
        return "MediaHubProvider(name=" + this.name + ", serverUrl=" + this.serverUrl + ", catalogId=" + this.catalogId + ", userAgent=" + this.userAgent + ", referer=" + this.referer + ", origin=" + this.origin + ", stableId=" + this.stableId + ", posterUrl=" + this.posterUrl + ", epgSource=" + this.epgSource + ")";
    }

    public MediaHubProvider(String name, String serverUrl, String catalogId, String str, String str2, String str3, String stableId, String str4, String str5) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(serverUrl, "serverUrl");
        Intrinsics.checkNotNullParameter(catalogId, "catalogId");
        Intrinsics.checkNotNullParameter(stableId, "stableId");
        this.name = name;
        this.serverUrl = serverUrl;
        this.catalogId = catalogId;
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

    public final String getServerUrl() {
        return this.serverUrl;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ MediaHubProvider(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, int i, DefaultConstructorMarker defaultConstructorMarker) {
        String str10;
        String str11 = (i & 4) != 0 ? "iptv" : str3;
        String str12 = (i & 8) != 0 ? null : str4;
        String str13 = (i & 16) != 0 ? null : str5;
        String str14 = (i & 32) != 0 ? null : str6;
        if ((i & 64) != 0) {
            String string = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            str10 = string;
        } else {
            str10 = str7;
        }
        this(str, str2, str11, str12, str13, str14, str10, (i & 128) != 0 ? null : str8, (i & 256) != 0 ? null : str9);
    }

    public final String getCatalogId() {
        return this.catalogId;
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
