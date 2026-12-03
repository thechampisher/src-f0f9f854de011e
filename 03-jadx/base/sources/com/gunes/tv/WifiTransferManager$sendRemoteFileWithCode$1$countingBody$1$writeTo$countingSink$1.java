package com.gunes.tv;

import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Dispatchers;
import okio.Buffer;
import okio.BufferedSink;
import okio.ForwardingSink;

/* JADX INFO: compiled from: WifiTransferManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0003H\u0016R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0004\u0010\u0005\"\u0004\b\u0006\u0010\u0007R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\u0005¨\u0006\u000f"}, d2 = {"com/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1", "Lokio/ForwardingSink;", "bytesWritten", "", "getBytesWritten", "()J", "setBytesWritten", "(J)V", "total", "getTotal", "write", "", "source", "Lokio/Buffer;", "byteCount", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1 extends ForwardingSink {
    final /* synthetic */ Ref.LongRef $lastProgressUpdate;
    final /* synthetic */ String $serverDisplayName;
    final /* synthetic */ long $startTime;
    private long bytesWritten;
    final /* synthetic */ WifiTransferManager this$0;
    private final long total;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1(WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1 wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1, BufferedSink bufferedSink, Ref.LongRef longRef, long j, WifiTransferManager wifiTransferManager, String str) {
        super(bufferedSink);
        this.$lastProgressUpdate = longRef;
        this.$startTime = j;
        this.this$0 = wifiTransferManager;
        this.$serverDisplayName = str;
        this.total = wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1.get$totalLength();
    }

    public final long getBytesWritten() {
        return this.bytesWritten;
    }

    public final void setBytesWritten(long j) {
        this.bytesWritten = j;
    }

    public final long getTotal() {
        return this.total;
    }

    @Override // okio.ForwardingSink, okio.Sink
    public void write(Buffer source, long byteCount) throws IOException {
        Intrinsics.checkNotNullParameter(source, "source");
        super.write(source, byteCount);
        this.bytesWritten += byteCount;
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - this.$lastProgressUpdate.element > 200 || this.bytesWritten == this.total) {
            this.$lastProgressUpdate.element = jCurrentTimeMillis;
            double dCoerceAtLeast = RangesKt.coerceAtLeast(jCurrentTimeMillis - this.$startTime, 1L) / 1000.0d;
            long j = dCoerceAtLeast > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE ? (long) (this.bytesWritten / dCoerceAtLeast) : 0L;
            String string = this.bytesWritten >= this.total ? this.this$0.context.getString(R.string.cloud_server_waiting_link) : this.this$0.context.getString(R.string.cloud_uploading_to, this.$serverDisplayName);
            Intrinsics.checkNotNull(string);
            BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1$write$1(this.this$0, string, this, j, null), 2, null);
        }
    }
}
