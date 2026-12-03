package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import java.lang.ref.WeakReference;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdnr implements zzbov {
    private final WeakReference zza;
    private final zzfrf zzb;
    private final com.google.android.gms.ads.internal.util.client.zzv zzc;
    private final zzfpj zzd;

    /* synthetic */ zzdnr(zzdns zzdnsVar, zzfrf zzfrfVar, com.google.android.gms.ads.internal.util.client.zzv zzvVar, zzfpj zzfpjVar, byte[] bArr) {
        this.zza = new WeakReference(zzdnsVar);
        this.zzb = zzfrfVar;
        this.zzc = zzvVar;
        this.zzd = zzfpjVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final void zza(Object obj, Map map) {
        zzdns zzdnsVar = (zzdns) this.zza.get();
        String str = (String) map.get("u");
        if (zzdnsVar == null || TextUtils.isEmpty(str)) {
            return;
        }
        this.zzb.zzb(str, this.zzc, this.zzd, zzdnsVar.zzF());
    }
}
