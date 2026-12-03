package com.gunes.tv;

import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import okhttp3.MediaType;
import okhttp3.RequestBody;
import okio.BufferedSink;
import okio.Okio;

/* JADX INFO: compiled from: WifiTransferManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\n\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u0016J\b\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tH\u0016¨\u0006\n"}, d2 = {"com/gunes/tv/WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1", "Lokhttp3/RequestBody;", "contentType", "Lokhttp3/MediaType;", "contentLength", "", "writeTo", "", "sink", "Lokio/BufferedSink;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1 extends RequestBody {
    final /* synthetic */ Ref.LongRef $lastProgressUpdate;
    final /* synthetic */ RequestBody $rawBody;
    final /* synthetic */ String $serverDisplayName;
    final /* synthetic */ long $startTime;
    final /* synthetic */ WifiTransferManager this$0;

    WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1(RequestBody requestBody, Ref.LongRef longRef, long j, WifiTransferManager wifiTransferManager, String str) {
        this.$rawBody = requestBody;
        this.$lastProgressUpdate = longRef;
        this.$startTime = j;
        this.this$0 = wifiTransferManager;
        this.$serverDisplayName = str;
    }

    @Override // okhttp3.RequestBody
    /* JADX INFO: renamed from: contentType */
    public MediaType getContentType() {
        return this.$rawBody.getContentType();
    }

    @Override // okhttp3.RequestBody
    /* JADX INFO: renamed from: contentLength */
    public long get$totalLength() {
        return this.$rawBody.get$totalLength();
    }

    @Override // okhttp3.RequestBody
    public void writeTo(BufferedSink sink) throws IOException {
        Intrinsics.checkNotNullParameter(sink, "sink");
        BufferedSink bufferedSinkBuffer = Okio.buffer(new WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1(this, sink, this.$lastProgressUpdate, this.$startTime, this.this$0, this.$serverDisplayName));
        this.$rawBody.writeTo(bufferedSinkBuffer);
        bufferedSinkBuffer.flush();
    }
}
