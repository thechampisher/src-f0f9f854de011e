package com.gunes.tv;

import android.os.SystemClock;
import android.util.LruCache;
import androidx.media3.common.MimeTypes;
import androidx.media3.exoplayer.hls.playlist.HlsMediaPlaylist;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.gms.measurement.api.AppMeasurementSdk;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.IntUnaryOperator;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: SharedPlaybackSegmentCache.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000q\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0016\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0014\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0012\n\u0002\b\n*\u0001\u000f\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001GB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001e\u0010\u001c\u001a\u00020\u001d2\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020 0\u001f2\b\b\u0002\u0010!\u001a\u00020\"J\u0006\u0010#\u001a\u00020\u001dJ\u0015\u0010$\u001a\u0004\u0018\u00010\u000b2\u0006\u0010%\u001a\u00020\u000b¢\u0006\u0002\u0010&J$\u0010'\u001a\b\u0012\u0004\u0012\u00020\u000b0\u001f2\u0006\u0010(\u001a\u00020\u000b2\u0006\u0010)\u001a\u00020\u00072\u0006\u0010*\u001a\u00020\u0007J\u000e\u0010+\u001a\u00020\u001d2\u0006\u0010,\u001a\u00020\"J\u0006\u0010-\u001a\u00020\"J\u000e\u0010.\u001a\u00020\u001d2\u0006\u0010/\u001a\u00020\"J\u0006\u00100\u001a\u00020\"J\u000e\u00101\u001a\u00020\"2\u0006\u00102\u001a\u00020\u0005J\u0006\u00103\u001a\u00020\u001dJ\u0006\u00104\u001a\u00020\u001dJ\u0006\u00105\u001a\u00020\u001dJ\u0010\u00106\u001a\u0004\u0018\u0001072\u0006\u00102\u001a\u00020\u0005J\u001a\u00108\u001a\u0004\u0018\u0001072\u0006\u00102\u001a\u00020\u00052\b\b\u0002\u00109\u001a\u00020\u000bJ\u000e\u0010:\u001a\u00020\"2\u0006\u00102\u001a\u00020\u0005J\u000e\u0010;\u001a\u00020\u001d2\u0006\u00102\u001a\u00020\u0005J\"\u0010<\u001a\u00020\u001d2\u0006\u00102\u001a\u00020\u00052\u0006\u0010=\u001a\u00020>2\n\b\u0002\u0010?\u001a\u0004\u0018\u00010\u0005J\"\u0010@\u001a\u00020\u001d2\u0006\u00102\u001a\u00020\u00052\u0006\u0010=\u001a\u00020>2\n\b\u0002\u0010?\u001a\u0004\u0018\u00010\u0005J\u0006\u0010A\u001a\u00020\u001dJ\u0006\u0010B\u001a\u00020\u001dJ\u000e\u0010C\u001a\u00020\"2\u0006\u00102\u001a\u00020\u0005J\u000e\u0010D\u001a\u00020\"2\u0006\u00102\u001a\u00020\u0005J\u0010\u0010E\u001a\u00020\"2\u0006\u0010=\u001a\u00020>H\u0002J\u0010\u0010F\u001a\u00020\u00052\u0006\u00102\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u000bX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000bX\u0082T¢\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0010R\u001a\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00130\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006H"}, d2 = {"Lcom/gunes/tv/SharedPlaybackSegmentCache;", "", "<init>", "()V", "TAG", "", "MAX_CACHE_BYTES", "", "MAX_SINGLE_ENTRY_BYTES", "MAX_PREVIEW_TS_READ_BYTES", "VOD_MANIFEST_TTL_MS", "", "LIVE_MANIFEST_TTL_MS", "SEGMENT_TTL_MS", "memoryCache", "com/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1", "Lcom/gunes/tv/SharedPlaybackSegmentCache$memoryCache$1;", "inFlightLatches", "Ljava/util/concurrent/ConcurrentHashMap;", "Ljava/util/concurrent/CountDownLatch;", "userSeeking", "Ljava/util/concurrent/atomic/AtomicBoolean;", "previewSeekActive", "activePreviewNetworkFetches", "Ljava/util/concurrent/atomic/AtomicInteger;", "vodHlsSegmentStartTimesMs", "", "previewHlsSegmentStartTimesMs", "updateVodHlsSegmentStartTimes", "", "segments", "", "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;", "isPreview", "", "clearVodHlsSegmentStartTimes", "snapToHlsSegmentStartMs", "positionMs", "(J)Ljava/lang/Long;", "getAdjacentHlsSegmentStartsMs", "basePositionMs", "direction", "count", "setUserSeeking", "seeking", "isUserSeeking", "setPreviewSeekActive", AppMeasurementSdk.ConditionalUserProperty.ACTIVE, "isPreviewSeekActive", "isCachedOrInFlight", ImagesContract.URL, "onPreviewNetworkFetchStarted", "onPreviewNetworkFetchEnded", "yieldIfPreviewFetchingFromNetwork", "get", "Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;", "awaitInFlightOrGet", "timeoutMs", "beginInFlight", "endInFlight", "putSegment", "bytes", "", "contentType", "putManifestOrResource", "clear", "clearSegmentsOnly", "isCacheableRequest", "isLikelyPlaylistUrl", "startsWithExtM3u", "normalizeKey", "CachedResource", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SharedPlaybackSegmentCache {
    private static final long LIVE_MANIFEST_TTL_MS = 3000;
    private static final int MAX_CACHE_BYTES = 67108864;
    public static final int MAX_PREVIEW_TS_READ_BYTES = 2256000;
    public static final int MAX_SINGLE_ENTRY_BYTES = 14680064;
    private static final long SEGMENT_TTL_MS = 1200000;
    private static final String TAG = "SharedSegmentCache";
    private static final long VOD_MANIFEST_TTL_MS = 900000;
    public static final SharedPlaybackSegmentCache INSTANCE = new SharedPlaybackSegmentCache();
    private static final SharedPlaybackSegmentCache$memoryCache$1 memoryCache = new LruCache<String, CachedResource>() { // from class: com.gunes.tv.SharedPlaybackSegmentCache$memoryCache$1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.util.LruCache
        public int sizeOf(String key, SharedPlaybackSegmentCache.CachedResource value) {
            Intrinsics.checkNotNullParameter(key, "key");
            Intrinsics.checkNotNullParameter(value, "value");
            return RangesKt.coerceAtLeast(value.getData().length, 1);
        }
    };
    private static final ConcurrentHashMap<String, CountDownLatch> inFlightLatches = new ConcurrentHashMap<>();
    private static final AtomicBoolean userSeeking = new AtomicBoolean(false);
    private static final AtomicBoolean previewSeekActive = new AtomicBoolean(false);
    private static final AtomicInteger activePreviewNetworkFetches = new AtomicInteger(0);
    private static volatile long[] vodHlsSegmentStartTimesMs = new long[0];
    private static volatile long[] previewHlsSegmentStartTimesMs = new long[0];
    public static final int $stable = 8;

    private SharedPlaybackSegmentCache() {
    }

    /* JADX INFO: compiled from: SharedPlaybackSegmentCache.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007¢\u0006\u0004\b\t\u0010\nJ\u0010\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u0010\u0014\u001a\u00020\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;", "", "data", "", "contentType", "", "createdAtElapsedMs", "", "ttlMs", "<init>", "([BLjava/lang/String;JJ)V", "getData", "()[B", "getContentType", "()Ljava/lang/String;", "getCreatedAtElapsedMs", "()J", "getTtlMs", "isExpired", "", "nowElapsedMs", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class CachedResource {
        public static final int $stable = 8;
        private final String contentType;
        private final long createdAtElapsedMs;
        private final byte[] data;
        private final long ttlMs;

        public CachedResource(byte[] data, String str, long j, long j2) {
            Intrinsics.checkNotNullParameter(data, "data");
            this.data = data;
            this.contentType = str;
            this.createdAtElapsedMs = j;
            this.ttlMs = j2;
        }

        public final byte[] getData() {
            return this.data;
        }

        public final String getContentType() {
            return this.contentType;
        }

        public final long getCreatedAtElapsedMs() {
            return this.createdAtElapsedMs;
        }

        public final long getTtlMs() {
            return this.ttlMs;
        }

        public static /* synthetic */ boolean isExpired$default(CachedResource cachedResource, long j, int i, Object obj) {
            if ((i & 1) != 0) {
                j = SystemClock.elapsedRealtime();
            }
            return cachedResource.isExpired(j);
        }

        public final boolean isExpired(long nowElapsedMs) {
            return nowElapsedMs - this.createdAtElapsedMs > this.ttlMs;
        }
    }

    public static /* synthetic */ void updateVodHlsSegmentStartTimes$default(SharedPlaybackSegmentCache sharedPlaybackSegmentCache, List list, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        sharedPlaybackSegmentCache.updateVodHlsSegmentStartTimes(list, z);
    }

    public final void updateVodHlsSegmentStartTimes(List<HlsMediaPlaylist.Segment> segments, boolean isPreview) {
        Intrinsics.checkNotNullParameter(segments, "segments");
        if (segments.isEmpty()) {
            return;
        }
        int size = segments.size();
        long[] jArr = new long[size];
        for (int i = 0; i < size; i++) {
            jArr[i] = (segments.get(i).relativeStartTimeUs + 999) / 1000;
        }
        if (isPreview) {
            previewHlsSegmentStartTimesMs = jArr;
        } else {
            vodHlsSegmentStartTimesMs = jArr;
        }
    }

    public final void clearVodHlsSegmentStartTimes() {
        vodHlsSegmentStartTimesMs = new long[0];
        previewHlsSegmentStartTimesMs = new long[0];
    }

    public final Long snapToHlsSegmentStartMs(long positionMs) {
        long[] jArr;
        if (!(previewHlsSegmentStartTimesMs.length == 0)) {
            jArr = previewHlsSegmentStartTimesMs;
        } else {
            jArr = vodHlsSegmentStartTimesMs;
        }
        long[] jArr2 = jArr;
        if (jArr2.length == 0) {
            return null;
        }
        int iBinarySearch$default = ArraysKt.binarySearch$default(jArr2, RangesKt.coerceAtLeast(positionMs, 0L), 0, 0, 6, (Object) null);
        if (iBinarySearch$default < 0) {
            iBinarySearch$default = RangesKt.coerceAtLeast((-iBinarySearch$default) - 2, 0);
        }
        return Long.valueOf(jArr2[RangesKt.coerceAtMost(iBinarySearch$default, ArraysKt.getLastIndex(jArr2))]);
    }

    public final List<Long> getAdjacentHlsSegmentStartsMs(long basePositionMs, int direction, int count) {
        long[] jArr;
        int i = 1;
        if (!(previewHlsSegmentStartTimesMs.length == 0)) {
            jArr = previewHlsSegmentStartTimesMs;
        } else {
            jArr = vodHlsSegmentStartTimesMs;
        }
        long[] jArr2 = jArr;
        if (jArr2.length == 0 || count <= 0) {
            return CollectionsKt.emptyList();
        }
        int iBinarySearch$default = ArraysKt.binarySearch$default(jArr2, RangesKt.coerceAtLeast(basePositionMs, 0L), 0, 0, 6, (Object) null);
        if (iBinarySearch$default < 0) {
            iBinarySearch$default = RangesKt.coerceAtLeast((-iBinarySearch$default) - 2, 0);
        }
        int iCoerceAtMost = RangesKt.coerceAtMost(iBinarySearch$default, ArraysKt.getLastIndex(jArr2));
        int i2 = direction >= 0 ? 1 : -1;
        ArrayList arrayList = new ArrayList(count);
        if (1 <= count) {
            while (true) {
                int i3 = (i * i2) + iCoerceAtMost;
                if (i3 >= 0 && i3 < jArr2.length) {
                    arrayList.add(Long.valueOf(jArr2[i3]));
                }
                if (i == count) {
                    break;
                }
                i++;
            }
        }
        return arrayList;
    }

    public final void setUserSeeking(boolean seeking) {
        userSeeking.set(seeking);
    }

    public final boolean isUserSeeking() {
        return userSeeking.get();
    }

    public final void setPreviewSeekActive(boolean active) {
        previewSeekActive.set(active);
    }

    public final boolean isPreviewSeekActive() {
        return previewSeekActive.get();
    }

    public final boolean isCachedOrInFlight(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        if (StringsKt.isBlank(url)) {
            return false;
        }
        if (get(url) != null) {
            return true;
        }
        return inFlightLatches.containsKey(normalizeKey(url));
    }

    public final void onPreviewNetworkFetchStarted() {
        activePreviewNetworkFetches.incrementAndGet();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int onPreviewNetworkFetchEnded$lambda$0(int i) {
        return RangesKt.coerceAtLeast(i - 1, 0);
    }

    public final void onPreviewNetworkFetchEnded() {
        activePreviewNetworkFetches.updateAndGet(new IntUnaryOperator() { // from class: com.gunes.tv.SharedPlaybackSegmentCache$$ExternalSyntheticLambda0
            @Override // java.util.function.IntUnaryOperator
            public final int applyAsInt(int i) {
                return SharedPlaybackSegmentCache.onPreviewNetworkFetchEnded$lambda$0(i);
            }
        });
    }

    public final void yieldIfPreviewFetchingFromNetwork() {
        if (!userSeeking.get() || activePreviewNetworkFetches.get() <= 0) {
            return;
        }
        for (long j = 0; userSeeking.get() && activePreviewNetworkFetches.get() > 0 && j < 300; j += 25) {
            try {
                Thread.sleep(25L);
            } catch (InterruptedException unused) {
                return;
            }
        }
    }

    public final CachedResource get(String url) {
        CachedResource cachedResource;
        Intrinsics.checkNotNullParameter(url, "url");
        if (StringsKt.isBlank(url)) {
            return null;
        }
        String strNormalizeKey = normalizeKey(url);
        SharedPlaybackSegmentCache$memoryCache$1 sharedPlaybackSegmentCache$memoryCache$1 = memoryCache;
        synchronized (sharedPlaybackSegmentCache$memoryCache$1) {
            cachedResource = sharedPlaybackSegmentCache$memoryCache$1.get(strNormalizeKey);
        }
        if (cachedResource == null) {
            return null;
        }
        if (!CachedResource.isExpired$default(cachedResource, 0L, 1, null)) {
            return cachedResource;
        }
        synchronized (sharedPlaybackSegmentCache$memoryCache$1) {
            sharedPlaybackSegmentCache$memoryCache$1.remove(strNormalizeKey);
        }
        return null;
    }

    public static /* synthetic */ CachedResource awaitInFlightOrGet$default(SharedPlaybackSegmentCache sharedPlaybackSegmentCache, String str, long j, int i, Object obj) {
        if ((i & 2) != 0) {
            j = IframeVideoExtractorConstantsKt.FOLLOW_UP_NAV_DELAY_MS;
        }
        return sharedPlaybackSegmentCache.awaitInFlightOrGet(str, j);
    }

    public final CachedResource awaitInFlightOrGet(String url, long timeoutMs) {
        Intrinsics.checkNotNullParameter(url, "url");
        CachedResource cachedResource = get(url);
        if (cachedResource != null) {
            return cachedResource;
        }
        CountDownLatch countDownLatch = inFlightLatches.get(normalizeKey(url));
        if (countDownLatch == null) {
            return null;
        }
        try {
            countDownLatch.await(timeoutMs, TimeUnit.MILLISECONDS);
            return get(url);
        } catch (InterruptedException unused) {
            return null;
        }
    }

    public final boolean beginInFlight(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return inFlightLatches.putIfAbsent(normalizeKey(url), new CountDownLatch(1)) == null;
    }

    public final void endInFlight(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        CountDownLatch countDownLatchRemove = inFlightLatches.remove(normalizeKey(url));
        if (countDownLatchRemove != null) {
            countDownLatchRemove.countDown();
        }
    }

    public static /* synthetic */ void putSegment$default(SharedPlaybackSegmentCache sharedPlaybackSegmentCache, String str, byte[] bArr, String str2, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = MimeTypes.VIDEO_MP2T;
        }
        sharedPlaybackSegmentCache.putSegment(str, bArr, str2);
    }

    public final void putSegment(String url, byte[] bytes, String contentType) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(bytes, "bytes");
        if (StringsKt.isBlank(url) || bytes.length == 0 || bytes.length > 14680064) {
            return;
        }
        String strNormalizeKey = normalizeKey(url);
        CachedResource cachedResource = new CachedResource(bytes, contentType, SystemClock.elapsedRealtime(), SEGMENT_TTL_MS);
        SharedPlaybackSegmentCache$memoryCache$1 sharedPlaybackSegmentCache$memoryCache$1 = memoryCache;
        synchronized (sharedPlaybackSegmentCache$memoryCache$1) {
            sharedPlaybackSegmentCache$memoryCache$1.put(strNormalizeKey, cachedResource);
        }
    }

    public static /* synthetic */ void putManifestOrResource$default(SharedPlaybackSegmentCache sharedPlaybackSegmentCache, String str, byte[] bArr, String str2, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = null;
        }
        sharedPlaybackSegmentCache.putManifestOrResource(str, bArr, str2);
    }

    public final void putManifestOrResource(String url, byte[] bytes, String contentType) {
        long j;
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(bytes, "bytes");
        if (StringsKt.isBlank(url) || bytes.length == 0 || bytes.length > 14680064) {
            return;
        }
        if (isLikelyPlaylistUrl(url) || (bytes.length < 524288 && startsWithExtM3u(bytes))) {
            String str = new String(bytes, 0, Math.min(bytes.length, 32768), Charsets.UTF_8);
            String str2 = bytes.length > 32768 ? new String(bytes, bytes.length - 4096, 4096, Charsets.UTF_8) : str;
            String str3 = str;
            j = (StringsKt.contains((CharSequence) str3, (CharSequence) "#EXT-X-STREAM-INF", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "#EXT-X-ENDLIST", true) || StringsKt.contains((CharSequence) str3, (CharSequence) "#EXT-X-PLAYLIST-TYPE:VOD", true)) ? 900000L : 3000L;
        } else {
            j = SEGMENT_TTL_MS;
        }
        long j2 = j;
        String strNormalizeKey = normalizeKey(url);
        CachedResource cachedResource = new CachedResource(bytes, contentType, SystemClock.elapsedRealtime(), j2);
        SharedPlaybackSegmentCache$memoryCache$1 sharedPlaybackSegmentCache$memoryCache$1 = memoryCache;
        synchronized (sharedPlaybackSegmentCache$memoryCache$1) {
            sharedPlaybackSegmentCache$memoryCache$1.put(strNormalizeKey, cachedResource);
        }
    }

    public final void clear() {
        SharedPlaybackSegmentCache$memoryCache$1 sharedPlaybackSegmentCache$memoryCache$1 = memoryCache;
        synchronized (sharedPlaybackSegmentCache$memoryCache$1) {
            sharedPlaybackSegmentCache$memoryCache$1.evictAll();
            Unit unit = Unit.INSTANCE;
        }
    }

    public final void clearSegmentsOnly() {
        SharedPlaybackSegmentCache$memoryCache$1 sharedPlaybackSegmentCache$memoryCache$1 = memoryCache;
        synchronized (sharedPlaybackSegmentCache$memoryCache$1) {
            Map<String, CachedResource> mapSnapshot = sharedPlaybackSegmentCache$memoryCache$1.snapshot();
            Intrinsics.checkNotNull(mapSnapshot);
            for (Map.Entry<String, CachedResource> entry : mapSnapshot.entrySet()) {
                String key = entry.getKey();
                CachedResource value = entry.getValue();
                SharedPlaybackSegmentCache sharedPlaybackSegmentCache = INSTANCE;
                Intrinsics.checkNotNull(key);
                if (!sharedPlaybackSegmentCache.isLikelyPlaylistUrl(key) && !StringsKt.contains((CharSequence) key, (CharSequence) "#EXT-X-KEY", true) && value.getData().length > 65536) {
                    memoryCache.remove(key);
                    int length = value.getData().length;
                }
            }
            Unit unit = Unit.INSTANCE;
        }
    }

    public final boolean isCacheableRequest(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (!StringsKt.startsWith$default(lowerCase, "file://", false, 2, (Object) null) && !StringsKt.startsWith$default(lowerCase, "content://", false, 2, (Object) null)) {
            String str = lowerCase;
            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "127.0.0.1", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "localhost", false, 2, (Object) null)) {
                String strSubstringBefore$default = StringsKt.substringBefore$default(lowerCase, '?', (String) null, 2, (Object) null);
                if (!StringsKt.endsWith$default(strSubstringBefore$default, ".mkv", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".avi", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".webm", false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        return false;
    }

    public final boolean isLikelyPlaylistUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String strSubstringBefore$default = StringsKt.substringBefore$default(lowerCase, '?', (String) null, 2, (Object) null);
        if (StringsKt.endsWith$default(strSubstringBefore$default, ".m3u8", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, "/master.txt", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, "/playlist.txt", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, "/index.txt", false, 2, (Object) null)) {
            return true;
        }
        String str = lowerCase;
        return StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "nm.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "nl.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "m.php?v=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null);
    }

    private final boolean startsWithExtM3u(byte[] bytes) {
        if (bytes.length < 7) {
            return false;
        }
        return StringsKt.startsWith(StringsKt.trimStart(new String(bytes, 0, Math.min(bytes.length, 16), Charsets.UTF_8), 65279, ' ', '\n', '\r'), "#EXTM3U", true);
    }

    private final String normalizeKey(String url) {
        return StringsKt.trim((CharSequence) url).toString();
    }
}
