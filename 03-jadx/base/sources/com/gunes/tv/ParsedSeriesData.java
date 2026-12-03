package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityXtreamVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0081\b\u0018\u00002\u00020\u0001B\u001f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0004\b\u0007\u0010\bJ\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000f\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J%\u0010\u000f\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/ParsedSeriesData;", "", "seriesInfo", "Lcom/gunes/tv/SeriesInfo;", "seasons", "", "Lcom/gunes/tv/Season;", "<init>", "(Lcom/gunes/tv/SeriesInfo;Ljava/util/List;)V", "getSeriesInfo", "()Lcom/gunes/tv/SeriesInfo;", "getSeasons", "()Ljava/util/List;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class ParsedSeriesData {
    public static final int $stable = 8;
    private final List<Season> seasons;
    private final SeriesInfo seriesInfo;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ParsedSeriesData copy$default(ParsedSeriesData parsedSeriesData, SeriesInfo seriesInfo, List list, int i, Object obj) {
        if ((i & 1) != 0) {
            seriesInfo = parsedSeriesData.seriesInfo;
        }
        if ((i & 2) != 0) {
            list = parsedSeriesData.seasons;
        }
        return parsedSeriesData.copy(seriesInfo, list);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final SeriesInfo getSeriesInfo() {
        return this.seriesInfo;
    }

    public final List<Season> component2() {
        return this.seasons;
    }

    public final ParsedSeriesData copy(SeriesInfo seriesInfo, List<Season> seasons) {
        Intrinsics.checkNotNullParameter(seasons, "seasons");
        return new ParsedSeriesData(seriesInfo, seasons);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ParsedSeriesData)) {
            return false;
        }
        ParsedSeriesData parsedSeriesData = (ParsedSeriesData) other;
        return Intrinsics.areEqual(this.seriesInfo, parsedSeriesData.seriesInfo) && Intrinsics.areEqual(this.seasons, parsedSeriesData.seasons);
    }

    public int hashCode() {
        SeriesInfo seriesInfo = this.seriesInfo;
        return ((seriesInfo == null ? 0 : seriesInfo.hashCode()) * 31) + this.seasons.hashCode();
    }

    public String toString() {
        return "ParsedSeriesData(seriesInfo=" + this.seriesInfo + ", seasons=" + this.seasons + ")";
    }

    public ParsedSeriesData(SeriesInfo seriesInfo, List<Season> seasons) {
        Intrinsics.checkNotNullParameter(seasons, "seasons");
        this.seriesInfo = seriesInfo;
        this.seasons = seasons;
    }

    public final SeriesInfo getSeriesInfo() {
        return this.seriesInfo;
    }

    public final List<Season> getSeasons() {
        return this.seasons;
    }
}
