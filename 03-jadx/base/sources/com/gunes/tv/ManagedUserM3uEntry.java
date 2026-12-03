package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserM3uListManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u001a\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001Bg\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r¢\u0006\u0004\b\u000e\u0010\u000fJ\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010!\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010$\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010%\u001a\u0004\u0018\u00010\rHÆ\u0003J{\u0010&\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\rHÆ\u0001J\u0013\u0010'\u001a\u00020(2\b\u0010)\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010*\u001a\u00020+HÖ\u0001J\t\u0010,\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0011R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0011R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0011R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0011R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0011R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0011R\u0013\u0010\f\u001a\u0004\u0018\u00010\r¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u001b¨\u0006-"}, d2 = {"Lcom/gunes/tv/ManagedUserM3uEntry;", "", "channelId", "", "tvgId", "name", ImagesContract.URL, TvContractCompat.Channels.Logo.CONTENT_DIRECTORY, "category", "userAgent", "referer", "origin", "syncInfo", "Lcom/gunes/tv/ManagedUserM3uSyncInfo;", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/ManagedUserM3uSyncInfo;)V", "getChannelId", "()Ljava/lang/String;", "getTvgId", "getName", "getUrl", "getLogo", "getCategory", "getUserAgent", "getReferer", "getOrigin", "getSyncInfo", "()Lcom/gunes/tv/ManagedUserM3uSyncInfo;", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class ManagedUserM3uEntry {
    private final String category;
    private final String channelId;
    private final String logo;
    private final String name;
    private final String origin;
    private final String referer;
    private final ManagedUserM3uSyncInfo syncInfo;
    private final String tvgId;
    private final String url;
    private final String userAgent;

    public static /* synthetic */ ManagedUserM3uEntry copy$default(ManagedUserM3uEntry managedUserM3uEntry, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, ManagedUserM3uSyncInfo managedUserM3uSyncInfo, int i, Object obj) {
        if ((i & 1) != 0) {
            str = managedUserM3uEntry.channelId;
        }
        if ((i & 2) != 0) {
            str2 = managedUserM3uEntry.tvgId;
        }
        if ((i & 4) != 0) {
            str3 = managedUserM3uEntry.name;
        }
        if ((i & 8) != 0) {
            str4 = managedUserM3uEntry.url;
        }
        if ((i & 16) != 0) {
            str5 = managedUserM3uEntry.logo;
        }
        if ((i & 32) != 0) {
            str6 = managedUserM3uEntry.category;
        }
        if ((i & 64) != 0) {
            str7 = managedUserM3uEntry.userAgent;
        }
        if ((i & 128) != 0) {
            str8 = managedUserM3uEntry.referer;
        }
        if ((i & 256) != 0) {
            str9 = managedUserM3uEntry.origin;
        }
        if ((i & 512) != 0) {
            managedUserM3uSyncInfo = managedUserM3uEntry.syncInfo;
        }
        String str10 = str9;
        ManagedUserM3uSyncInfo managedUserM3uSyncInfo2 = managedUserM3uSyncInfo;
        String str11 = str7;
        String str12 = str8;
        String str13 = str5;
        String str14 = str6;
        return managedUserM3uEntry.copy(str, str2, str3, str4, str13, str14, str11, str12, str10, managedUserM3uSyncInfo2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getChannelId() {
        return this.channelId;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final ManagedUserM3uSyncInfo getSyncInfo() {
        return this.syncInfo;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getTvgId() {
        return this.tvgId;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getLogo() {
        return this.logo;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getCategory() {
        return this.category;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getUserAgent() {
        return this.userAgent;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getReferer() {
        return this.referer;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getOrigin() {
        return this.origin;
    }

    public final ManagedUserM3uEntry copy(String channelId, String tvgId, String name, String url, String logo, String category, String userAgent, String referer, String origin, ManagedUserM3uSyncInfo syncInfo) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(category, "category");
        return new ManagedUserM3uEntry(channelId, tvgId, name, url, logo, category, userAgent, referer, origin, syncInfo);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ManagedUserM3uEntry)) {
            return false;
        }
        ManagedUserM3uEntry managedUserM3uEntry = (ManagedUserM3uEntry) other;
        return Intrinsics.areEqual(this.channelId, managedUserM3uEntry.channelId) && Intrinsics.areEqual(this.tvgId, managedUserM3uEntry.tvgId) && Intrinsics.areEqual(this.name, managedUserM3uEntry.name) && Intrinsics.areEqual(this.url, managedUserM3uEntry.url) && Intrinsics.areEqual(this.logo, managedUserM3uEntry.logo) && Intrinsics.areEqual(this.category, managedUserM3uEntry.category) && Intrinsics.areEqual(this.userAgent, managedUserM3uEntry.userAgent) && Intrinsics.areEqual(this.referer, managedUserM3uEntry.referer) && Intrinsics.areEqual(this.origin, managedUserM3uEntry.origin) && Intrinsics.areEqual(this.syncInfo, managedUserM3uEntry.syncInfo);
    }

    public int hashCode() {
        String str = this.channelId;
        int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
        String str2 = this.tvgId;
        int iHashCode2 = (((((iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31) + this.name.hashCode()) * 31) + this.url.hashCode()) * 31;
        String str3 = this.logo;
        int iHashCode3 = (((iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31) + this.category.hashCode()) * 31;
        String str4 = this.userAgent;
        int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.referer;
        int iHashCode5 = (iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31;
        String str6 = this.origin;
        int iHashCode6 = (iHashCode5 + (str6 == null ? 0 : str6.hashCode())) * 31;
        ManagedUserM3uSyncInfo managedUserM3uSyncInfo = this.syncInfo;
        return iHashCode6 + (managedUserM3uSyncInfo != null ? managedUserM3uSyncInfo.hashCode() : 0);
    }

    public String toString() {
        return "ManagedUserM3uEntry(channelId=" + this.channelId + ", tvgId=" + this.tvgId + ", name=" + this.name + ", url=" + this.url + ", logo=" + this.logo + ", category=" + this.category + ", userAgent=" + this.userAgent + ", referer=" + this.referer + ", origin=" + this.origin + ", syncInfo=" + this.syncInfo + ")";
    }

    public ManagedUserM3uEntry(String str, String str2, String name, String url, String str3, String category, String str4, String str5, String str6, ManagedUserM3uSyncInfo managedUserM3uSyncInfo) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(category, "category");
        this.channelId = str;
        this.tvgId = str2;
        this.name = name;
        this.url = url;
        this.logo = str3;
        this.category = category;
        this.userAgent = str4;
        this.referer = str5;
        this.origin = str6;
        this.syncInfo = managedUserM3uSyncInfo;
    }

    public /* synthetic */ ManagedUserM3uEntry(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, ManagedUserM3uSyncInfo managedUserM3uSyncInfo, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, str4, str5, str6, str7, str8, str9, (i & 512) != 0 ? null : managedUserM3uSyncInfo);
    }

    public final String getChannelId() {
        return this.channelId;
    }

    public final String getTvgId() {
        return this.tvgId;
    }

    public final String getName() {
        return this.name;
    }

    public final String getUrl() {
        return this.url;
    }

    public final String getLogo() {
        return this.logo;
    }

    public final String getCategory() {
        return this.category;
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

    public final ManagedUserM3uSyncInfo getSyncInfo() {
        return this.syncInfo;
    }
}
