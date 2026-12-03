package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Database.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\t\n\u0002\b\u0015\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001BG\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\t\u001a\u00020\u0006\u0012\b\b\u0002\u0010\n\u001a\u00020\u000b¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0006HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0006HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0006HÆ\u0003J\t\u0010\u001e\u001a\u00020\u000bHÆ\u0003JQ\u0010\u001f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00062\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00062\b\b\u0002\u0010\t\u001a\u00020\u00062\b\b\u0002\u0010\n\u001a\u00020\u000bHÆ\u0001J\u0013\u0010 \u001a\u00020!2\b\u0010\"\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010#\u001a\u00020\u0003HÖ\u0001J\t\u0010$\u001a\u00020\u0006HÖ\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0016\u0010\u0004\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0016\u0010\u0005\u001a\u00020\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0007\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0018\u0010\b\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0012R\u0011\u0010\t\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0012R\u0016\u0010\n\u001a\u00020\u000b8\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017¨\u0006%"}, d2 = {"Lcom/gunes/tv/WatchlistItem;", "", "id", "", "sourceId", "streamId", "", "name", "posterUrl", "type", "addedTimestamp", "", "<init>", "(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V", "getId", "()I", "getSourceId", "getStreamId", "()Ljava/lang/String;", "getName", "getPosterUrl", "getType", "getAddedTimestamp", "()J", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class WatchlistItem {
    public static final int $stable = 0;
    private final long addedTimestamp;
    private final int id;
    private final String name;
    private final String posterUrl;
    private final int sourceId;
    private final String streamId;
    private final String type;

    public static /* synthetic */ WatchlistItem copy$default(WatchlistItem watchlistItem, int i, int i2, String str, String str2, String str3, String str4, long j, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            i = watchlistItem.id;
        }
        if ((i3 & 2) != 0) {
            i2 = watchlistItem.sourceId;
        }
        if ((i3 & 4) != 0) {
            str = watchlistItem.streamId;
        }
        if ((i3 & 8) != 0) {
            str2 = watchlistItem.name;
        }
        if ((i3 & 16) != 0) {
            str3 = watchlistItem.posterUrl;
        }
        if ((i3 & 32) != 0) {
            str4 = watchlistItem.type;
        }
        if ((i3 & 64) != 0) {
            j = watchlistItem.addedTimestamp;
        }
        long j2 = j;
        String str5 = str3;
        String str6 = str4;
        return watchlistItem.copy(i, i2, str, str2, str5, str6, j2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getId() {
        return this.id;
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
    public final long getAddedTimestamp() {
        return this.addedTimestamp;
    }

    public final WatchlistItem copy(int id, int sourceId, String streamId, String name, String posterUrl, String type, long addedTimestamp) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(type, "type");
        return new WatchlistItem(id, sourceId, streamId, name, posterUrl, type, addedTimestamp);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof WatchlistItem)) {
            return false;
        }
        WatchlistItem watchlistItem = (WatchlistItem) other;
        return this.id == watchlistItem.id && this.sourceId == watchlistItem.sourceId && Intrinsics.areEqual(this.streamId, watchlistItem.streamId) && Intrinsics.areEqual(this.name, watchlistItem.name) && Intrinsics.areEqual(this.posterUrl, watchlistItem.posterUrl) && Intrinsics.areEqual(this.type, watchlistItem.type) && this.addedTimestamp == watchlistItem.addedTimestamp;
    }

    public int hashCode() {
        int iHashCode = ((((((Integer.hashCode(this.id) * 31) + Integer.hashCode(this.sourceId)) * 31) + this.streamId.hashCode()) * 31) + this.name.hashCode()) * 31;
        String str = this.posterUrl;
        return ((((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.type.hashCode()) * 31) + Long.hashCode(this.addedTimestamp);
    }

    public String toString() {
        return "WatchlistItem(id=" + this.id + ", sourceId=" + this.sourceId + ", streamId=" + this.streamId + ", name=" + this.name + ", posterUrl=" + this.posterUrl + ", type=" + this.type + ", addedTimestamp=" + this.addedTimestamp + ")";
    }

    public WatchlistItem(int i, int i2, String streamId, String name, String str, String type, long j) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(type, "type");
        this.id = i;
        this.sourceId = i2;
        this.streamId = streamId;
        this.name = name;
        this.posterUrl = str;
        this.type = type;
        this.addedTimestamp = j;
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

    public /* synthetic */ WatchlistItem(int i, int i2, String str, String str2, String str3, String str4, long j, int i3, DefaultConstructorMarker defaultConstructorMarker) {
        this((i3 & 1) != 0 ? 0 : i, i2, str, str2, (i3 & 16) != 0 ? null : str3, str4, (i3 & 64) != 0 ? System.currentTimeMillis() : j);
    }

    public final long getAddedTimestamp() {
        return this.addedTimestamp;
    }
}
