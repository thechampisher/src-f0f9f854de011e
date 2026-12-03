package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: KoolResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u000e\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00062\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/ResolverConfig;", "", "resolverApi", "", "resolverUA", "requiresSignature", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Z)V", "getResolverApi", "()Ljava/lang/String;", "getResolverUA", "getRequiresSignature", "()Z", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class ResolverConfig {
    private final boolean requiresSignature;
    private final String resolverApi;
    private final String resolverUA;

    public static /* synthetic */ ResolverConfig copy$default(ResolverConfig resolverConfig, String str, String str2, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            str = resolverConfig.resolverApi;
        }
        if ((i & 2) != 0) {
            str2 = resolverConfig.resolverUA;
        }
        if ((i & 4) != 0) {
            z = resolverConfig.requiresSignature;
        }
        return resolverConfig.copy(str, str2, z);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getResolverApi() {
        return this.resolverApi;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getResolverUA() {
        return this.resolverUA;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getRequiresSignature() {
        return this.requiresSignature;
    }

    public final ResolverConfig copy(String resolverApi, String resolverUA, boolean requiresSignature) {
        Intrinsics.checkNotNullParameter(resolverApi, "resolverApi");
        Intrinsics.checkNotNullParameter(resolverUA, "resolverUA");
        return new ResolverConfig(resolverApi, resolverUA, requiresSignature);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ResolverConfig)) {
            return false;
        }
        ResolverConfig resolverConfig = (ResolverConfig) other;
        return Intrinsics.areEqual(this.resolverApi, resolverConfig.resolverApi) && Intrinsics.areEqual(this.resolverUA, resolverConfig.resolverUA) && this.requiresSignature == resolverConfig.requiresSignature;
    }

    public int hashCode() {
        return (((this.resolverApi.hashCode() * 31) + this.resolverUA.hashCode()) * 31) + Boolean.hashCode(this.requiresSignature);
    }

    public String toString() {
        return "ResolverConfig(resolverApi=" + this.resolverApi + ", resolverUA=" + this.resolverUA + ", requiresSignature=" + this.requiresSignature + ")";
    }

    public ResolverConfig(String resolverApi, String resolverUA, boolean z) {
        Intrinsics.checkNotNullParameter(resolverApi, "resolverApi");
        Intrinsics.checkNotNullParameter(resolverUA, "resolverUA");
        this.resolverApi = resolverApi;
        this.resolverUA = resolverUA;
        this.requiresSignature = z;
    }

    public final String getResolverApi() {
        return this.resolverApi;
    }

    public final String getResolverUA() {
        return this.resolverUA;
    }

    public final boolean getRequiresSignature() {
        return this.requiresSignature;
    }
}
