package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: YouTubeLibraryManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/YouTubeSavedChannel;", "", "channelId", "", "name", "addedAt", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;J)V", "getChannelId", "()Ljava/lang/String;", "getName", "getAddedAt", "()J", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class YouTubeSavedChannel {
    public static final int $stable = 0;
    private final long addedAt;
    private final String channelId;
    private final String name;

    public static /* synthetic */ YouTubeSavedChannel copy$default(YouTubeSavedChannel youTubeSavedChannel, String str, String str2, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            str = youTubeSavedChannel.channelId;
        }
        if ((i & 2) != 0) {
            str2 = youTubeSavedChannel.name;
        }
        if ((i & 4) != 0) {
            j = youTubeSavedChannel.addedAt;
        }
        return youTubeSavedChannel.copy(str, str2, j);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getChannelId() {
        return this.channelId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getAddedAt() {
        return this.addedAt;
    }

    public final YouTubeSavedChannel copy(String channelId, String name, long addedAt) {
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(name, "name");
        return new YouTubeSavedChannel(channelId, name, addedAt);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof YouTubeSavedChannel)) {
            return false;
        }
        YouTubeSavedChannel youTubeSavedChannel = (YouTubeSavedChannel) other;
        return Intrinsics.areEqual(this.channelId, youTubeSavedChannel.channelId) && Intrinsics.areEqual(this.name, youTubeSavedChannel.name) && this.addedAt == youTubeSavedChannel.addedAt;
    }

    public int hashCode() {
        return (((this.channelId.hashCode() * 31) + this.name.hashCode()) * 31) + Long.hashCode(this.addedAt);
    }

    public String toString() {
        return "YouTubeSavedChannel(channelId=" + this.channelId + ", name=" + this.name + ", addedAt=" + this.addedAt + ")";
    }

    public YouTubeSavedChannel(String channelId, String name, long j) {
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(name, "name");
        this.channelId = channelId;
        this.name = name;
        this.addedAt = j;
    }

    public final String getChannelId() {
        return this.channelId;
    }

    public final String getName() {
        return this.name;
    }

    public /* synthetic */ YouTubeSavedChannel(String str, String str2, long j, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, (i & 4) != 0 ? System.currentTimeMillis() : j);
    }

    public final long getAddedAt() {
        return this.addedAt;
    }
}
