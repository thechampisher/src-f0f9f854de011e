package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\u000f\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0006HÆ\u0003J#\u0010\u000f\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0006HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/PreparedFilesResult;", "", "files", "", "Lcom/gunes/tv/PreparedBackupFile;", "skippedCount", "", "<init>", "(Ljava/util/List;I)V", "getFiles", "()Ljava/util/List;", "getSkippedCount", "()I", "component1", "component2", "copy", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class PreparedFilesResult {
    private final List<PreparedBackupFile> files;
    private final int skippedCount;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ PreparedFilesResult copy$default(PreparedFilesResult preparedFilesResult, List list, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            list = preparedFilesResult.files;
        }
        if ((i2 & 2) != 0) {
            i = preparedFilesResult.skippedCount;
        }
        return preparedFilesResult.copy(list, i);
    }

    public final List<PreparedBackupFile> component1() {
        return this.files;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getSkippedCount() {
        return this.skippedCount;
    }

    public final PreparedFilesResult copy(List<PreparedBackupFile> files, int skippedCount) {
        Intrinsics.checkNotNullParameter(files, "files");
        return new PreparedFilesResult(files, skippedCount);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof PreparedFilesResult)) {
            return false;
        }
        PreparedFilesResult preparedFilesResult = (PreparedFilesResult) other;
        return Intrinsics.areEqual(this.files, preparedFilesResult.files) && this.skippedCount == preparedFilesResult.skippedCount;
    }

    public int hashCode() {
        return (this.files.hashCode() * 31) + Integer.hashCode(this.skippedCount);
    }

    public String toString() {
        return "PreparedFilesResult(files=" + this.files + ", skippedCount=" + this.skippedCount + ")";
    }

    public PreparedFilesResult(List<PreparedBackupFile> files, int i) {
        Intrinsics.checkNotNullParameter(files, "files");
        this.files = files;
        this.skippedCount = i;
    }

    public final List<PreparedBackupFile> getFiles() {
        return this.files;
    }

    public final int getSkippedCount() {
        return this.skippedCount;
    }
}
