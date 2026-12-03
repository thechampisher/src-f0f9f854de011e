package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserChannelListsDatabase.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0006\u0010\t\u001a\u00020\n¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0019\u001a\u00020\bHÆ\u0003J\t\u0010\u001a\u001a\u00020\nHÆ\u0003J;\u0010\u001b\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\nHÆ\u0001J\u0013\u0010\u001c\u001a\u00020\u001d2\b\u0010\u001e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001f\u001a\u00020\bHÖ\u0001J\t\u0010 \u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015¨\u0006!"}, d2 = {"Lcom/gunes/tv/UserChannelListChannelEntry;", "", "itemId", "", "listId", "categoryName", "", "itemOrder", "", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "<init>", "(JJLjava/lang/String;ILcom/gunes/tv/Channel;)V", "getItemId", "()J", "getListId", "getCategoryName", "()Ljava/lang/String;", "getItemOrder", "()I", "getChannel", "()Lcom/gunes/tv/Channel;", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class UserChannelListChannelEntry {
    public static final int $stable = 8;
    private final String categoryName;
    private final Channel channel;
    private final long itemId;
    private final int itemOrder;
    private final long listId;

    public static /* synthetic */ UserChannelListChannelEntry copy$default(UserChannelListChannelEntry userChannelListChannelEntry, long j, long j2, String str, int i, Channel channel, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            j = userChannelListChannelEntry.itemId;
        }
        long j3 = j;
        if ((i2 & 2) != 0) {
            j2 = userChannelListChannelEntry.listId;
        }
        long j4 = j2;
        if ((i2 & 4) != 0) {
            str = userChannelListChannelEntry.categoryName;
        }
        String str2 = str;
        if ((i2 & 8) != 0) {
            i = userChannelListChannelEntry.itemOrder;
        }
        int i3 = i;
        if ((i2 & 16) != 0) {
            channel = userChannelListChannelEntry.channel;
        }
        return userChannelListChannelEntry.copy(j3, j4, str2, i3, channel);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final long getItemId() {
        return this.itemId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getListId() {
        return this.listId;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getCategoryName() {
        return this.categoryName;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final int getItemOrder() {
        return this.itemOrder;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final Channel getChannel() {
        return this.channel;
    }

    public final UserChannelListChannelEntry copy(long itemId, long listId, String categoryName, int itemOrder, Channel channel) {
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(channel, "channel");
        return new UserChannelListChannelEntry(itemId, listId, categoryName, itemOrder, channel);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof UserChannelListChannelEntry)) {
            return false;
        }
        UserChannelListChannelEntry userChannelListChannelEntry = (UserChannelListChannelEntry) other;
        return this.itemId == userChannelListChannelEntry.itemId && this.listId == userChannelListChannelEntry.listId && Intrinsics.areEqual(this.categoryName, userChannelListChannelEntry.categoryName) && this.itemOrder == userChannelListChannelEntry.itemOrder && Intrinsics.areEqual(this.channel, userChannelListChannelEntry.channel);
    }

    public int hashCode() {
        return (((((((Long.hashCode(this.itemId) * 31) + Long.hashCode(this.listId)) * 31) + this.categoryName.hashCode()) * 31) + Integer.hashCode(this.itemOrder)) * 31) + this.channel.hashCode();
    }

    public String toString() {
        return "UserChannelListChannelEntry(itemId=" + this.itemId + ", listId=" + this.listId + ", categoryName=" + this.categoryName + ", itemOrder=" + this.itemOrder + ", channel=" + this.channel + ")";
    }

    public UserChannelListChannelEntry(long j, long j2, String categoryName, int i, Channel channel) {
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(channel, "channel");
        this.itemId = j;
        this.listId = j2;
        this.categoryName = categoryName;
        this.itemOrder = i;
        this.channel = channel;
    }

    public final long getItemId() {
        return this.itemId;
    }

    public final long getListId() {
        return this.listId;
    }

    public final String getCategoryName() {
        return this.categoryName;
    }

    public final int getItemOrder() {
        return this.itemOrder;
    }

    public final Channel getChannel() {
        return this.channel;
    }
}
