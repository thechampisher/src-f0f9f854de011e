package com.google.android.gms.internal.ads;

import android.os.Bundle;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeoc extends zzenx {
    private final zzcmo zza;
    private final zzdbf zzb;
    private final zzeqn zzc;
    private final zzdhw zzd;
    private final zzeoi zze;
    private final zzelc zzf;

    public zzeoc(zzcmo zzcmoVar, zzdbf zzdbfVar, zzeqn zzeqnVar, zzdhw zzdhwVar, zzeoi zzeoiVar, zzelc zzelcVar) {
        this.zza = zzcmoVar;
        this.zzb = zzdbfVar;
        this.zzc = zzeqnVar;
        this.zzd = zzdhwVar;
        this.zze = zzeoiVar;
        this.zzf = zzelcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzenx
    protected final ListenableFuture zzc(zzfkd zzfkdVar, Bundle bundle, zzfjk zzfjkVar, zzfjv zzfjvVar) {
        zzdbf zzdbfVar = this.zzb;
        zzdbfVar.zzb(zzfkdVar);
        zzdbfVar.zzc(bundle);
        zzdbfVar.zzd(new zzdaz(zzfjvVar, zzfjkVar, this.zze));
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzew)).booleanValue()) {
            zzdbfVar.zzg(this.zzf);
        }
        zzdmk zzdmkVarZzm = this.zza.zzm();
        zzdmkVarZzm.zze(zzdbfVar.zze());
        zzdmkVarZzm.zzf(this.zzd);
        zzdmkVarZzm.zzd(this.zzc);
        zzcyc zzcycVarZzb = zzdmkVarZzm.zzh().zzb();
        return zzcycVarZzb.zzc(zzcycVarZzb.zzb());
    }
}
