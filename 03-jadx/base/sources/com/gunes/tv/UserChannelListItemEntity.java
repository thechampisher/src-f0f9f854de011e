package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserChannelListsDatabase.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\b\n\u0002\b\"\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001Bs\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\b\u001a\u00020\u0006\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\n\u001a\u00020\u0006\u0012\u0006\u0010\u000b\u001a\u00020\u0006\u0012\u0006\u0010\f\u001a\u00020\r\u0012\u0006\u0010\u000e\u001a\u00020\u0006\u0012\b\b\u0002\u0010\u000f\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0010\u001a\u00020\u0003¢\u0006\u0004\b\u0011\u0010\u0012J\t\u0010\"\u001a\u00020\u0003HÆ\u0003J\t\u0010#\u001a\u00020\u0003HÆ\u0003J\t\u0010$\u001a\u00020\u0006HÆ\u0003J\t\u0010%\u001a\u00020\u0006HÆ\u0003J\t\u0010&\u001a\u00020\u0006HÆ\u0003J\u000b\u0010'\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\t\u0010(\u001a\u00020\u0006HÆ\u0003J\t\u0010)\u001a\u00020\u0006HÆ\u0003J\t\u0010*\u001a\u00020\rHÆ\u0003J\t\u0010+\u001a\u00020\u0006HÆ\u0003J\t\u0010,\u001a\u00020\u0003HÆ\u0003J\t\u0010-\u001a\u00020\u0003HÆ\u0003J\u0083\u0001\u0010.\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00062\b\b\u0002\u0010\b\u001a\u00020\u00062\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00062\b\b\u0002\u0010\n\u001a\u00020\u00062\b\b\u0002\u0010\u000b\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u000e\u001a\u00020\u00062\b\b\u0002\u0010\u000f\u001a\u00020\u00032\b\b\u0002\u0010\u0010\u001a\u00020\u0003HÆ\u0001J\u0013\u0010/\u001a\u0002002\b\u00101\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00102\u001a\u00020\rHÖ\u0001J\t\u00103\u001a\u00020\u0006HÖ\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0016\u0010\u0004\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0014R\u0016\u0010\u0005\u001a\u00020\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0016\u0010\u0007\u001a\u00020\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0017R\u0016\u0010\b\u001a\u00020\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0017R\u0018\u0010\t\u001a\u0004\u0018\u00010\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0017R\u0016\u0010\n\u001a\u00020\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0017R\u0016\u0010\u000b\u001a\u00020\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0017R\u0016\u0010\f\u001a\u00020\r8\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001eR\u0016\u0010\u000e\u001a\u00020\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u0017R\u0016\u0010\u000f\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0014R\u0016\u0010\u0010\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u0014¨\u00064"}, d2 = {"Lcom/gunes/tv/UserChannelListItemEntity;", "", "id", "", "listId", "sourceProviderId", "", "channelId", "channelName", "channelLogo", "channelUrl", "categoryName", "itemOrder", "", "channelJson", "createdAt", "updatedAt", "<init>", "(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;JJ)V", "getId", "()J", "getListId", "getSourceProviderId", "()Ljava/lang/String;", "getChannelId", "getChannelName", "getChannelLogo", "getChannelUrl", "getCategoryName", "getItemOrder", "()I", "getChannelJson", "getCreatedAt", "getUpdatedAt", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class UserChannelListItemEntity {
    public static final int $stable = 0;
    private final String categoryName;
    private final String channelId;
    private final String channelJson;
    private final String channelLogo;
    private final String channelName;
    private final String channelUrl;
    private final long createdAt;
    private final long id;
    private final int itemOrder;
    private final long listId;
    private final String sourceProviderId;
    private final long updatedAt;

    public static /* synthetic */ UserChannelListItemEntity copy$default(UserChannelListItemEntity userChannelListItemEntity, long j, long j2, String str, String str2, String str3, String str4, String str5, String str6, int i, String str7, long j3, long j4, int i2, Object obj) {
        long j5;
        long j6;
        long j7 = (i2 & 1) != 0 ? userChannelListItemEntity.id : j;
        long j8 = (i2 & 2) != 0 ? userChannelListItemEntity.listId : j2;
        String str8 = (i2 & 4) != 0 ? userChannelListItemEntity.sourceProviderId : str;
        String str9 = (i2 & 8) != 0 ? userChannelListItemEntity.channelId : str2;
        String str10 = (i2 & 16) != 0 ? userChannelListItemEntity.channelName : str3;
        String str11 = (i2 & 32) != 0 ? userChannelListItemEntity.channelLogo : str4;
        String str12 = (i2 & 64) != 0 ? userChannelListItemEntity.channelUrl : str5;
        String str13 = (i2 & 128) != 0 ? userChannelListItemEntity.categoryName : str6;
        int i3 = (i2 & 256) != 0 ? userChannelListItemEntity.itemOrder : i;
        String str14 = (i2 & 512) != 0 ? userChannelListItemEntity.channelJson : str7;
        long j9 = (i2 & 1024) != 0 ? userChannelListItemEntity.createdAt : j3;
        if ((i2 & 2048) != 0) {
            j5 = userChannelListItemEntity.updatedAt;
            j6 = j7;
        } else {
            j5 = j4;
            j6 = j7;
        }
        return userChannelListItemEntity.copy(j6, j8, str8, str9, str10, str11, str12, str13, i3, str14, j9, j5);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final long getId() {
        return this.id;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final String getChannelJson() {
        return this.channelJson;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final long getCreatedAt() {
        return this.createdAt;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final long getUpdatedAt() {
        return this.updatedAt;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getListId() {
        return this.listId;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getSourceProviderId() {
        return this.sourceProviderId;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getChannelId() {
        return this.channelId;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getChannelName() {
        return this.channelName;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getChannelLogo() {
        return this.channelLogo;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getChannelUrl() {
        return this.channelUrl;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getCategoryName() {
        return this.categoryName;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final int getItemOrder() {
        return this.itemOrder;
    }

    public final UserChannelListItemEntity copy(long id, long listId, String sourceProviderId, String channelId, String channelName, String channelLogo, String channelUrl, String categoryName, int itemOrder, String channelJson, long createdAt, long updatedAt) {
        Intrinsics.checkNotNullParameter(sourceProviderId, "sourceProviderId");
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        Intrinsics.checkNotNullParameter(channelUrl, "channelUrl");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(channelJson, "channelJson");
        return new UserChannelListItemEntity(id, listId, sourceProviderId, channelId, channelName, channelLogo, channelUrl, categoryName, itemOrder, channelJson, createdAt, updatedAt);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof UserChannelListItemEntity)) {
            return false;
        }
        UserChannelListItemEntity userChannelListItemEntity = (UserChannelListItemEntity) other;
        return this.id == userChannelListItemEntity.id && this.listId == userChannelListItemEntity.listId && Intrinsics.areEqual(this.sourceProviderId, userChannelListItemEntity.sourceProviderId) && Intrinsics.areEqual(this.channelId, userChannelListItemEntity.channelId) && Intrinsics.areEqual(this.channelName, userChannelListItemEntity.channelName) && Intrinsics.areEqual(this.channelLogo, userChannelListItemEntity.channelLogo) && Intrinsics.areEqual(this.channelUrl, userChannelListItemEntity.channelUrl) && Intrinsics.areEqual(this.categoryName, userChannelListItemEntity.categoryName) && this.itemOrder == userChannelListItemEntity.itemOrder && Intrinsics.areEqual(this.channelJson, userChannelListItemEntity.channelJson) && this.createdAt == userChannelListItemEntity.createdAt && this.updatedAt == userChannelListItemEntity.updatedAt;
    }

    public int hashCode() {
        int iHashCode = ((((((((Long.hashCode(this.id) * 31) + Long.hashCode(this.listId)) * 31) + this.sourceProviderId.hashCode()) * 31) + this.channelId.hashCode()) * 31) + this.channelName.hashCode()) * 31;
        String str = this.channelLogo;
        return ((((((((((((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.channelUrl.hashCode()) * 31) + this.categoryName.hashCode()) * 31) + Integer.hashCode(this.itemOrder)) * 31) + this.channelJson.hashCode()) * 31) + Long.hashCode(this.createdAt)) * 31) + Long.hashCode(this.updatedAt);
    }

    public String toString() {
        return "UserChannelListItemEntity(id=" + this.id + ", listId=" + this.listId + ", sourceProviderId=" + this.sourceProviderId + ", channelId=" + this.channelId + ", channelName=" + this.channelName + ", channelLogo=" + this.channelLogo + ", channelUrl=" + this.channelUrl + ", categoryName=" + this.categoryName + ", itemOrder=" + this.itemOrder + ", channelJson=" + this.channelJson + ", createdAt=" + this.createdAt + ", updatedAt=" + this.updatedAt + ")";
    }

    public UserChannelListItemEntity(long j, long j2, String sourceProviderId, String channelId, String channelName, String str, String channelUrl, String categoryName, int i, String channelJson, long j3, long j4) {
        Intrinsics.checkNotNullParameter(sourceProviderId, "sourceProviderId");
        Intrinsics.checkNotNullParameter(channelId, "channelId");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        Intrinsics.checkNotNullParameter(channelUrl, "channelUrl");
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        Intrinsics.checkNotNullParameter(channelJson, "channelJson");
        this.id = j;
        this.listId = j2;
        this.sourceProviderId = sourceProviderId;
        this.channelId = channelId;
        this.channelName = channelName;
        this.channelLogo = str;
        this.channelUrl = channelUrl;
        this.categoryName = categoryName;
        this.itemOrder = i;
        this.channelJson = channelJson;
        this.createdAt = j3;
        this.updatedAt = j4;
    }

    public final long getId() {
        return this.id;
    }

    public final long getListId() {
        return this.listId;
    }

    public /* synthetic */ UserChannelListItemEntity(long j, long j2, String str, String str2, String str3, String str4, String str5, String str6, int i, String str7, long j3, long j4, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this((i2 & 1) != 0 ? 0L : j, j2, (i2 & 4) != 0 ? "" : str, str2, str3, (i2 & 32) != 0 ? null : str4, str5, str6, i, str7, (i2 & 1024) != 0 ? System.currentTimeMillis() : j3, (i2 & 2048) != 0 ? System.currentTimeMillis() : j4);
    }

    public final String getSourceProviderId() {
        return this.sourceProviderId;
    }

    public final String getChannelId() {
        return this.channelId;
    }

    public final String getChannelName() {
        return this.channelName;
    }

    public final String getChannelLogo() {
        return this.channelLogo;
    }

    public final String getChannelUrl() {
        return this.channelUrl;
    }

    public final String getCategoryName() {
        return this.categoryName;
    }

    public final int getItemOrder() {
        return this.itemOrder;
    }

    public final String getChannelJson() {
        return this.channelJson;
    }

    public final long getCreatedAt() {
        return this.createdAt;
    }

    public final long getUpdatedAt() {
        return this.updatedAt;
    }
}
