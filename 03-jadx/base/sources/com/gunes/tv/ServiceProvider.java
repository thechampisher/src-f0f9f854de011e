package com.gunes.tv;

import com.google.android.gms.common.internal.ImagesContract;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProviderModels.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u001c\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B]\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\b\u001a\u00020\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003HÆ\u0003Jc\u0010\u001e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\"\u001a\u00020#HÖ\u0001J\t\u0010$\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000eR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000eR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000eR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000eR\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000e¨\u0006%"}, d2 = {"Lcom/gunes/tv/ServiceProvider;", "", "name", "", ImagesContract.URL, "userAgent", "referer", "origin", "stableId", "posterUrl", "epgSource", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getUrl", "getUserAgent", "getReferer", "getOrigin", "getStableId", "getPosterUrl", "getEpgSource", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class ServiceProvider {
    public static final int $stable = 0;
    private final String epgSource;
    private final String name;
    private final String origin;
    private final String posterUrl;
    private final String referer;
    private final String stableId;
    private final String url;
    private final String userAgent;

    public static /* synthetic */ ServiceProvider copy$default(ServiceProvider serviceProvider, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, int i, Object obj) {
        if ((i & 1) != 0) {
            str = serviceProvider.name;
        }
        if ((i & 2) != 0) {
            str2 = serviceProvider.url;
        }
        if ((i & 4) != 0) {
            str3 = serviceProvider.userAgent;
        }
        if ((i & 8) != 0) {
            str4 = serviceProvider.referer;
        }
        if ((i & 16) != 0) {
            str5 = serviceProvider.origin;
        }
        if ((i & 32) != 0) {
            str6 = serviceProvider.stableId;
        }
        if ((i & 64) != 0) {
            str7 = serviceProvider.posterUrl;
        }
        if ((i & 128) != 0) {
            str8 = serviceProvider.epgSource;
        }
        String str9 = str7;
        String str10 = str8;
        String str11 = str5;
        String str12 = str6;
        return serviceProvider.copy(str, str2, str3, str4, str11, str12, str9, str10);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getUserAgent() {
        return this.userAgent;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getReferer() {
        return this.referer;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getOrigin() {
        return this.origin;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getStableId() {
        return this.stableId;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getEpgSource() {
        return this.epgSource;
    }

    public final ServiceProvider copy(String name, String url, String userAgent, String referer, String origin, String stableId, String posterUrl, String epgSource) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(stableId, "stableId");
        return new ServiceProvider(name, url, userAgent, referer, origin, stableId, posterUrl, epgSource);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ServiceProvider)) {
            return false;
        }
        ServiceProvider serviceProvider = (ServiceProvider) other;
        return Intrinsics.areEqual(this.name, serviceProvider.name) && Intrinsics.areEqual(this.url, serviceProvider.url) && Intrinsics.areEqual(this.userAgent, serviceProvider.userAgent) && Intrinsics.areEqual(this.referer, serviceProvider.referer) && Intrinsics.areEqual(this.origin, serviceProvider.origin) && Intrinsics.areEqual(this.stableId, serviceProvider.stableId) && Intrinsics.areEqual(this.posterUrl, serviceProvider.posterUrl) && Intrinsics.areEqual(this.epgSource, serviceProvider.epgSource);
    }

    public int hashCode() {
        int iHashCode = ((this.name.hashCode() * 31) + this.url.hashCode()) * 31;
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
        return "ServiceProvider(name=" + this.name + ", url=" + this.url + ", userAgent=" + this.userAgent + ", referer=" + this.referer + ", origin=" + this.origin + ", stableId=" + this.stableId + ", posterUrl=" + this.posterUrl + ", epgSource=" + this.epgSource + ")";
    }

    public ServiceProvider(String name, String url, String str, String str2, String str3, String stableId, String str4, String str5) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(stableId, "stableId");
        this.name = name;
        this.url = url;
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

    public final String getUrl() {
        return this.url;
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
    public /* synthetic */ ServiceProvider(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, int i, DefaultConstructorMarker defaultConstructorMarker) {
        str3 = (i & 4) != 0 ? null : str3;
        str4 = (i & 8) != 0 ? null : str4;
        str5 = (i & 16) != 0 ? null : str5;
        if ((i & 32) != 0) {
            str6 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(str6, "toString(...)");
        }
        this(str, str2, str3, str4, str5, str6, (i & 64) != 0 ? null : str7, (i & 128) != 0 ? null : str8);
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
