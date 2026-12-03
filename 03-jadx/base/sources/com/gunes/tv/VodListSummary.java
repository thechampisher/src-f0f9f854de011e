package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Database.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b$\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001Bq\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\t\u001a\u00020\u0006\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u0006\u0012\b\u0010\u000b\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u0006¢\u0006\u0004\b\u000f\u0010\u0010J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0006HÆ\u0003J\t\u0010!\u001a\u00020\u0006HÆ\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\t\u0010#\u001a\u00020\u0006HÆ\u0003J\u000b\u0010$\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010%\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010&\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010'\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010(\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u0083\u0001\u0010)\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00062\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00062\b\b\u0002\u0010\t\u001a\u00020\u00062\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u0006HÆ\u0001J\u0013\u0010*\u001a\u00020+2\b\u0010,\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010-\u001a\u00020\u0003HÖ\u0001J\t\u0010.\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0016\u0010\u0004\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0016\u0010\u0005\u001a\u00020\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\u0007\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0015R\u0018\u0010\b\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0015R\u0011\u0010\t\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0015R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0015R\u0018\u0010\u000b\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0015R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0015R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0015R\u0018\u0010\u000e\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0015¨\u0006/"}, d2 = {"Lcom/gunes/tv/VodListSummary;", "", "id", "", "sourceId", "streamId", "", "name", "posterUrl", "type", "category", "containerExtension", "year", "imdb", "imdbId", "<init>", "(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()I", "getSourceId", "getStreamId", "()Ljava/lang/String;", "getName", "getPosterUrl", "getType", "getCategory", "getContainerExtension", "getYear", "getImdb", "getImdbId", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class VodListSummary {
    public static final int $stable = 0;
    private final String category;
    private final String containerExtension;
    private final int id;
    private final String imdb;
    private final String imdbId;
    private final String name;
    private final String posterUrl;
    private final int sourceId;
    private final String streamId;
    private final String type;
    private final String year;

    public static /* synthetic */ VodListSummary copy$default(VodListSummary vodListSummary, int i, int i2, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            i = vodListSummary.id;
        }
        if ((i3 & 2) != 0) {
            i2 = vodListSummary.sourceId;
        }
        if ((i3 & 4) != 0) {
            str = vodListSummary.streamId;
        }
        if ((i3 & 8) != 0) {
            str2 = vodListSummary.name;
        }
        if ((i3 & 16) != 0) {
            str3 = vodListSummary.posterUrl;
        }
        if ((i3 & 32) != 0) {
            str4 = vodListSummary.type;
        }
        if ((i3 & 64) != 0) {
            str5 = vodListSummary.category;
        }
        if ((i3 & 128) != 0) {
            str6 = vodListSummary.containerExtension;
        }
        if ((i3 & 256) != 0) {
            str7 = vodListSummary.year;
        }
        if ((i3 & 512) != 0) {
            str8 = vodListSummary.imdb;
        }
        if ((i3 & 1024) != 0) {
            str9 = vodListSummary.imdbId;
        }
        String str10 = str8;
        String str11 = str9;
        String str12 = str6;
        String str13 = str7;
        String str14 = str4;
        String str15 = str5;
        String str16 = str3;
        String str17 = str;
        return vodListSummary.copy(i, i2, str17, str2, str16, str14, str15, str12, str13, str10, str11);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getId() {
        return this.id;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final String getImdb() {
        return this.imdb;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final String getImdbId() {
        return this.imdbId;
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
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getType() {
        return this.type;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getCategory() {
        return this.category;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getContainerExtension() {
        return this.containerExtension;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getYear() {
        return this.year;
    }

    public final VodListSummary copy(int id, int sourceId, String streamId, String name, String posterUrl, String type, String category, String containerExtension, String year, String imdb, String imdbId) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(type, "type");
        return new VodListSummary(id, sourceId, streamId, name, posterUrl, type, category, containerExtension, year, imdb, imdbId);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof VodListSummary)) {
            return false;
        }
        VodListSummary vodListSummary = (VodListSummary) other;
        return this.id == vodListSummary.id && this.sourceId == vodListSummary.sourceId && Intrinsics.areEqual(this.streamId, vodListSummary.streamId) && Intrinsics.areEqual(this.name, vodListSummary.name) && Intrinsics.areEqual(this.posterUrl, vodListSummary.posterUrl) && Intrinsics.areEqual(this.type, vodListSummary.type) && Intrinsics.areEqual(this.category, vodListSummary.category) && Intrinsics.areEqual(this.containerExtension, vodListSummary.containerExtension) && Intrinsics.areEqual(this.year, vodListSummary.year) && Intrinsics.areEqual(this.imdb, vodListSummary.imdb) && Intrinsics.areEqual(this.imdbId, vodListSummary.imdbId);
    }

    public int hashCode() {
        int iHashCode = ((((((Integer.hashCode(this.id) * 31) + Integer.hashCode(this.sourceId)) * 31) + this.streamId.hashCode()) * 31) + this.name.hashCode()) * 31;
        String str = this.posterUrl;
        int iHashCode2 = (((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.type.hashCode()) * 31;
        String str2 = this.category;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.containerExtension;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.year;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.imdb;
        int iHashCode6 = (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31;
        String str6 = this.imdbId;
        return iHashCode6 + (str6 != null ? str6.hashCode() : 0);
    }

    public String toString() {
        return "VodListSummary(id=" + this.id + ", sourceId=" + this.sourceId + ", streamId=" + this.streamId + ", name=" + this.name + ", posterUrl=" + this.posterUrl + ", type=" + this.type + ", category=" + this.category + ", containerExtension=" + this.containerExtension + ", year=" + this.year + ", imdb=" + this.imdb + ", imdbId=" + this.imdbId + ")";
    }

    public VodListSummary(int i, int i2, String streamId, String name, String str, String type, String str2, String str3, String str4, String str5, String str6) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(type, "type");
        this.id = i;
        this.sourceId = i2;
        this.streamId = streamId;
        this.name = name;
        this.posterUrl = str;
        this.type = type;
        this.category = str2;
        this.containerExtension = str3;
        this.year = str4;
        this.imdb = str5;
        this.imdbId = str6;
    }

    public /* synthetic */ VodListSummary(int i, int i2, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, int i3, DefaultConstructorMarker defaultConstructorMarker) {
        this(i, i2, str, str2, str3, str4, str5, str6, (i3 & 256) != 0 ? null : str7, (i3 & 512) != 0 ? null : str8, (i3 & 1024) != 0 ? null : str9);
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

    public final String getContainerExtension() {
        return this.containerExtension;
    }

    public final String getYear() {
        return this.year;
    }

    public final String getImdb() {
        return this.imdb;
    }

    public final String getImdbId() {
        return this.imdbId;
    }
}
