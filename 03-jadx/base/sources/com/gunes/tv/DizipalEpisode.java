package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityDizipalVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0016\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001BO\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\t\u0010\nJ\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003JQ\u0010\u0018\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\fR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\f¨\u0006\u001f"}, d2 = {"Lcom/gunes/tv/DizipalEpisode;", "", ImagesContract.URL, "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "thumbnail", "video_source", "videoUrl", TvContractCompat.Programs.COLUMN_EPISODE_NUMBER, "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getUrl", "()Ljava/lang/String;", "getTitle", "getThumbnail", "getVideo_source", "getVideoUrl", "getEpisode_number", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class DizipalEpisode {
    public static final int $stable = 0;
    private final String episode_number;
    private final String thumbnail;
    private final String title;
    private final String url;
    private final String videoUrl;
    private final String video_source;

    public DizipalEpisode() {
        this(null, null, null, null, null, null, 63, null);
    }

    public static /* synthetic */ DizipalEpisode copy$default(DizipalEpisode dizipalEpisode, String str, String str2, String str3, String str4, String str5, String str6, int i, Object obj) {
        if ((i & 1) != 0) {
            str = dizipalEpisode.url;
        }
        if ((i & 2) != 0) {
            str2 = dizipalEpisode.title;
        }
        if ((i & 4) != 0) {
            str3 = dizipalEpisode.thumbnail;
        }
        if ((i & 8) != 0) {
            str4 = dizipalEpisode.video_source;
        }
        if ((i & 16) != 0) {
            str5 = dizipalEpisode.videoUrl;
        }
        if ((i & 32) != 0) {
            str6 = dizipalEpisode.episode_number;
        }
        String str7 = str5;
        String str8 = str6;
        return dizipalEpisode.copy(str, str2, str3, str4, str7, str8);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getThumbnail() {
        return this.thumbnail;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getVideo_source() {
        return this.video_source;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getVideoUrl() {
        return this.videoUrl;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getEpisode_number() {
        return this.episode_number;
    }

    public final DizipalEpisode copy(String url, String title, String thumbnail, String video_source, String videoUrl, String episode_number) {
        return new DizipalEpisode(url, title, thumbnail, video_source, videoUrl, episode_number);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof DizipalEpisode)) {
            return false;
        }
        DizipalEpisode dizipalEpisode = (DizipalEpisode) other;
        return Intrinsics.areEqual(this.url, dizipalEpisode.url) && Intrinsics.areEqual(this.title, dizipalEpisode.title) && Intrinsics.areEqual(this.thumbnail, dizipalEpisode.thumbnail) && Intrinsics.areEqual(this.video_source, dizipalEpisode.video_source) && Intrinsics.areEqual(this.videoUrl, dizipalEpisode.videoUrl) && Intrinsics.areEqual(this.episode_number, dizipalEpisode.episode_number);
    }

    public int hashCode() {
        String str = this.url;
        int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
        String str2 = this.title;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.thumbnail;
        int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.video_source;
        int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.videoUrl;
        int iHashCode5 = (iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31;
        String str6 = this.episode_number;
        return iHashCode5 + (str6 != null ? str6.hashCode() : 0);
    }

    public String toString() {
        return "DizipalEpisode(url=" + this.url + ", title=" + this.title + ", thumbnail=" + this.thumbnail + ", video_source=" + this.video_source + ", videoUrl=" + this.videoUrl + ", episode_number=" + this.episode_number + ")";
    }

    public DizipalEpisode(String str, String str2, String str3, String str4, String str5, String str6) {
        this.url = str;
        this.title = str2;
        this.thumbnail = str3;
        this.video_source = str4;
        this.videoUrl = str5;
        this.episode_number = str6;
    }

    public /* synthetic */ DizipalEpisode(String str, String str2, String str3, String str4, String str5, String str6, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : str4, (i & 16) != 0 ? null : str5, (i & 32) != 0 ? null : str6);
    }

    public final String getUrl() {
        return this.url;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getThumbnail() {
        return this.thumbnail;
    }

    public final String getVideo_source() {
        return this.video_source;
    }

    public final String getVideoUrl() {
        return this.videoUrl;
    }

    public final String getEpisode_number() {
        return this.episode_number;
    }
}
