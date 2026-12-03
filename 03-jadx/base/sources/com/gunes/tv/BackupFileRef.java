package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/BackupFileRef;", "", "originalLocation", "", "archivePath", "preferredFileName", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getOriginalLocation", "()Ljava/lang/String;", "getArchivePath", "getPreferredFileName", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class BackupFileRef {
    private final String archivePath;
    private final String originalLocation;
    private final String preferredFileName;

    public static /* synthetic */ BackupFileRef copy$default(BackupFileRef backupFileRef, String str, String str2, String str3, int i, Object obj) {
        if ((i & 1) != 0) {
            str = backupFileRef.originalLocation;
        }
        if ((i & 2) != 0) {
            str2 = backupFileRef.archivePath;
        }
        if ((i & 4) != 0) {
            str3 = backupFileRef.preferredFileName;
        }
        return backupFileRef.copy(str, str2, str3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getOriginalLocation() {
        return this.originalLocation;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getArchivePath() {
        return this.archivePath;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getPreferredFileName() {
        return this.preferredFileName;
    }

    public final BackupFileRef copy(String originalLocation, String archivePath, String preferredFileName) {
        Intrinsics.checkNotNullParameter(originalLocation, "originalLocation");
        Intrinsics.checkNotNullParameter(archivePath, "archivePath");
        Intrinsics.checkNotNullParameter(preferredFileName, "preferredFileName");
        return new BackupFileRef(originalLocation, archivePath, preferredFileName);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BackupFileRef)) {
            return false;
        }
        BackupFileRef backupFileRef = (BackupFileRef) other;
        return Intrinsics.areEqual(this.originalLocation, backupFileRef.originalLocation) && Intrinsics.areEqual(this.archivePath, backupFileRef.archivePath) && Intrinsics.areEqual(this.preferredFileName, backupFileRef.preferredFileName);
    }

    public int hashCode() {
        return (((this.originalLocation.hashCode() * 31) + this.archivePath.hashCode()) * 31) + this.preferredFileName.hashCode();
    }

    public String toString() {
        return "BackupFileRef(originalLocation=" + this.originalLocation + ", archivePath=" + this.archivePath + ", preferredFileName=" + this.preferredFileName + ")";
    }

    public BackupFileRef(String originalLocation, String archivePath, String preferredFileName) {
        Intrinsics.checkNotNullParameter(originalLocation, "originalLocation");
        Intrinsics.checkNotNullParameter(archivePath, "archivePath");
        Intrinsics.checkNotNullParameter(preferredFileName, "preferredFileName");
        this.originalLocation = originalLocation;
        this.archivePath = archivePath;
        this.preferredFileName = preferredFileName;
    }

    public final String getOriginalLocation() {
        return this.originalLocation;
    }

    public final String getArchivePath() {
        return this.archivePath;
    }

    public final String getPreferredFileName() {
        return this.preferredFileName;
    }
}
