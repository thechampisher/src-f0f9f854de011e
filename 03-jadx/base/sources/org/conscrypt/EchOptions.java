package org.conscrypt;

/* JADX INFO: loaded from: classes9.dex */
public class EchOptions {
    private final byte[] configList;
    private final boolean enableGrease;

    EchOptions(byte[] bArr, boolean z) {
        this.configList = bArr;
        this.enableGrease = z;
    }

    public byte[] getConfigList() {
        return this.configList;
    }

    public boolean isGreaseEnabled() {
        return this.enableGrease;
    }
}
