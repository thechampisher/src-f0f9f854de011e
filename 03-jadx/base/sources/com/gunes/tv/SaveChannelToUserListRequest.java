package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserChannelListsDatabase.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0007HÆ\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003J=\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\f¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/SaveChannelToUserListRequest;", "", "listName", "", "categoryName", "contentType", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "sourceProviderId", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;)V", "getListName", "()Ljava/lang/String;", "getCategoryName", "getContentType", "getChannel", "()Lcom/gunes/tv/Channel;", "getSourceProviderId", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class SaveChannelToUserListRequest {
    public static final int $stable = 8;
    private final String categoryName;
    private final Channel channel;
    private final String contentType;
    private final String listName;
    private final String sourceProviderId;

    public static /* synthetic */ SaveChannelToUserListRequest copy$default(SaveChannelToUserListRequest saveChannelToUserListRequest, String str, String str2, String str3, Channel channel, String str4, int i, Object obj) {
        if ((i & 1) != 0) {
            str = saveChannelToUserListRequest.listName;
        }
        if ((i & 2) != 0) {
            str2 = saveChannelToUserListRequest.categoryName;
        }
        if ((i & 4) != 0) {
            str3 = saveChannelToUserListRequest.contentType;
        }
        if ((i & 8) != 0) {
            channel = saveChannelToUserListRequest.channel;
        }
        if ((i & 16) != 0) {
            str4 = saveChannelToUserListRequest.sourceProviderId;
        }
        String str5 = str4;
        String str6 = str3;
        return saveChannelToUserListRequest.copy(str, str2, str6, channel, str5);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getListName() {
        return this.listName;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getCategoryName() {
        return this.categoryName;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getContentType() {
        return this.contentType;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final Channel getChannel() {
        return this.channel;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getSourceProviderId() {
        return this.sourceProviderId;
    }

    public final SaveChannelToUserListRequest copy(String listName, String categoryName, String contentType, Channel channel, String sourceProviderId) {
        Intrinsics.checkNotNullParameter(listName, "listName");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        Intrinsics.checkNotNullParameter(channel, "channel");
        return new SaveChannelToUserListRequest(listName, categoryName, contentType, channel, sourceProviderId);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof SaveChannelToUserListRequest)) {
            return false;
        }
        SaveChannelToUserListRequest saveChannelToUserListRequest = (SaveChannelToUserListRequest) other;
        return Intrinsics.areEqual(this.listName, saveChannelToUserListRequest.listName) && Intrinsics.areEqual(this.categoryName, saveChannelToUserListRequest.categoryName) && Intrinsics.areEqual(this.contentType, saveChannelToUserListRequest.contentType) && Intrinsics.areEqual(this.channel, saveChannelToUserListRequest.channel) && Intrinsics.areEqual(this.sourceProviderId, saveChannelToUserListRequest.sourceProviderId);
    }

    public int hashCode() {
        int iHashCode = ((((((this.listName.hashCode() * 31) + this.categoryName.hashCode()) * 31) + this.contentType.hashCode()) * 31) + this.channel.hashCode()) * 31;
        String str = this.sourceProviderId;
        return iHashCode + (str == null ? 0 : str.hashCode());
    }

    public String toString() {
        return "SaveChannelToUserListRequest(listName=" + this.listName + ", categoryName=" + this.categoryName + ", contentType=" + this.contentType + ", channel=" + this.channel + ", sourceProviderId=" + this.sourceProviderId + ")";
    }

    public SaveChannelToUserListRequest(String listName, String categoryName, String contentType, Channel channel, String str) {
        Intrinsics.checkNotNullParameter(listName, "listName");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        Intrinsics.checkNotNullParameter(channel, "channel");
        this.listName = listName;
        this.categoryName = categoryName;
        this.contentType = contentType;
        this.channel = channel;
        this.sourceProviderId = str;
    }

    public /* synthetic */ SaveChannelToUserListRequest(String str, String str2, String str3, Channel channel, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, channel, (i & 16) != 0 ? null : str4);
    }

    public final String getListName() {
        return this.listName;
    }

    public final String getCategoryName() {
        return this.categoryName;
    }

    public final String getContentType() {
        return this.contentType;
    }

    public final Channel getChannel() {
        return this.channel;
    }

    public final String getSourceProviderId() {
        return this.sourceProviderId;
    }
}
