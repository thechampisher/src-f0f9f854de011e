package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.datasource.DataSource;
import androidx.media3.datasource.DataSpec;
import androidx.media3.datasource.TransferListener;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.media3.extractor.text.ttml.TtmlNode;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ContinuousLiveTsDataSource.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0010\u0012\n\u0002\b\u0006\b\u0007\u0018\u0000 !2\u00020\u0001:\u0002!\"B#\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\b\b\u0002\u0010\u0003\u001a\u00020\u0004\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\u0010\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0016J\u0010\u0010\u0013\u001a\u00020\u00062\u0006\u0010\u0014\u001a\u00020\nH\u0016J\n\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0016J\u001a\u0010\u0017\u001a\u0014\u0012\u0004\u0012\u00020\u0019\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00190\u001a0\u0018H\u0016J \u0010\u001b\u001a\u00020\u00042\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u00042\u0006\u0010\u001f\u001a\u00020\u0004H\u0016J\b\u0010 \u001a\u00020\u0010H\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006#"}, d2 = {"Lcom/gunes/tv/ContinuousLiveTsDataSource;", "Landroidx/media3/datasource/DataSource;", "upstream", "maxConsecutiveRetries", "", "retryBackoffMs", "", "<init>", "(Landroidx/media3/datasource/DataSource;IJ)V", "currentDataSpec", "Landroidx/media3/datasource/DataSpec;", "isOpened", "", "consecutiveReconnectCount", "totalBytesReadSinceOpen", "addTransferListener", "", "transferListener", "Landroidx/media3/datasource/TransferListener;", TtmlNode.TEXT_EMPHASIS_MARK_OPEN, "dataSpec", "getUri", "Landroid/net/Uri;", "getResponseHeaders", "", "", "", "read", "buffer", "", TypedValues.CycleType.S_WAVE_OFFSET, SessionDescription.ATTR_LENGTH, "close", "Companion", "Factory", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ContinuousLiveTsDataSource implements DataSource {
    private static final String TAG = "ContinuousLiveTsDS";
    private int consecutiveReconnectCount;
    private DataSpec currentDataSpec;
    private boolean isOpened;
    private final int maxConsecutiveRetries;
    private final long retryBackoffMs;
    private long totalBytesReadSinceOpen;
    private final DataSource upstream;
    public static final int $stable = 8;

    public ContinuousLiveTsDataSource(DataSource upstream, int i, long j) {
        Intrinsics.checkNotNullParameter(upstream, "upstream");
        this.upstream = upstream;
        this.maxConsecutiveRetries = i;
        this.retryBackoffMs = j;
    }

    public /* synthetic */ ContinuousLiveTsDataSource(DataSource dataSource, int i, long j, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(dataSource, (i2 & 2) != 0 ? 10 : i, (i2 & 4) != 0 ? 150L : j);
    }

    /* JADX INFO: compiled from: ContinuousLiveTsDataSource.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\b\b\u0002\u0010\u0003\u001a\u00020\u0004¢\u0006\u0004\b\u0005\u0010\u0006J\b\u0010\u0007\u001a\u00020\bH\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\t"}, d2 = {"Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;", "Landroidx/media3/datasource/DataSource$Factory;", "upstreamFactory", "maxConsecutiveRetries", "", "<init>", "(Landroidx/media3/datasource/DataSource$Factory;I)V", "createDataSource", "Landroidx/media3/datasource/DataSource;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Factory implements DataSource.Factory {
        public static final int $stable = 8;
        private final int maxConsecutiveRetries;
        private final DataSource.Factory upstreamFactory;

        public Factory(DataSource.Factory upstreamFactory, int i) {
            Intrinsics.checkNotNullParameter(upstreamFactory, "upstreamFactory");
            this.upstreamFactory = upstreamFactory;
            this.maxConsecutiveRetries = i;
        }

        public /* synthetic */ Factory(DataSource.Factory factory, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(factory, (i2 & 2) != 0 ? 10 : i);
        }

        @Override // androidx.media3.datasource.DataSource.Factory
        public DataSource createDataSource() {
            DataSource dataSourceCreateDataSource = this.upstreamFactory.createDataSource();
            Intrinsics.checkNotNullExpressionValue(dataSourceCreateDataSource, "createDataSource(...)");
            return new ContinuousLiveTsDataSource(dataSourceCreateDataSource, this.maxConsecutiveRetries, 0L, 4, null);
        }
    }

    @Override // androidx.media3.datasource.DataSource
    public void addTransferListener(TransferListener transferListener) {
        Intrinsics.checkNotNullParameter(transferListener, "transferListener");
        this.upstream.addTransferListener(transferListener);
    }

    @Override // androidx.media3.datasource.DataSource
    public long open(DataSpec dataSpec) throws IOException {
        Intrinsics.checkNotNullParameter(dataSpec, "dataSpec");
        this.currentDataSpec = dataSpec;
        this.isOpened = true;
        this.consecutiveReconnectCount = 0;
        this.totalBytesReadSinceOpen = 0L;
        return this.upstream.open(dataSpec);
    }

    @Override // androidx.media3.datasource.DataSource
    public Uri getUri() {
        Uri uri = this.upstream.getUri();
        if (uri != null) {
            return uri;
        }
        DataSpec dataSpec = this.currentDataSpec;
        if (dataSpec != null) {
            return dataSpec.uri;
        }
        return null;
    }

    @Override // androidx.media3.datasource.DataSource
    public Map<String, List<String>> getResponseHeaders() {
        Map<String, List<String>> responseHeaders = this.upstream.getResponseHeaders();
        Intrinsics.checkNotNullExpressionValue(responseHeaders, "getResponseHeaders(...)");
        return responseHeaders;
    }

    @Override // androidx.media3.common.DataReader
    public int read(byte[] buffer, int offset, int length) throws IOException {
        int i;
        Intrinsics.checkNotNullParameter(buffer, "buffer");
        if (!this.isOpened || length == 0) {
            return 0;
        }
        while (this.isOpened) {
            try {
                i = this.upstream.read(buffer, offset, length);
            } catch (IOException e) {
                if (!this.isOpened) {
                    throw e;
                }
                Log.w(TAG, "⚠️ Canlı TS soket hatası (" + e.getMessage() + "), yeniden bağlanılıyor...");
                i = -1;
            }
            if (i != -1) {
                this.consecutiveReconnectCount = 0;
                this.totalBytesReadSinceOpen += (long) i;
                return i;
            }
            if (!this.isOpened) {
                return -1;
            }
            int i2 = this.consecutiveReconnectCount;
            int i3 = this.maxConsecutiveRetries;
            if (i2 >= i3) {
                Log.e(TAG, "❌ Maksimum ardışık yeniden bağlanma limitine ulaşıldı (" + i3 + "), EOF dönülüyor.");
                return -1;
            }
            int i4 = i2 + 1;
            this.consecutiveReconnectCount = i4;
            Log.d(TAG, "🔄 [FFmpeg Reconnect] Canlı TS sunucusu bağlantıyı kapattı (EOF). Sessizce yeniden bağlanılıyor (deneme: " + i4 + ", toplam okunan: " + (this.totalBytesReadSinceOpen / ((long) 1024)) + " KB)");
            DataSpec dataSpec = this.currentDataSpec;
            if (dataSpec == null) {
                return -1;
            }
            try {
                Result.Companion companion = Result.INSTANCE;
                ContinuousLiveTsDataSource continuousLiveTsDataSource = this;
                this.upstream.close();
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            long j = this.retryBackoffMs;
            if (j > 0 && this.consecutiveReconnectCount > 1) {
                try {
                    Thread.sleep(j);
                } catch (InterruptedException unused) {
                    Thread.currentThread().interrupt();
                    return -1;
                }
            }
            DataSpec dataSpecBuild = dataSpec.buildUpon().setPosition(0L).setLength(-1L).build();
            Intrinsics.checkNotNullExpressionValue(dataSpecBuild, "build(...)");
            try {
                this.upstream.open(dataSpecBuild);
                Log.d(TAG, "✅ [FFmpeg Reconnect] Yeniden bağlantı başarılı, akış kesintisiz sürdürülüyor.");
            } catch (Exception e2) {
                Log.w(TAG, "⚠️ Yeniden bağlanma denemesi başarısız: " + e2.getMessage());
            }
        }
        return -1;
    }

    @Override // androidx.media3.datasource.DataSource
    public void close() throws IOException {
        this.isOpened = false;
        this.currentDataSpec = null;
        this.upstream.close();
    }
}
