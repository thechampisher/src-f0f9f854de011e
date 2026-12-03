package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: WifiTransferManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0012\b\u0087\b\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0014\u001a\u00020\bHÆ\u0003J1\u0010\u0015\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0016\u001a\u00020\b2\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0006HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\u0010¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/DiscoveredDevice;", "", "name", "", "ipAddress", "port", "", "isLocal", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;IZ)V", "getName", "()Ljava/lang/String;", "getIpAddress", "getPort", "()I", "()Z", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class DiscoveredDevice {
    public static final int $stable = 0;
    private final String ipAddress;
    private final boolean isLocal;
    private final String name;
    private final int port;

    public static /* synthetic */ DiscoveredDevice copy$default(DiscoveredDevice discoveredDevice, String str, String str2, int i, boolean z, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            str = discoveredDevice.name;
        }
        if ((i2 & 2) != 0) {
            str2 = discoveredDevice.ipAddress;
        }
        if ((i2 & 4) != 0) {
            i = discoveredDevice.port;
        }
        if ((i2 & 8) != 0) {
            z = discoveredDevice.isLocal;
        }
        return discoveredDevice.copy(str, str2, i, z);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getIpAddress() {
        return this.ipAddress;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getPort() {
        return this.port;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final boolean getIsLocal() {
        return this.isLocal;
    }

    public final DiscoveredDevice copy(String name, String ipAddress, int port, boolean isLocal) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(ipAddress, "ipAddress");
        return new DiscoveredDevice(name, ipAddress, port, isLocal);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof DiscoveredDevice)) {
            return false;
        }
        DiscoveredDevice discoveredDevice = (DiscoveredDevice) other;
        return Intrinsics.areEqual(this.name, discoveredDevice.name) && Intrinsics.areEqual(this.ipAddress, discoveredDevice.ipAddress) && this.port == discoveredDevice.port && this.isLocal == discoveredDevice.isLocal;
    }

    public int hashCode() {
        return (((((this.name.hashCode() * 31) + this.ipAddress.hashCode()) * 31) + Integer.hashCode(this.port)) * 31) + Boolean.hashCode(this.isLocal);
    }

    public String toString() {
        return "DiscoveredDevice(name=" + this.name + ", ipAddress=" + this.ipAddress + ", port=" + this.port + ", isLocal=" + this.isLocal + ")";
    }

    public DiscoveredDevice(String name, String ipAddress, int i, boolean z) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(ipAddress, "ipAddress");
        this.name = name;
        this.ipAddress = ipAddress;
        this.port = i;
        this.isLocal = z;
    }

    public /* synthetic */ DiscoveredDevice(String str, String str2, int i, boolean z, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, i, (i2 & 8) != 0 ? true : z);
    }

    public final String getName() {
        return this.name;
    }

    public final String getIpAddress() {
        return this.ipAddress;
    }

    public final int getPort() {
        return this.port;
    }

    public final boolean isLocal() {
        return this.isLocal;
    }
}
