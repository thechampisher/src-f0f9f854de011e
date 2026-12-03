package com.gunes.tv;

import androidx.autofill.HintConstants;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProviderModels.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\"\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001Bm\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\n\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010!\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\u0003HÆ\u0003Jw\u0010$\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\n\u001a\u00020\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010%\u001a\u00020&2\b\u0010'\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010(\u001a\u00020)HÖ\u0001J\t\u0010*\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0010R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0010R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0010R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0010R\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0010R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0010¨\u0006+"}, d2 = {"Lcom/gunes/tv/XtreamProvider;", "", "name", "", "serverUrl", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "userAgent", "referer", "origin", "stableId", "posterUrl", "epgSource", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getServerUrl", "getUsername", "getPassword", "getUserAgent", "getReferer", "getOrigin", "getStableId", "getPosterUrl", "getEpgSource", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class XtreamProvider {
    public static final int $stable = 0;
    private final String epgSource;
    private final String name;
    private final String origin;
    private final String password;
    private final String posterUrl;
    private final String referer;
    private final String serverUrl;
    private final String stableId;
    private final String userAgent;
    private final String username;

    public static /* synthetic */ XtreamProvider copy$default(XtreamProvider xtreamProvider, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, int i, Object obj) {
        if ((i & 1) != 0) {
            str = xtreamProvider.name;
        }
        if ((i & 2) != 0) {
            str2 = xtreamProvider.serverUrl;
        }
        if ((i & 4) != 0) {
            str3 = xtreamProvider.username;
        }
        if ((i & 8) != 0) {
            str4 = xtreamProvider.password;
        }
        if ((i & 16) != 0) {
            str5 = xtreamProvider.userAgent;
        }
        if ((i & 32) != 0) {
            str6 = xtreamProvider.referer;
        }
        if ((i & 64) != 0) {
            str7 = xtreamProvider.origin;
        }
        if ((i & 128) != 0) {
            str8 = xtreamProvider.stableId;
        }
        if ((i & 256) != 0) {
            str9 = xtreamProvider.posterUrl;
        }
        if ((i & 512) != 0) {
            str10 = xtreamProvider.epgSource;
        }
        String str11 = str9;
        String str12 = str10;
        String str13 = str7;
        String str14 = str8;
        String str15 = str5;
        String str16 = str6;
        return xtreamProvider.copy(str, str2, str3, str4, str15, str16, str13, str14, str11, str12);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final String getEpgSource() {
        return this.epgSource;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getServerUrl() {
        return this.serverUrl;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getUsername() {
        return this.username;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getPassword() {
        return this.password;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getUserAgent() {
        return this.userAgent;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getReferer() {
        return this.referer;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getOrigin() {
        return this.origin;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getStableId() {
        return this.stableId;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    public final XtreamProvider copy(String name, String serverUrl, String username, String password, String userAgent, String referer, String origin, String stableId, String posterUrl, String epgSource) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(serverUrl, "serverUrl");
        Intrinsics.checkNotNullParameter(username, "username");
        Intrinsics.checkNotNullParameter(password, "password");
        Intrinsics.checkNotNullParameter(stableId, "stableId");
        return new XtreamProvider(name, serverUrl, username, password, userAgent, referer, origin, stableId, posterUrl, epgSource);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof XtreamProvider)) {
            return false;
        }
        XtreamProvider xtreamProvider = (XtreamProvider) other;
        return Intrinsics.areEqual(this.name, xtreamProvider.name) && Intrinsics.areEqual(this.serverUrl, xtreamProvider.serverUrl) && Intrinsics.areEqual(this.username, xtreamProvider.username) && Intrinsics.areEqual(this.password, xtreamProvider.password) && Intrinsics.areEqual(this.userAgent, xtreamProvider.userAgent) && Intrinsics.areEqual(this.referer, xtreamProvider.referer) && Intrinsics.areEqual(this.origin, xtreamProvider.origin) && Intrinsics.areEqual(this.stableId, xtreamProvider.stableId) && Intrinsics.areEqual(this.posterUrl, xtreamProvider.posterUrl) && Intrinsics.areEqual(this.epgSource, xtreamProvider.epgSource);
    }

    public int hashCode() {
        int iHashCode = ((((((this.name.hashCode() * 31) + this.serverUrl.hashCode()) * 31) + this.username.hashCode()) * 31) + this.password.hashCode()) * 31;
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
        return "XtreamProvider(name=" + this.name + ", serverUrl=" + this.serverUrl + ", username=" + this.username + ", password=" + this.password + ", userAgent=" + this.userAgent + ", referer=" + this.referer + ", origin=" + this.origin + ", stableId=" + this.stableId + ", posterUrl=" + this.posterUrl + ", epgSource=" + this.epgSource + ")";
    }

    public XtreamProvider(String name, String serverUrl, String username, String password, String str, String str2, String str3, String stableId, String str4, String str5) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(serverUrl, "serverUrl");
        Intrinsics.checkNotNullParameter(username, "username");
        Intrinsics.checkNotNullParameter(password, "password");
        Intrinsics.checkNotNullParameter(stableId, "stableId");
        this.name = name;
        this.serverUrl = serverUrl;
        this.username = username;
        this.password = password;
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
    public /* synthetic */ XtreamProvider(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, int i, DefaultConstructorMarker defaultConstructorMarker) {
        str5 = (i & 16) != 0 ? null : str5;
        str6 = (i & 32) != 0 ? null : str6;
        str7 = (i & 64) != 0 ? null : str7;
        if ((i & 128) != 0) {
            str8 = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(str8, "toString(...)");
        }
        this(str, str2, str3, str4, str5, str6, str7, str8, (i & 256) != 0 ? null : str9, (i & 512) != 0 ? null : str10);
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
