package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import java.io.Serializable;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Episode.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u001e\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\b\u0087\b\u0018\u00002\u00020\u0001BW\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u000b\u001a\u00020\u0006\u0012\u0006\u0010\f\u001a\u00020\u0006¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0006HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010!\u001a\u00020\u0006HÆ\u0003J\t\u0010\"\u001a\u00020\u0006HÆ\u0003Jk\u0010#\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\u0006HÆ\u0001J\u0013\u0010$\u001a\u00020%2\b\u0010&\u001a\u0004\u0018\u00010'HÖ\u0003J\t\u0010(\u001a\u00020\u0006HÖ\u0001J\t\u0010)\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0010R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0010R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0010R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R\u0011\u0010\u000b\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0013R\u0011\u0010\f\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0013¨\u0006*"}, d2 = {"Lcom/gunes/tv/Episode;", "Ljava/io/Serializable;", "id", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "streamIdInternal", "", "containerExtension", "plot", "icon", "rating", "episodeNumber", "seasonNumber", "<init>", "(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V", "getId", "()Ljava/lang/String;", "getTitle", "getStreamIdInternal", "()I", "getContainerExtension", "getPlot", "getIcon", "getRating", "getEpisodeNumber", "getSeasonNumber", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "", "other", "", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class Episode implements Serializable {
    public static final int $stable = 0;
    private final String containerExtension;
    private final int episodeNumber;
    private final String icon;
    private final String id;
    private final String plot;
    private final String rating;
    private final int seasonNumber;
    private final int streamIdInternal;
    private final String title;

    public static /* synthetic */ Episode copy$default(Episode episode, String str, String str2, int i, String str3, String str4, String str5, String str6, int i2, int i3, int i4, Object obj) {
        if ((i4 & 1) != 0) {
            str = episode.id;
        }
        if ((i4 & 2) != 0) {
            str2 = episode.title;
        }
        if ((i4 & 4) != 0) {
            i = episode.streamIdInternal;
        }
        if ((i4 & 8) != 0) {
            str3 = episode.containerExtension;
        }
        if ((i4 & 16) != 0) {
            str4 = episode.plot;
        }
        if ((i4 & 32) != 0) {
            str5 = episode.icon;
        }
        if ((i4 & 64) != 0) {
            str6 = episode.rating;
        }
        if ((i4 & 128) != 0) {
            i2 = episode.episodeNumber;
        }
        if ((i4 & 256) != 0) {
            i3 = episode.seasonNumber;
        }
        int i5 = i2;
        int i6 = i3;
        String str7 = str5;
        String str8 = str6;
        String str9 = str4;
        int i7 = i;
        return episode.copy(str, str2, i7, str3, str9, str7, str8, i5, i6);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getId() {
        return this.id;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getStreamIdInternal() {
        return this.streamIdInternal;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getContainerExtension() {
        return this.containerExtension;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getPlot() {
        return this.plot;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getIcon() {
        return this.icon;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getRating() {
        return this.rating;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final int getEpisodeNumber() {
        return this.episodeNumber;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final int getSeasonNumber() {
        return this.seasonNumber;
    }

    public final Episode copy(String id, String title, int streamIdInternal, String containerExtension, String plot, String icon, String rating, int episodeNumber, int seasonNumber) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(title, "title");
        return new Episode(id, title, streamIdInternal, containerExtension, plot, icon, rating, episodeNumber, seasonNumber);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Episode)) {
            return false;
        }
        Episode episode = (Episode) other;
        return Intrinsics.areEqual(this.id, episode.id) && Intrinsics.areEqual(this.title, episode.title) && this.streamIdInternal == episode.streamIdInternal && Intrinsics.areEqual(this.containerExtension, episode.containerExtension) && Intrinsics.areEqual(this.plot, episode.plot) && Intrinsics.areEqual(this.icon, episode.icon) && Intrinsics.areEqual(this.rating, episode.rating) && this.episodeNumber == episode.episodeNumber && this.seasonNumber == episode.seasonNumber;
    }

    public int hashCode() {
        int iHashCode = ((((this.id.hashCode() * 31) + this.title.hashCode()) * 31) + Integer.hashCode(this.streamIdInternal)) * 31;
        String str = this.containerExtension;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.plot;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.icon;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.rating;
        return ((((iHashCode4 + (str4 != null ? str4.hashCode() : 0)) * 31) + Integer.hashCode(this.episodeNumber)) * 31) + Integer.hashCode(this.seasonNumber);
    }

    public String toString() {
        return "Episode(id=" + this.id + ", title=" + this.title + ", streamIdInternal=" + this.streamIdInternal + ", containerExtension=" + this.containerExtension + ", plot=" + this.plot + ", icon=" + this.icon + ", rating=" + this.rating + ", episodeNumber=" + this.episodeNumber + ", seasonNumber=" + this.seasonNumber + ")";
    }

    public Episode(String id, String title, int i, String str, String str2, String str3, String str4, int i2, int i3) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(title, "title");
        this.id = id;
        this.title = title;
        this.streamIdInternal = i;
        this.containerExtension = str;
        this.plot = str2;
        this.icon = str3;
        this.rating = str4;
        this.episodeNumber = i2;
        this.seasonNumber = i3;
    }

    public final String getId() {
        return this.id;
    }

    public final String getTitle() {
        return this.title;
    }

    public final int getStreamIdInternal() {
        return this.streamIdInternal;
    }

    public final String getContainerExtension() {
        return this.containerExtension;
    }

    public final String getPlot() {
        return this.plot;
    }

    public final String getIcon() {
        return this.icon;
    }

    public final String getRating() {
        return this.rating;
    }

    public final int getEpisodeNumber() {
        return this.episodeNumber;
    }

    public final int getSeasonNumber() {
        return this.seasonNumber;
    }
}
