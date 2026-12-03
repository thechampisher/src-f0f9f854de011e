package com.gunes.tv;

import java.io.File;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005HÆ\u0003J)\u0010\u0010\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005HÆ\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/OpenedBackupPackage;", "", "payload", "Lcom/gunes/tv/BackupPayload;", "extractedFiles", "", "", "Ljava/io/File;", "<init>", "(Lcom/gunes/tv/BackupPayload;Ljava/util/Map;)V", "getPayload", "()Lcom/gunes/tv/BackupPayload;", "getExtractedFiles", "()Ljava/util/Map;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class OpenedBackupPackage {
    private final Map<String, File> extractedFiles;
    private final BackupPayload payload;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ OpenedBackupPackage copy$default(OpenedBackupPackage openedBackupPackage, BackupPayload backupPayload, Map map, int i, Object obj) {
        if ((i & 1) != 0) {
            backupPayload = openedBackupPackage.payload;
        }
        if ((i & 2) != 0) {
            map = openedBackupPackage.extractedFiles;
        }
        return openedBackupPackage.copy(backupPayload, map);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final BackupPayload getPayload() {
        return this.payload;
    }

    public final Map<String, File> component2() {
        return this.extractedFiles;
    }

    public final OpenedBackupPackage copy(BackupPayload payload, Map<String, ? extends File> extractedFiles) {
        Intrinsics.checkNotNullParameter(payload, "payload");
        Intrinsics.checkNotNullParameter(extractedFiles, "extractedFiles");
        return new OpenedBackupPackage(payload, extractedFiles);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof OpenedBackupPackage)) {
            return false;
        }
        OpenedBackupPackage openedBackupPackage = (OpenedBackupPackage) other;
        return Intrinsics.areEqual(this.payload, openedBackupPackage.payload) && Intrinsics.areEqual(this.extractedFiles, openedBackupPackage.extractedFiles);
    }

    public int hashCode() {
        return (this.payload.hashCode() * 31) + this.extractedFiles.hashCode();
    }

    public String toString() {
        return "OpenedBackupPackage(payload=" + this.payload + ", extractedFiles=" + this.extractedFiles + ")";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public OpenedBackupPackage(BackupPayload payload, Map<String, ? extends File> extractedFiles) {
        Intrinsics.checkNotNullParameter(payload, "payload");
        Intrinsics.checkNotNullParameter(extractedFiles, "extractedFiles");
        this.payload = payload;
        this.extractedFiles = extractedFiles;
    }

    public final BackupPayload getPayload() {
        return this.payload;
    }

    public final Map<String, File> getExtractedFiles() {
        return this.extractedFiles;
    }
}
