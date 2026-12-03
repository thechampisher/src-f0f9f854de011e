package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0019\b\u0082\b\u0018\u00002\u00020\u0001BK\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00070\t\u0012\b\b\u0002\u0010\n\u001a\u00020\u000b\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0007¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0007HÆ\u0003J\u000f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00070\tHÆ\u0003J\t\u0010\u001d\u001a\u00020\u000bHÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0007HÆ\u0003JM\u0010\u001f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00070\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0007HÆ\u0001J\u0013\u0010 \u001a\u00020\u000b2\b\u0010!\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\"\u001a\u00020\u0003HÖ\u0001J\t\u0010#\u001a\u00020\u0007HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0017\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00070\t¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u0017R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0014¨\u0006$"}, d2 = {"Lcom/gunes/tv/BackupMetadata;", "", "formatVersion", "", "createdAtEpochMs", "", "appVersionName", "", "includedSections", "", "isPasswordProtected", "", "checksumSha256", "<init>", "(IJLjava/lang/String;Ljava/util/List;ZLjava/lang/String;)V", "getFormatVersion", "()I", "getCreatedAtEpochMs", "()J", "getAppVersionName", "()Ljava/lang/String;", "getIncludedSections", "()Ljava/util/List;", "()Z", "getChecksumSha256", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class BackupMetadata {
    private final String appVersionName;
    private final String checksumSha256;
    private final long createdAtEpochMs;
    private final int formatVersion;
    private final List<String> includedSections;
    private final boolean isPasswordProtected;

    public BackupMetadata() {
        this(0, 0L, null, null, false, null, 63, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ BackupMetadata copy$default(BackupMetadata backupMetadata, int i, long j, String str, List list, boolean z, String str2, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = backupMetadata.formatVersion;
        }
        if ((i2 & 2) != 0) {
            j = backupMetadata.createdAtEpochMs;
        }
        if ((i2 & 4) != 0) {
            str = backupMetadata.appVersionName;
        }
        if ((i2 & 8) != 0) {
            list = backupMetadata.includedSections;
        }
        if ((i2 & 16) != 0) {
            z = backupMetadata.isPasswordProtected;
        }
        if ((i2 & 32) != 0) {
            str2 = backupMetadata.checksumSha256;
        }
        return backupMetadata.copy(i, j, str, list, z, str2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getFormatVersion() {
        return this.formatVersion;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getCreatedAtEpochMs() {
        return this.createdAtEpochMs;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getAppVersionName() {
        return this.appVersionName;
    }

    public final List<String> component4() {
        return this.includedSections;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final boolean getIsPasswordProtected() {
        return this.isPasswordProtected;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getChecksumSha256() {
        return this.checksumSha256;
    }

    public final BackupMetadata copy(int formatVersion, long createdAtEpochMs, String appVersionName, List<String> includedSections, boolean isPasswordProtected, String checksumSha256) {
        Intrinsics.checkNotNullParameter(appVersionName, "appVersionName");
        Intrinsics.checkNotNullParameter(includedSections, "includedSections");
        return new BackupMetadata(formatVersion, createdAtEpochMs, appVersionName, includedSections, isPasswordProtected, checksumSha256);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BackupMetadata)) {
            return false;
        }
        BackupMetadata backupMetadata = (BackupMetadata) other;
        return this.formatVersion == backupMetadata.formatVersion && this.createdAtEpochMs == backupMetadata.createdAtEpochMs && Intrinsics.areEqual(this.appVersionName, backupMetadata.appVersionName) && Intrinsics.areEqual(this.includedSections, backupMetadata.includedSections) && this.isPasswordProtected == backupMetadata.isPasswordProtected && Intrinsics.areEqual(this.checksumSha256, backupMetadata.checksumSha256);
    }

    public int hashCode() {
        int iHashCode = ((((((((Integer.hashCode(this.formatVersion) * 31) + Long.hashCode(this.createdAtEpochMs)) * 31) + this.appVersionName.hashCode()) * 31) + this.includedSections.hashCode()) * 31) + Boolean.hashCode(this.isPasswordProtected)) * 31;
        String str = this.checksumSha256;
        return iHashCode + (str == null ? 0 : str.hashCode());
    }

    public String toString() {
        return "BackupMetadata(formatVersion=" + this.formatVersion + ", createdAtEpochMs=" + this.createdAtEpochMs + ", appVersionName=" + this.appVersionName + ", includedSections=" + this.includedSections + ", isPasswordProtected=" + this.isPasswordProtected + ", checksumSha256=" + this.checksumSha256 + ")";
    }

    public BackupMetadata(int i, long j, String appVersionName, List<String> includedSections, boolean z, String str) {
        Intrinsics.checkNotNullParameter(appVersionName, "appVersionName");
        Intrinsics.checkNotNullParameter(includedSections, "includedSections");
        this.formatVersion = i;
        this.createdAtEpochMs = j;
        this.appVersionName = appVersionName;
        this.includedSections = includedSections;
        this.isPasswordProtected = z;
        this.checksumSha256 = str;
    }

    public final int getFormatVersion() {
        return this.formatVersion;
    }

    public final long getCreatedAtEpochMs() {
        return this.createdAtEpochMs;
    }

    public /* synthetic */ BackupMetadata(int i, long j, String str, List list, boolean z, String str2, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this((i2 & 1) != 0 ? 3 : i, (i2 & 2) != 0 ? 0L : j, (i2 & 4) != 0 ? "" : str, (i2 & 8) != 0 ? CollectionsKt.emptyList() : list, (i2 & 16) != 0 ? false : z, (i2 & 32) != 0 ? null : str2);
    }

    public final String getAppVersionName() {
        return this.appVersionName;
    }

    public final List<String> getIncludedSections() {
        return this.includedSections;
    }

    public final boolean isPasswordProtected() {
        return this.isPasswordProtected;
    }

    public final String getChecksumSha256() {
        return this.checksumSha256;
    }
}
