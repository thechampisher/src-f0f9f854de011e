package com.gunes.tv;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.tvprovider.media.tv.TvContractCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: YouTubeLibraryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0006\u0010\u0010\u001a\u00020\u0011J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0015HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0011HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001J\u0016\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u0011R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/YouTubeQueueItem;", "Landroid/os/Parcelable;", "videoId", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "channelName", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getVideoId", "()Ljava/lang/String;", "getTitle", "getChannelName", "component1", "component2", "component3", "copy", "describeContents", "", "equals", "", "other", "", "hashCode", "toString", "writeToParcel", "", "dest", "Landroid/os/Parcel;", "flags", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class YouTubeQueueItem implements Parcelable {
    public static final int $stable = 0;
    public static final Parcelable.Creator<YouTubeQueueItem> CREATOR = new Creator();
    private final String channelName;
    private final String title;
    private final String videoId;

    /* JADX INFO: compiled from: YouTubeLibraryManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final class Creator implements Parcelable.Creator<YouTubeQueueItem> {
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public final YouTubeQueueItem createFromParcel(Parcel parcel) {
            Intrinsics.checkNotNullParameter(parcel, "parcel");
            return new YouTubeQueueItem(parcel.readString(), parcel.readString(), parcel.readString());
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public final YouTubeQueueItem[] newArray(int i) {
            return new YouTubeQueueItem[i];
        }
    }

    public static /* synthetic */ YouTubeQueueItem copy$default(YouTubeQueueItem youTubeQueueItem, String str, String str2, String str3, int i, Object obj) {
        if ((i & 1) != 0) {
            str = youTubeQueueItem.videoId;
        }
        if ((i & 2) != 0) {
            str2 = youTubeQueueItem.title;
        }
        if ((i & 4) != 0) {
            str3 = youTubeQueueItem.channelName;
        }
        return youTubeQueueItem.copy(str, str2, str3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getVideoId() {
        return this.videoId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getChannelName() {
        return this.channelName;
    }

    public final YouTubeQueueItem copy(String videoId, String title, String channelName) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        return new YouTubeQueueItem(videoId, title, channelName);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof YouTubeQueueItem)) {
            return false;
        }
        YouTubeQueueItem youTubeQueueItem = (YouTubeQueueItem) other;
        return Intrinsics.areEqual(this.videoId, youTubeQueueItem.videoId) && Intrinsics.areEqual(this.title, youTubeQueueItem.title) && Intrinsics.areEqual(this.channelName, youTubeQueueItem.channelName);
    }

    public int hashCode() {
        return (((this.videoId.hashCode() * 31) + this.title.hashCode()) * 31) + this.channelName.hashCode();
    }

    public String toString() {
        return "YouTubeQueueItem(videoId=" + this.videoId + ", title=" + this.title + ", channelName=" + this.channelName + ")";
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel dest, int flags) {
        Intrinsics.checkNotNullParameter(dest, "dest");
        dest.writeString(this.videoId);
        dest.writeString(this.title);
        dest.writeString(this.channelName);
    }

    public YouTubeQueueItem(String videoId, String title, String channelName) {
        Intrinsics.checkNotNullParameter(videoId, "videoId");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        this.videoId = videoId;
        this.title = title;
        this.channelName = channelName;
    }

    public /* synthetic */ YouTubeQueueItem(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, (i & 2) != 0 ? "" : str2, (i & 4) != 0 ? "" : str3);
    }

    public final String getVideoId() {
        return this.videoId;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getChannelName() {
        return this.channelName;
    }
}
