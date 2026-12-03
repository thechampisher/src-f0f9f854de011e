package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: TvHomeScreenManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u001f\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/WatchlistPreviewItem;", "", "item", "Lcom/gunes/tv/WatchlistItem;", "artUrl", "", "<init>", "(Lcom/gunes/tv/WatchlistItem;Ljava/lang/String;)V", "getItem", "()Lcom/gunes/tv/WatchlistItem;", "getArtUrl", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class WatchlistPreviewItem {
    public static final int $stable = 0;
    private final String artUrl;
    private final WatchlistItem item;

    public static /* synthetic */ WatchlistPreviewItem copy$default(WatchlistPreviewItem watchlistPreviewItem, WatchlistItem watchlistItem, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            watchlistItem = watchlistPreviewItem.item;
        }
        if ((i & 2) != 0) {
            str = watchlistPreviewItem.artUrl;
        }
        return watchlistPreviewItem.copy(watchlistItem, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final WatchlistItem getItem() {
        return this.item;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getArtUrl() {
        return this.artUrl;
    }

    public final WatchlistPreviewItem copy(WatchlistItem item, String artUrl) {
        Intrinsics.checkNotNullParameter(item, "item");
        return new WatchlistPreviewItem(item, artUrl);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof WatchlistPreviewItem)) {
            return false;
        }
        WatchlistPreviewItem watchlistPreviewItem = (WatchlistPreviewItem) other;
        return Intrinsics.areEqual(this.item, watchlistPreviewItem.item) && Intrinsics.areEqual(this.artUrl, watchlistPreviewItem.artUrl);
    }

    public int hashCode() {
        int iHashCode = this.item.hashCode() * 31;
        String str = this.artUrl;
        return iHashCode + (str == null ? 0 : str.hashCode());
    }

    public String toString() {
        return "WatchlistPreviewItem(item=" + this.item + ", artUrl=" + this.artUrl + ")";
    }

    public WatchlistPreviewItem(WatchlistItem item, String str) {
        Intrinsics.checkNotNullParameter(item, "item");
        this.item = item;
        this.artUrl = str;
    }

    public final WatchlistItem getItem() {
        return this.item;
    }

    public final String getArtUrl() {
        return this.artUrl;
    }
}
