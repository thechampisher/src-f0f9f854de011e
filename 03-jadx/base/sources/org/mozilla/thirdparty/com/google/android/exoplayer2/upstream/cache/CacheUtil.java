package org.mozilla.thirdparty.com.google.android.exoplayer2.upstream.cache;

import android.net.Uri;
import android.util.Pair;
import java.io.EOFException;
import java.io.IOException;
import java.util.Iterator;
import java.util.concurrent.atomic.AtomicBoolean;
import org.mozilla.thirdparty.com.google.android.exoplayer2.upstream.DataSource;
import org.mozilla.thirdparty.com.google.android.exoplayer2.upstream.DataSourceException;
import org.mozilla.thirdparty.com.google.android.exoplayer2.upstream.DataSpec;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.Assertions;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.PriorityTaskManager;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.Util;

/* JADX INFO: loaded from: classes8.dex */
public final class CacheUtil {
    public static final int DEFAULT_BUFFER_SIZE_BYTES = 131072;
    public static final CacheKeyFactory DEFAULT_CACHE_KEY_FACTORY = new CacheKeyFactory() { // from class: org.mozilla.thirdparty.com.google.android.exoplayer2.upstream.cache.CacheUtil$$ExternalSyntheticLambda0
        @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.upstream.cache.CacheKeyFactory
        public final String buildCacheKey(DataSpec dataSpec) {
            return CacheUtil.lambda$static$0(dataSpec);
        }
    };

    public interface ProgressListener {
        void onProgress(long j, long j2, long j3);
    }

    static /* synthetic */ String lambda$static$0(DataSpec dataSpec) {
        return dataSpec.key != null ? dataSpec.key : generateKey(dataSpec.uri);
    }

    public static String generateKey(Uri uri) {
        return uri.toString();
    }

    public static Pair<Long, Long> getCached(DataSpec dataSpec, Cache cache, CacheKeyFactory cacheKeyFactory) {
        String strBuildCacheKey = buildCacheKey(dataSpec, cacheKeyFactory);
        long j = dataSpec.absoluteStreamPosition;
        Cache cache2 = cache;
        long requestLength = getRequestLength(dataSpec, cache2, strBuildCacheKey);
        long j2 = requestLength;
        long j3 = 0;
        while (j2 != 0) {
            long cachedLength = cache2.getCachedLength(strBuildCacheKey, j, j2 != -1 ? j2 : Long.MAX_VALUE);
            if (cachedLength <= 0) {
                cachedLength = -cachedLength;
                if (cachedLength == Long.MAX_VALUE) {
                    break;
                }
            } else {
                j3 += cachedLength;
            }
            j += cachedLength;
            if (j2 == -1) {
                cachedLength = 0;
            }
            j2 -= cachedLength;
            cache2 = cache;
        }
        return Pair.create(Long.valueOf(requestLength), Long.valueOf(j3));
    }

    public static void cache(DataSpec dataSpec, Cache cache, CacheKeyFactory cacheKeyFactory, DataSource dataSource, ProgressListener progressListener, AtomicBoolean atomicBoolean) throws InterruptedException, IOException {
        cache(dataSpec, cache, cacheKeyFactory, new CacheDataSource(cache, dataSource), new byte[131072], null, 0, progressListener, atomicBoolean, false);
    }

    public static void cache(DataSpec dataSpec, Cache cache, CacheKeyFactory cacheKeyFactory, CacheDataSource cacheDataSource, byte[] bArr, PriorityTaskManager priorityTaskManager, int i, ProgressListener progressListener, AtomicBoolean atomicBoolean, boolean z) throws InterruptedException, IOException {
        Cache cache2;
        long requestLength;
        ProgressNotifier progressNotifier;
        DataSpec dataSpec2 = dataSpec;
        Assertions.checkNotNull(cacheDataSource);
        Assertions.checkNotNull(bArr);
        String strBuildCacheKey = buildCacheKey(dataSpec2, cacheKeyFactory);
        if (progressListener != null) {
            ProgressNotifier progressNotifier2 = new ProgressNotifier(progressListener);
            Pair<Long, Long> cached = getCached(dataSpec, cache, cacheKeyFactory);
            progressNotifier2.init(((Long) cached.first).longValue(), ((Long) cached.second).longValue());
            progressNotifier = progressNotifier2;
            requestLength = ((Long) cached.first).longValue();
            cache2 = cache;
        } else {
            cache2 = cache;
            requestLength = getRequestLength(dataSpec2, cache2, strBuildCacheKey);
            progressNotifier = null;
        }
        long j = dataSpec2.absoluteStreamPosition;
        boolean z2 = requestLength == -1;
        long j2 = requestLength;
        while (j2 != 0) {
            throwExceptionIfInterruptedOrCancelled(atomicBoolean);
            String str = strBuildCacheKey;
            long j3 = j;
            long cachedLength = cache2.getCachedLength(str, j3, z2 ? Long.MAX_VALUE : j2);
            if (cachedLength <= 0) {
                long j4 = -cachedLength;
                if (j4 == Long.MAX_VALUE) {
                    j4 = -1;
                }
                if (readAndDiscard(dataSpec2, j3, j4, cacheDataSource, bArr, priorityTaskManager, i, progressNotifier, j4 == j2, atomicBoolean) < j4) {
                    if (z && !z2) {
                        throw new EOFException();
                    }
                    return;
                }
                cachedLength = j4;
            }
            long j5 = j3 + cachedLength;
            if (!z2) {
                j2 -= cachedLength;
            }
            j = j5;
            strBuildCacheKey = str;
            dataSpec2 = dataSpec;
            cache2 = cache;
        }
    }

