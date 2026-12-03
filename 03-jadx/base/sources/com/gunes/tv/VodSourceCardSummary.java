package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Database.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0005HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0016\u0010\u0004\u001a\u00020\u00058\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0016\u0010\u0006\u001a\u00020\u00058\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\f¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/VodSourceCardSummary;", "", "source", "Lcom/gunes/tv/VodSource;", "movieCount", "", "seriesCount", "<init>", "(Lcom/gunes/tv/VodSource;II)V", "getSource", "()Lcom/gunes/tv/VodSource;", "getMovieCount", "()I", "getSeriesCount", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class VodSourceCardSummary {
    public static final int $stable = 0;
    private final int movieCount;
    private final int seriesCount;
    private final VodSource source;

    public static /* synthetic */ VodSourceCardSummary copy$default(VodSourceCardSummary vodSourceCardSummary, VodSource vodSource, int i, int i2, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            vodSource = vodSourceCardSummary.source;
        }
        if ((i3 & 2) != 0) {
            i = vodSourceCardSummary.movieCount;
        }
        if ((i3 & 4) != 0) {
            i2 = vodSourceCardSummary.seriesCount;
        }
        return vodSourceCardSummary.copy(vodSource, i, i2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final VodSource getSource() {
        return this.source;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getMovieCount() {
        return this.movieCount;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getSeriesCount() {
        return this.seriesCount;
    }

    public final VodSourceCardSummary copy(VodSource source, int movieCount, int seriesCount) {
        Intrinsics.checkNotNullParameter(source, "source");
        return new VodSourceCardSummary(source, movieCount, seriesCount);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof VodSourceCardSummary)) {
            return false;
        }
        VodSourceCardSummary vodSourceCardSummary = (VodSourceCardSummary) other;
        return Intrinsics.areEqual(this.source, vodSourceCardSummary.source) && this.movieCount == vodSourceCardSummary.movieCount && this.seriesCount == vodSourceCardSummary.seriesCount;
    }

    public int hashCode() {
        return (((this.source.hashCode() * 31) + Integer.hashCode(this.movieCount)) * 31) + Integer.hashCode(this.seriesCount);
    }

    public String toString() {
        return "VodSourceCardSummary(source=" + this.source + ", movieCount=" + this.movieCount + ", seriesCount=" + this.seriesCount + ")";
    }

    public VodSourceCardSummary(VodSource source, int i, int i2) {
        Intrinsics.checkNotNullParameter(source, "source");
        this.source = source;
        this.movieCount = i;
        this.seriesCount = i2;
    }

    public final VodSource getSource() {
        return this.source;
    }

    public final int getMovieCount() {
        return this.movieCount;
    }

    public final int getSeriesCount() {
        return this.seriesCount;
    }
}
