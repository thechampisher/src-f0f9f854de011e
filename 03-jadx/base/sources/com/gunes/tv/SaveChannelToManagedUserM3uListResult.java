package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserM3uListManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0011\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0006HÆ\u0003J1\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00032\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000e¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/SaveChannelToManagedUserM3uListResult;", "", "inserted", "", "providerCreated", "listName", "", "providerId", "<init>", "(ZZLjava/lang/String;Ljava/lang/String;)V", "getInserted", "()Z", "getProviderCreated", "getListName", "()Ljava/lang/String;", "getProviderId", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class SaveChannelToManagedUserM3uListResult {
    public static final int $stable = 0;
    private final boolean inserted;
    private final String listName;
    private final boolean providerCreated;
    private final String providerId;

    public static /* synthetic */ SaveChannelToManagedUserM3uListResult copy$default(SaveChannelToManagedUserM3uListResult saveChannelToManagedUserM3uListResult, boolean z, boolean z2, String str, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            z = saveChannelToManagedUserM3uListResult.inserted;
        }
        if ((i & 2) != 0) {
            z2 = saveChannelToManagedUserM3uListResult.providerCreated;
        }
        if ((i & 4) != 0) {
            str = saveChannelToManagedUserM3uListResult.listName;
        }
        if ((i & 8) != 0) {
            str2 = saveChannelToManagedUserM3uListResult.providerId;
        }
        return saveChannelToManagedUserM3uListResult.copy(z, z2, str, str2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getInserted() {
        return this.inserted;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getProviderCreated() {
        return this.providerCreated;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getListName() {
        return this.listName;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getProviderId() {
        return this.providerId;
    }

    public final SaveChannelToManagedUserM3uListResult copy(boolean inserted, boolean providerCreated, String listName, String providerId) {
        Intrinsics.checkNotNullParameter(listName, "listName");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        return new SaveChannelToManagedUserM3uListResult(inserted, providerCreated, listName, providerId);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof SaveChannelToManagedUserM3uListResult)) {
            return false;
        }
        SaveChannelToManagedUserM3uListResult saveChannelToManagedUserM3uListResult = (SaveChannelToManagedUserM3uListResult) other;
        return this.inserted == saveChannelToManagedUserM3uListResult.inserted && this.providerCreated == saveChannelToManagedUserM3uListResult.providerCreated && Intrinsics.areEqual(this.listName, saveChannelToManagedUserM3uListResult.listName) && Intrinsics.areEqual(this.providerId, saveChannelToManagedUserM3uListResult.providerId);
    }

    public int hashCode() {
        return (((((Boolean.hashCode(this.inserted) * 31) + Boolean.hashCode(this.providerCreated)) * 31) + this.listName.hashCode()) * 31) + this.providerId.hashCode();
    }

    public String toString() {
        return "SaveChannelToManagedUserM3uListResult(inserted=" + this.inserted + ", providerCreated=" + this.providerCreated + ", listName=" + this.listName + ", providerId=" + this.providerId + ")";
    }

    public SaveChannelToManagedUserM3uListResult(boolean z, boolean z2, String listName, String providerId) {
        Intrinsics.checkNotNullParameter(listName, "listName");
        Intrinsics.checkNotNullParameter(providerId, "providerId");
        this.inserted = z;
        this.providerCreated = z2;
        this.listName = listName;
        this.providerId = providerId;
    }

    public final boolean getInserted() {
        return this.inserted;
    }

    public final boolean getProviderCreated() {
        return this.providerCreated;
    }

    public final String getListName() {
        return this.listName;
    }

    public final String getProviderId() {
        return this.providerId;
    }
}
