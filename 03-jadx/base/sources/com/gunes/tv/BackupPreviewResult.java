package com.gunes.tv;

import java.util.Set;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0011\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B/\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\n¢\u0006\u0004\b\u000b\u0010\fJ\u000f\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0016\u001a\u00020\bHÆ\u0003J\t\u0010\u0017\u001a\u00020\nHÆ\u0003J7\u0010\u0018\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\nHÆ\u0001J\u0013\u0010\u0019\u001a\u00020\n2\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\bHÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\u0013¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/BackupPreviewResult;", "", "availableSections", "", "Lcom/gunes/tv/BackupSection;", "createdAtEpochMs", "", "appVersionName", "", "isPasswordProtected", "", "<init>", "(Ljava/util/Set;JLjava/lang/String;Z)V", "getAvailableSections", "()Ljava/util/Set;", "getCreatedAtEpochMs", "()J", "getAppVersionName", "()Ljava/lang/String;", "()Z", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class BackupPreviewResult {
    public static final int $stable = 8;
    private final String appVersionName;
    private final Set<BackupSection> availableSections;
    private final long createdAtEpochMs;
    private final boolean isPasswordProtected;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ BackupPreviewResult copy$default(BackupPreviewResult backupPreviewResult, Set set, long j, String str, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            set = backupPreviewResult.availableSections;
        }
        if ((i & 2) != 0) {
            j = backupPreviewResult.createdAtEpochMs;
        }
        if ((i & 4) != 0) {
            str = backupPreviewResult.appVersionName;
        }
        if ((i & 8) != 0) {
            z = backupPreviewResult.isPasswordProtected;
        }
        return backupPreviewResult.copy(set, j, str, z);
    }

    public final Set<BackupSection> component1() {
        return this.availableSections;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getCreatedAtEpochMs() {
        return this.createdAtEpochMs;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getAppVersionName() {
        return this.appVersionName;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final boolean getIsPasswordProtected() {
        return this.isPasswordProtected;
    }

    public final BackupPreviewResult copy(Set<? extends BackupSection> availableSections, long createdAtEpochMs, String appVersionName, boolean isPasswordProtected) {
        Intrinsics.checkNotNullParameter(availableSections, "availableSections");
        Intrinsics.checkNotNullParameter(appVersionName, "appVersionName");
        return new BackupPreviewResult(availableSections, createdAtEpochMs, appVersionName, isPasswordProtected);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BackupPreviewResult)) {
            return false;
        }
        BackupPreviewResult backupPreviewResult = (BackupPreviewResult) other;
        return Intrinsics.areEqual(this.availableSections, backupPreviewResult.availableSections) && this.createdAtEpochMs == backupPreviewResult.createdAtEpochMs && Intrinsics.areEqual(this.appVersionName, backupPreviewResult.appVersionName) && this.isPasswordProtected == backupPreviewResult.isPasswordProtected;
    }

    public int hashCode() {
        return (((((this.availableSections.hashCode() * 31) + Long.hashCode(this.createdAtEpochMs)) * 31) + this.appVersionName.hashCode()) * 31) + Boolean.hashCode(this.isPasswordProtected);
    }

    public String toString() {
        return "BackupPreviewResult(availableSections=" + this.availableSections + ", createdAtEpochMs=" + this.createdAtEpochMs + ", appVersionName=" + this.appVersionName + ", isPasswordProtected=" + this.isPasswordProtected + ")";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public BackupPreviewResult(Set<? extends BackupSection> availableSections, long j, String appVersionName, boolean z) {
        Intrinsics.checkNotNullParameter(availableSections, "availableSections");
        Intrinsics.checkNotNullParameter(appVersionName, "appVersionName");
        this.availableSections = availableSections;
        this.createdAtEpochMs = j;
        this.appVersionName = appVersionName;
        this.isPasswordProtected = z;
    }

    public /* synthetic */ BackupPreviewResult(Set set, long j, String str, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(set, j, str, (i & 8) != 0 ? false : z);
    }

    public final Set<BackupSection> getAvailableSections() {
        return this.availableSections;
    }

    public final long getCreatedAtEpochMs() {
        return this.createdAtEpochMs;
    }

    public final String getAppVersionName() {
        return this.appVersionName;
    }

    public final boolean isPasswordProtected() {
        return this.isPasswordProtected;
    }
}
