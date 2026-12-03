package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/BackupFileCandidate;", "", "originalLocation", "", "displayName", "fallbackExtension", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getOriginalLocation", "()Ljava/lang/String;", "getDisplayName", "getFallbackExtension", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class BackupFileCandidate {
    private final String displayName;
    private final String fallbackExtension;
    private final String originalLocation;

    public static /* synthetic */ BackupFileCandidate copy$default(BackupFileCandidate backupFileCandidate, String str, String str2, String str3, int i, Object obj) {
        if ((i & 1) != 0) {
            str = backupFileCandidate.originalLocation;
        }
        if ((i & 2) != 0) {
            str2 = backupFileCandidate.displayName;
        }
        if ((i & 4) != 0) {
            str3 = backupFileCandidate.fallbackExtension;
        }
        return backupFileCandidate.copy(str, str2, str3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getOriginalLocation() {
        return this.originalLocation;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getDisplayName() {
        return this.displayName;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getFallbackExtension() {
        return this.fallbackExtension;
    }

    public final BackupFileCandidate copy(String originalLocation, String displayName, String fallbackExtension) {
        Intrinsics.checkNotNullParameter(originalLocation, "originalLocation");
        Intrinsics.checkNotNullParameter(displayName, "displayName");
        Intrinsics.checkNotNullParameter(fallbackExtension, "fallbackExtension");
        return new BackupFileCandidate(originalLocation, displayName, fallbackExtension);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BackupFileCandidate)) {
            return false;
        }
        BackupFileCandidate backupFileCandidate = (BackupFileCandidate) other;
        return Intrinsics.areEqual(this.originalLocation, backupFileCandidate.originalLocation) && Intrinsics.areEqual(this.displayName, backupFileCandidate.displayName) && Intrinsics.areEqual(this.fallbackExtension, backupFileCandidate.fallbackExtension);
    }

    public int hashCode() {
        return (((this.originalLocation.hashCode() * 31) + this.displayName.hashCode()) * 31) + this.fallbackExtension.hashCode();
    }

    public String toString() {
        return "BackupFileCandidate(originalLocation=" + this.originalLocation + ", displayName=" + this.displayName + ", fallbackExtension=" + this.fallbackExtension + ")";
    }

    public BackupFileCandidate(String originalLocation, String displayName, String fallbackExtension) {
        Intrinsics.checkNotNullParameter(originalLocation, "originalLocation");
        Intrinsics.checkNotNullParameter(displayName, "displayName");
        Intrinsics.checkNotNullParameter(fallbackExtension, "fallbackExtension");
        this.originalLocation = originalLocation;
        this.displayName = displayName;
        this.fallbackExtension = fallbackExtension;
    }

    public final String getOriginalLocation() {
        return this.originalLocation;
    }

    public final String getDisplayName() {
        return this.displayName;
    }

    public final String getFallbackExtension() {
        return this.fallbackExtension;
    }
}
