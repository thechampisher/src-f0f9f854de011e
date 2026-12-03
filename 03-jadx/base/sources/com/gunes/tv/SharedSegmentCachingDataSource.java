package com.gunes.tv;

import android.net.Uri;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.common.MimeTypes;
import androidx.media3.datasource.DataSource;
import androidx.media3.datasource.DataSpec;
import androidx.media3.datasource.TransferListener;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.webkit.ProxyConfig;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: SharedPlaybackSegmentCache.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\b\u0007\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\b\b\u0002\u0010\u0003\u001a\u00020\u0004¢\u0006\u0004\b\u0005\u0010\u0006J\u0010\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001eH\u0016J\u0010\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\"H\u0016J \u0010#\u001a\u00020\n2\u0006\u0010$\u001a\u00020\b2\u0006\u0010%\u001a\u00020\n2\u0006\u0010&\u001a\u00020\nH\u0016J\n\u0010'\u001a\u0004\u0018\u00010\u0011H\u0016J\u001a\u0010(\u001a\u0014\u0012\u0004\u0012\u00020\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\u000f0\rH\u0016J\b\u0010)\u001a\u00020\u001cH\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R \u0010\f\u001a\u0014\u0012\u0004\u0012\u00020\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\u000f0\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006*"}, d2 = {"Lcom/gunes/tv/SharedSegmentCachingDataSource;", "Landroidx/media3/datasource/DataSource;", "upstream", "isPreviewExtractor", "", "<init>", "(Landroidx/media3/datasource/DataSource;Z)V", "cachedBytes", "", "cachedReadOffset", "", "cachedBytesRemaining", "cachedResponseHeaders", "", "", "", "activeUri", "Landroid/net/Uri;", "captureBuffer", "Ljava/io/ByteArrayOutputStream;", "captureUrl", "captureOverflowed", "openedNetworkForPreview", "markedInFlightUrl", "upstreamBytesRead", "isRawMpegTsStream", "checkedStreamHeader", "addTransferListener", "", "transferListener", "Landroidx/media3/datasource/TransferListener;", TtmlNode.TEXT_EMPHASIS_MARK_OPEN, "", "dataSpec", "Landroidx/media3/datasource/DataSpec;", "read", "buffer", TypedValues.CycleType.S_WAVE_OFFSET, SessionDescription.ATTR_LENGTH, "getUri", "getResponseHeaders", "close", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SharedSegmentCachingDataSource implements DataSource {
    public static final int $stable = 8;
    private Uri activeUri;
    private byte[] cachedBytes;
    private int cachedBytesRemaining;
    private int cachedReadOffset;
    private Map<String, ? extends List<String>> cachedResponseHeaders;
    private ByteArrayOutputStream captureBuffer;
    private boolean captureOverflowed;
    private String captureUrl;
    private boolean checkedStreamHeader;
    private final boolean isPreviewExtractor;
    private boolean isRawMpegTsStream;
    private String markedInFlightUrl;
    private boolean openedNetworkForPreview;
    private final DataSource upstream;
    private int upstreamBytesRead;

    public SharedSegmentCachingDataSource(DataSource upstream, boolean z) {
        Intrinsics.checkNotNullParameter(upstream, "upstream");
        this.upstream = upstream;
        this.isPreviewExtractor = z;
        this.cachedResponseHeaders = MapsKt.emptyMap();
    }

    public /* synthetic */ SharedSegmentCachingDataSource(DataSource dataSource, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(dataSource, (i & 2) != 0 ? false : z);
    }

    @Override // androidx.media3.datasource.DataSource
    public void addTransferListener(TransferListener transferListener) {
        Intrinsics.checkNotNullParameter(transferListener, "transferListener");
        this.upstream.addTransferListener(transferListener);
    }

    /* JADX WARN: Code duplicated, block: B:51:0x00e8  */
    @Override // androidx.media3.datasource.DataSource
    public long open(DataSpec dataSpec) throws Exception {
        String lowerCase;
        Map<String, ? extends List<String>> mapEmptyMap;
        Intrinsics.checkNotNullParameter(dataSpec, "dataSpec");
        String string = dataSpec.uri.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        this.activeUri = dataSpec.uri;
        String str = null;
        this.cachedBytes = null;
        boolean z = false;
        this.cachedReadOffset = 0;
        this.cachedBytesRemaining = 0;
        this.cachedResponseHeaders = MapsKt.emptyMap();
        this.captureBuffer = null;
        this.captureUrl = null;
        this.captureOverflowed = false;
        this.openedNetworkForPreview = false;
        this.markedInFlightUrl = null;
        this.upstreamBytesRead = 0;
        this.isRawMpegTsStream = false;
        this.checkedStreamHeader = false;
        boolean z2 = SharedPlaybackSegmentCache.INSTANCE.isCacheableRequest(string) && ((dataSpec.position > 0L ? 1 : (dataSpec.position == 0L ? 0 : -1)) >= 0);
        boolean zIsLikelyPlaylistUrl = SharedPlaybackSegmentCache.INSTANCE.isLikelyPlaylistUrl(string);
        if (z2) {
            SharedPlaybackSegmentCache.CachedResource cachedResourceAwaitInFlightOrGet = SharedPlaybackSegmentCache.INSTANCE.get(string);
            if (cachedResourceAwaitInFlightOrGet == null) {
                if (zIsLikelyPlaylistUrl || this.isPreviewExtractor) {
                    cachedResourceAwaitInFlightOrGet = SharedPlaybackSegmentCache.INSTANCE.awaitInFlightOrGet(string, zIsLikelyPlaylistUrl ? 2500L : 1200L);
                } else {
                    cachedResourceAwaitInFlightOrGet = null;
                }
            }
            if (cachedResourceAwaitInFlightOrGet != null) {
                int length = cachedResourceAwaitInFlightOrGet.getData().length;
                int i = (int) dataSpec.position;
                if (i >= 0 && i < length) {
                    int iCoerceAtMost = dataSpec.length != -1 ? RangesKt.coerceAtMost((int) dataSpec.length, length - i) : length - i;
                    if (iCoerceAtMost > 0) {
                        this.cachedBytes = cachedResourceAwaitInFlightOrGet.getData();
                        this.cachedReadOffset = i;
                        this.cachedBytesRemaining = iCoerceAtMost;
                        if (cachedResourceAwaitInFlightOrGet.getData().length >= 189 && cachedResourceAwaitInFlightOrGet.getData()[0] == 71 && cachedResourceAwaitInFlightOrGet.getData()[188] == 71) {
                            z = true;
                        }
                        String contentType = cachedResourceAwaitInFlightOrGet.getContentType();
                        if (contentType != null) {
                            str = contentType;
                        } else if (z) {
                            str = MimeTypes.VIDEO_MP2T;
                        }
                        if (str != null) {
                            mapEmptyMap = MapsKt.mapOf(TuplesKt.to("Content-Type", CollectionsKt.listOf(str)));
                        } else {
                            mapEmptyMap = MapsKt.emptyMap();
                        }
                        this.cachedResponseHeaders = mapEmptyMap;
                        return iCoerceAtMost;
                    }
                }
            }
        }
        if (!this.isPreviewExtractor) {
            SharedPlaybackSegmentCache.INSTANCE.yieldIfPreviewFetchingFromNetwork();
        } else {
            String scheme = dataSpec.uri.getScheme();
            if (scheme != null) {
                lowerCase = scheme.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            if (Intrinsics.areEqual(lowerCase, ProxyConfig.MATCH_HTTP) || Intrinsics.areEqual(lowerCase, ProxyConfig.MATCH_HTTPS)) {
                this.openedNetworkForPreview = true;
                SharedPlaybackSegmentCache.INSTANCE.onPreviewNetworkFetchStarted();
            }
        }
        if (z2 && dataSpec.position == 0 && dataSpec.length == -1 && SharedPlaybackSegmentCache.INSTANCE.beginInFlight(string)) {
            this.markedInFlightUrl = string;
        }
        try {
            long jOpen = this.upstream.open(dataSpec);
            if (z2 && dataSpec.position == r7 && dataSpec.length == -1 && SharedPlaybackSegmentCache.INSTANCE.get(string) == null && (jOpen == -1 || (1 <= jOpen && jOpen < 14680065))) {
                this.captureBuffer = new ByteArrayOutputStream(jOpen > r7 ? RangesKt.coerceAtMost((int) jOpen, 262144) : 65536);
                this.captureUrl = string;
            }
            if (this.isPreviewExtractor && !zIsLikelyPlaylistUrl && dataSpec.length == -1) {
                return -1L;
            }
            return jOpen;
        } catch (Exception e) {
            String str2 = this.markedInFlightUrl;
            if (str2 != null) {
                SharedPlaybackSegmentCache.INSTANCE.endInFlight(str2);
                this.markedInFlightUrl = null;
            }
            if (this.openedNetworkForPreview) {
                this.openedNetworkForPreview = false;
                SharedPlaybackSegmentCache.INSTANCE.onPreviewNetworkFetchEnded();
            }
            throw e;
        }
    }

    @Override // androidx.media3.common.DataReader
    public int read(byte[] buffer, int offset, int length) {
        Intrinsics.checkNotNullParameter(buffer, "buffer");
        byte[] bArr = this.cachedBytes;
        if (bArr != null) {
            int i = this.cachedBytesRemaining;
            if (i <= 0) {
                return -1;
            }
            int iMin = Math.min(length, i);
            System.arraycopy(bArr, this.cachedReadOffset, buffer, offset, iMin);
            this.cachedReadOffset += iMin;
            this.cachedBytesRemaining -= iMin;
            return iMin;
        }
        if (this.isPreviewExtractor && this.isRawMpegTsStream && ((this.upstreamBytesRead >= 262144 && !SharedPlaybackSegmentCache.INSTANCE.isPreviewSeekActive()) || this.upstreamBytesRead >= 2256000)) {
            this.captureBuffer = null;
            this.captureUrl = null;
            String str = this.markedInFlightUrl;
            if (str != null) {
                SharedPlaybackSegmentCache.INSTANCE.endInFlight(str);
                this.markedInFlightUrl = null;
            }
            return -1;
        }
        int i2 = this.upstream.read(buffer, offset, length);
        if (i2 == -1) {
            ByteArrayOutputStream byteArrayOutputStream = this.captureBuffer;
            String str2 = this.captureUrl;
            if (byteArrayOutputStream != null && str2 != null && !this.captureOverflowed && byteArrayOutputStream.size() > 0) {
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                String str3 = this.isRawMpegTsStream ? MimeTypes.VIDEO_MP2T : null;
                SharedPlaybackSegmentCache sharedPlaybackSegmentCache = SharedPlaybackSegmentCache.INSTANCE;
                Intrinsics.checkNotNull(byteArray);
                sharedPlaybackSegmentCache.putManifestOrResource(str2, byteArray, str3);
            }
            this.captureBuffer = null;
            this.captureUrl = null;
            String str4 = this.markedInFlightUrl;
            if (str4 != null) {
                SharedPlaybackSegmentCache.INSTANCE.endInFlight(str4);
                this.markedInFlightUrl = null;
                return i2;
            }
        } else if (i2 > 0) {
            if (!this.checkedStreamHeader) {
                if (this.upstreamBytesRead == 0 && i2 >= 1 && buffer[offset] == 71 && (i2 < 189 || buffer[offset + 188] == 71)) {
                    this.isRawMpegTsStream = true;
                }
                this.checkedStreamHeader = true;
            }
            this.upstreamBytesRead += i2;
            ByteArrayOutputStream byteArrayOutputStream2 = this.captureBuffer;
            if (byteArrayOutputStream2 != null && !this.captureOverflowed) {
                if (byteArrayOutputStream2.size() + i2 <= 14680064) {
                    byteArrayOutputStream2.write(buffer, offset, i2);
                    return i2;
                }
                this.captureOverflowed = true;
                this.captureBuffer = null;
                this.captureUrl = null;
            }
        }
        return i2;
    }

    @Override // androidx.media3.datasource.DataSource
    public Uri getUri() {
        return this.cachedBytes != null ? this.activeUri : this.upstream.getUri();
    }

    @Override // androidx.media3.datasource.DataSource
    public Map<String, List<String>> getResponseHeaders() {
        if (this.cachedBytes != null) {
            return this.cachedResponseHeaders;
        }
        Map<String, List<String>> responseHeaders = this.upstream.getResponseHeaders();
        Intrinsics.checkNotNullExpressionValue(responseHeaders, "getResponseHeaders(...)");
        if (!this.isRawMpegTsStream) {
            return responseHeaders;
        }
        Map<String, List<String>> mutableMap = MapsKt.toMutableMap(responseHeaders);
        mutableMap.put("Content-Type", CollectionsKt.listOf(MimeTypes.VIDEO_MP2T));
        return mutableMap;
    }

    @Override // androidx.media3.datasource.DataSource
    public void close() throws IOException {
        String str = this.markedInFlightUrl;
        if (str != null) {
            SharedPlaybackSegmentCache.INSTANCE.endInFlight(str);
            this.markedInFlightUrl = null;
        }
        if (this.openedNetworkForPreview) {
            this.openedNetworkForPreview = false;
            SharedPlaybackSegmentCache.INSTANCE.onPreviewNetworkFetchEnded();
        }
        this.captureBuffer = null;
        this.captureUrl = null;
        this.captureOverflowed = false;
        if (this.cachedBytes != null) {
            this.cachedBytes = null;
            this.cachedReadOffset = 0;
            this.cachedBytesRemaining = 0;
            this.cachedResponseHeaders = MapsKt.emptyMap();
            this.activeUri = null;
            return;
        }
        this.upstream.close();
    }
}
