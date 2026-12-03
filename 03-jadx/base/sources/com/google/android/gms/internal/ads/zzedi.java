package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzedi extends Exception {
    private final int zza;

    public zzedi(int i) {
        this.zza = i;
    }

    public final int zza() {
        return this.zza;
    }

    public zzedi(int i, String str) {
        super(str);
        this.zza = i;
    }

    public zzedi(int i, String str, Throwable th) {
        super(str, th);
        this.zza = 1;
    }
}
