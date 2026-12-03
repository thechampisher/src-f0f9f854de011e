package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserChannelListsDatabase.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\tHÆ\u0003J;\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\tHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0016\u0010\u0006\u001a\u00020\u00058\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0016\u0010\u0007\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\rR\u0016\u0010\b\u001a\u00020\t8\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006\u001f"}, d2 = {"Lcom/gunes/tv/UserChannelListSummary;", "", "id", "", "name", "", "contentType", "updatedAt", "itemCount", "", "<init>", "(JLjava/lang/String;Ljava/lang/String;JI)V", "getId", "()J", "getName", "()Ljava/lang/String;", "getContentType", "getUpdatedAt", "getItemCount", "()I", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class UserChannelListSummary {
    public static final int $stable = 0;
    private final String contentType;
    private final long id;
    private final int itemCount;
    private final String name;
    private final long updatedAt;

    public static /* synthetic */ UserChannelListSummary copy$default(UserChannelListSummary userChannelListSummary, long j, String str, String str2, long j2, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            j = userChannelListSummary.id;
        }
        long j3 = j;
        if ((i2 & 2) != 0) {
            str = userChannelListSummary.name;
        }
        String str3 = str;
        if ((i2 & 4) != 0) {
            str2 = userChannelListSummary.contentType;
        }
        String str4 = str2;
        if ((i2 & 8) != 0) {
            j2 = userChannelListSummary.updatedAt;
        }
        long j4 = j2;
        if ((i2 & 16) != 0) {
            i = userChannelListSummary.itemCount;
        }
        return userChannelListSummary.copy(j3, str3, str4, j4, i);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final long getId() {
        return this.id;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getContentType() {
        return this.contentType;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final long getUpdatedAt() {
        return this.updatedAt;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final int getItemCount() {
        return this.itemCount;
    }

    public final UserChannelListSummary copy(long id, String name, String contentType, long updatedAt, int itemCount) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        return new UserChannelListSummary(id, name, contentType, updatedAt, itemCount);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof UserChannelListSummary)) {
            return false;
        }
        UserChannelListSummary userChannelListSummary = (UserChannelListSummary) other;
        return this.id == userChannelListSummary.id && Intrinsics.areEqual(this.name, userChannelListSummary.name) && Intrinsics.areEqual(this.contentType, userChannelListSummary.contentType) && this.updatedAt == userChannelListSummary.updatedAt && this.itemCount == userChannelListSummary.itemCount;
    }

    public int hashCode() {
        return (((((((Long.hashCode(this.id) * 31) + this.name.hashCode()) * 31) + this.contentType.hashCode()) * 31) + Long.hashCode(this.updatedAt)) * 31) + Integer.hashCode(this.itemCount);
    }

    public String toString() {
        return "UserChannelListSummary(id=" + this.id + ", name=" + this.name + ", contentType=" + this.contentType + ", updatedAt=" + this.updatedAt + ", itemCount=" + this.itemCount + ")";
    }

    public UserChannelListSummary(long j, String name, String contentType, long j2, int i) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        this.id = j;
        this.name = name;
        this.contentType = contentType;
        this.updatedAt = j2;
        this.itemCount = i;
    }

    public final long getId() {
        return this.id;
    }

    public final String getName() {
        return this.name;
    }

    public final String getContentType() {
        return this.contentType;
    }

    public final long getUpdatedAt() {
        return this.updatedAt;
    }

    public final int getItemCount() {
        return this.itemCount;
    }
}
