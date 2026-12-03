package com.gunes.tv;

import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LiveChannelCacheStore.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B?\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012(\b\u0002\u0010\u0005\u001a\"\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006j\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u0001`\b¢\u0006\u0004\b\t\u0010\nJ\u000f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J)\u0010\u0010\u001a\"\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006j\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u0001`\bHÆ\u0003JC\u0010\u0011\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032(\b\u0002\u0010\u0005\u001a\"\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006j\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u0001`\bHÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0007HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR1\u0010\u0005\u001a\"\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006j\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u0001`\b¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000e¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/LiveChannelCachePayload;", "", "channels", "", "Lcom/gunes/tv/Channel;", "headers", "Ljava/util/HashMap;", "", "Lkotlin/collections/HashMap;", "<init>", "(Ljava/util/List;Ljava/util/HashMap;)V", "getChannels", "()Ljava/util/List;", "getHeaders", "()Ljava/util/HashMap;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class LiveChannelCachePayload {
    public static final int $stable = 8;
    private final List<Channel> channels;
    private final HashMap<String, String> headers;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ LiveChannelCachePayload copy$default(LiveChannelCachePayload liveChannelCachePayload, List list, HashMap map, int i, Object obj) {
        if ((i & 1) != 0) {
            list = liveChannelCachePayload.channels;
        }
        if ((i & 2) != 0) {
            map = liveChannelCachePayload.headers;
        }
        return liveChannelCachePayload.copy(list, map);
    }

    public final List<Channel> component1() {
        return this.channels;
    }

    public final HashMap<String, String> component2() {
        return this.headers;
    }

    public final LiveChannelCachePayload copy(List<Channel> channels, HashMap<String, String> headers) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        return new LiveChannelCachePayload(channels, headers);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof LiveChannelCachePayload)) {
            return false;
        }
        LiveChannelCachePayload liveChannelCachePayload = (LiveChannelCachePayload) other;
        return Intrinsics.areEqual(this.channels, liveChannelCachePayload.channels) && Intrinsics.areEqual(this.headers, liveChannelCachePayload.headers);
    }

    public int hashCode() {
        int iHashCode = this.channels.hashCode() * 31;
        HashMap<String, String> map = this.headers;
        return iHashCode + (map == null ? 0 : map.hashCode());
    }

    public String toString() {
        return "LiveChannelCachePayload(channels=" + this.channels + ", headers=" + this.headers + ")";
    }

    public LiveChannelCachePayload(List<Channel> channels, HashMap<String, String> map) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        this.channels = channels;
        this.headers = map;
    }

    public /* synthetic */ LiveChannelCachePayload(List list, HashMap map, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(list, (i & 2) != 0 ? null : map);
    }

    public final List<Channel> getChannels() {
        return this.channels;
    }

    public final HashMap<String, String> getHeaders() {
        return this.headers;
    }
}
