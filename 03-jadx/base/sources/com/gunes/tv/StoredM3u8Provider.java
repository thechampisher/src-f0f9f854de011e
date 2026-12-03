package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/StoredM3u8Provider;", "", "provider", "Lcom/gunes/tv/M3u8Provider;", "source", "", "<init>", "(Lcom/gunes/tv/M3u8Provider;Ljava/lang/String;)V", "getProvider", "()Lcom/gunes/tv/M3u8Provider;", "getSource", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class StoredM3u8Provider {
    private final M3u8Provider provider;
    private final String source;

    public static /* synthetic */ StoredM3u8Provider copy$default(StoredM3u8Provider storedM3u8Provider, M3u8Provider m3u8Provider, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            m3u8Provider = storedM3u8Provider.provider;
        }
        if ((i & 2) != 0) {
            str = storedM3u8Provider.source;
        }
        return storedM3u8Provider.copy(m3u8Provider, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final M3u8Provider getProvider() {
        return this.provider;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getSource() {
        return this.source;
    }

    public final StoredM3u8Provider copy(M3u8Provider provider, String source) {
        Intrinsics.checkNotNullParameter(provider, "provider");
        Intrinsics.checkNotNullParameter(source, "source");
        return new StoredM3u8Provider(provider, source);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof StoredM3u8Provider)) {
            return false;
        }
        StoredM3u8Provider storedM3u8Provider = (StoredM3u8Provider) other;
        return Intrinsics.areEqual(this.provider, storedM3u8Provider.provider) && Intrinsics.areEqual(this.source, storedM3u8Provider.source);
    }

    public int hashCode() {
        return (this.provider.hashCode() * 31) + this.source.hashCode();
    }

    public String toString() {
        return "StoredM3u8Provider(provider=" + this.provider + ", source=" + this.source + ")";
    }

    public StoredM3u8Provider(M3u8Provider provider, String source) {
        Intrinsics.checkNotNullParameter(provider, "provider");
        Intrinsics.checkNotNullParameter(source, "source");
        this.provider = provider;
        this.source = source;
    }

    public final M3u8Provider getProvider() {
        return this.provider;
    }

    public final String getSource() {
        return this.source;
    }
}
