package com.google.android.gms.internal.ads;

import android.os.Bundle;
import com.google.common.util.concurrent.ListenableFuture;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeoe extends zzenx {
    private final zzcmo zza;
    private final zzdbf zzb;
    private final zzdhw zzc;
    private final zzeoi zzd;

    @Nullable
    private final zzfjw zze;
    private final zzelc zzf;

    public zzeoe(zzcmo zzcmoVar, zzdbf zzdbfVar, zzdhw zzdhwVar, @Nullable zzfjw zzfjwVar, zzeoi zzeoiVar, zzelc zzelcVar) {
        this.zza = zzcmoVar;
        this.zzb = zzdbfVar;
        this.zzc = zzdhwVar;
        this.zze = zzfjwVar;
        this.zzd = zzeoiVar;
        this.zzf = zzelcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzenx
    protected final ListenableFuture zzc(zzfkd zzfkdVar, Bundle bundle, zzfjk zzfjkVar, zzfjv zzfjvVar) {
        zzfjw zzfjwVar;
        zzdbf zzdbfVar = this.zzb;
        zzdbfVar.zzb(zzfkdVar);
        zzdbfVar.zzc(bundle);
        zzdbfVar.zzd(new zzdaz(zzfjvVar, zzfjkVar, this.zzd));
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzev)).booleanValue() && (zzfjwVar = this.zze) != null) {
            zzdbfVar.zzf(zzfjwVar);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzew)).booleanValue()) {
            zzdbfVar.zzg(this.zzf);
        }
        zzduv zzduvVarZzp = this.zza.zzp();
        zzduvVarZzp.zzd(zzdbfVar.zze());
        zzduvVarZzp.zze(this.zzc);
        zzcyc zzcycVarZza = zzduvVarZzp.zzh().zza();
        return zzcycVarZza.zzc(zzcycVarZza.zzb());
    }
}
