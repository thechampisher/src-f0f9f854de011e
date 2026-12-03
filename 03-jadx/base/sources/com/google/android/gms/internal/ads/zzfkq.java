package com.google.android.gms.internal.ads;

import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfkq {
    private final zzfjk zza;
    private final zzfjn zzb;
    private final zzfrf zzc;
    private final zzfqx zzd;
    private final zzfpj zze;
    private final zzcso zzf;

    public zzfkq(zzfrf zzfrfVar, zzfqx zzfqxVar, zzfjk zzfjkVar, zzfjn zzfjnVar, zzcso zzcsoVar, zzfpj zzfpjVar) {
        this.zza = zzfjkVar;
        this.zzb = zzfjnVar;
        this.zzc = zzfrfVar;
        this.zzd = zzfqxVar;
        this.zzf = zzcsoVar;
        this.zze = zzfpjVar;
    }

    public final void zza(List list, zzdel zzdelVar) {
        Iterator it = list.iterator();
        while (it.hasNext()) {
            zzc((String) it.next(), 2, zzdelVar);
        }
    }

    public final void zzb(List list, int i) {
        Iterator it = list.iterator();
        while (it.hasNext()) {
            String str = (String) it.next();
            zzhav.zzr((((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlu)).booleanValue() && zzcso.zzc(str)) ? this.zzf.zzb(str, com.google.android.gms.ads.internal.client.zzay.zzh()) : zzhav.zza(str), new zzfkp(this, i), zzcew.zza);
        }
    }

    public final void zzc(String str, int i, zzdel zzdelVar) {
        zzfjk zzfjkVar = this.zza;
        if (zzfjkVar.zzai) {
            this.zzd.zza(str, this.zzb.zzb, i);
            return;
        }
        this.zzc.zzb(str, zzfjkVar.zzax, this.zze, zzdelVar);
    }
}
