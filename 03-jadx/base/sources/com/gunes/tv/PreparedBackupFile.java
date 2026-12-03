package com.gunes.tv;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import java.io.File;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/PreparedBackupFile;", "", TypedValues.Custom.S_REFERENCE, "Lcom/gunes/tv/BackupFileRef;", "file", "Ljava/io/File;", "<init>", "(Lcom/gunes/tv/BackupFileRef;Ljava/io/File;)V", "getReference", "()Lcom/gunes/tv/BackupFileRef;", "getFile", "()Ljava/io/File;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class PreparedBackupFile {
    private final File file;
    private final BackupFileRef reference;

    public static /* synthetic */ PreparedBackupFile copy$default(PreparedBackupFile preparedBackupFile, BackupFileRef backupFileRef, File file, int i, Object obj) {
        if ((i & 1) != 0) {
            backupFileRef = preparedBackupFile.reference;
        }
        if ((i & 2) != 0) {
            file = preparedBackupFile.file;
        }
        return preparedBackupFile.copy(backupFileRef, file);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final BackupFileRef getReference() {
        return this.reference;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final File getFile() {
        return this.file;
    }

    public final PreparedBackupFile copy(BackupFileRef reference, File file) {
        Intrinsics.checkNotNullParameter(reference, "reference");
        Intrinsics.checkNotNullParameter(file, "file");
        return new PreparedBackupFile(reference, file);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof PreparedBackupFile)) {
            return false;
        }
        PreparedBackupFile preparedBackupFile = (PreparedBackupFile) other;
        return Intrinsics.areEqual(this.reference, preparedBackupFile.reference) && Intrinsics.areEqual(this.file, preparedBackupFile.file);
    }

    public int hashCode() {
        return (this.reference.hashCode() * 31) + this.file.hashCode();
    }

    public String toString() {
        return "PreparedBackupFile(reference=" + this.reference + ", file=" + this.file + ")";
    }

    public PreparedBackupFile(BackupFileRef reference, File file) {
        Intrinsics.checkNotNullParameter(reference, "reference");
        Intrinsics.checkNotNullParameter(file, "file");
        this.reference = reference;
        this.file = file;
    }

    public final BackupFileRef getReference() {
        return this.reference;
    }

    public final File getFile() {
        return this.file;
    }
}
