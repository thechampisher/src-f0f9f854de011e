package org.mozilla.gecko.process;

import org.mozilla.gecko.annotation.WrapForJNI;

/* JADX INFO: loaded from: classes8.dex */
@WrapForJNI
public enum GeckoProcessType {
    PARENT("default"),
    OBSOLETE1("plugin"),
    CONTENT("tab"),
    IPDLUNITTEST("ipdlunittest"),
    GMPLUGIN("gmplugin"),
    GPU("gpu"),
    VR("vr"),
    RDD("rdd"),
    SOCKET("socket"),
    OBSOLETE2("sandboxbroker"),
    FORKSERVER("forkserver"),
    UTILITY("utility");

    private final String mGeckoName;

    GeckoProcessType(String str) {
        this.mGeckoName = str;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.mGeckoName;
    }

    @WrapForJNI
    private static GeckoProcessType fromInt(int i) {
        return values()[i];
    }
}
