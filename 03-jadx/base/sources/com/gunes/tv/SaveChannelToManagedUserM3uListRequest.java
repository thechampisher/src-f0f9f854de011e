package com.gunes.tv;

import androidx.tvprovider.media.tv.TvContractCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserM3uListManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0014\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0007HÆ\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003JI\u0010\u001a\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001e\u001a\u00020\u001fHÖ\u0001J\t\u0010 \u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\rR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\r¨\u0006!"}, d2 = {"Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;", "", "listName", "", "categoryName", "contentType", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "sourceProviderStableId", "sourceChannelName", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)V", "getListName", "()Ljava/lang/String;", "getCategoryName", "getContentType", "getChannel", "()Lcom/gunes/tv/Channel;", "getSourceProviderStableId", "getSourceChannelName", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class SaveChannelToManagedUserM3uListRequest {
    public static final int $stable = 8;
    private final String categoryName;
    private final Channel channel;
    private final String contentType;
    private final String listName;
    private final String sourceChannelName;
    private final String sourceProviderStableId;

    public static /* synthetic */ SaveChannelToManagedUserM3uListRequest copy$default(SaveChannelToManagedUserM3uListRequest saveChannelToManagedUserM3uListRequest, String str, String str2, String str3, Channel channel, String str4, String str5, int i, Object obj) {
        if ((i & 1) != 0) {
            str = saveChannelToManagedUserM3uListRequest.listName;
        }
        if ((i & 2) != 0) {
            str2 = saveChannelToManagedUserM3uListRequest.categoryName;
        }
        if ((i & 4) != 0) {
            str3 = saveChannelToManagedUserM3uListRequest.contentType;
        }
        if ((i & 8) != 0) {
            channel = saveChannelToManagedUserM3uListRequest.channel;
        }
        if ((i & 16) != 0) {
            str4 = saveChannelToManagedUserM3uListRequest.sourceProviderStableId;
        }
        if ((i & 32) != 0) {
            str5 = saveChannelToManagedUserM3uListRequest.sourceChannelName;
        }
        String str6 = str4;
        String str7 = str5;
        return saveChannelToManagedUserM3uListRequest.copy(str, str2, str3, channel, str6, str7);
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
    public final String getSourceProviderStableId() {
        return this.sourceProviderStableId;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getSourceChannelName() {
        return this.sourceChannelName;
    }

    public final SaveChannelToManagedUserM3uListRequest copy(String listName, String categoryName, String contentType, Channel channel, String sourceProviderStableId, String sourceChannelName) {
        Intrinsics.checkNotNullParameter(listName, "listName");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        Intrinsics.checkNotNullParameter(channel, "channel");
        return new SaveChannelToManagedUserM3uListRequest(listName, categoryName, contentType, channel, sourceProviderStableId, sourceChannelName);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof SaveChannelToManagedUserM3uListRequest)) {
            return false;
        }
        SaveChannelToManagedUserM3uListRequest saveChannelToManagedUserM3uListRequest = (SaveChannelToManagedUserM3uListRequest) other;
        return Intrinsics.areEqual(this.listName, saveChannelToManagedUserM3uListRequest.listName) && Intrinsics.areEqual(this.categoryName, saveChannelToManagedUserM3uListRequest.categoryName) && Intrinsics.areEqual(this.contentType, saveChannelToManagedUserM3uListRequest.contentType) && Intrinsics.areEqual(this.channel, saveChannelToManagedUserM3uListRequest.channel) && Intrinsics.areEqual(this.sourceProviderStableId, saveChannelToManagedUserM3uListRequest.sourceProviderStableId) && Intrinsics.areEqual(this.sourceChannelName, saveChannelToManagedUserM3uListRequest.sourceChannelName);
    }

    public int hashCode() {
        int iHashCode = ((((((this.listName.hashCode() * 31) + this.categoryName.hashCode()) * 31) + this.contentType.hashCode()) * 31) + this.channel.hashCode()) * 31;
        String str = this.sourceProviderStableId;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.sourceChannelName;
        return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
    }

    public String toString() {
        return "SaveChannelToManagedUserM3uListRequest(listName=" + this.listName + ", categoryName=" + this.categoryName + ", contentType=" + this.contentType + ", channel=" + this.channel + ", sourceProviderStableId=" + this.sourceProviderStableId + ", sourceChannelName=" + this.sourceChannelName + ")";
    }

    public SaveChannelToManagedUserM3uListRequest(String listName, String categoryName, String contentType, Channel channel, String str, String str2) {
        Intrinsics.checkNotNullParameter(listName, "listName");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        Intrinsics.checkNotNullParameter(channel, "channel");
        this.listName = listName;
        this.categoryName = categoryName;
        this.contentType = contentType;
        this.channel = channel;
        this.sourceProviderStableId = str;
        this.sourceChannelName = str2;
    }

    public /* synthetic */ SaveChannelToManagedUserM3uListRequest(String str, String str2, String str3, Channel channel, String str4, String str5, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, channel, (i & 16) != 0 ? null : str4, (i & 32) != 0 ? null : str5);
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

    public final String getSourceProviderStableId() {
        return this.sourceProviderStableId;
    }

    public final String getSourceChannelName() {
        return this.sourceChannelName;
    }
}
