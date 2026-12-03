package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LiveChannelCacheStore.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J)\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0018\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0016\u0010\u0005\u001a\u00020\u00068\u0006X\u0087\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/LiveChannelCacheMetaEntity;", "", "providerId", "", "headersJson", "updatedAt", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;J)V", "getProviderId", "()Ljava/lang/String;", "getHeadersJson", "getUpdatedAt", "()J", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class LiveChannelCacheMetaEntity {
    public static final int $stable = 0;
    private final String headersJson;
    private final String providerId;
    private final long updatedAt;

    public static /* synthetic */ LiveChannelCacheMetaEntity copy$default(LiveChannelCacheMetaEntity liveChannelCacheMetaEntity, String str, String str2, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            str = liveChannelCacheMetaEntity.providerId;
        }
        if ((i & 2) != 0) {
            str2 = liveChannelCacheMetaEntity.headersJson;
        }
        if ((i & 4) != 0) {
            j = liveChannelCacheMetaEntity.updatedAt;
        }
        return liveChannelCacheMetaEntity.copy(str, str2, j);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getProviderId() {
        return this.providerId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getHeadersJson() {
        return this.headersJson;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getUpdatedAt() {
        return this.updatedAt;
    }

    public final LiveChannelCacheMetaEntity copy(String providerId, String headersJson, long updatedAt) {
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        return new LiveChannelCacheMetaEntity(providerId, headersJson, updatedAt);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof LiveChannelCacheMetaEntity)) {
            return false;
        }
        LiveChannelCacheMetaEntity liveChannelCacheMetaEntity = (LiveChannelCacheMetaEntity) other;
        return Intrinsics.areEqual(this.providerId, liveChannelCacheMetaEntity.providerId) && Intrinsics.areEqual(this.headersJson, liveChannelCacheMetaEntity.headersJson) && this.updatedAt == liveChannelCacheMetaEntity.updatedAt;
    }

    public int hashCode() {
        int iHashCode = this.providerId.hashCode() * 31;
        String str = this.headersJson;
        return ((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + Long.hashCode(this.updatedAt);
    }

    public String toString() {
        return "LiveChannelCacheMetaEntity(providerId=" + this.providerId + ", headersJson=" + this.headersJson + ", updatedAt=" + this.updatedAt + ")";
    }

    public LiveChannelCacheMetaEntity(String providerId, String str, long j) {
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        this.providerId = providerId;
        this.headersJson = str;
        this.updatedAt = j;
    }

    public final String getProviderId() {
        return this.providerId;
    }

    public final String getHeadersJson() {
        return this.headersJson;
    }

    public /* synthetic */ LiveChannelCacheMetaEntity(String str, String str2, long j, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? System.currentTimeMillis() : j);
    }

    public final long getUpdatedAt() {
        return this.updatedAt;
    }
}
