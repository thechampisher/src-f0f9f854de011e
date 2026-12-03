package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserM3uListManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\t\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\bHÆ\u0003J;\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/ManagedUserM3uListSummary;", "", "providerId", "", "name", "contentType", "filePath", "updatedAt", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V", "getProviderId", "()Ljava/lang/String;", "getName", "getContentType", "getFilePath", "getUpdatedAt", "()J", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class ManagedUserM3uListSummary {
    public static final int $stable = 0;
    private final String contentType;
    private final String filePath;
    private final String name;
    private final String providerId;
    private final long updatedAt;

    public static /* synthetic */ ManagedUserM3uListSummary copy$default(ManagedUserM3uListSummary managedUserM3uListSummary, String str, String str2, String str3, String str4, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            str = managedUserM3uListSummary.providerId;
        }
        if ((i & 2) != 0) {
            str2 = managedUserM3uListSummary.name;
        }
        if ((i & 4) != 0) {
            str3 = managedUserM3uListSummary.contentType;
        }
        if ((i & 8) != 0) {
            str4 = managedUserM3uListSummary.filePath;
        }
        if ((i & 16) != 0) {
            j = managedUserM3uListSummary.updatedAt;
        }
        long j2 = j;
        return managedUserM3uListSummary.copy(str, str2, str3, str4, j2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getProviderId() {
        return this.providerId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getContentType() {
        return this.contentType;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getFilePath() {
        return this.filePath;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final long getUpdatedAt() {
        return this.updatedAt;
    }

    public final ManagedUserM3uListSummary copy(String providerId, String name, String contentType, String filePath, long updatedAt) {
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        Intrinsics.checkNotNullParameter(filePath, "filePath");
        return new ManagedUserM3uListSummary(providerId, name, contentType, filePath, updatedAt);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ManagedUserM3uListSummary)) {
            return false;
        }
        ManagedUserM3uListSummary managedUserM3uListSummary = (ManagedUserM3uListSummary) other;
        return Intrinsics.areEqual(this.providerId, managedUserM3uListSummary.providerId) && Intrinsics.areEqual(this.name, managedUserM3uListSummary.name) && Intrinsics.areEqual(this.contentType, managedUserM3uListSummary.contentType) && Intrinsics.areEqual(this.filePath, managedUserM3uListSummary.filePath) && this.updatedAt == managedUserM3uListSummary.updatedAt;
    }

    public int hashCode() {
        return (((((((this.providerId.hashCode() * 31) + this.name.hashCode()) * 31) + this.contentType.hashCode()) * 31) + this.filePath.hashCode()) * 31) + Long.hashCode(this.updatedAt);
    }

    public String toString() {
        return "ManagedUserM3uListSummary(providerId=" + this.providerId + ", name=" + this.name + ", contentType=" + this.contentType + ", filePath=" + this.filePath + ", updatedAt=" + this.updatedAt + ")";
    }

    public ManagedUserM3uListSummary(String providerId, String name, String contentType, String filePath, long j) {
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        Intrinsics.checkNotNullParameter(filePath, "filePath");
        this.providerId = providerId;
        this.name = name;
        this.contentType = contentType;
        this.filePath = filePath;
        this.updatedAt = j;
    }

    public final String getProviderId() {
        return this.providerId;
    }

    public final String getName() {
        return this.name;
    }

    public final String getContentType() {
        return this.contentType;
    }

    public final String getFilePath() {
        return this.filePath;
    }

    public final long getUpdatedAt() {
        return this.updatedAt;
    }
}
