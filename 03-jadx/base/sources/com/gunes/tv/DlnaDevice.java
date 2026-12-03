package com.gunes.tv;

import com.google.firebase.analytics.FirebaseAnalytics;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DlnaController.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J;\u0010\u0015\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000bR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000b¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/DlnaDevice;", "", "friendlyName", "", FirebaseAnalytics.Param.LOCATION, "usn", "avTransportControlUrl", "avTransportServiceType", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getFriendlyName", "()Ljava/lang/String;", "getLocation", "getUsn", "getAvTransportControlUrl", "getAvTransportServiceType", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class DlnaDevice {
    public static final int $stable = 0;
    private final String avTransportControlUrl;
    private final String avTransportServiceType;
    private final String friendlyName;
    private final String location;
    private final String usn;

    public static /* synthetic */ DlnaDevice copy$default(DlnaDevice dlnaDevice, String str, String str2, String str3, String str4, String str5, int i, Object obj) {
        if ((i & 1) != 0) {
            str = dlnaDevice.friendlyName;
        }
        if ((i & 2) != 0) {
            str2 = dlnaDevice.location;
        }
        if ((i & 4) != 0) {
            str3 = dlnaDevice.usn;
        }
        if ((i & 8) != 0) {
            str4 = dlnaDevice.avTransportControlUrl;
        }
        if ((i & 16) != 0) {
            str5 = dlnaDevice.avTransportServiceType;
        }
        String str6 = str5;
        String str7 = str3;
        return dlnaDevice.copy(str, str2, str7, str4, str6);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getFriendlyName() {
        return this.friendlyName;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getLocation() {
        return this.location;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getUsn() {
        return this.usn;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getAvTransportControlUrl() {
        return this.avTransportControlUrl;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getAvTransportServiceType() {
        return this.avTransportServiceType;
    }

    public final DlnaDevice copy(String friendlyName, String location, String usn, String avTransportControlUrl, String avTransportServiceType) {
        Intrinsics.checkNotNullParameter(friendlyName, "friendlyName");
        Intrinsics.checkNotNullParameter(location, "location");
        Intrinsics.checkNotNullParameter(usn, "usn");
        Intrinsics.checkNotNullParameter(avTransportControlUrl, "avTransportControlUrl");
        Intrinsics.checkNotNullParameter(avTransportServiceType, "avTransportServiceType");
        return new DlnaDevice(friendlyName, location, usn, avTransportControlUrl, avTransportServiceType);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof DlnaDevice)) {
            return false;
        }
        DlnaDevice dlnaDevice = (DlnaDevice) other;
        return Intrinsics.areEqual(this.friendlyName, dlnaDevice.friendlyName) && Intrinsics.areEqual(this.location, dlnaDevice.location) && Intrinsics.areEqual(this.usn, dlnaDevice.usn) && Intrinsics.areEqual(this.avTransportControlUrl, dlnaDevice.avTransportControlUrl) && Intrinsics.areEqual(this.avTransportServiceType, dlnaDevice.avTransportServiceType);
    }

    public int hashCode() {
        return (((((((this.friendlyName.hashCode() * 31) + this.location.hashCode()) * 31) + this.usn.hashCode()) * 31) + this.avTransportControlUrl.hashCode()) * 31) + this.avTransportServiceType.hashCode();
    }

    public String toString() {
        return "DlnaDevice(friendlyName=" + this.friendlyName + ", location=" + this.location + ", usn=" + this.usn + ", avTransportControlUrl=" + this.avTransportControlUrl + ", avTransportServiceType=" + this.avTransportServiceType + ")";
    }

    public DlnaDevice(String friendlyName, String location, String usn, String avTransportControlUrl, String avTransportServiceType) {
        Intrinsics.checkNotNullParameter(friendlyName, "friendlyName");
        Intrinsics.checkNotNullParameter(location, "location");
        Intrinsics.checkNotNullParameter(usn, "usn");
        Intrinsics.checkNotNullParameter(avTransportControlUrl, "avTransportControlUrl");
        Intrinsics.checkNotNullParameter(avTransportServiceType, "avTransportServiceType");
        this.friendlyName = friendlyName;
        this.location = location;
        this.usn = usn;
        this.avTransportControlUrl = avTransportControlUrl;
        this.avTransportServiceType = avTransportServiceType;
    }

    public final String getFriendlyName() {
        return this.friendlyName;
    }

    public final String getLocation() {
        return this.location;
    }

    public final String getUsn() {
        return this.usn;
    }

    public final String getAvTransportControlUrl() {
        return this.avTransportControlUrl;
    }

    public final String getAvTransportServiceType() {
        return this.avTransportServiceType;
    }
}
