package com.gunes.tv;

import com.google.android.gms.common.internal.ImagesContract;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: KoolResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010\t\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0007HÆ\u0003J=\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/ResolvedUrlCacheEntry;", "", ImagesContract.URL, "", "headers", "", "cachedAtMs", "", "expiresAtMs", "<init>", "(Ljava/lang/String;Ljava/util/Map;JJ)V", "getUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "getCachedAtMs", "()J", "getExpiresAtMs", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class ResolvedUrlCacheEntry {
    private final long cachedAtMs;
    private final long expiresAtMs;
    private final Map<String, String> headers;
    private final String url;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ResolvedUrlCacheEntry copy$default(ResolvedUrlCacheEntry resolvedUrlCacheEntry, String str, Map map, long j, long j2, int i, Object obj) {
        if ((i & 1) != 0) {
            str = resolvedUrlCacheEntry.url;
        }
        if ((i & 2) != 0) {
            map = resolvedUrlCacheEntry.headers;
        }
        if ((i & 4) != 0) {
            j = resolvedUrlCacheEntry.cachedAtMs;
        }
        if ((i & 8) != 0) {
            j2 = resolvedUrlCacheEntry.expiresAtMs;
        }
        long j3 = j2;
        return resolvedUrlCacheEntry.copy(str, map, j, j3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    public final Map<String, String> component2() {
        return this.headers;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getCachedAtMs() {
        return this.cachedAtMs;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final long getExpiresAtMs() {
        return this.expiresAtMs;
    }

    public final ResolvedUrlCacheEntry copy(String url, Map<String, String> headers, long cachedAtMs, long expiresAtMs) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(headers, "headers");
        return new ResolvedUrlCacheEntry(url, headers, cachedAtMs, expiresAtMs);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ResolvedUrlCacheEntry)) {
            return false;
        }
        ResolvedUrlCacheEntry resolvedUrlCacheEntry = (ResolvedUrlCacheEntry) other;
        return Intrinsics.areEqual(this.url, resolvedUrlCacheEntry.url) && Intrinsics.areEqual(this.headers, resolvedUrlCacheEntry.headers) && this.cachedAtMs == resolvedUrlCacheEntry.cachedAtMs && this.expiresAtMs == resolvedUrlCacheEntry.expiresAtMs;
    }

    public int hashCode() {
        return (((((this.url.hashCode() * 31) + this.headers.hashCode()) * 31) + Long.hashCode(this.cachedAtMs)) * 31) + Long.hashCode(this.expiresAtMs);
    }

    public String toString() {
        return "ResolvedUrlCacheEntry(url=" + this.url + ", headers=" + this.headers + ", cachedAtMs=" + this.cachedAtMs + ", expiresAtMs=" + this.expiresAtMs + ")";
    }

    public ResolvedUrlCacheEntry(String url, Map<String, String> headers, long j, long j2) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(headers, "headers");
        this.url = url;
        this.headers = headers;
        this.cachedAtMs = j;
        this.expiresAtMs = j2;
    }

    public final String getUrl() {
        return this.url;
    }

    public final Map<String, String> getHeaders() {
        return this.headers;
    }

    public final long getCachedAtMs() {
        return this.cachedAtMs;
    }

    public final long getExpiresAtMs() {
        return this.expiresAtMs;
    }
}
