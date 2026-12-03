package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdvn {
    private final Context zza;
    private final zzazz zzb;
    private final zzbjc zzc;
    private final VersionInfoParcel zzd;
    private final com.google.android.gms.ads.internal.zza zze;
    private final zzbgu zzf;
    private final zzdex zzg;
    private final zzejw zzh;
    private final zzfkh zzi;
    private final zzdyq zzj;
    private final zzcly zzk;

    public zzdvn(zzckp zzckpVar, Context context, zzazz zzazzVar, zzbjc zzbjcVar, VersionInfoParcel versionInfoParcel, com.google.android.gms.ads.internal.zza zzaVar, zzbgu zzbguVar, zzdex zzdexVar, zzejw zzejwVar, zzfkh zzfkhVar, zzdyq zzdyqVar, zzcly zzclyVar) {
        this.zza = context;
        this.zzb = zzazzVar;
        this.zzc = zzbjcVar;
        this.zzd = versionInfoParcel;
        this.zze = zzaVar;
        this.zzf = zzbguVar;
        this.zzg = zzdexVar;
        this.zzh = zzejwVar;
        this.zzi = zzfkhVar;
        this.zzj = zzdyqVar;
        this.zzk = zzclyVar;
    }

    public final zzcjz zza(com.google.android.gms.ads.internal.client.zzr zzrVar, zzfjk zzfjkVar, zzfjn zzfjnVar) throws zzcko {
        zzcmj zzcmjVarZza = zzcmj.zza(zzrVar);
        String str = zzrVar.zza;
        zzdvc zzdvcVar = new zzdvc(this);
        zzazz zzazzVar = this.zzb;
        zzejw zzejwVar = this.zzh;
        zzcjz zzcjzVarZza = zzckp.zza(this.zza, zzcmjVarZza, str, false, false, zzazzVar, this.zzc, this.zzd, null, zzdvcVar, this.zze, this.zzf, zzfjkVar, zzfjnVar, zzejwVar, this.zzi, this.zzj);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpx)).booleanValue()) {
            this.zzk.zza(zzcjzVarZza.zzD());
        }
        return zzcjzVarZza;
    }

    final /* synthetic */ zzdex zzb() {
        return this.zzg;
    }
}
