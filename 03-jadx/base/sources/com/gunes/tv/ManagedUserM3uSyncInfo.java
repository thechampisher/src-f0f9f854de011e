package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserM3uListManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\t\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B9\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\u0004\b\t\u0010\nJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0017\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0011JJ\u0010\u0018\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\bHÆ\u0001¢\u0006\u0002\u0010\u0019J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u001eHÖ\u0001J\t\u0010\u001f\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0010\u0010\u0011¨\u0006 "}, d2 = {"Lcom/gunes/tv/ManagedUserM3uSyncInfo;", "", "sourceProviderStableId", "", "sourceChannelId", "sourceTvgId", "sourceChannelName", "lastSyncedAt", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)V", "getSourceProviderStableId", "()Ljava/lang/String;", "getSourceChannelId", "getSourceTvgId", "getSourceChannelName", "getLastSyncedAt", "()Ljava/lang/Long;", "Ljava/lang/Long;", "component1", "component2", "component3", "component4", "component5", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Lcom/gunes/tv/ManagedUserM3uSyncInfo;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class ManagedUserM3uSyncInfo {
    private final Long lastSyncedAt;
    private final String sourceChannelId;
    private final String sourceChannelName;
    private final String sourceProviderStableId;
    private final String sourceTvgId;

    public static /* synthetic */ ManagedUserM3uSyncInfo copy$default(ManagedUserM3uSyncInfo managedUserM3uSyncInfo, String str, String str2, String str3, String str4, Long l, int i, Object obj) {
        if ((i & 1) != 0) {
            str = managedUserM3uSyncInfo.sourceProviderStableId;
        }
        if ((i & 2) != 0) {
            str2 = managedUserM3uSyncInfo.sourceChannelId;
        }
        if ((i & 4) != 0) {
            str3 = managedUserM3uSyncInfo.sourceTvgId;
        }
        if ((i & 8) != 0) {
            str4 = managedUserM3uSyncInfo.sourceChannelName;
        }
        if ((i & 16) != 0) {
            l = managedUserM3uSyncInfo.lastSyncedAt;
        }
        Long l2 = l;
        String str5 = str3;
        return managedUserM3uSyncInfo.copy(str, str2, str5, str4, l2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getSourceProviderStableId() {
        return this.sourceProviderStableId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getSourceChannelId() {
        return this.sourceChannelId;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getSourceTvgId() {
        return this.sourceTvgId;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getSourceChannelName() {
        return this.sourceChannelName;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final Long getLastSyncedAt() {
        return this.lastSyncedAt;
    }

    public final ManagedUserM3uSyncInfo copy(String sourceProviderStableId, String sourceChannelId, String sourceTvgId, String sourceChannelName, Long lastSyncedAt) {
        return new ManagedUserM3uSyncInfo(sourceProviderStableId, sourceChannelId, sourceTvgId, sourceChannelName, lastSyncedAt);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ManagedUserM3uSyncInfo)) {
            return false;
        }
        ManagedUserM3uSyncInfo managedUserM3uSyncInfo = (ManagedUserM3uSyncInfo) other;
        return Intrinsics.areEqual(this.sourceProviderStableId, managedUserM3uSyncInfo.sourceProviderStableId) && Intrinsics.areEqual(this.sourceChannelId, managedUserM3uSyncInfo.sourceChannelId) && Intrinsics.areEqual(this.sourceTvgId, managedUserM3uSyncInfo.sourceTvgId) && Intrinsics.areEqual(this.sourceChannelName, managedUserM3uSyncInfo.sourceChannelName) && Intrinsics.areEqual(this.lastSyncedAt, managedUserM3uSyncInfo.lastSyncedAt);
    }

    public int hashCode() {
        String str = this.sourceProviderStableId;
        int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
        String str2 = this.sourceChannelId;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.sourceTvgId;
        int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.sourceChannelName;
        int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
        Long l = this.lastSyncedAt;
        return iHashCode4 + (l != null ? l.hashCode() : 0);
    }

    public String toString() {
        return "ManagedUserM3uSyncInfo(sourceProviderStableId=" + this.sourceProviderStableId + ", sourceChannelId=" + this.sourceChannelId + ", sourceTvgId=" + this.sourceTvgId + ", sourceChannelName=" + this.sourceChannelName + ", lastSyncedAt=" + this.lastSyncedAt + ")";
    }

    public ManagedUserM3uSyncInfo(String str, String str2, String str3, String str4, Long l) {
        this.sourceProviderStableId = str;
        this.sourceChannelId = str2;
        this.sourceTvgId = str3;
        this.sourceChannelName = str4;
        this.lastSyncedAt = l;
    }

    public final String getSourceProviderStableId() {
        return this.sourceProviderStableId;
    }

    public final String getSourceChannelId() {
        return this.sourceChannelId;
    }

    public final String getSourceTvgId() {
        return this.sourceTvgId;
    }

    public final String getSourceChannelName() {
        return this.sourceChannelName;
    }

    public final Long getLastSyncedAt() {
        return this.lastSyncedAt;
    }
}
