package com.google.android.gms.internal.ads;

import android.os.Bundle;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzenv extends zzenx {
    private final zzcmo zza;
    private final zzdnc zzb;
    private final zzdbf zzc;
    private final zzdhw zzd;
    private final zzeoi zze;
    private final zzelc zzf;

    public zzenv(zzcmo zzcmoVar, zzdnc zzdncVar, zzdbf zzdbfVar, zzdhw zzdhwVar, zzeoi zzeoiVar, zzelc zzelcVar) {
        this.zza = zzcmoVar;
        this.zzb = zzdncVar;
        this.zzc = zzdbfVar;
        this.zzd = zzdhwVar;
        this.zze = zzeoiVar;
        this.zzf = zzelcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzenx
    protected final ListenableFuture zzc(zzfkd zzfkdVar, Bundle bundle, zzfjk zzfjkVar, zzfjv zzfjvVar) {
        zzdbf zzdbfVar = this.zzc;
        zzdbfVar.zzb(zzfkdVar);
        zzdbfVar.zzc(bundle);
        zzdbfVar.zzd(new zzdaz(zzfjvVar, zzfjkVar, this.zze));
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzew)).booleanValue()) {
            zzdbfVar.zzg(this.zzf);
        }
        zzdng zzdngVarZzo = this.zza.zzo();
        zzdngVarZzo.zzf(zzdbfVar.zze());
        zzdngVarZzo.zzg(this.zzd);
        zzdngVarZzo.zze(this.zzb);
        zzdngVarZzo.zzd(new zzcun(null));
        zzcyc zzcycVarZza = zzdngVarZzo.zzh().zza();
        return zzcycVarZza.zzc(zzcycVarZza.zzb());
    }
}
