package com.gunes.tv;

import androidx.autofill.HintConstants;
import androidx.tvprovider.media.tv.TvContractCompat;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: IptvnatorParser.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0018\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001Bo\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\u000e\b\u0002\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\f¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000f\u0010#\u001a\b\u0012\u0004\u0012\u00020\r0\fHÆ\u0003Ju\u0010$\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\u000e\b\u0002\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\fHÆ\u0001J\u0013\u0010%\u001a\u00020&2\b\u0010'\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010(\u001a\u00020)HÖ\u0001J\t\u0010*\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0011R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0011R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0011R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0011R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0011R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0011R\u0017\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\f¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001a¨\u0006+"}, d2 = {"Lcom/gunes/tv/IptvnatorPlaylistEntry;", "", "portalType", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "portalUrl", "macAddress", "serverUrl", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "m3uUrl", "fallbackChannels", "", "Lcom/gunes/tv/Channel;", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V", "getPortalType", "()Ljava/lang/String;", "getTitle", "getPortalUrl", "getMacAddress", "getServerUrl", "getUsername", "getPassword", "getM3uUrl", "getFallbackChannels", "()Ljava/util/List;", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class IptvnatorPlaylistEntry {
    public static final int $stable = 8;
    private final List<Channel> fallbackChannels;
    private final String m3uUrl;
    private final String macAddress;
    private final String password;
    private final String portalType;
    private final String portalUrl;
    private final String serverUrl;
    private final String title;
    private final String username;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ IptvnatorPlaylistEntry copy$default(IptvnatorPlaylistEntry iptvnatorPlaylistEntry, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, List list, int i, Object obj) {
        if ((i & 1) != 0) {
            str = iptvnatorPlaylistEntry.portalType;
        }
        if ((i & 2) != 0) {
            str2 = iptvnatorPlaylistEntry.title;
        }
        if ((i & 4) != 0) {
            str3 = iptvnatorPlaylistEntry.portalUrl;
        }
        if ((i & 8) != 0) {
            str4 = iptvnatorPlaylistEntry.macAddress;
        }
        if ((i & 16) != 0) {
            str5 = iptvnatorPlaylistEntry.serverUrl;
        }
        if ((i & 32) != 0) {
            str6 = iptvnatorPlaylistEntry.username;
        }
        if ((i & 64) != 0) {
            str7 = iptvnatorPlaylistEntry.password;
        }
        if ((i & 128) != 0) {
            str8 = iptvnatorPlaylistEntry.m3uUrl;
        }
        if ((i & 256) != 0) {
            list = iptvnatorPlaylistEntry.fallbackChannels;
        }
        String str9 = str8;
        List list2 = list;
        String str10 = str6;
        String str11 = str7;
        String str12 = str5;
        String str13 = str3;
        return iptvnatorPlaylistEntry.copy(str, str2, str13, str4, str12, str10, str11, str9, list2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getPortalType() {
        return this.portalType;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getPortalUrl() {
        return this.portalUrl;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getMacAddress() {
        return this.macAddress;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getServerUrl() {
        return this.serverUrl;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getUsername() {
        return this.username;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getPassword() {
        return this.password;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getM3uUrl() {
        return this.m3uUrl;
    }

    public final List<Channel> component9() {
        return this.fallbackChannels;
    }

    public final IptvnatorPlaylistEntry copy(String portalType, String title, String portalUrl, String macAddress, String serverUrl, String username, String password, String m3uUrl, List<Channel> fallbackChannels) {
        Intrinsics.checkNotNullParameter(portalType, "portalType");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(fallbackChannels, "fallbackChannels");
        return new IptvnatorPlaylistEntry(portalType, title, portalUrl, macAddress, serverUrl, username, password, m3uUrl, fallbackChannels);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof IptvnatorPlaylistEntry)) {
            return false;
        }
        IptvnatorPlaylistEntry iptvnatorPlaylistEntry = (IptvnatorPlaylistEntry) other;
        return Intrinsics.areEqual(this.portalType, iptvnatorPlaylistEntry.portalType) && Intrinsics.areEqual(this.title, iptvnatorPlaylistEntry.title) && Intrinsics.areEqual(this.portalUrl, iptvnatorPlaylistEntry.portalUrl) && Intrinsics.areEqual(this.macAddress, iptvnatorPlaylistEntry.macAddress) && Intrinsics.areEqual(this.serverUrl, iptvnatorPlaylistEntry.serverUrl) && Intrinsics.areEqual(this.username, iptvnatorPlaylistEntry.username) && Intrinsics.areEqual(this.password, iptvnatorPlaylistEntry.password) && Intrinsics.areEqual(this.m3uUrl, iptvnatorPlaylistEntry.m3uUrl) && Intrinsics.areEqual(this.fallbackChannels, iptvnatorPlaylistEntry.fallbackChannels);
    }

    public int hashCode() {
        int iHashCode = ((this.portalType.hashCode() * 31) + this.title.hashCode()) * 31;
        String str = this.portalUrl;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.macAddress;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.serverUrl;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.username;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.password;
        int iHashCode6 = (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31;
        String str6 = this.m3uUrl;
        return ((iHashCode6 + (str6 != null ? str6.hashCode() : 0)) * 31) + this.fallbackChannels.hashCode();
    }

    public String toString() {
        return "IptvnatorPlaylistEntry(portalType=" + this.portalType + ", title=" + this.title + ", portalUrl=" + this.portalUrl + ", macAddress=" + this.macAddress + ", serverUrl=" + this.serverUrl + ", username=" + this.username + ", password=" + this.password + ", m3uUrl=" + this.m3uUrl + ", fallbackChannels=" + this.fallbackChannels + ")";
    }

    public IptvnatorPlaylistEntry(String portalType, String title, String str, String str2, String str3, String str4, String str5, String str6, List<Channel> fallbackChannels) {
        Intrinsics.checkNotNullParameter(portalType, "portalType");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(fallbackChannels, "fallbackChannels");
        this.portalType = portalType;
        this.title = title;
        this.portalUrl = str;
        this.macAddress = str2;
        this.serverUrl = str3;
        this.username = str4;
        this.password = str5;
        this.m3uUrl = str6;
        this.fallbackChannels = fallbackChannels;
    }

    public final String getPortalType() {
        return this.portalType;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getPortalUrl() {
        return this.portalUrl;
    }

    public final String getMacAddress() {
        return this.macAddress;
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

    public final String getM3uUrl() {
        return this.m3uUrl;
    }

    public /* synthetic */ IptvnatorPlaylistEntry(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : str4, (i & 16) != 0 ? null : str5, (i & 32) != 0 ? null : str6, (i & 64) != 0 ? null : str7, (i & 128) != 0 ? null : str8, (i & 256) != 0 ? CollectionsKt.emptyList() : list);
    }

    public final List<Channel> getFallbackChannels() {
        return this.fallbackChannels;
    }
}
