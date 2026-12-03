package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LiveChannelCacheStore.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0081\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/PersistedLiveChannelCache;", "", "payload", "Lcom/gunes/tv/LiveChannelCachePayload;", "updatedAt", "", "<init>", "(Lcom/gunes/tv/LiveChannelCachePayload;J)V", "getPayload", "()Lcom/gunes/tv/LiveChannelCachePayload;", "getUpdatedAt", "()J", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class PersistedLiveChannelCache {
    public static final int $stable = 8;
    private final LiveChannelCachePayload payload;
    private final long updatedAt;

    public static /* synthetic */ PersistedLiveChannelCache copy$default(PersistedLiveChannelCache persistedLiveChannelCache, LiveChannelCachePayload liveChannelCachePayload, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            liveChannelCachePayload = persistedLiveChannelCache.payload;
        }
        if ((i & 2) != 0) {
            j = persistedLiveChannelCache.updatedAt;
        }
        return persistedLiveChannelCache.copy(liveChannelCachePayload, j);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final LiveChannelCachePayload getPayload() {
        return this.payload;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getUpdatedAt() {
        return this.updatedAt;
    }

    public final PersistedLiveChannelCache copy(LiveChannelCachePayload payload, long updatedAt) {
        Intrinsics.checkNotNullParameter(payload, "payload");
        return new PersistedLiveChannelCache(payload, updatedAt);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof PersistedLiveChannelCache)) {
            return false;
        }
        PersistedLiveChannelCache persistedLiveChannelCache = (PersistedLiveChannelCache) other;
        return Intrinsics.areEqual(this.payload, persistedLiveChannelCache.payload) && this.updatedAt == persistedLiveChannelCache.updatedAt;
    }

    public int hashCode() {
        return (this.payload.hashCode() * 31) + Long.hashCode(this.updatedAt);
    }

    public String toString() {
        return "PersistedLiveChannelCache(payload=" + this.payload + ", updatedAt=" + this.updatedAt + ")";
    }

    public PersistedLiveChannelCache(LiveChannelCachePayload payload, long j) {
        Intrinsics.checkNotNullParameter(payload, "payload");
        this.payload = payload;
        this.updatedAt = j;
    }

    public final LiveChannelCachePayload getPayload() {
        return this.payload;
    }

    public final long getUpdatedAt() {
        return this.updatedAt;
    }
}
