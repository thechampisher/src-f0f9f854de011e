package com.gunes.tv;

import android.os.SystemClock;
import com.google.android.gms.common.internal.ImagesContract;
import java.net.URLDecoder;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlin.text.Typography;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: PlaybackNetworkTracker.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\bÇ\u0002\u0018\u00002\u00020\u0001:\u0003\u001b\u001c\u001dB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0006J\u0018\u0010\u000b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00062\b\u0010\f\u001a\u0004\u0018\u00010\rJ \u0010\u000e\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00062\b\u0010\f\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u0010J/\u0010\u000e\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00062\b\u0010\f\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0006H\u0000¢\u0006\u0002\b\u0012J\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\n\u001a\u00020\u0006J\u0015\u0010\u0015\u001a\u00020\u00162\u0006\u0010\f\u001a\u00020\rH\u0000¢\u0006\u0002\b\u0017J\u0015\u0010\u0018\u001a\u00020\r2\u0006\u0010\f\u001a\u00020\rH\u0000¢\u0006\u0002\b\u0019J\u0010\u0010\u001a\u001a\u00020\u00162\u0006\u0010\f\u001a\u00020\rH\u0002R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/PlaybackNetworkTracker;", "", "<init>", "()V", "snapshots", "Ljava/util/concurrent/ConcurrentHashMap;", "", "Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;", "clear", "", "requestId", "recordOpen", ImagesContract.URL, "", "recordBytesRead", "bytesRead", "", "nowMs", "recordBytesRead$app_release", "snapshot", "Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;", "classifyUrl", "Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;", "classifyUrl$app_release", "unwrapProxiedUrl", "unwrapProxiedUrl$app_release", "classify", "Snapshot", "ResourceKind", "MutableSnapshot", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PlaybackNetworkTracker {
    public static final PlaybackNetworkTracker INSTANCE = new PlaybackNetworkTracker();
    private static final ConcurrentHashMap<Long, MutableSnapshot> snapshots = new ConcurrentHashMap<>();
    public static final int $stable = 8;

    /* JADX INFO: compiled from: PlaybackNetworkTracker.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0006\b\u0080\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006¨\u0006\u0007"}, d2 = {"Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;", "", "<init>", "(Ljava/lang/String;I)V", "PLAYLIST", "SEGMENT", "OTHER", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum ResourceKind {
        PLAYLIST,
        SEGMENT,
        OTHER;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<ResourceKind> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: PlaybackNetworkTracker.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[ResourceKind.values().length];
            try {
                iArr[ResourceKind.PLAYLIST.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ResourceKind.SEGMENT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ResourceKind.OTHER.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    private PlaybackNetworkTracker() {
    }

    /* JADX INFO: compiled from: PlaybackNetworkTracker.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0006\n\u0002\u0010\b\n\u0002\b\u0017\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\b\b\u0002\u0010\t\u001a\u00020\n\u0012\b\b\u0002\u0010\u000b\u001a\u00020\u0003¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\nHÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003JY\u0010 \u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\u0003HÆ\u0001J\u0013\u0010!\u001a\u00020\"2\b\u0010#\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010$\u001a\u00020\nHÖ\u0001J\t\u0010%\u001a\u00020&HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000fR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000fR\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\u000b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u000f¨\u0006'"}, d2 = {"Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;", "", "lastAnyOpenAtMs", "", "lastAnyByteAtMs", "lastPlaylistOpenAtMs", "lastPlaylistByteAtMs", "lastSegmentOpenAtMs", "lastSegmentByteAtMs", "estimatedSegmentKbps", "", "totalSegmentBytes", "<init>", "(JJJJJJIJ)V", "getLastAnyOpenAtMs", "()J", "getLastAnyByteAtMs", "getLastPlaylistOpenAtMs", "getLastPlaylistByteAtMs", "getLastSegmentOpenAtMs", "getLastSegmentByteAtMs", "getEstimatedSegmentKbps", "()I", "getTotalSegmentBytes", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class Snapshot {
        public static final int $stable = 0;
        private final int estimatedSegmentKbps;
        private final long lastAnyByteAtMs;
        private final long lastAnyOpenAtMs;
        private final long lastPlaylistByteAtMs;
        private final long lastPlaylistOpenAtMs;
        private final long lastSegmentByteAtMs;
        private final long lastSegmentOpenAtMs;
        private final long totalSegmentBytes;

        public static /* synthetic */ Snapshot copy$default(Snapshot snapshot, long j, long j2, long j3, long j4, long j5, long j6, int i, long j7, int i2, Object obj) {
            long j8;
            long j9;
            long j10 = (i2 & 1) != 0 ? snapshot.lastAnyOpenAtMs : j;
            long j11 = (i2 & 2) != 0 ? snapshot.lastAnyByteAtMs : j2;
            long j12 = (i2 & 4) != 0 ? snapshot.lastPlaylistOpenAtMs : j3;
            long j13 = (i2 & 8) != 0 ? snapshot.lastPlaylistByteAtMs : j4;
            long j14 = (i2 & 16) != 0 ? snapshot.lastSegmentOpenAtMs : j5;
            long j15 = (i2 & 32) != 0 ? snapshot.lastSegmentByteAtMs : j6;
            int i3 = (i2 & 64) != 0 ? snapshot.estimatedSegmentKbps : i;
            if ((i2 & 128) != 0) {
                j8 = snapshot.totalSegmentBytes;
                j9 = j10;
            } else {
                j8 = j7;
                j9 = j10;
            }
            return snapshot.copy(j9, j11, j12, j13, j14, j15, i3, j8);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getLastAnyOpenAtMs() {
            return this.lastAnyOpenAtMs;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getLastAnyByteAtMs() {
            return this.lastAnyByteAtMs;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final long getLastPlaylistOpenAtMs() {
            return this.lastPlaylistOpenAtMs;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final long getLastPlaylistByteAtMs() {
            return this.lastPlaylistByteAtMs;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final long getLastSegmentOpenAtMs() {
            return this.lastSegmentOpenAtMs;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final long getLastSegmentByteAtMs() {
            return this.lastSegmentByteAtMs;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final int getEstimatedSegmentKbps() {
            return this.estimatedSegmentKbps;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final long getTotalSegmentBytes() {
            return this.totalSegmentBytes;
        }

        public final Snapshot copy(long lastAnyOpenAtMs, long lastAnyByteAtMs, long lastPlaylistOpenAtMs, long lastPlaylistByteAtMs, long lastSegmentOpenAtMs, long lastSegmentByteAtMs, int estimatedSegmentKbps, long totalSegmentBytes) {
            return new Snapshot(lastAnyOpenAtMs, lastAnyByteAtMs, lastPlaylistOpenAtMs, lastPlaylistByteAtMs, lastSegmentOpenAtMs, lastSegmentByteAtMs, estimatedSegmentKbps, totalSegmentBytes);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Snapshot)) {
                return false;
            }
            Snapshot snapshot = (Snapshot) other;
            return this.lastAnyOpenAtMs == snapshot.lastAnyOpenAtMs && this.lastAnyByteAtMs == snapshot.lastAnyByteAtMs && this.lastPlaylistOpenAtMs == snapshot.lastPlaylistOpenAtMs && this.lastPlaylistByteAtMs == snapshot.lastPlaylistByteAtMs && this.lastSegmentOpenAtMs == snapshot.lastSegmentOpenAtMs && this.lastSegmentByteAtMs == snapshot.lastSegmentByteAtMs && this.estimatedSegmentKbps == snapshot.estimatedSegmentKbps && this.totalSegmentBytes == snapshot.totalSegmentBytes;
        }

        public int hashCode() {
            return (((((((((((((Long.hashCode(this.lastAnyOpenAtMs) * 31) + Long.hashCode(this.lastAnyByteAtMs)) * 31) + Long.hashCode(this.lastPlaylistOpenAtMs)) * 31) + Long.hashCode(this.lastPlaylistByteAtMs)) * 31) + Long.hashCode(this.lastSegmentOpenAtMs)) * 31) + Long.hashCode(this.lastSegmentByteAtMs)) * 31) + Integer.hashCode(this.estimatedSegmentKbps)) * 31) + Long.hashCode(this.totalSegmentBytes);
        }

        public String toString() {
            return "Snapshot(lastAnyOpenAtMs=" + this.lastAnyOpenAtMs + ", lastAnyByteAtMs=" + this.lastAnyByteAtMs + ", lastPlaylistOpenAtMs=" + this.lastPlaylistOpenAtMs + ", lastPlaylistByteAtMs=" + this.lastPlaylistByteAtMs + ", lastSegmentOpenAtMs=" + this.lastSegmentOpenAtMs + ", lastSegmentByteAtMs=" + this.lastSegmentByteAtMs + ", estimatedSegmentKbps=" + this.estimatedSegmentKbps + ", totalSegmentBytes=" + this.totalSegmentBytes + ")";
        }

        public Snapshot(long j, long j2, long j3, long j4, long j5, long j6, int i, long j7) {
            this.lastAnyOpenAtMs = j;
            this.lastAnyByteAtMs = j2;
            this.lastPlaylistOpenAtMs = j3;
            this.lastPlaylistByteAtMs = j4;
            this.lastSegmentOpenAtMs = j5;
            this.lastSegmentByteAtMs = j6;
            this.estimatedSegmentKbps = i;
            this.totalSegmentBytes = j7;
        }

        public /* synthetic */ Snapshot(long j, long j2, long j3, long j4, long j5, long j6, int i, long j7, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(j, j2, j3, j4, j5, j6, (i2 & 64) != 0 ? -1 : i, (i2 & 128) != 0 ? 0L : j7);
        }

        public final long getLastAnyOpenAtMs() {
            return this.lastAnyOpenAtMs;
        }

        public final long getLastAnyByteAtMs() {
            return this.lastAnyByteAtMs;
        }

        public final long getLastPlaylistOpenAtMs() {
            return this.lastPlaylistOpenAtMs;
        }

        public final long getLastPlaylistByteAtMs() {
            return this.lastPlaylistByteAtMs;
        }

        public final long getLastSegmentOpenAtMs() {
            return this.lastSegmentOpenAtMs;
        }

        public final long getLastSegmentByteAtMs() {
            return this.lastSegmentByteAtMs;
        }

        public final int getEstimatedSegmentKbps() {
            return this.estimatedSegmentKbps;
        }

        public final long getTotalSegmentBytes() {
            return this.totalSegmentBytes;
        }
    }

    /* JADX INFO: compiled from: PlaybackNetworkTracker.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\t\n\u0002\u0010\b\n\u0002\b&\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001Bk\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0007\u001a\u00020\u0003\u0012\b\b\u0002\u0010\b\u001a\u00020\u0003\u0012\b\b\u0002\u0010\t\u001a\u00020\u0003\u0012\b\b\u0002\u0010\n\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u000b\u001a\u00020\u0003\u0012\b\b\u0002\u0010\f\u001a\u00020\r¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010(\u001a\u00020\u0003HÆ\u0003J\t\u0010)\u001a\u00020\u0003HÆ\u0003J\t\u0010*\u001a\u00020\u0003HÆ\u0003J\t\u0010+\u001a\u00020\u0003HÆ\u0003J\t\u0010,\u001a\u00020\u0003HÆ\u0003J\t\u0010-\u001a\u00020\u0003HÆ\u0003J\t\u0010.\u001a\u00020\u0003HÆ\u0003J\t\u0010/\u001a\u00020\u0003HÆ\u0003J\t\u00100\u001a\u00020\u0003HÆ\u0003J\t\u00101\u001a\u00020\rHÆ\u0003Jm\u00102\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\b\b\u0002\u0010\n\u001a\u00020\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00032\b\b\u0002\u0010\f\u001a\u00020\rHÆ\u0001J\u0013\u00103\u001a\u0002042\b\u00105\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00106\u001a\u00020\rHÖ\u0001J\t\u00107\u001a\u000208HÖ\u0001R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0010\u0010\u0011\"\u0004\b\u0012\u0010\u0013R\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0011\"\u0004\b\u0015\u0010\u0013R\u001a\u0010\u0005\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0016\u0010\u0011\"\u0004\b\u0017\u0010\u0013R\u001a\u0010\u0006\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0018\u0010\u0011\"\u0004\b\u0019\u0010\u0013R\u001a\u0010\u0007\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001a\u0010\u0011\"\u0004\b\u001b\u0010\u0013R\u001a\u0010\b\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001c\u0010\u0011\"\u0004\b\u001d\u0010\u0013R\u001a\u0010\t\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010\u0011\"\u0004\b\u001f\u0010\u0013R\u001a\u0010\n\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b \u0010\u0011\"\u0004\b!\u0010\u0013R\u001a\u0010\u000b\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\"\u0010\u0011\"\u0004\b#\u0010\u0013R\u001a\u0010\f\u001a\u00020\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b$\u0010%\"\u0004\b&\u0010'¨\u00069"}, d2 = {"Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;", "", "lastAnyOpenAtMs", "", "lastAnyByteAtMs", "lastPlaylistOpenAtMs", "lastPlaylistByteAtMs", "lastSegmentOpenAtMs", "lastSegmentByteAtMs", "totalSegmentBytes", "windowStartMs", "windowBytes", "lastEstimatedSegmentKbps", "", "<init>", "(JJJJJJJJJI)V", "getLastAnyOpenAtMs", "()J", "setLastAnyOpenAtMs", "(J)V", "getLastAnyByteAtMs", "setLastAnyByteAtMs", "getLastPlaylistOpenAtMs", "setLastPlaylistOpenAtMs", "getLastPlaylistByteAtMs", "setLastPlaylistByteAtMs", "getLastSegmentOpenAtMs", "setLastSegmentOpenAtMs", "getLastSegmentByteAtMs", "setLastSegmentByteAtMs", "getTotalSegmentBytes", "setTotalSegmentBytes", "getWindowStartMs", "setWindowStartMs", "getWindowBytes", "setWindowBytes", "getLastEstimatedSegmentKbps", "()I", "setLastEstimatedSegmentKbps", "(I)V", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "copy", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class MutableSnapshot {
        private long lastAnyByteAtMs;
        private long lastAnyOpenAtMs;
        private int lastEstimatedSegmentKbps;
        private long lastPlaylistByteAtMs;
        private long lastPlaylistOpenAtMs;
        private long lastSegmentByteAtMs;
        private long lastSegmentOpenAtMs;
        private long totalSegmentBytes;
        private long windowBytes;
        private long windowStartMs;

        public MutableSnapshot() {
            this(0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0, 1023, null);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getLastAnyOpenAtMs() {
            return this.lastAnyOpenAtMs;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final int getLastEstimatedSegmentKbps() {
            return this.lastEstimatedSegmentKbps;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getLastAnyByteAtMs() {
            return this.lastAnyByteAtMs;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final long getLastPlaylistOpenAtMs() {
            return this.lastPlaylistOpenAtMs;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final long getLastPlaylistByteAtMs() {
            return this.lastPlaylistByteAtMs;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final long getLastSegmentOpenAtMs() {
            return this.lastSegmentOpenAtMs;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final long getLastSegmentByteAtMs() {
            return this.lastSegmentByteAtMs;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final long getTotalSegmentBytes() {
            return this.totalSegmentBytes;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final long getWindowStartMs() {
            return this.windowStartMs;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final long getWindowBytes() {
            return this.windowBytes;
        }

        public final MutableSnapshot copy(long lastAnyOpenAtMs, long lastAnyByteAtMs, long lastPlaylistOpenAtMs, long lastPlaylistByteAtMs, long lastSegmentOpenAtMs, long lastSegmentByteAtMs, long totalSegmentBytes, long windowStartMs, long windowBytes, int lastEstimatedSegmentKbps) {
            return new MutableSnapshot(lastAnyOpenAtMs, lastAnyByteAtMs, lastPlaylistOpenAtMs, lastPlaylistByteAtMs, lastSegmentOpenAtMs, lastSegmentByteAtMs, totalSegmentBytes, windowStartMs, windowBytes, lastEstimatedSegmentKbps);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MutableSnapshot)) {
                return false;
            }
            MutableSnapshot mutableSnapshot = (MutableSnapshot) other;
            return this.lastAnyOpenAtMs == mutableSnapshot.lastAnyOpenAtMs && this.lastAnyByteAtMs == mutableSnapshot.lastAnyByteAtMs && this.lastPlaylistOpenAtMs == mutableSnapshot.lastPlaylistOpenAtMs && this.lastPlaylistByteAtMs == mutableSnapshot.lastPlaylistByteAtMs && this.lastSegmentOpenAtMs == mutableSnapshot.lastSegmentOpenAtMs && this.lastSegmentByteAtMs == mutableSnapshot.lastSegmentByteAtMs && this.totalSegmentBytes == mutableSnapshot.totalSegmentBytes && this.windowStartMs == mutableSnapshot.windowStartMs && this.windowBytes == mutableSnapshot.windowBytes && this.lastEstimatedSegmentKbps == mutableSnapshot.lastEstimatedSegmentKbps;
        }

        public int hashCode() {
            return (((((((((((((((((Long.hashCode(this.lastAnyOpenAtMs) * 31) + Long.hashCode(this.lastAnyByteAtMs)) * 31) + Long.hashCode(this.lastPlaylistOpenAtMs)) * 31) + Long.hashCode(this.lastPlaylistByteAtMs)) * 31) + Long.hashCode(this.lastSegmentOpenAtMs)) * 31) + Long.hashCode(this.lastSegmentByteAtMs)) * 31) + Long.hashCode(this.totalSegmentBytes)) * 31) + Long.hashCode(this.windowStartMs)) * 31) + Long.hashCode(this.windowBytes)) * 31) + Integer.hashCode(this.lastEstimatedSegmentKbps);
        }

        public String toString() {
            return "MutableSnapshot(lastAnyOpenAtMs=" + this.lastAnyOpenAtMs + ", lastAnyByteAtMs=" + this.lastAnyByteAtMs + ", lastPlaylistOpenAtMs=" + this.lastPlaylistOpenAtMs + ", lastPlaylistByteAtMs=" + this.lastPlaylistByteAtMs + ", lastSegmentOpenAtMs=" + this.lastSegmentOpenAtMs + ", lastSegmentByteAtMs=" + this.lastSegmentByteAtMs + ", totalSegmentBytes=" + this.totalSegmentBytes + ", windowStartMs=" + this.windowStartMs + ", windowBytes=" + this.windowBytes + ", lastEstimatedSegmentKbps=" + this.lastEstimatedSegmentKbps + ")";
        }

        public MutableSnapshot(long j, long j2, long j3, long j4, long j5, long j6, long j7, long j8, long j9, int i) {
            this.lastAnyOpenAtMs = j;
            this.lastAnyByteAtMs = j2;
            this.lastPlaylistOpenAtMs = j3;
            this.lastPlaylistByteAtMs = j4;
            this.lastSegmentOpenAtMs = j5;
            this.lastSegmentByteAtMs = j6;
            this.totalSegmentBytes = j7;
            this.windowStartMs = j8;
            this.windowBytes = j9;
            this.lastEstimatedSegmentKbps = i;
        }

        public /* synthetic */ MutableSnapshot(long j, long j2, long j3, long j4, long j5, long j6, long j7, long j8, long j9, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this((i2 & 1) != 0 ? 0L : j, (i2 & 2) != 0 ? 0L : j2, (i2 & 4) != 0 ? 0L : j3, (i2 & 8) != 0 ? 0L : j4, (i2 & 16) != 0 ? 0L : j5, (i2 & 32) != 0 ? 0L : j6, (i2 & 64) != 0 ? 0L : j7, (i2 & 128) != 0 ? 0L : j8, (i2 & 256) == 0 ? j9 : 0L, (i2 & 512) != 0 ? -1 : i);
        }

        public final long getLastAnyOpenAtMs() {
            return this.lastAnyOpenAtMs;
        }

        public final void setLastAnyOpenAtMs(long j) {
            this.lastAnyOpenAtMs = j;
        }

        public final long getLastAnyByteAtMs() {
            return this.lastAnyByteAtMs;
        }

        public final void setLastAnyByteAtMs(long j) {
            this.lastAnyByteAtMs = j;
        }

        public final long getLastPlaylistOpenAtMs() {
            return this.lastPlaylistOpenAtMs;
        }

        public final void setLastPlaylistOpenAtMs(long j) {
            this.lastPlaylistOpenAtMs = j;
        }

        public final long getLastPlaylistByteAtMs() {
            return this.lastPlaylistByteAtMs;
        }

        public final void setLastPlaylistByteAtMs(long j) {
            this.lastPlaylistByteAtMs = j;
        }

        public final long getLastSegmentOpenAtMs() {
            return this.lastSegmentOpenAtMs;
        }

        public final void setLastSegmentOpenAtMs(long j) {
            this.lastSegmentOpenAtMs = j;
        }

        public final long getLastSegmentByteAtMs() {
            return this.lastSegmentByteAtMs;
        }

        public final void setLastSegmentByteAtMs(long j) {
            this.lastSegmentByteAtMs = j;
        }

        public final long getTotalSegmentBytes() {
            return this.totalSegmentBytes;
        }

        public final void setTotalSegmentBytes(long j) {
            this.totalSegmentBytes = j;
        }

        public final long getWindowStartMs() {
            return this.windowStartMs;
        }

        public final void setWindowStartMs(long j) {
            this.windowStartMs = j;
        }

        public final long getWindowBytes() {
            return this.windowBytes;
        }

        public final void setWindowBytes(long j) {
            this.windowBytes = j;
        }

        public final int getLastEstimatedSegmentKbps() {
            return this.lastEstimatedSegmentKbps;
        }

        public final void setLastEstimatedSegmentKbps(int i) {
            this.lastEstimatedSegmentKbps = i;
        }
    }

    public final void clear(long requestId) {
        if (requestId > 0) {
            snapshots.remove(Long.valueOf(requestId));
        }
    }

    public final void recordOpen(long requestId, String url) {
        if (requestId > 0) {
            String str = url;
            if (str == null || StringsKt.isBlank(str)) {
                return;
            }
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            ConcurrentHashMap<Long, MutableSnapshot> concurrentHashMap = snapshots;
            Long lValueOf = Long.valueOf(requestId);
            MutableSnapshot mutableSnapshot = concurrentHashMap.get(lValueOf);
            if (mutableSnapshot == null) {
                MutableSnapshot mutableSnapshot2 = new MutableSnapshot(0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0, 1023, null);
                MutableSnapshot mutableSnapshotPutIfAbsent = concurrentHashMap.putIfAbsent(lValueOf, mutableSnapshot2);
                mutableSnapshot = mutableSnapshotPutIfAbsent == null ? mutableSnapshot2 : mutableSnapshotPutIfAbsent;
            }
            MutableSnapshot mutableSnapshot3 = mutableSnapshot;
            ResourceKind resourceKindClassify = classify(url);
            Intrinsics.checkNotNull(mutableSnapshot3);
            synchronized (mutableSnapshot3) {
                mutableSnapshot3.setLastAnyOpenAtMs(jElapsedRealtime);
                int i = WhenMappings.$EnumSwitchMapping$0[resourceKindClassify.ordinal()];
                if (i == 1) {
                    mutableSnapshot3.setLastPlaylistOpenAtMs(jElapsedRealtime);
                } else if (i == 2) {
                    mutableSnapshot3.setLastSegmentOpenAtMs(jElapsedRealtime);
                } else if (i != 3) {
                    throw new NoWhenBranchMatchedException();
                }
                Unit unit = Unit.INSTANCE;
            }
        }
    }

    public final void recordBytesRead(long requestId, String url, int bytesRead) {
        recordBytesRead$app_release(requestId, url, bytesRead, SystemClock.elapsedRealtime());
    }

    public final void recordBytesRead$app_release(long requestId, String url, int bytesRead, long nowMs) {
        if (requestId > 0) {
            String str = url;
            if (str == null || StringsKt.isBlank(str)) {
                return;
            }
            if (bytesRead > 0) {
                ConcurrentHashMap<Long, MutableSnapshot> concurrentHashMap = snapshots;
                Long lValueOf = Long.valueOf(requestId);
                MutableSnapshot mutableSnapshot = concurrentHashMap.get(lValueOf);
                if (mutableSnapshot == null) {
                    MutableSnapshot mutableSnapshot2 = new MutableSnapshot(0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0, 1023, null);
                    MutableSnapshot mutableSnapshotPutIfAbsent = concurrentHashMap.putIfAbsent(lValueOf, mutableSnapshot2);
                    mutableSnapshot = mutableSnapshotPutIfAbsent == null ? mutableSnapshot2 : mutableSnapshotPutIfAbsent;
                }
                MutableSnapshot mutableSnapshot3 = mutableSnapshot;
                ResourceKind resourceKindClassify = classify(url);
                Intrinsics.checkNotNull(mutableSnapshot3);
                synchronized (mutableSnapshot3) {
                    mutableSnapshot3.setLastAnyByteAtMs(nowMs);
                    int i = WhenMappings.$EnumSwitchMapping$0[resourceKindClassify.ordinal()];
                    if (i == 1) {
                        mutableSnapshot3.setLastPlaylistByteAtMs(nowMs);
                    } else if (i == 2) {
                        mutableSnapshot3.setLastSegmentByteAtMs(nowMs);
                    } else if (i != 3) {
                        throw new NoWhenBranchMatchedException();
                    }
                    if (resourceKindClassify == ResourceKind.SEGMENT || (resourceKindClassify == ResourceKind.OTHER && mutableSnapshot3.getLastPlaylistByteAtMs() == 0)) {
                        long j = bytesRead;
                        mutableSnapshot3.setTotalSegmentBytes(mutableSnapshot3.getTotalSegmentBytes() + j);
                        mutableSnapshot3.setWindowBytes(mutableSnapshot3.getWindowBytes() + j);
                        if (mutableSnapshot3.getWindowStartMs() == 0) {
                            mutableSnapshot3.setWindowStartMs(nowMs);
                        }
                        long windowStartMs = nowMs - mutableSnapshot3.getWindowStartMs();
                        if (windowStartMs >= 1500) {
                            int iCoerceAtLeast = RangesKt.coerceAtLeast((int) ((mutableSnapshot3.getWindowBytes() * 8) / windowStartMs), 1);
                            int lastEstimatedSegmentKbps = mutableSnapshot3.getLastEstimatedSegmentKbps();
                            if (lastEstimatedSegmentKbps > 0) {
                                iCoerceAtLeast = RangesKt.coerceAtLeast((int) ((((double) lastEstimatedSegmentKbps) * 0.4d) + (((double) iCoerceAtLeast) * 0.6d)), 1);
                            }
                            mutableSnapshot3.setLastEstimatedSegmentKbps(iCoerceAtLeast);
                            mutableSnapshot3.setWindowStartMs(nowMs);
                            mutableSnapshot3.setWindowBytes(0L);
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                }
            }
        }
    }

    public final Snapshot snapshot(long requestId) {
        Snapshot snapshot;
        MutableSnapshot mutableSnapshot = snapshots.get(Long.valueOf(requestId));
        if (mutableSnapshot == null) {
            return null;
        }
        synchronized (mutableSnapshot) {
            snapshot = new Snapshot(mutableSnapshot.getLastAnyOpenAtMs(), mutableSnapshot.getLastAnyByteAtMs(), mutableSnapshot.getLastPlaylistOpenAtMs(), mutableSnapshot.getLastPlaylistByteAtMs(), mutableSnapshot.getLastSegmentOpenAtMs(), mutableSnapshot.getLastSegmentByteAtMs(), mutableSnapshot.getLastEstimatedSegmentKbps(), mutableSnapshot.getTotalSegmentBytes());
        }
        return snapshot;
    }

    public final ResourceKind classifyUrl$app_release(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return classify(url);
    }

    public final String unwrapProxiedUrl$app_release(String url) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(url, "url");
        String str = url;
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str, "/proxy?", 0, true, 2, (Object) null);
        if (iIndexOf$default >= 0) {
            int i = iIndexOf$default + 7;
            if (!StringsKt.startsWith(url, "url=", i, true)) {
                int iIndexOf = StringsKt.indexOf((CharSequence) str, "&url=", i, true);
                i = iIndexOf >= 0 ? iIndexOf + 1 : -1;
            }
            if (i >= 0) {
                int i2 = i + 4;
                int length = url.length();
                int iIndexOf$default2 = StringsKt.indexOf$default((CharSequence) str, Typography.amp, i2, false, 4, (Object) null);
                if (iIndexOf$default2 >= 0 && iIndexOf$default2 < length) {
                    length = iIndexOf$default2;
                }
                int iIndexOf$default3 = StringsKt.indexOf$default((CharSequence) str, '#', i2, false, 4, (Object) null);
                if (iIndexOf$default3 >= 0 && iIndexOf$default3 < length) {
                    length = iIndexOf$default3;
                }
                String strSubstring = url.substring(i2, length);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                try {
                    Result.Companion companion = Result.INSTANCE;
                    PlaybackNetworkTracker playbackNetworkTracker = this;
                    objM11376constructorimpl = Result.m11376constructorimpl(URLDecoder.decode(strSubstring, "UTF-8"));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                Object obj = url;
                if (!Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    obj = objM11376constructorimpl;
                }
                return (String) obj;
            }
        }
        return url;
    }

    private final ResourceKind classify(String url) {
        String lowerCase = unwrapProxiedUrl$app_release(url).toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String strSubstringBefore$default = StringsKt.substringBefore$default(lowerCase, '?', (String) null, 2, (Object) null);
        if (!StringsKt.endsWith$default(strSubstringBefore$default, ".m3u8", false, 2, (Object) null)) {
            String str = lowerCase;
            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "extension=m3u8", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, "/master.txt", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, "/playlist.txt", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, "/index.txt", false, 2, (Object) null) && !StringsKt.endsWith$default(strSubstringBefore$default, ".mpd", false, 2, (Object) null)) {
                if (StringsKt.endsWith$default(strSubstringBefore$default, ".ts", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "extension=ts", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, ".m4s", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, ".cmfv", false, 2, (Object) null) || ((StringsKt.endsWith$default(strSubstringBefore$default, ".mp4", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) strSubstringBefore$default, (CharSequence) "/hls/", false, 2, (Object) null)) || StringsKt.endsWith$default(strSubstringBefore$default, DefaultHlsExtractorFactory.AAC_FILE_EXTENSION, false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, ".image", false, 2, (Object) null))) {
                    return ResourceKind.SEGMENT;
                }
                return ResourceKind.OTHER;
            }
        }
        return ResourceKind.PLAYLIST;
    }
}
