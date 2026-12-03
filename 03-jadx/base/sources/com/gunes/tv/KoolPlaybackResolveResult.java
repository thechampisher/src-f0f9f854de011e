package com.gunes.tv;

import com.google.android.gms.common.internal.ImagesContract;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: KoolResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0011\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\bHÆ\u0003J=\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0017\u001a\u00020\b2\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/KoolPlaybackResolveResult;", "", ImagesContract.URL, "", "headers", "", "cacheKey", "fromCache", "", "<init>", "(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Z)V", "getUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "getCacheKey", "getFromCache", "()Z", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class KoolPlaybackResolveResult {
    public static final int $stable = 8;
    private final String cacheKey;
    private final boolean fromCache;
    private final Map<String, String> headers;
    private final String url;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ KoolPlaybackResolveResult copy$default(KoolPlaybackResolveResult koolPlaybackResolveResult, String str, Map map, String str2, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            str = koolPlaybackResolveResult.url;
        }
        if ((i & 2) != 0) {
            map = koolPlaybackResolveResult.headers;
        }
        if ((i & 4) != 0) {
            str2 = koolPlaybackResolveResult.cacheKey;
        }
        if ((i & 8) != 0) {
            z = koolPlaybackResolveResult.fromCache;
        }
        return koolPlaybackResolveResult.copy(str, map, str2, z);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    public final Map<String, String> component2() {
        return this.headers;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getCacheKey() {
        return this.cacheKey;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final boolean getFromCache() {
        return this.fromCache;
    }

    public final KoolPlaybackResolveResult copy(String url, Map<String, String> headers, String cacheKey, boolean fromCache) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(cacheKey, "cacheKey");
        return new KoolPlaybackResolveResult(url, headers, cacheKey, fromCache);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof KoolPlaybackResolveResult)) {
            return false;
        }
        KoolPlaybackResolveResult koolPlaybackResolveResult = (KoolPlaybackResolveResult) other;
        return Intrinsics.areEqual(this.url, koolPlaybackResolveResult.url) && Intrinsics.areEqual(this.headers, koolPlaybackResolveResult.headers) && Intrinsics.areEqual(this.cacheKey, koolPlaybackResolveResult.cacheKey) && this.fromCache == koolPlaybackResolveResult.fromCache;
    }

    public int hashCode() {
        return (((((this.url.hashCode() * 31) + this.headers.hashCode()) * 31) + this.cacheKey.hashCode()) * 31) + Boolean.hashCode(this.fromCache);
    }

    public String toString() {
        return "KoolPlaybackResolveResult(url=" + this.url + ", headers=" + this.headers + ", cacheKey=" + this.cacheKey + ", fromCache=" + this.fromCache + ")";
    }

    public KoolPlaybackResolveResult(String url, Map<String, String> headers, String cacheKey, boolean z) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(cacheKey, "cacheKey");
        this.url = url;
        this.headers = headers;
        this.cacheKey = cacheKey;
        this.fromCache = z;
    }

    public final String getUrl() {
        return this.url;
    }

    public final Map<String, String> getHeaders() {
        return this.headers;
    }

    public final String getCacheKey() {
        return this.cacheKey;
    }

    public final boolean getFromCache() {
        return this.fromCache;
    }
}
