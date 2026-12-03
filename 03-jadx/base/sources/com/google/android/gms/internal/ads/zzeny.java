package com.google.android.gms.internal.ads;

import android.os.Bundle;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeny extends zzenx {
    private final zzcmo zza;
    private final zzdbf zzb;
    private final zzdhw zzc;
    private final zzeoi zzd;
    private final zzelc zze;

    zzeny(zzcmo zzcmoVar, zzdbf zzdbfVar, zzdhw zzdhwVar, zzeoi zzeoiVar, zzelc zzelcVar) {
        this.zza = zzcmoVar;
        this.zzb = zzdbfVar;
        this.zzc = zzdhwVar;
        this.zzd = zzeoiVar;
        this.zze = zzelcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzenx
    protected final ListenableFuture zzc(zzfkd zzfkdVar, Bundle bundle, zzfjk zzfjkVar, zzfjv zzfjvVar) {
        zzdbf zzdbfVar = this.zzb;
        zzdbfVar.zzb(zzfkdVar);
        zzdbfVar.zzc(bundle);
        zzdbfVar.zzd(new zzdaz(zzfjvVar, zzfjkVar, this.zzd));
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzew)).booleanValue()) {
            zzdbfVar.zzg(this.zze);
        }
        zzcud zzcudVarZzk = this.zza.zzk();
        zzcudVarZzk.zzd(zzdbfVar.zze());
        zzcudVarZzk.zze(this.zzc);
        zzcyc zzcycVarZza = zzcudVarZzk.zzh().zza();
        return zzcycVarZza.zzc(zzcycVarZza.zzb());
    }
}
