package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0007HÆ\u0003J1\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/BackupImportResult;", "", "preferenceFileCount", "", "vodSourceCount", "restoredFileCount", "restoreMode", "Lcom/gunes/tv/RestoreMode;", "<init>", "(IIILcom/gunes/tv/RestoreMode;)V", "getPreferenceFileCount", "()I", "getVodSourceCount", "getRestoredFileCount", "getRestoreMode", "()Lcom/gunes/tv/RestoreMode;", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class BackupImportResult {
    public static final int $stable = 0;
    private final int preferenceFileCount;
    private final RestoreMode restoreMode;
    private final int restoredFileCount;
    private final int vodSourceCount;

    public static /* synthetic */ BackupImportResult copy$default(BackupImportResult backupImportResult, int i, int i2, int i3, RestoreMode restoreMode, int i4, Object obj) {
        if ((i4 & 1) != 0) {
            i = backupImportResult.preferenceFileCount;
        }
        if ((i4 & 2) != 0) {
            i2 = backupImportResult.vodSourceCount;
        }
        if ((i4 & 4) != 0) {
            i3 = backupImportResult.restoredFileCount;
        }
        if ((i4 & 8) != 0) {
            restoreMode = backupImportResult.restoreMode;
        }
        return backupImportResult.copy(i, i2, i3, restoreMode);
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
    public final int getRestoredFileCount() {
        return this.restoredFileCount;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final RestoreMode getRestoreMode() {
        return this.restoreMode;
    }

    public final BackupImportResult copy(int preferenceFileCount, int vodSourceCount, int restoredFileCount, RestoreMode restoreMode) {
        Intrinsics.checkNotNullParameter(restoreMode, "restoreMode");
        return new BackupImportResult(preferenceFileCount, vodSourceCount, restoredFileCount, restoreMode);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BackupImportResult)) {
            return false;
        }
        BackupImportResult backupImportResult = (BackupImportResult) other;
        return this.preferenceFileCount == backupImportResult.preferenceFileCount && this.vodSourceCount == backupImportResult.vodSourceCount && this.restoredFileCount == backupImportResult.restoredFileCount && this.restoreMode == backupImportResult.restoreMode;
    }

    public int hashCode() {
        return (((((Integer.hashCode(this.preferenceFileCount) * 31) + Integer.hashCode(this.vodSourceCount)) * 31) + Integer.hashCode(this.restoredFileCount)) * 31) + this.restoreMode.hashCode();
    }

    public String toString() {
        return "BackupImportResult(preferenceFileCount=" + this.preferenceFileCount + ", vodSourceCount=" + this.vodSourceCount + ", restoredFileCount=" + this.restoredFileCount + ", restoreMode=" + this.restoreMode + ")";
    }

    public BackupImportResult(int i, int i2, int i3, RestoreMode restoreMode) {
        Intrinsics.checkNotNullParameter(restoreMode, "restoreMode");
        this.preferenceFileCount = i;
        this.vodSourceCount = i2;
        this.restoredFileCount = i3;
        this.restoreMode = restoreMode;
    }

    public final int getPreferenceFileCount() {
        return this.preferenceFileCount;
    }

    public final int getVodSourceCount() {
        return this.vodSourceCount;
    }

    public final int getRestoredFileCount() {
        return this.restoredFileCount;
    }

    public /* synthetic */ BackupImportResult(int i, int i2, int i3, RestoreMode restoreMode, int i4, DefaultConstructorMarker defaultConstructorMarker) {
        this(i, i2, i3, (i4 & 8) != 0 ? RestoreMode.OVERWRITE : restoreMode);
    }

    public final RestoreMode getRestoreMode() {
        return this.restoreMode;
    }
}
