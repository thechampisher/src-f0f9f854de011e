package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LiveChannelCacheStore.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0002\b:\b\u0081\b\u0018\u00002\u00020\u0001B÷\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0005\u0012\b\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\f\u001a\u00020\u0003\u0012\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u0018\u001a\u00020\u0019\u0012\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u001c\u0010\u001dJ\t\u00107\u001a\u00020\u0003HÆ\u0003J\t\u00108\u001a\u00020\u0005HÆ\u0003J\t\u00109\u001a\u00020\u0003HÆ\u0003J\t\u0010:\u001a\u00020\u0003HÆ\u0003J\t\u0010;\u001a\u00020\u0003HÆ\u0003J\t\u0010<\u001a\u00020\u0003HÆ\u0003J\t\u0010=\u001a\u00020\u0005HÆ\u0003J\u000b\u0010>\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010?\u001a\u00020\u0003HÆ\u0003J\u000b\u0010@\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010A\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010B\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010C\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010D\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010E\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010F\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010G\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010H\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010I\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010J\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010K\u001a\u00020\u0019HÆ\u0003J\u000b\u0010L\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010M\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u008b\u0002\u0010N\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\b\b\u0002\u0010\n\u001a\u00020\u00052\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\f\u001a\u00020\u00032\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0018\u001a\u00020\u00192\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010O\u001a\u00020\u00192\b\u0010P\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010Q\u001a\u00020\u0005HÖ\u0001J\t\u0010R\u001a\u00020\u0003HÖ\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b \u0010!R\u0016\u0010\u0006\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u001fR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\u001fR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b$\u0010\u001fR\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\u001fR\u0011\u0010\n\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b&\u0010!R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b'\u0010\u001fR\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b(\u0010\u001fR\u0018\u0010\r\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b)\u0010\u001fR\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b*\u0010\u001fR\u0013\u0010\u000f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b+\u0010\u001fR\u0018\u0010\u0010\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b,\u0010\u001fR\u0018\u0010\u0011\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b-\u0010\u001fR\u0018\u0010\u0012\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b.\u0010\u001fR\u0018\u0010\u0013\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b/\u0010\u001fR\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b0\u0010\u001fR\u0018\u0010\u0015\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b1\u0010\u001fR\u0018\u0010\u0016\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b2\u0010\u001fR\u0018\u0010\u0017\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b3\u0010\u001fR\u0016\u0010\u0018\u001a\u00020\u00198\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u00104R\u0018\u0010\u001a\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b5\u0010\u001fR\u0018\u0010\u001b\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b6\u0010\u001f¨\u0006S"}, d2 = {"Lcom/gunes/tv/LiveChannelCacheItemEntity;", "", "providerId", "", "position", "", "channelId", "name", ImagesContract.URL, "country", "p", TvContractCompat.Channels.Logo.CONTENT_DIRECTORY, "category", "userAgent", "referrer", "origin", "streamType", "youtubeChannelId", "tvgId", "groupName", "cookie", "drmLicenseType", "drmLicenseUrl", "drmKeyRequestPropertiesJson", "isFavorite", "", "macPortalUrl", "backupSourcesJson", "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V", "getProviderId", "()Ljava/lang/String;", "getPosition", "()I", "getChannelId", "getName", "getUrl", "getCountry", "getP", "getLogo", "getCategory", "getUserAgent", "getReferrer", "getOrigin", "getStreamType", "getYoutubeChannelId", "getTvgId", "getGroupName", "getCookie", "getDrmLicenseType", "getDrmLicenseUrl", "getDrmKeyRequestPropertiesJson", "()Z", "getMacPortalUrl", "getBackupSourcesJson", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "component13", "component14", "component15", "component16", "component17", "component18", "component19", "component20", "component21", "component22", "component23", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class LiveChannelCacheItemEntity {
    public static final int $stable = 0;
    private final String backupSourcesJson;
    private final String category;
    private final String channelId;
    private final String cookie;
    private final String country;
    private final String drmKeyRequestPropertiesJson;
    private final String drmLicenseType;
    private final String drmLicenseUrl;
    private final String groupName;
    private final boolean isFavorite;
    private final String logo;
    private final String macPortalUrl;
    private final String name;
    private final String origin;
    private final int p;
    private final int position;
    private final String providerId;
    private final String referrer;
    private final String streamType;
    private final String tvgId;
    private final String url;
    private final String userAgent;
    private final String youtubeChannelId;

    public static /* synthetic */ LiveChannelCacheItemEntity copy$default(LiveChannelCacheItemEntity liveChannelCacheItemEntity, String str, int i, String str2, String str3, String str4, String str5, int i2, String str6, String str7, String str8, String str9, String str10, String str11, String str12, String str13, String str14, String str15, String str16, String str17, String str18, boolean z, String str19, String str20, int i3, Object obj) {
        String str21;
        String str22;
        String str23 = (i3 & 1) != 0 ? liveChannelCacheItemEntity.providerId : str;
        int i4 = (i3 & 2) != 0 ? liveChannelCacheItemEntity.position : i;
        String str24 = (i3 & 4) != 0 ? liveChannelCacheItemEntity.channelId : str2;
        String str25 = (i3 & 8) != 0 ? liveChannelCacheItemEntity.name : str3;
        String str26 = (i3 & 16) != 0 ? liveChannelCacheItemEntity.url : str4;
        String str27 = (i3 & 32) != 0 ? liveChannelCacheItemEntity.country : str5;
        int i5 = (i3 & 64) != 0 ? liveChannelCacheItemEntity.p : i2;
        String str28 = (i3 & 128) != 0 ? liveChannelCacheItemEntity.logo : str6;
        String str29 = (i3 & 256) != 0 ? liveChannelCacheItemEntity.category : str7;
        String str30 = (i3 & 512) != 0 ? liveChannelCacheItemEntity.userAgent : str8;
        String str31 = (i3 & 1024) != 0 ? liveChannelCacheItemEntity.referrer : str9;
        String str32 = (i3 & 2048) != 0 ? liveChannelCacheItemEntity.origin : str10;
        String str33 = (i3 & 4096) != 0 ? liveChannelCacheItemEntity.streamType : str11;
        String str34 = (i3 & 8192) != 0 ? liveChannelCacheItemEntity.youtubeChannelId : str12;
        String str35 = str23;
        String str36 = (i3 & 16384) != 0 ? liveChannelCacheItemEntity.tvgId : str13;
        String str37 = (i3 & 32768) != 0 ? liveChannelCacheItemEntity.groupName : str14;
        String str38 = (i3 & 65536) != 0 ? liveChannelCacheItemEntity.cookie : str15;
        String str39 = (i3 & 131072) != 0 ? liveChannelCacheItemEntity.drmLicenseType : str16;
        String str40 = (i3 & 262144) != 0 ? liveChannelCacheItemEntity.drmLicenseUrl : str17;
        String str41 = (i3 & 524288) != 0 ? liveChannelCacheItemEntity.drmKeyRequestPropertiesJson : str18;
        boolean z2 = (i3 & 1048576) != 0 ? liveChannelCacheItemEntity.isFavorite : z;
        String str42 = (i3 & 2097152) != 0 ? liveChannelCacheItemEntity.macPortalUrl : str19;
        if ((i3 & 4194304) != 0) {
            str22 = str42;
            str21 = liveChannelCacheItemEntity.backupSourcesJson;
        } else {
            str21 = str20;
            str22 = str42;
        }
        return liveChannelCacheItemEntity.copy(str35, i4, str24, str25, str26, str27, i5, str28, str29, str30, str31, str32, str33, str34, str36, str37, str38, str39, str40, str41, z2, str22, str21);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getProviderId() {
        return this.providerId;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final String getUserAgent() {
        return this.userAgent;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final String getReferrer() {
        return this.referrer;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final String getOrigin() {
        return this.origin;
    }

    /* JADX INFO: renamed from: component13, reason: from getter */
    public final String getStreamType() {
        return this.streamType;
    }

    /* JADX INFO: renamed from: component14, reason: from getter */
    public final String getYoutubeChannelId() {
        return this.youtubeChannelId;
    }

    /* JADX INFO: renamed from: component15, reason: from getter */
    public final String getTvgId() {
        return this.tvgId;
    }

    /* JADX INFO: renamed from: component16, reason: from getter */
    public final String getGroupName() {
        return this.groupName;
    }

    /* JADX INFO: renamed from: component17, reason: from getter */
    public final String getCookie() {
        return this.cookie;
    }

    /* JADX INFO: renamed from: component18, reason: from getter */
    public final String getDrmLicenseType() {
        return this.drmLicenseType;
    }

    /* JADX INFO: renamed from: component19, reason: from getter */
    public final String getDrmLicenseUrl() {
        return this.drmLicenseUrl;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getPosition() {
        return this.position;
    }

    /* JADX INFO: renamed from: component20, reason: from getter */
    public final String getDrmKeyRequestPropertiesJson() {
        return this.drmKeyRequestPropertiesJson;
    }

    /* JADX INFO: renamed from: component21, reason: from getter */
    public final boolean getIsFavorite() {
        return this.isFavorite;
    }

    /* JADX INFO: renamed from: component22, reason: from getter */
    public final String getMacPortalUrl() {
        return this.macPortalUrl;
    }

    /* JADX INFO: renamed from: component23, reason: from getter */
    public final String getBackupSourcesJson() {
        return this.backupSourcesJson;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getChannelId() {
        return this.channelId;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getCountry() {
        return this.country;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final int getP() {
        return this.p;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getLogo() {
        return this.logo;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getCategory() {
        return this.category;
    }

    public final LiveChannelCacheItemEntity copy(String providerId, int position, String channelId, String name, String url, String country, int p, String logo, String category, String userAgent, String referrer, String origin, String streamType, String youtubeChannelId, String tvgId, String groupName, String cookie, String drmLicenseType, String drmLicenseUrl, String drmKeyRequestPropertiesJson, boolean isFavorite, String macPortalUrl, String backupSourcesJson) {
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(country, "country");
        Intrinsics.checkNotNullParameter(category, "category");
        return new LiveChannelCacheItemEntity(providerId, position, channelId, name, url, country, p, logo, category, userAgent, referrer, origin, streamType, youtubeChannelId, tvgId, groupName, cookie, drmLicenseType, drmLicenseUrl, drmKeyRequestPropertiesJson, isFavorite, macPortalUrl, backupSourcesJson);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof LiveChannelCacheItemEntity)) {
            return false;
        }
        LiveChannelCacheItemEntity liveChannelCacheItemEntity = (LiveChannelCacheItemEntity) other;
        return Intrinsics.areEqual(this.providerId, liveChannelCacheItemEntity.providerId) && this.position == liveChannelCacheItemEntity.position && Intrinsics.areEqual(this.channelId, liveChannelCacheItemEntity.channelId) && Intrinsics.areEqual(this.name, liveChannelCacheItemEntity.name) && Intrinsics.areEqual(this.url, liveChannelCacheItemEntity.url) && Intrinsics.areEqual(this.country, liveChannelCacheItemEntity.country) && this.p == liveChannelCacheItemEntity.p && Intrinsics.areEqual(this.logo, liveChannelCacheItemEntity.logo) && Intrinsics.areEqual(this.category, liveChannelCacheItemEntity.category) && Intrinsics.areEqual(this.userAgent, liveChannelCacheItemEntity.userAgent) && Intrinsics.areEqual(this.referrer, liveChannelCacheItemEntity.referrer) && Intrinsics.areEqual(this.origin, liveChannelCacheItemEntity.origin) && Intrinsics.areEqual(this.streamType, liveChannelCacheItemEntity.streamType) && Intrinsics.areEqual(this.youtubeChannelId, liveChannelCacheItemEntity.youtubeChannelId) && Intrinsics.areEqual(this.tvgId, liveChannelCacheItemEntity.tvgId) && Intrinsics.areEqual(this.groupName, liveChannelCacheItemEntity.groupName) && Intrinsics.areEqual(this.cookie, liveChannelCacheItemEntity.cookie) && Intrinsics.areEqual(this.drmLicenseType, liveChannelCacheItemEntity.drmLicenseType) && Intrinsics.areEqual(this.drmLicenseUrl, liveChannelCacheItemEntity.drmLicenseUrl) && Intrinsics.areEqual(this.drmKeyRequestPropertiesJson, liveChannelCacheItemEntity.drmKeyRequestPropertiesJson) && this.isFavorite == liveChannelCacheItemEntity.isFavorite && Intrinsics.areEqual(this.macPortalUrl, liveChannelCacheItemEntity.macPortalUrl) && Intrinsics.areEqual(this.backupSourcesJson, liveChannelCacheItemEntity.backupSourcesJson);
    }

    public int hashCode() {
        int iHashCode = ((((((((((((this.providerId.hashCode() * 31) + Integer.hashCode(this.position)) * 31) + this.channelId.hashCode()) * 31) + this.name.hashCode()) * 31) + this.url.hashCode()) * 31) + this.country.hashCode()) * 31) + Integer.hashCode(this.p)) * 31;
        String str = this.logo;
        int iHashCode2 = (((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.category.hashCode()) * 31;
        String str2 = this.userAgent;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.referrer;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.origin;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.streamType;
        int iHashCode6 = (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31;
        String str6 = this.youtubeChannelId;
        int iHashCode7 = (iHashCode6 + (str6 == null ? 0 : str6.hashCode())) * 31;
        String str7 = this.tvgId;
        int iHashCode8 = (iHashCode7 + (str7 == null ? 0 : str7.hashCode())) * 31;
        String str8 = this.groupName;
        int iHashCode9 = (iHashCode8 + (str8 == null ? 0 : str8.hashCode())) * 31;
        String str9 = this.cookie;
        int iHashCode10 = (iHashCode9 + (str9 == null ? 0 : str9.hashCode())) * 31;
        String str10 = this.drmLicenseType;
        int iHashCode11 = (iHashCode10 + (str10 == null ? 0 : str10.hashCode())) * 31;
        String str11 = this.drmLicenseUrl;
        int iHashCode12 = (iHashCode11 + (str11 == null ? 0 : str11.hashCode())) * 31;
        String str12 = this.drmKeyRequestPropertiesJson;
        int iHashCode13 = (((iHashCode12 + (str12 == null ? 0 : str12.hashCode())) * 31) + Boolean.hashCode(this.isFavorite)) * 31;
        String str13 = this.macPortalUrl;
        int iHashCode14 = (iHashCode13 + (str13 == null ? 0 : str13.hashCode())) * 31;
        String str14 = this.backupSourcesJson;
        return iHashCode14 + (str14 != null ? str14.hashCode() : 0);
    }

    public String toString() {
        return "LiveChannelCacheItemEntity(providerId=" + this.providerId + ", position=" + this.position + ", channelId=" + this.channelId + ", name=" + this.name + ", url=" + this.url + ", country=" + this.country + ", p=" + this.p + ", logo=" + this.logo + ", category=" + this.category + ", userAgent=" + this.userAgent + ", referrer=" + this.referrer + ", origin=" + this.origin + ", streamType=" + this.streamType + ", youtubeChannelId=" + this.youtubeChannelId + ", tvgId=" + this.tvgId + ", groupName=" + this.groupName + ", cookie=" + this.cookie + ", drmLicenseType=" + this.drmLicenseType + ", drmLicenseUrl=" + this.drmLicenseUrl + ", drmKeyRequestPropertiesJson=" + this.drmKeyRequestPropertiesJson + ", isFavorite=" + this.isFavorite + ", macPortalUrl=" + this.macPortalUrl + ", backupSourcesJson=" + this.backupSourcesJson + ")";
    }

    public LiveChannelCacheItemEntity(String providerId, int i, String channelId, String name, String url, String country, int i2, String str, String category, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12, boolean z, String str13, String str14) {
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(country, "country");
        Intrinsics.checkNotNullParameter(category, "category");
        this.providerId = providerId;
        this.position = i;
        this.channelId = channelId;
        this.name = name;
        this.url = url;
        this.country = country;
        this.p = i2;
        this.logo = str;
        this.category = category;
        this.userAgent = str2;
        this.referrer = str3;
        this.origin = str4;
        this.streamType = str5;
        this.youtubeChannelId = str6;
        this.tvgId = str7;
        this.groupName = str8;
        this.cookie = str9;
        this.drmLicenseType = str10;
        this.drmLicenseUrl = str11;
        this.drmKeyRequestPropertiesJson = str12;
        this.isFavorite = z;
        this.macPortalUrl = str13;
        this.backupSourcesJson = str14;
    }

    public /* synthetic */ LiveChannelCacheItemEntity(String str, int i, String str2, String str3, String str4, String str5, int i2, String str6, String str7, String str8, String str9, String str10, String str11, String str12, String str13, String str14, String str15, String str16, String str17, String str18, boolean z, String str19, String str20, int i3, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, i, str2, str3, str4, str5, i2, str6, str7, (i3 & 512) != 0 ? null : str8, (i3 & 1024) != 0 ? null : str9, (i3 & 2048) != 0 ? null : str10, (i3 & 4096) != 0 ? null : str11, (i3 & 8192) != 0 ? null : str12, (i3 & 16384) != 0 ? null : str13, (32768 & i3) != 0 ? null : str14, (65536 & i3) != 0 ? null : str15, (131072 & i3) != 0 ? null : str16, (262144 & i3) != 0 ? null : str17, (524288 & i3) != 0 ? null : str18, (1048576 & i3) != 0 ? false : z, (2097152 & i3) != 0 ? null : str19, (i3 & 4194304) != 0 ? null : str20);
    }

    public final String getProviderId() {
        return this.providerId;
    }

    public final int getPosition() {
        return this.position;
    }

    public final String getChannelId() {
        return this.channelId;
    }

    public final String getName() {
        return this.name;
    }

    public final String getUrl() {
        return this.url;
    }

    public final String getCountry() {
        return this.country;
    }

    public final int getP() {
        return this.p;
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

    public final String getReferrer() {
        return this.referrer;
    }

    public final String getOrigin() {
        return this.origin;
    }

    public final String getStreamType() {
        return this.streamType;
    }

    public final String getYoutubeChannelId() {
        return this.youtubeChannelId;
    }

    public final String getTvgId() {
        return this.tvgId;
    }

    public final String getGroupName() {
        return this.groupName;
    }

    public final String getCookie() {
        return this.cookie;
    }

    public final String getDrmLicenseType() {
        return this.drmLicenseType;
    }

    public final String getDrmLicenseUrl() {
        return this.drmLicenseUrl;
    }

    public final String getDrmKeyRequestPropertiesJson() {
        return this.drmKeyRequestPropertiesJson;
    }

    public final boolean isFavorite() {
        return this.isFavorite;
    }

    public final String getMacPortalUrl() {
        return this.macPortalUrl;
    }

    public final String getBackupSourcesJson() {
        return this.backupSourcesJson;
    }
}
