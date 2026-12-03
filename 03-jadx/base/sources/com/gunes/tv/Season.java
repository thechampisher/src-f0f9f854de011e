package com.gunes.tv;

import java.io.Serializable;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Season.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\b\u0087\b\u0018\u00002\u00020\u0001B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0005HÆ\u0003J\u000f\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\b0\u0007HÆ\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0005HÆ\u0003JE\u0010\u001a\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u00072\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u001eHÖ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÖ\u0001J\t\u0010 \u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0017\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0010R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0010¨\u0006!"}, d2 = {"Lcom/gunes/tv/Season;", "Ljava/io/Serializable;", "seasonNumber", "", "name", "", "episodes", "", "Lcom/gunes/tv/Episode;", "cover", "episodeCount", "<init>", "(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V", "getSeasonNumber", "()I", "getName", "()Ljava/lang/String;", "getEpisodes", "()Ljava/util/List;", "getCover", "getEpisodeCount", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class Season implements Serializable {
    public static final int $stable = 8;
    private final String cover;
    private final String episodeCount;
    private final List<Episode> episodes;
    private final String name;
    private final int seasonNumber;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Season copy$default(Season season, int i, String str, List list, String str2, String str3, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = season.seasonNumber;
        }
        if ((i2 & 2) != 0) {
            str = season.name;
        }
        if ((i2 & 4) != 0) {
            list = season.episodes;
        }
        if ((i2 & 8) != 0) {
            str2 = season.cover;
        }
        if ((i2 & 16) != 0) {
            str3 = season.episodeCount;
        }
        String str4 = str3;
        List list2 = list;
        return season.copy(i, str, list2, str2, str4);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getSeasonNumber() {
        return this.seasonNumber;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    public final List<Episode> component3() {
        return this.episodes;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getCover() {
        return this.cover;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getEpisodeCount() {
        return this.episodeCount;
    }

    public final Season copy(int seasonNumber, String name, List<Episode> episodes, String cover, String episodeCount) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(episodes, "episodes");
        return new Season(seasonNumber, name, episodes, cover, episodeCount);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Season)) {
            return false;
        }
        Season season = (Season) other;
        return this.seasonNumber == season.seasonNumber && Intrinsics.areEqual(this.name, season.name) && Intrinsics.areEqual(this.episodes, season.episodes) && Intrinsics.areEqual(this.cover, season.cover) && Intrinsics.areEqual(this.episodeCount, season.episodeCount);
    }

    public int hashCode() {
        int iHashCode = ((((Integer.hashCode(this.seasonNumber) * 31) + this.name.hashCode()) * 31) + this.episodes.hashCode()) * 31;
        String str = this.cover;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.episodeCount;
        return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
    }

    public String toString() {
        return "Season(seasonNumber=" + this.seasonNumber + ", name=" + this.name + ", episodes=" + this.episodes + ", cover=" + this.cover + ", episodeCount=" + this.episodeCount + ")";
    }

    public Season(int i, String name, List<Episode> episodes, String str, String str2) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(episodes, "episodes");
        this.seasonNumber = i;
        this.name = name;
        this.episodes = episodes;
        this.cover = str;
        this.episodeCount = str2;
    }

    public final int getSeasonNumber() {
        return this.seasonNumber;
    }

    public final String getName() {
        return this.name;
    }

    public final List<Episode> getEpisodes() {
        return this.episodes;
    }

    public final String getCover() {
        return this.cover;
    }

    public final String getEpisodeCount() {
        return this.episodeCount;
    }
}
