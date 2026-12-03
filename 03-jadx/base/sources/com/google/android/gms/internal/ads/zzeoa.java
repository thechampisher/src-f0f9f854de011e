package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.view.ViewGroup;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeoa extends zzenx {
    private final zzcmo zza;
    private final zzdbf zzb;
    private final zzeqn zzc;
    private final zzdhw zzd;
    private final zzdnc zze;
    private final zzdex zzf;
    private final ViewGroup zzg;
    private final zzdhc zzh;
    private final zzeoi zzi;
    private final zzelc zzj;

    public zzeoa(zzcmo zzcmoVar, zzdbf zzdbfVar, zzeqn zzeqnVar, zzdhw zzdhwVar, zzdnc zzdncVar, zzdex zzdexVar, ViewGroup viewGroup, zzdhc zzdhcVar, zzeoi zzeoiVar, zzelc zzelcVar) {
        this.zza = zzcmoVar;
        this.zzb = zzdbfVar;
        this.zzc = zzeqnVar;
        this.zzd = zzdhwVar;
        this.zze = zzdncVar;
        this.zzf = zzdexVar;
        this.zzg = viewGroup;
        this.zzh = zzdhcVar;
        this.zzi = zzeoiVar;
        this.zzj = zzelcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzenx
    protected final ListenableFuture zzc(zzfkd zzfkdVar, Bundle bundle, zzfjk zzfjkVar, zzfjv zzfjvVar) {
        zzdbf zzdbfVar = this.zzb;
        zzdbfVar.zzb(zzfkdVar);
        zzdbfVar.zzc(bundle);
        zzdbfVar.zzd(new zzdaz(zzfjvVar, zzfjkVar, this.zzi));
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzew)).booleanValue()) {
            zzdbfVar.zzg(this.zzj);
        }
        zzcvu zzcvuVarZzi = this.zza.zzi();
        zzcvuVarZzi.zzl(zzdbfVar.zze());
        zzcvuVarZzi.zzm(this.zzd);
        zzcvuVarZzi.zzk(this.zzc);
        zzcvuVarZzi.zzd(this.zze);
        zzcvuVarZzi.zzg(new zzcwq(this.zzf, this.zzh));
        zzcvuVarZzi.zze(new zzcun(this.zzg));
        zzcyc zzcycVarZzc = zzcvuVarZzi.zzh().zzc();
        return zzcycVarZzc.zzc(zzcycVarZzc.zzb());
    }
}
