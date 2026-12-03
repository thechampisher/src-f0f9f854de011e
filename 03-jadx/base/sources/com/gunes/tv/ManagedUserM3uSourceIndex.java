package com.gunes.tv;

import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UserM3uListManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001Bi\u0012\u0012\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003\u0012\u0018\u0010\u0006\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u0003\u0012\u0018\u0010\b\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u0003\u0012\u0018\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u0003¢\u0006\u0004\b\n\u0010\u000bJ\u0015\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003HÆ\u0003J\u001b\u0010\u0012\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u0003HÆ\u0003J\u001b\u0010\u0013\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u0003HÆ\u0003J\u001b\u0010\u0014\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u0003HÆ\u0003Js\u0010\u0015\u001a\u00020\u00002\u0014\b\u0002\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u00032\u001a\b\u0002\u0010\u0006\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u00032\u001a\b\u0002\u0010\b\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u00032\u001a\b\u0002\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u0003HÆ\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0004HÖ\u0001R\u001d\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR#\u0010\u0006\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR#\u0010\b\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\rR#\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u00070\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\r¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/ManagedUserM3uSourceIndex;", "", "byId", "", "", "Lcom/gunes/tv/Channel;", "byTvgId", "", "byUrl", "byNormalizedName", "<init>", "(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V", "getById", "()Ljava/util/Map;", "getByTvgId", "getByUrl", "getByNormalizedName", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class ManagedUserM3uSourceIndex {
    private final Map<String, Channel> byId;
    private final Map<String, List<Channel>> byNormalizedName;
    private final Map<String, List<Channel>> byTvgId;
    private final Map<String, List<Channel>> byUrl;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ManagedUserM3uSourceIndex copy$default(ManagedUserM3uSourceIndex managedUserM3uSourceIndex, Map map, Map map2, Map map3, Map map4, int i, Object obj) {
        if ((i & 1) != 0) {
            map = managedUserM3uSourceIndex.byId;
        }
        if ((i & 2) != 0) {
            map2 = managedUserM3uSourceIndex.byTvgId;
        }
        if ((i & 4) != 0) {
            map3 = managedUserM3uSourceIndex.byUrl;
        }
        if ((i & 8) != 0) {
            map4 = managedUserM3uSourceIndex.byNormalizedName;
        }
        return managedUserM3uSourceIndex.copy(map, map2, map3, map4);
    }

    public final Map<String, Channel> component1() {
        return this.byId;
    }

    public final Map<String, List<Channel>> component2() {
        return this.byTvgId;
    }

    public final Map<String, List<Channel>> component3() {
        return this.byUrl;
    }

    public final Map<String, List<Channel>> component4() {
        return this.byNormalizedName;
    }

    public final ManagedUserM3uSourceIndex copy(Map<String, Channel> byId, Map<String, ? extends List<Channel>> byTvgId, Map<String, ? extends List<Channel>> byUrl, Map<String, ? extends List<Channel>> byNormalizedName) {
        Intrinsics.checkNotNullParameter(byId, "byId");
        Intrinsics.checkNotNullParameter(byTvgId, "byTvgId");
        Intrinsics.checkNotNullParameter(byUrl, "byUrl");
        Intrinsics.checkNotNullParameter(byNormalizedName, "byNormalizedName");
        return new ManagedUserM3uSourceIndex(byId, byTvgId, byUrl, byNormalizedName);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ManagedUserM3uSourceIndex)) {
            return false;
        }
        ManagedUserM3uSourceIndex managedUserM3uSourceIndex = (ManagedUserM3uSourceIndex) other;
        return Intrinsics.areEqual(this.byId, managedUserM3uSourceIndex.byId) && Intrinsics.areEqual(this.byTvgId, managedUserM3uSourceIndex.byTvgId) && Intrinsics.areEqual(this.byUrl, managedUserM3uSourceIndex.byUrl) && Intrinsics.areEqual(this.byNormalizedName, managedUserM3uSourceIndex.byNormalizedName);
    }

    public int hashCode() {
        return (((((this.byId.hashCode() * 31) + this.byTvgId.hashCode()) * 31) + this.byUrl.hashCode()) * 31) + this.byNormalizedName.hashCode();
    }

    public String toString() {
        return "ManagedUserM3uSourceIndex(byId=" + this.byId + ", byTvgId=" + this.byTvgId + ", byUrl=" + this.byUrl + ", byNormalizedName=" + this.byNormalizedName + ")";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ManagedUserM3uSourceIndex(Map<String, Channel> byId, Map<String, ? extends List<Channel>> byTvgId, Map<String, ? extends List<Channel>> byUrl, Map<String, ? extends List<Channel>> byNormalizedName) {
        Intrinsics.checkNotNullParameter(byId, "byId");
        Intrinsics.checkNotNullParameter(byTvgId, "byTvgId");
        Intrinsics.checkNotNullParameter(byUrl, "byUrl");
        Intrinsics.checkNotNullParameter(byNormalizedName, "byNormalizedName");
        this.byId = byId;
        this.byTvgId = byTvgId;
        this.byUrl = byUrl;
        this.byNormalizedName = byNormalizedName;
    }

    public final Map<String, Channel> getById() {
        return this.byId;
    }

    public final Map<String, List<Channel>> getByTvgId() {
        return this.byTvgId;
    }

    public final Map<String, List<Channel>> getByUrl() {
        return this.byUrl;
    }

    public final Map<String, List<Channel>> getByNormalizedName() {
        return this.byNormalizedName;
    }
}
