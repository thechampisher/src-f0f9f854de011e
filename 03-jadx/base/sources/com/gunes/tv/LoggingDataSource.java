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
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LoggingDataSource.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0001¢\u0006\u0004\b\u0003\u0010\u0004J\u0010\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0016J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fH\u0016J \u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000eH\u0016J\n\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u0016J\b\u0010\u0015\u001a\u00020\u0006H\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/LoggingDataSource;", "Landroidx/media3/datasource/DataSource;", "upstream", "<init>", "(Landroidx/media3/datasource/DataSource;)V", "addTransferListener", "", "transferListener", "Landroidx/media3/datasource/TransferListener;", TtmlNode.TEXT_EMPHASIS_MARK_OPEN, "", "dataSpec", "Landroidx/media3/datasource/DataSpec;", "read", "", "buffer", "", TypedValues.CycleType.S_WAVE_OFFSET, SessionDescription.ATTR_LENGTH, "getUri", "Landroid/net/Uri;", "close", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class LoggingDataSource implements DataSource {
    public static final int $stable = 8;
    private final DataSource upstream;

    public LoggingDataSource(DataSource upstream) {
        Intrinsics.checkNotNullParameter(upstream, "upstream");
        this.upstream = upstream;
    }

    @Override // androidx.media3.datasource.DataSource
    public void addTransferListener(TransferListener transferListener) {
        Intrinsics.checkNotNullParameter(transferListener, "transferListener");
        this.upstream.addTransferListener(transferListener);
    }

    @Override // androidx.media3.datasource.DataSource
    public long open(DataSpec dataSpec) throws Exception {
        Intrinsics.checkNotNullParameter(dataSpec, "dataSpec");
        System.currentTimeMillis();
        Log.d("UrlLogger", "--------------------------------------------------");
        Log.d("UrlLogger", "🚀 İSTEK BAŞLIYOR: " + dataSpec.uri);
        try {
            long jOpen = this.upstream.open(dataSpec);
            Uri uri = this.upstream.getUri();
            Log.d("UrlLogger", "✅ BAĞLANTI AÇILDI");
            if (uri != null && !Intrinsics.areEqual(uri, dataSpec.uri)) {
                Log.d("UrlLogger", "🔀 YÖNLENDİRİLDİ (REDIRECT): " + uri);
                return jOpen;
            }
            Log.d("UrlLogger", "📍 FİNAL ADRES: " + (uri != null ? uri : "Bilinmiyor"));
            return jOpen;
        } catch (Exception e) {
            Log.e("UrlLogger", "❌ HATA: " + dataSpec.uri + " adresine ulaşılamadı. Hata: " + e.getMessage());
            throw e;
        }
    }

    @Override // androidx.media3.common.DataReader
    public int read(byte[] buffer, int offset, int length) {
        Intrinsics.checkNotNullParameter(buffer, "buffer");
        return this.upstream.read(buffer, offset, length);
    }

    @Override // androidx.media3.datasource.DataSource
    public Uri getUri() {
        return this.upstream.getUri();
    }

    @Override // androidx.media3.datasource.DataSource
    public void close() throws IOException {
        this.upstream.close();
    }
}
