package com.gunes.tv;

import androidx.autofill.HintConstants;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProviderModels.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b%\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B}\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u000b\u001a\u00020\u0003\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010$\u001a\u00020\u0003HÆ\u0003J\u000b\u0010%\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010&\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0085\u0001\u0010'\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00032\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010(\u001a\u00020)2\b\u0010*\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010+\u001a\u00020,HÖ\u0001J\t\u0010-\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0011R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0011R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0011R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0011R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0011R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0011R\u0011\u0010\u000b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0011R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0011R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0011¨\u0006."}, d2 = {"Lcom/gunes/tv/MacProvider;", "", "name", "", "portalUrl", "macAddress", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "userAgent", "referer", "origin", "stableId", "posterUrl", "epgSource", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getPortalUrl", "getMacAddress", "getUsername", "getPassword", "getUserAgent", "getReferer", "getOrigin", "getStableId", "getPosterUrl", "getEpgSource", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class MacProvider {
    public static final int $stable = 0;
    private final String epgSource;
    private final String macAddress;
    private final String name;
    private final String origin;
    private final String password;
    private final String portalUrl;
    private final String posterUrl;
    private final String referer;
    private final String stableId;
    private final String userAgent;
    private final String username;

    public static /* synthetic */ MacProvider copy$default(MacProvider macProvider, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, int i, Object obj) {
        if ((i & 1) != 0) {
            str = macProvider.name;
        }
        if ((i & 2) != 0) {
            str2 = macProvider.portalUrl;
        }
        if ((i & 4) != 0) {
            str3 = macProvider.macAddress;
        }
        if ((i & 8) != 0) {
            str4 = macProvider.username;
        }
        if ((i & 16) != 0) {
            str5 = macProvider.password;
        }
        if ((i & 32) != 0) {
            str6 = macProvider.userAgent;
        }
        if ((i & 64) != 0) {
            str7 = macProvider.referer;
        }
        if ((i & 128) != 0) {
            str8 = macProvider.origin;
        }
        if ((i & 256) != 0) {
            str9 = macProvider.stableId;
        }
        if ((i & 512) != 0) {
            str10 = macProvider.posterUrl;
        }
        if ((i & 1024) != 0) {
            str11 = macProvider.epgSource;
        }
        String str12 = str10;
        String str13 = str11;
        String str14 = str8;
        String str15 = str9;
        String str16 = str6;
        String str17 = str7;
        String str18 = str5;
        String str19 = str3;
        return macProvider.copy(str, str2, str19, str4, str18, str16, str17, str14, str15, str12, str13);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final String getEpgSource() {
        return this.epgSource;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getPortalUrl() {
        return this.portalUrl;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getMacAddress() {
        return this.macAddress;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getUsername() {
        return this.username;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getPassword() {
        return this.password;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getUserAgent() {
        return this.userAgent;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getReferer() {
        return this.referer;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getOrigin() {
        return this.origin;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getStableId() {
        return this.stableId;
    }

    public final MacProvider copy(String name, String portalUrl, String macAddress, String username, String password, String userAgent, String referer, String origin, String stableId, String posterUrl, String epgSource) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(portalUrl, "portalUrl");
        Intrinsics.checkNotNullParameter(macAddress, "macAddress");
        Intrinsics.checkNotNullParameter(stableId, "stableId");
        return new MacProvider(name, portalUrl, macAddress, username, password, userAgent, referer, origin, stableId, posterUrl, epgSource);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MacProvider)) {
            return false;
        }
        MacProvider macProvider = (MacProvider) other;
        return Intrinsics.areEqual(this.name, macProvider.name) && Intrinsics.areEqual(this.portalUrl, macProvider.portalUrl) && Intrinsics.areEqual(this.macAddress, macProvider.macAddress) && Intrinsics.areEqual(this.username, macProvider.username) && Intrinsics.areEqual(this.password, macProvider.password) && Intrinsics.areEqual(this.userAgent, macProvider.userAgent) && Intrinsics.areEqual(this.referer, macProvider.referer) && Intrinsics.areEqual(this.origin, macProvider.origin) && Intrinsics.areEqual(this.stableId, macProvider.stableId) && Intrinsics.areEqual(this.posterUrl, macProvider.posterUrl) && Intrinsics.areEqual(this.epgSource, macProvider.epgSource);
    }

    public int hashCode() {
        int iHashCode = ((((this.name.hashCode() * 31) + this.portalUrl.hashCode()) * 31) + this.macAddress.hashCode()) * 31;
        String str = this.username;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.password;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.userAgent;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.referer;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.origin;
        int iHashCode6 = (((iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31) + this.stableId.hashCode()) * 31;
        String str6 = this.posterUrl;
        int iHashCode7 = (iHashCode6 + (str6 == null ? 0 : str6.hashCode())) * 31;
        String str7 = this.epgSource;
        return iHashCode7 + (str7 != null ? str7.hashCode() : 0);
    }

    public String toString() {
        return "MacProvider(name=" + this.name + ", portalUrl=" + this.portalUrl + ", macAddress=" + this.macAddress + ", username=" + this.username + ", password=" + this.password + ", userAgent=" + this.userAgent + ", referer=" + this.referer + ", origin=" + this.origin + ", stableId=" + this.stableId + ", posterUrl=" + this.posterUrl + ", epgSource=" + this.epgSource + ")";
    }

    public MacProvider(String name, String portalUrl, String macAddress, String str, String str2, String str3, String str4, String str5, String stableId, String str6, String str7) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(portalUrl, "portalUrl");
        Intrinsics.checkNotNullParameter(macAddress, "macAddress");
        Intrinsics.checkNotNullParameter(stableId, "stableId");
        this.name = name;
        this.portalUrl = portalUrl;
        this.macAddress = macAddress;
        this.username = str;
        this.password = str2;
        this.userAgent = str3;
        this.referer = str4;
        this.origin = str5;
        this.stableId = stableId;
        this.posterUrl = str6;
        this.epgSource = str7;
    }

    public final String getName() {
        return this.name;
    }

    public final String getPortalUrl() {
        return this.portalUrl;
    }

    public final String getMacAddress() {
        return this.macAddress;
    }

    public final String getUsername() {
        return this.username;
    }

    public final String getPassword() {
        return this.password;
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
    public /* synthetic */ MacProvider(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, int i, DefaultConstructorMarker defaultConstructorMarker) {
        str4 = (i & 8) != 0 ? null : str4;
        str5 = (i & 16) != 0 ? null : str5;
        str6 = (i & 32) != 0 ? null : str6;
        str7 = (i & 64) != 0 ? null : str7;
        str8 = (i & 128) != 0 ? null : str8;
        if ((i & 256) != 0) {
            str9 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(str9, "toString(...)");
        }
        this(str, str2, str3, str4, str5, str6, str7, str8, str9, (i & 512) != 0 ? null : str10, (i & 1024) != 0 ? null : str11);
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
