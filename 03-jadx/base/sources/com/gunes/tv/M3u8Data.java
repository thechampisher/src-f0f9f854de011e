package com.gunes.tv;

import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProviderModels.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B)\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0012\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\u0004\b\b\u0010\tJ\u000f\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u0015\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0003J/\u0010\u0010\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\u0014\b\u0002\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0007HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u001d\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/M3u8Data;", "", "channels", "", "Lcom/gunes/tv/Channel;", "headers", "", "", "<init>", "(Ljava/util/List;Ljava/util/Map;)V", "getChannels", "()Ljava/util/List;", "getHeaders", "()Ljava/util/Map;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class M3u8Data {
    public static final int $stable = 8;
    private final List<Channel> channels;
    private final Map<String, String> headers;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ M3u8Data copy$default(M3u8Data m3u8Data, List list, Map map, int i, Object obj) {
        if ((i & 1) != 0) {
            list = m3u8Data.channels;
        }
        if ((i & 2) != 0) {
            map = m3u8Data.headers;
        }
        return m3u8Data.copy(list, map);
    }

    public final List<Channel> component1() {
        return this.channels;
    }

    public final Map<String, String> component2() {
        return this.headers;
    }

    public final M3u8Data copy(List<Channel> channels, Map<String, String> headers) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        Intrinsics.checkNotNullParameter(headers, "headers");
        return new M3u8Data(channels, headers);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof M3u8Data)) {
            return false;
        }
        M3u8Data m3u8Data = (M3u8Data) other;
        return Intrinsics.areEqual(this.channels, m3u8Data.channels) && Intrinsics.areEqual(this.headers, m3u8Data.headers);
    }

    public int hashCode() {
        return (this.channels.hashCode() * 31) + this.headers.hashCode();
    }

    public String toString() {
        return "M3u8Data(channels=" + this.channels + ", headers=" + this.headers + ")";
    }

    public M3u8Data(List<Channel> channels, Map<String, String> headers) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        Intrinsics.checkNotNullParameter(headers, "headers");
        this.channels = channels;
        this.headers = headers;
    }

    public final List<Channel> getChannels() {
        return this.channels;
    }

    public final Map<String, String> getHeaders() {
        return this.headers;
    }
}
