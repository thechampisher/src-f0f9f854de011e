package com.google.android.gms.internal.ads;

import android.os.Bundle;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzezm implements zzfbn {
    public final zzfjj zza;

    public zzezm(zzfjj zzfjjVar) {
        this.zza = zzfjjVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbn
    public final /* bridge */ /* synthetic */ void zza(Object obj) {
        Bundle bundle = (Bundle) obj;
        zzfjj zzfjjVar = this.zza;
        if (zzfjjVar != null) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznr)).booleanValue()) {
                return;
            }
            bundle.putBoolean("render_in_browser", zzfjjVar.zzb());
            bundle.putBoolean("disable_ml", zzfjjVar.zzc());
        }
    }
}
