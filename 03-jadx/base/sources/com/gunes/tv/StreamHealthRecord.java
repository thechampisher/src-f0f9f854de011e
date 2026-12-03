package com.gunes.tv;

import androidx.core.app.NotificationCompat;
import com.google.android.gms.common.internal.ImagesContract;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u001c\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001BU\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\t\u0012\b\b\u0002\u0010\n\u001a\u00020\t\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\f\u001a\u00020\u0007\u0012\b\b\u0002\u0010\r\u001a\u00020\u0007¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0007HÆ\u0003J\t\u0010\u001f\u001a\u00020\tHÆ\u0003J\t\u0010 \u001a\u00020\tHÆ\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\"\u001a\u00020\u0007HÆ\u0003J\t\u0010#\u001a\u00020\u0007HÆ\u0003J[\u0010$\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\t2\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\f\u001a\u00020\u00072\b\b\u0002\u0010\r\u001a\u00020\u0007HÆ\u0001J\u0013\u0010%\u001a\u00020&2\b\u0010'\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010(\u001a\u00020\u0007HÖ\u0001J\t\u0010)\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0011\u0010\n\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0017R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0011R\u0011\u0010\f\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0015R\u0011\u0010\r\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0015¨\u0006*"}, d2 = {"Lcom/gunes/tv/StreamHealthRecord;", "", ImagesContract.URL, "", NotificationCompat.CATEGORY_STATUS, "Lcom/gunes/tv/StreamHealthStatus;", "httpCode", "", "latencyMs", "", "checkedAtElapsedMs", "errorDetail", "estimatedKbps", "rebufferPenalty", "<init>", "(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;II)V", "getUrl", "()Ljava/lang/String;", "getStatus", "()Lcom/gunes/tv/StreamHealthStatus;", "getHttpCode", "()I", "getLatencyMs", "()J", "getCheckedAtElapsedMs", "getErrorDetail", "getEstimatedKbps", "getRebufferPenalty", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class StreamHealthRecord {
    public static final int $stable = 0;
    private final long checkedAtElapsedMs;
    private final String errorDetail;
    private final int estimatedKbps;
    private final int httpCode;
    private final long latencyMs;
    private final int rebufferPenalty;
    private final StreamHealthStatus status;
    private final String url;

    public static /* synthetic */ StreamHealthRecord copy$default(StreamHealthRecord streamHealthRecord, String str, StreamHealthStatus streamHealthStatus, int i, long j, long j2, String str2, int i2, int i3, int i4, Object obj) {
        if ((i4 & 1) != 0) {
            str = streamHealthRecord.url;
        }
        if ((i4 & 2) != 0) {
            streamHealthStatus = streamHealthRecord.status;
        }
        if ((i4 & 4) != 0) {
            i = streamHealthRecord.httpCode;
        }
        if ((i4 & 8) != 0) {
            j = streamHealthRecord.latencyMs;
        }
        if ((i4 & 16) != 0) {
            j2 = streamHealthRecord.checkedAtElapsedMs;
        }
        if ((i4 & 32) != 0) {
            str2 = streamHealthRecord.errorDetail;
        }
        if ((i4 & 64) != 0) {
            i2 = streamHealthRecord.estimatedKbps;
        }
        if ((i4 & 128) != 0) {
            i3 = streamHealthRecord.rebufferPenalty;
        }
        int i5 = i3;
        String str3 = str2;
        long j3 = j2;
        long j4 = j;
        int i6 = i;
        return streamHealthRecord.copy(str, streamHealthStatus, i6, j4, j3, str3, i2, i5);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final StreamHealthStatus getStatus() {
        return this.status;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getHttpCode() {
        return this.httpCode;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final long getLatencyMs() {
        return this.latencyMs;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final long getCheckedAtElapsedMs() {
        return this.checkedAtElapsedMs;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getErrorDetail() {
        return this.errorDetail;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final int getEstimatedKbps() {
        return this.estimatedKbps;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final int getRebufferPenalty() {
        return this.rebufferPenalty;
    }

    public final StreamHealthRecord copy(String url, StreamHealthStatus status, int httpCode, long latencyMs, long checkedAtElapsedMs, String errorDetail, int estimatedKbps, int rebufferPenalty) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(status, "status");
        return new StreamHealthRecord(url, status, httpCode, latencyMs, checkedAtElapsedMs, errorDetail, estimatedKbps, rebufferPenalty);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof StreamHealthRecord)) {
            return false;
        }
        StreamHealthRecord streamHealthRecord = (StreamHealthRecord) other;
        return Intrinsics.areEqual(this.url, streamHealthRecord.url) && this.status == streamHealthRecord.status && this.httpCode == streamHealthRecord.httpCode && this.latencyMs == streamHealthRecord.latencyMs && this.checkedAtElapsedMs == streamHealthRecord.checkedAtElapsedMs && Intrinsics.areEqual(this.errorDetail, streamHealthRecord.errorDetail) && this.estimatedKbps == streamHealthRecord.estimatedKbps && this.rebufferPenalty == streamHealthRecord.rebufferPenalty;
    }

    public int hashCode() {
        int iHashCode = ((((((((this.url.hashCode() * 31) + this.status.hashCode()) * 31) + Integer.hashCode(this.httpCode)) * 31) + Long.hashCode(this.latencyMs)) * 31) + Long.hashCode(this.checkedAtElapsedMs)) * 31;
        String str = this.errorDetail;
        return ((((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + Integer.hashCode(this.estimatedKbps)) * 31) + Integer.hashCode(this.rebufferPenalty);
    }

    public String toString() {
        return "StreamHealthRecord(url=" + this.url + ", status=" + this.status + ", httpCode=" + this.httpCode + ", latencyMs=" + this.latencyMs + ", checkedAtElapsedMs=" + this.checkedAtElapsedMs + ", errorDetail=" + this.errorDetail + ", estimatedKbps=" + this.estimatedKbps + ", rebufferPenalty=" + this.rebufferPenalty + ")";
    }

    public StreamHealthRecord(String url, StreamHealthStatus status, int i, long j, long j2, String str, int i2, int i3) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(status, "status");
        this.url = url;
        this.status = status;
        this.httpCode = i;
        this.latencyMs = j;
        this.checkedAtElapsedMs = j2;
        this.errorDetail = str;
        this.estimatedKbps = i2;
        this.rebufferPenalty = i3;
    }

    public final String getUrl() {
        return this.url;
    }

    public final StreamHealthStatus getStatus() {
        return this.status;
    }

    public final int getHttpCode() {
        return this.httpCode;
    }

    public final long getLatencyMs() {
        return this.latencyMs;
    }

    public /* synthetic */ StreamHealthRecord(String str, StreamHealthStatus streamHealthStatus, int i, long j, long j2, String str2, int i2, int i3, int i4, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, streamHealthStatus, (i4 & 4) != 0 ? 0 : i, (i4 & 8) != 0 ? -1L : j, (i4 & 16) != 0 ? ChannelStreamHealthManager.INSTANCE.currentElapsedRealtimeMs$app_release() : j2, (i4 & 32) != 0 ? null : str2, (i4 & 64) != 0 ? -1 : i2, (i4 & 128) != 0 ? 0 : i3);
    }

    public final long getCheckedAtElapsedMs() {
        return this.checkedAtElapsedMs;
    }

    public final String getErrorDetail() {
        return this.errorDetail;
    }

    public final int getEstimatedKbps() {
        return this.estimatedKbps;
    }

    public final int getRebufferPenalty() {
        return this.rebufferPenalty;
    }
}
