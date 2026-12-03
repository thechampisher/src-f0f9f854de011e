package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: WifiTransferManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0007\u001a\u00020\u0005¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J1\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\b\b\u0002\u0010\u0007\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\r¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/TransferProgress;", "", "fileName", "", "bytesTransferred", "", "totalBytes", "speedBytesPerSec", "<init>", "(Ljava/lang/String;JJJ)V", "getFileName", "()Ljava/lang/String;", "getBytesTransferred", "()J", "getTotalBytes", "getSpeedBytesPerSec", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class TransferProgress {
    public static final int $stable = 0;
    private final long bytesTransferred;
    private final String fileName;
    private final long speedBytesPerSec;
    private final long totalBytes;

    public static /* synthetic */ TransferProgress copy$default(TransferProgress transferProgress, String str, long j, long j2, long j3, int i, Object obj) {
        if ((i & 1) != 0) {
            str = transferProgress.fileName;
        }
        if ((i & 2) != 0) {
            j = transferProgress.bytesTransferred;
        }
        if ((i & 4) != 0) {
            j2 = transferProgress.totalBytes;
        }
        if ((i & 8) != 0) {
            j3 = transferProgress.speedBytesPerSec;
        }
        long j4 = j3;
        return transferProgress.copy(str, j, j2, j4);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getFileName() {
        return this.fileName;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getBytesTransferred() {
        return this.bytesTransferred;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getTotalBytes() {
        return this.totalBytes;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final long getSpeedBytesPerSec() {
        return this.speedBytesPerSec;
    }

    public final TransferProgress copy(String fileName, long bytesTransferred, long totalBytes, long speedBytesPerSec) {
        Intrinsics.checkNotNullParameter(fileName, "fileName");
        return new TransferProgress(fileName, bytesTransferred, totalBytes, speedBytesPerSec);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof TransferProgress)) {
            return false;
        }
        TransferProgress transferProgress = (TransferProgress) other;
        return Intrinsics.areEqual(this.fileName, transferProgress.fileName) && this.bytesTransferred == transferProgress.bytesTransferred && this.totalBytes == transferProgress.totalBytes && this.speedBytesPerSec == transferProgress.speedBytesPerSec;
    }

    public int hashCode() {
        return (((((this.fileName.hashCode() * 31) + Long.hashCode(this.bytesTransferred)) * 31) + Long.hashCode(this.totalBytes)) * 31) + Long.hashCode(this.speedBytesPerSec);
    }

    public String toString() {
        return "TransferProgress(fileName=" + this.fileName + ", bytesTransferred=" + this.bytesTransferred + ", totalBytes=" + this.totalBytes + ", speedBytesPerSec=" + this.speedBytesPerSec + ")";
    }

    public TransferProgress(String fileName, long j, long j2, long j3) {
        Intrinsics.checkNotNullParameter(fileName, "fileName");
        this.fileName = fileName;
        this.bytesTransferred = j;
        this.totalBytes = j2;
        this.speedBytesPerSec = j3;
    }

    public /* synthetic */ TransferProgress(String str, long j, long j2, long j3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, j, j2, (i & 8) != 0 ? 0L : j3);
    }

    public final String getFileName() {
        return this.fileName;
    }

    public final long getBytesTransferred() {
        return this.bytesTransferred;
    }

    public final long getTotalBytes() {
        return this.totalBytes;
    }

    public final long getSpeedBytesPerSec() {
        return this.speedBytesPerSec;
    }
}
