package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0012\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\bHÆ\u0003J;\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0017\u001a\u00020\b2\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÖ\u0001J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\u0010¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/BackupExportResult;", "", "preferenceFileCount", "", "vodSourceCount", "backedUpFileCount", "skippedFileCount", "isEncrypted", "", "<init>", "(IIIIZ)V", "getPreferenceFileCount", "()I", "getVodSourceCount", "getBackedUpFileCount", "getSkippedFileCount", "()Z", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class BackupExportResult {
    public static final int $stable = 0;
    private final int backedUpFileCount;
    private final boolean isEncrypted;
    private final int preferenceFileCount;
    private final int skippedFileCount;
    private final int vodSourceCount;

    public static /* synthetic */ BackupExportResult copy$default(BackupExportResult backupExportResult, int i, int i2, int i3, int i4, boolean z, int i5, Object obj) {
        if ((i5 & 1) != 0) {
            i = backupExportResult.preferenceFileCount;
        }
        if ((i5 & 2) != 0) {
            i2 = backupExportResult.vodSourceCount;
        }
        if ((i5 & 4) != 0) {
            i3 = backupExportResult.backedUpFileCount;
        }
        if ((i5 & 8) != 0) {
            i4 = backupExportResult.skippedFileCount;
        }
        if ((i5 & 16) != 0) {
            z = backupExportResult.isEncrypted;
        }
        boolean z2 = z;
        int i6 = i3;
        return backupExportResult.copy(i, i2, i6, i4, z2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getPreferenceFileCount() {
        return this.preferenceFileCount;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getVodSourceCount() {
        return this.vodSourceCount;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getBackedUpFileCount() {
        return this.backedUpFileCount;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final int getSkippedFileCount() {
        return this.skippedFileCount;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final boolean getIsEncrypted() {
        return this.isEncrypted;
    }

    public final BackupExportResult copy(int preferenceFileCount, int vodSourceCount, int backedUpFileCount, int skippedFileCount, boolean isEncrypted) {
        return new BackupExportResult(preferenceFileCount, vodSourceCount, backedUpFileCount, skippedFileCount, isEncrypted);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BackupExportResult)) {
            return false;
        }
        BackupExportResult backupExportResult = (BackupExportResult) other;
        return this.preferenceFileCount == backupExportResult.preferenceFileCount && this.vodSourceCount == backupExportResult.vodSourceCount && this.backedUpFileCount == backupExportResult.backedUpFileCount && this.skippedFileCount == backupExportResult.skippedFileCount && this.isEncrypted == backupExportResult.isEncrypted;
    }

    public int hashCode() {
        return (((((((Integer.hashCode(this.preferenceFileCount) * 31) + Integer.hashCode(this.vodSourceCount)) * 31) + Integer.hashCode(this.backedUpFileCount)) * 31) + Integer.hashCode(this.skippedFileCount)) * 31) + Boolean.hashCode(this.isEncrypted);
    }

    public String toString() {
        return "BackupExportResult(preferenceFileCount=" + this.preferenceFileCount + ", vodSourceCount=" + this.vodSourceCount + ", backedUpFileCount=" + this.backedUpFileCount + ", skippedFileCount=" + this.skippedFileCount + ", isEncrypted=" + this.isEncrypted + ")";
    }

    public BackupExportResult(int i, int i2, int i3, int i4, boolean z) {
        this.preferenceFileCount = i;
        this.vodSourceCount = i2;
        this.backedUpFileCount = i3;
        this.skippedFileCount = i4;
        this.isEncrypted = z;
    }

    public /* synthetic */ BackupExportResult(int i, int i2, int i3, int i4, boolean z, int i5, DefaultConstructorMarker defaultConstructorMarker) {
        this(i, i2, i3, i4, (i5 & 16) != 0 ? false : z);
    }

    public final int getPreferenceFileCount() {
        return this.preferenceFileCount;
    }

    public final int getVodSourceCount() {
        return this.vodSourceCount;
    }

    public final int getBackedUpFileCount() {
        return this.backedUpFileCount;
    }

    public final int getSkippedFileCount() {
        return this.skippedFileCount;
    }

    public final boolean isEncrypted() {
        return this.isEncrypted;
    }
}
