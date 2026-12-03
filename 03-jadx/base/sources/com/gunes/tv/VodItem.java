package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Database.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\t\n\u0002\b4\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001BÓ\u0001\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0006\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\n\u001a\u00020\u0006\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u0006\u0012\b\b\u0002\u0010\u000f\u001a\u00020\u0010\u0012\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u0006¢\u0006\u0004\b\u0018\u0010\u0019J\t\u00100\u001a\u00020\u0003HÆ\u0003J\t\u00101\u001a\u00020\u0003HÆ\u0003J\t\u00102\u001a\u00020\u0006HÆ\u0003J\t\u00103\u001a\u00020\u0003HÆ\u0003J\t\u00104\u001a\u00020\u0006HÆ\u0003J\u000b\u00105\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\t\u00106\u001a\u00020\u0006HÆ\u0003J\u000b\u00107\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u00108\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u00109\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010:\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\t\u0010;\u001a\u00020\u0010HÆ\u0003J\u000b\u0010<\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010=\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010>\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010?\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010@\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010A\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010B\u001a\u0004\u0018\u00010\u0006HÆ\u0003Jß\u0001\u0010C\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00062\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00062\b\b\u0002\u0010\n\u001a\u00020\u00062\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u00062\b\b\u0002\u0010\u000f\u001a\u00020\u00102\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u0006HÆ\u0001J\u0013\u0010D\u001a\u00020E2\b\u0010F\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010G\u001a\u00020\u0003HÖ\u0001J\t\u0010H\u001a\u00020\u0006HÖ\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u001bR\u0016\u0010\u0004\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001bR\u0016\u0010\u0005\u001a\u00020\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001eR\u0016\u0010\u0007\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u001bR\u0011\u0010\b\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u001eR\u0018\u0010\t\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u001eR\u0011\u0010\n\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u001eR\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\u001eR\u0013\u0010\f\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b$\u0010\u001eR\u0018\u0010\r\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\u001eR\u0018\u0010\u000e\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b&\u0010\u001eR\u0016\u0010\u000f\u001a\u00020\u00108\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b'\u0010(R\u0013\u0010\u0011\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b)\u0010\u001eR\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b*\u0010\u001eR\u0013\u0010\u0013\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b+\u0010\u001eR\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b,\u0010\u001eR\u0018\u0010\u0015\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b-\u0010\u001eR\u0018\u0010\u0016\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b.\u0010\u001eR\u0018\u0010\u0017\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b/\u0010\u001e¨\u0006I"}, d2 = {"Lcom/gunes/tv/VodItem;", "", "id", "", "sourceId", "streamId", "", "streamIdInternal", "name", "posterUrl", "type", "category", "plot", "playbackUrl", "containerExtension", "addedTimestamp", "", "year", "imdb", "platform", "trailer", "coverImageUrl", "imdbId", "searchNormalizedName", "<init>", "(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()I", "getSourceId", "getStreamId", "()Ljava/lang/String;", "getStreamIdInternal", "getName", "getPosterUrl", "getType", "getCategory", "getPlot", "getPlaybackUrl", "getContainerExtension", "getAddedTimestamp", "()J", "getYear", "getImdb", "getPlatform", "getTrailer", "getCoverImageUrl", "getImdbId", "getSearchNormalizedName", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "component13", "component14", "component15", "component16", "component17", "component18", "component19", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class VodItem {
    public static final int $stable = 0;
    private final long addedTimestamp;
    private final String category;
    private final String containerExtension;
    private final String coverImageUrl;
    private final int id;
    private final String imdb;
    private final String imdbId;
    private final String name;
    private final String platform;
    private final String playbackUrl;
    private final String plot;
    private final String posterUrl;
    private final String searchNormalizedName;
    private final int sourceId;
    private final String streamId;
    private final int streamIdInternal;
    private final String trailer;
    private final String type;
    private final String year;

    public static /* synthetic */ VodItem copy$default(VodItem vodItem, int i, int i2, String str, int i3, String str2, String str3, String str4, String str5, String str6, String str7, String str8, long j, String str9, String str10, String str11, String str12, String str13, String str14, String str15, int i4, Object obj) {
        String str16;
        String str17;
        int i5 = (i4 & 1) != 0 ? vodItem.id : i;
        int i6 = (i4 & 2) != 0 ? vodItem.sourceId : i2;
        String str18 = (i4 & 4) != 0 ? vodItem.streamId : str;
        int i7 = (i4 & 8) != 0 ? vodItem.streamIdInternal : i3;
        String str19 = (i4 & 16) != 0 ? vodItem.name : str2;
        String str20 = (i4 & 32) != 0 ? vodItem.posterUrl : str3;
        String str21 = (i4 & 64) != 0 ? vodItem.type : str4;
        String str22 = (i4 & 128) != 0 ? vodItem.category : str5;
        String str23 = (i4 & 256) != 0 ? vodItem.plot : str6;
        String str24 = (i4 & 512) != 0 ? vodItem.playbackUrl : str7;
        String str25 = (i4 & 1024) != 0 ? vodItem.containerExtension : str8;
        long j2 = (i4 & 2048) != 0 ? vodItem.addedTimestamp : j;
        String str26 = (i4 & 4096) != 0 ? vodItem.year : str9;
        int i8 = i5;
        String str27 = (i4 & 8192) != 0 ? vodItem.imdb : str10;
        String str28 = (i4 & 16384) != 0 ? vodItem.platform : str11;
        String str29 = (i4 & 32768) != 0 ? vodItem.trailer : str12;
        String str30 = (i4 & 65536) != 0 ? vodItem.coverImageUrl : str13;
        String str31 = (i4 & 131072) != 0 ? vodItem.imdbId : str14;
        if ((i4 & 262144) != 0) {
            str17 = str31;
            str16 = vodItem.searchNormalizedName;
        } else {
            str16 = str15;
            str17 = str31;
        }
        return vodItem.copy(i8, i6, str18, i7, str19, str20, str21, str22, str23, str24, str25, j2, str26, str27, str28, str29, str30, str17, str16);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getId() {
        return this.id;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final String getPlaybackUrl() {
        return this.playbackUrl;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final String getContainerExtension() {
        return this.containerExtension;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final long getAddedTimestamp() {
        return this.addedTimestamp;
    }

    /* JADX INFO: renamed from: component13, reason: from getter */
    public final String getYear() {
        return this.year;
    }

    /* JADX INFO: renamed from: component14, reason: from getter */
    public final String getImdb() {
        return this.imdb;
    }

    /* JADX INFO: renamed from: component15, reason: from getter */
    public final String getPlatform() {
        return this.platform;
    }

    /* JADX INFO: renamed from: component16, reason: from getter */
    public final String getTrailer() {
        return this.trailer;
    }

    /* JADX INFO: renamed from: component17, reason: from getter */
    public final String getCoverImageUrl() {
        return this.coverImageUrl;
    }

    /* JADX INFO: renamed from: component18, reason: from getter */
    public final String getImdbId() {
        return this.imdbId;
    }

    /* JADX INFO: renamed from: component19, reason: from getter */
    public final String getSearchNormalizedName() {
        return this.searchNormalizedName;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getSourceId() {
        return this.sourceId;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getStreamId() {
        return this.streamId;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final int getStreamIdInternal() {
        return this.streamIdInternal;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getType() {
        return this.type;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getCategory() {
        return this.category;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getPlot() {
        return this.plot;
    }

    public final VodItem copy(int id, int sourceId, String streamId, int streamIdInternal, String name, String posterUrl, String type, String category, String plot, String playbackUrl, String containerExtension, long addedTimestamp, String year, String imdb, String platform, String trailer, String coverImageUrl, String imdbId, String searchNormalizedName) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(type, "type");
        return new VodItem(id, sourceId, streamId, streamIdInternal, name, posterUrl, type, category, plot, playbackUrl, containerExtension, addedTimestamp, year, imdb, platform, trailer, coverImageUrl, imdbId, searchNormalizedName);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof VodItem)) {
            return false;
        }
        VodItem vodItem = (VodItem) other;
        return this.id == vodItem.id && this.sourceId == vodItem.sourceId && Intrinsics.areEqual(this.streamId, vodItem.streamId) && this.streamIdInternal == vodItem.streamIdInternal && Intrinsics.areEqual(this.name, vodItem.name) && Intrinsics.areEqual(this.posterUrl, vodItem.posterUrl) && Intrinsics.areEqual(this.type, vodItem.type) && Intrinsics.areEqual(this.category, vodItem.category) && Intrinsics.areEqual(this.plot, vodItem.plot) && Intrinsics.areEqual(this.playbackUrl, vodItem.playbackUrl) && Intrinsics.areEqual(this.containerExtension, vodItem.containerExtension) && this.addedTimestamp == vodItem.addedTimestamp && Intrinsics.areEqual(this.year, vodItem.year) && Intrinsics.areEqual(this.imdb, vodItem.imdb) && Intrinsics.areEqual(this.platform, vodItem.platform) && Intrinsics.areEqual(this.trailer, vodItem.trailer) && Intrinsics.areEqual(this.coverImageUrl, vodItem.coverImageUrl) && Intrinsics.areEqual(this.imdbId, vodItem.imdbId) && Intrinsics.areEqual(this.searchNormalizedName, vodItem.searchNormalizedName);
    }

    public int hashCode() {
        int iHashCode = ((((((((Integer.hashCode(this.id) * 31) + Integer.hashCode(this.sourceId)) * 31) + this.streamId.hashCode()) * 31) + Integer.hashCode(this.streamIdInternal)) * 31) + this.name.hashCode()) * 31;
        String str = this.posterUrl;
        int iHashCode2 = (((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.type.hashCode()) * 31;
        String str2 = this.category;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.plot;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.playbackUrl;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.containerExtension;
        int iHashCode6 = (((iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31) + Long.hashCode(this.addedTimestamp)) * 31;
        String str6 = this.year;
        int iHashCode7 = (iHashCode6 + (str6 == null ? 0 : str6.hashCode())) * 31;
        String str7 = this.imdb;
        int iHashCode8 = (iHashCode7 + (str7 == null ? 0 : str7.hashCode())) * 31;
        String str8 = this.platform;
        int iHashCode9 = (iHashCode8 + (str8 == null ? 0 : str8.hashCode())) * 31;
        String str9 = this.trailer;
        int iHashCode10 = (iHashCode9 + (str9 == null ? 0 : str9.hashCode())) * 31;
        String str10 = this.coverImageUrl;
        int iHashCode11 = (iHashCode10 + (str10 == null ? 0 : str10.hashCode())) * 31;
        String str11 = this.imdbId;
        int iHashCode12 = (iHashCode11 + (str11 == null ? 0 : str11.hashCode())) * 31;
        String str12 = this.searchNormalizedName;
        return iHashCode12 + (str12 != null ? str12.hashCode() : 0);
    }

    public String toString() {
        return "VodItem(id=" + this.id + ", sourceId=" + this.sourceId + ", streamId=" + this.streamId + ", streamIdInternal=" + this.streamIdInternal + ", name=" + this.name + ", posterUrl=" + this.posterUrl + ", type=" + this.type + ", category=" + this.category + ", plot=" + this.plot + ", playbackUrl=" + this.playbackUrl + ", containerExtension=" + this.containerExtension + ", addedTimestamp=" + this.addedTimestamp + ", year=" + this.year + ", imdb=" + this.imdb + ", platform=" + this.platform + ", trailer=" + this.trailer + ", coverImageUrl=" + this.coverImageUrl + ", imdbId=" + this.imdbId + ", searchNormalizedName=" + this.searchNormalizedName + ")";
    }

    public VodItem(int i, int i2, String streamId, int i3, String name, String str, String type, String str2, String str3, String str4, String str5, long j, String str6, String str7, String str8, String str9, String str10, String str11, String str12) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(type, "type");
        this.id = i;
        this.sourceId = i2;
        this.streamId = streamId;
        this.streamIdInternal = i3;
        this.name = name;
        this.posterUrl = str;
        this.type = type;
        this.category = str2;
        this.plot = str3;
        this.playbackUrl = str4;
        this.containerExtension = str5;
        this.addedTimestamp = j;
        this.year = str6;
        this.imdb = str7;
        this.platform = str8;
        this.trailer = str9;
        this.coverImageUrl = str10;
        this.imdbId = str11;
        this.searchNormalizedName = str12;
    }

    public final int getId() {
        return this.id;
    }

    public final int getSourceId() {
        return this.sourceId;
    }

    public final String getStreamId() {
        return this.streamId;
    }

    public final int getStreamIdInternal() {
        return this.streamIdInternal;
    }

    public final String getName() {
        return this.name;
    }

    public final String getPosterUrl() {
        return this.posterUrl;
    }

    public final String getType() {
        return this.type;
    }

    public final String getCategory() {
        return this.category;
    }

    public final String getPlot() {
        return this.plot;
    }

    public final String getPlaybackUrl() {
        return this.playbackUrl;
    }

    public final String getContainerExtension() {
        return this.containerExtension;
    }

    public final long getAddedTimestamp() {
        return this.addedTimestamp;
    }

    public final String getYear() {
        return this.year;
    }

    public final String getImdb() {
        return this.imdb;
    }

    public final String getPlatform() {
        return this.platform;
    }

    public final String getTrailer() {
        return this.trailer;
    }

    public final String getCoverImageUrl() {
        return this.coverImageUrl;
    }

    public final String getImdbId() {
        return this.imdbId;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ VodItem(int i, int i2, String str, int i3, String str2, String str3, String str4, String str5, String str6, String str7, String str8, long j, String str9, String str10, String str11, String str12, String str13, String str14, String str15, int i4, DefaultConstructorMarker defaultConstructorMarker) {
        String str16;
        String strNormalize;
        int i5 = (i4 & 1) != 0 ? 0 : i;
        String str17 = (i4 & 32) != 0 ? null : str3;
        String str18 = (i4 & 128) != 0 ? null : str5;
        String str19 = (i4 & 256) != 0 ? null : str6;
        String str20 = (i4 & 512) != 0 ? null : str7;
        String str21 = (i4 & 1024) != 0 ? null : str8;
        long j2 = (i4 & 2048) != 0 ? 0L : j;
        String str22 = (i4 & 4096) != 0 ? null : str9;
        String str23 = (i4 & 8192) != 0 ? null : str10;
        String str24 = (i4 & 16384) != 0 ? null : str11;
        String str25 = (32768 & i4) != 0 ? null : str12;
        String str26 = (65536 & i4) != 0 ? null : str13;
        String str27 = (131072 & i4) != 0 ? null : str14;
        if ((i4 & 262144) != 0) {
            str16 = str2;
            strNormalize = SearchMatcher.INSTANCE.normalize(str16);
        } else {
            str16 = str2;
            strNormalize = str15;
        }
        this(i5, i2, str, i3, str16, str17, str4, str18, str19, str20, str21, j2, str22, str23, str24, str25, str26, str27, strNormalize);
    }

    public final String getSearchNormalizedName() {
        return this.searchNormalizedName;
    }
}
