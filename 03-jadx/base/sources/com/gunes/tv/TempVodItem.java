package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityXtreamVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0019\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001BG\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\b\u001a\u00020\u0005\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0005HÆ\u0003JW\u0010\u001d\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010\b\u001a\u00020\u00052\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u001e\u001a\u00020\u001f2\b\u0010 \u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010!\u001a\u00020\u0003HÖ\u0001J\t\u0010\"\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0010R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0010R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0010¨\u0006#"}, d2 = {"Lcom/gunes/tv/TempVodItem;", "", "streamIdInternal", "", "name", "", "posterUrl", "plot", "categoryId", "containerExtension", "added", "<init>", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getStreamIdInternal", "()I", "getName", "()Ljava/lang/String;", "getPosterUrl", "getPlot", "getCategoryId", "getContainerExtension", "getAdded", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class TempVodItem {
    private final String added;
    private final String categoryId;
    private final String containerExtension;
    private final String name;
    private final String plot;
    private final String posterUrl;
    private final int streamIdInternal;

    public static /* synthetic */ TempVodItem copy$default(TempVodItem tempVodItem, int i, String str, String str2, String str3, String str4, String str5, String str6, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = tempVodItem.streamIdInternal;
        }
        if ((i2 & 2) != 0) {
            str = tempVodItem.name;
        }
        if ((i2 & 4) != 0) {
            str2 = tempVodItem.posterUrl;
        }
        if ((i2 & 8) != 0) {
            str3 = tempVodItem.plot;
        }
        if ((i2 & 16) != 0) {
            str4 = tempVodItem.categoryId;
        }
        if ((i2 & 32) != 0) {
            str5 = tempVodItem.containerExtension;
        }
        if ((i2 & 64) != 0) {
            str6 = tempVodItem.added;
        }
        String str7 = str5;
        String str8 = str6;
        String str9 = str4;
        String str10 = str2;
        return tempVodItem.copy(i, str, str10, str3, str9, str7, str8);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getStreamIdInternal() {
        return this.streamIdInternal;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getPlot() {
        return this.plot;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getCategoryId() {
        return this.categoryId;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getContainerExtension() {
        return this.containerExtension;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getAdded() {
        return this.added;
    }

    public final TempVodItem copy(int streamIdInternal, String name, String posterUrl, String plot, String categoryId, String containerExtension, String added) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(categoryId, "categoryId");
        return new TempVodItem(streamIdInternal, name, posterUrl, plot, categoryId, containerExtension, added);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof TempVodItem)) {
            return false;
        }
        TempVodItem tempVodItem = (TempVodItem) other;
        return this.streamIdInternal == tempVodItem.streamIdInternal && Intrinsics.areEqual(this.name, tempVodItem.name) && Intrinsics.areEqual(this.posterUrl, tempVodItem.posterUrl) && Intrinsics.areEqual(this.plot, tempVodItem.plot) && Intrinsics.areEqual(this.categoryId, tempVodItem.categoryId) && Intrinsics.areEqual(this.containerExtension, tempVodItem.containerExtension) && Intrinsics.areEqual(this.added, tempVodItem.added);
    }

    public int hashCode() {
        int iHashCode = ((Integer.hashCode(this.streamIdInternal) * 31) + this.name.hashCode()) * 31;
        String str = this.posterUrl;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.plot;
        int iHashCode3 = (((iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31) + this.categoryId.hashCode()) * 31;
        String str3 = this.containerExtension;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.added;
        return iHashCode4 + (str4 != null ? str4.hashCode() : 0);
    }

    public String toString() {
        return "TempVodItem(streamIdInternal=" + this.streamIdInternal + ", name=" + this.name + ", posterUrl=" + this.posterUrl + ", plot=" + this.plot + ", categoryId=" + this.categoryId + ", containerExtension=" + this.containerExtension + ", added=" + this.added + ")";
    }

    public TempVodItem(int i, String name, String str, String str2, String categoryId, String str3, String str4) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(categoryId, "categoryId");
        this.streamIdInternal = i;
        this.name = name;
        this.posterUrl = str;
        this.plot = str2;
        this.categoryId = categoryId;
        this.containerExtension = str3;
        this.added = str4;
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

    public final String getPlot() {
        return this.plot;
    }

    public final String getCategoryId() {
        return this.categoryId;
    }

    public final String getContainerExtension() {
        return this.containerExtension;
    }

    public final String getAdded() {
        return this.added;
    }
}
