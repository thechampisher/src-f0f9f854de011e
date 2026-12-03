package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdkz extends zzdhu {
    private boolean zzb;

    protected zzdkz(Set set) {
        super(set);
    }

    public final void zza() {
        zzs(zzdky.zza);
    }

    public final void zzb() {
        zzs(zzdku.zza);
    }

    public final synchronized void zzc() {
        zzs(zzdkv.zza);
        this.zzb = true;
    }

    public final synchronized void zzd() {
        if (!this.zzb) {
            zzs(zzdkx.zza);
            this.zzb = true;
        }
        zzs(zzdkw.zza);
    }
}