    private static long getRequestLength(DataSpec dataSpec, Cache cache, String str) {
        if (dataSpec.length != -1) {
            return dataSpec.length;
        }
        long contentLength = ContentMetadata.getContentLength(cache.getContentMetadata(str));
        if (contentLength == -1) {
            return -1L;
        }
        return contentLength - dataSpec.absoluteStreamPosition;
    }

    private static long readAndDiscard(DataSpec dataSpec, long j, long j2, DataSource dataSource, byte[] bArr, PriorityTaskManager priorityTaskManager, int i, ProgressNotifier progressNotifier, boolean z, AtomicBoolean atomicBoolean) throws InterruptedException, IOException {
        long jOpen;
        boolean z2;
        int length;
        long j3 = j - dataSpec.absoluteStreamPosition;
        long j4 = -1;
        long j5 = j2 != -1 ? j3 + j2 : -1L;
        long j6 = j3;
        while (true) {
            if (priorityTaskManager != null) {
                priorityTaskManager.proceed(i);
            }
            throwExceptionIfInterruptedOrCancelled(atomicBoolean);
            if (j5 != j4) {
                try {
                    try {
                        jOpen = dataSource.open(dataSpec.subrange(j6, j5 - j6));
                        z2 = true;
                        break;
                    } catch (IOException e) {
                        if (!z || !isCausedByPositionOutOfRange(e)) {
                            throw e;
                        }
                        Util.closeQuietly(dataSource);
                        jOpen = j4;
                        z2 = false;
                        break;
                    }
                } catch (PriorityTaskManager.PriorityTooLowException unused) {
                    Util.closeQuietly(dataSource);
                    j4 = -1;
                } catch (Throwable th) {
                    Util.closeQuietly(dataSource);
                    throw th;
                }
            }
            jOpen = j4;
            z2 = false;
            break;
        }
        if (!z2) {
            jOpen = dataSource.open(dataSpec.subrange(j6, j4));
        }
        if (z && progressNotifier != null && jOpen != j4) {
            progressNotifier.onRequestLengthResolved(jOpen + j6);
        }
        while (j6 != j5) {
            throwExceptionIfInterruptedOrCancelled(atomicBoolean);
            if (j5 != j4) {
                length = (int) Math.min(bArr.length, j5 - j6);
            } else {
                length = bArr.length;
            }
            int i2 = dataSource.read(bArr, 0, length);
            if (i2 == -1) {
                if (progressNotifier == null) {
                    break;
                }
                progressNotifier.onRequestLengthResolved(j6);
                break;
            }
            long j7 = i2;
            j6 += j7;
            if (progressNotifier != null) {
                progressNotifier.onBytesCached(j7);
            }
        }
        long j8 = j6 - j3;
        Util.closeQuietly(dataSource);
        return j8;
    }

    public static void remove(DataSpec dataSpec, Cache cache, CacheKeyFactory cacheKeyFactory) {
        remove(cache, buildCacheKey(dataSpec, cacheKeyFactory));
    }

    public static void remove(Cache cache, String str) {
        Iterator<CacheSpan> it = cache.getCachedSpans(str).iterator();
        while (it.hasNext()) {
            try {
                cache.removeSpan(it.next());
            } catch (Cache.CacheException unused) {
            }
        }
    }

    static boolean isCausedByPositionOutOfRange(IOException iOException) {
        for (Throwable cause = iOException; cause != null; cause = cause.getCause()) {
            if ((cause instanceof DataSourceException) && ((DataSourceException) cause).reason == 0) {
                return true;
            }
        }
        return false;
    }

    private static String buildCacheKey(DataSpec dataSpec, CacheKeyFactory cacheKeyFactory) {
        if (cacheKeyFactory == null) {
            cacheKeyFactory = DEFAULT_CACHE_KEY_FACTORY;
        }
        return cacheKeyFactory.buildCacheKey(dataSpec);
    }

    private static void throwExceptionIfInterruptedOrCancelled(AtomicBoolean atomicBoolean) throws InterruptedException {
        if (Thread.interrupted() || (atomicBoolean != null && atomicBoolean.get())) {
            throw new InterruptedException();
        }
    }

    private CacheUtil() {
    }

    private static final class ProgressNotifier {
        private long bytesCached;
        private final ProgressListener listener;
        private long requestLength;

        public ProgressNotifier(ProgressListener progressListener) {
            this.listener = progressListener;
        }

        public void init(long j, long j2) {
            this.requestLength = j;
            this.bytesCached = j2;
            this.listener.onProgress(j, j2, 0L);
        }

        public void onRequestLengthResolved(long j) {
            if (this.requestLength != -1 || j == -1) {
                return;
            }
            this.requestLength = j;
            this.listener.onProgress(j, this.bytesCached, 0L);
        }

        public void onBytesCached(long j) {
            long j2 = this.bytesCached + j;
            this.bytesCached = j2;
            this.listener.onProgress(this.requestLength, j2, j);
        }
    }
}
