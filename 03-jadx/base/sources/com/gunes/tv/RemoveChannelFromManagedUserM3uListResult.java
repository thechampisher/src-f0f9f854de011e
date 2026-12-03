package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserM3uListManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0013\b\u0081\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0015\u001a\u00020\bHÆ\u0003J1\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00032\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\bHÖ\u0001J\t\u0010\u001a\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/RemoveChannelFromManagedUserM3uListResult;", "", "removed", "", "listName", "", "providerId", "remainingCount", "", "<init>", "(ZLjava/lang/String;Ljava/lang/String;I)V", "getRemoved", "()Z", "getListName", "()Ljava/lang/String;", "getProviderId", "getRemainingCount", "()I", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class RemoveChannelFromManagedUserM3uListResult {
    public static final int $stable = 0;
    private final String listName;
    private final String providerId;
    private final int remainingCount;
    private final boolean removed;

    public static /* synthetic */ RemoveChannelFromManagedUserM3uListResult copy$default(RemoveChannelFromManagedUserM3uListResult removeChannelFromManagedUserM3uListResult, boolean z, String str, String str2, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            z = removeChannelFromManagedUserM3uListResult.removed;
        }
        if ((i2 & 2) != 0) {
            str = removeChannelFromManagedUserM3uListResult.listName;
        }
        if ((i2 & 4) != 0) {
            str2 = removeChannelFromManagedUserM3uListResult.providerId;
        }
        if ((i2 & 8) != 0) {
            i = removeChannelFromManagedUserM3uListResult.remainingCount;
        }
        return removeChannelFromManagedUserM3uListResult.copy(z, str, str2, i);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getRemoved() {
        return this.removed;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getListName() {
        return this.listName;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getProviderId() {
        return this.providerId;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final int getRemainingCount() {
        return this.remainingCount;
    }

    public final RemoveChannelFromManagedUserM3uListResult copy(boolean removed, String listName, String providerId, int remainingCount) {
        Intrinsics.checkNotNullParameter(listName, "listName");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        return new RemoveChannelFromManagedUserM3uListResult(removed, listName, providerId, remainingCount);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof RemoveChannelFromManagedUserM3uListResult)) {
            return false;
        }
        RemoveChannelFromManagedUserM3uListResult removeChannelFromManagedUserM3uListResult = (RemoveChannelFromManagedUserM3uListResult) other;
        return this.removed == removeChannelFromManagedUserM3uListResult.removed && Intrinsics.areEqual(this.listName, removeChannelFromManagedUserM3uListResult.listName) && Intrinsics.areEqual(this.providerId, removeChannelFromManagedUserM3uListResult.providerId) && this.remainingCount == removeChannelFromManagedUserM3uListResult.remainingCount;
    }

    public int hashCode() {
        return (((((Boolean.hashCode(this.removed) * 31) + this.listName.hashCode()) * 31) + this.providerId.hashCode()) * 31) + Integer.hashCode(this.remainingCount);
    }

    public String toString() {
        return "RemoveChannelFromManagedUserM3uListResult(removed=" + this.removed + ", listName=" + this.listName + ", providerId=" + this.providerId + ", remainingCount=" + this.remainingCount + ")";
    }

    public RemoveChannelFromManagedUserM3uListResult(boolean z, String listName, String providerId, int i) {
        Intrinsics.checkNotNullParameter(listName, "listName");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        this.removed = z;
        this.listName = listName;
        this.providerId = providerId;
        this.remainingCount = i;
    }

    public final boolean getRemoved() {
        return this.removed;
    }

    public final String getListName() {
        return this.listName;
    }

    public final String getProviderId() {
        return this.providerId;
    }

    public final int getRemainingCount() {
        return this.remainingCount;
    }
}
