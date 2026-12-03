package androidx.media3.common.util;

import com.google.common.base.Ticker;

/* JADX INFO: loaded from: classes6.dex */
public final class ElapsedRealtimeTicker extends Ticker {
    @Override // com.google.common.base.Ticker
    public long read() {
        return android.os.SystemClock.elapsedRealtimeNanos();
    }
}
