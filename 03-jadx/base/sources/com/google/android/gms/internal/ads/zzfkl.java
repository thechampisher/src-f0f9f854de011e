package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfkl implements zzhas {
    final /* synthetic */ zzcjz zza;
    final /* synthetic */ zzcso zzb;
    final /* synthetic */ zzfrf zzc;
    final /* synthetic */ zzejl zzd;

    zzfkl(zzcjz zzcjzVar, zzcso zzcsoVar, zzfrf zzfrfVar, zzejl zzejlVar) {
        this.zza = zzcjzVar;
        this.zzb = zzcsoVar;
        this.zzc = zzfrfVar;
        this.zzd = zzejlVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzcso zzcsoVar;
        String str = (String) obj;
        zzcjz zzcjzVar = this.zza;
        zzfjk zzfjkVarZzC = zzcjzVar.zzC();
        if (zzfjkVarZzC != null && !zzfjkVarZzC.zzai) {
            com.google.android.gms.ads.internal.util.client.zzv zzvVar = zzfjkVarZzC.zzax;
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlu)).booleanValue() && (zzcsoVar = this.zzb) != null && zzcso.zzc(str)) {
                zzcsoVar.zza(str, this.zzc, com.google.android.gms.ads.internal.client.zzay.zzh(), zzvVar);
                return;
            } else {
                this.zzc.zzb(str, zzvVar, null, null);
                return;
            }
        }
        zzfjn zzfjnVarZzaC = zzcjzVar.zzaC();
        if (zzfjnVarZzaC == null) {
            com.google.android.gms.ads.internal.zzt.zzh().zzg(new IllegalArgumentException("Common configuration cannot be null"), "BufferingGmsgHandlers.getBufferingClickGmsgHandler");
            return;
        }
        long jCurrentTimeMillis = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis();
        boolean zZzs = com.google.android.gms.ads.internal.zzt.zzh().zzs(zzcjzVar.getContext());
        boolean z = false;
        boolean z2 = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhj)).booleanValue() && zzfjkVarZzC != null && zzfjkVarZzC.zzS;
        if (zzfjkVarZzC != null && zzfjkVarZzC.zzad != null) {
            z = true;
        }
        this.zzd.zze(new zzejn(jCurrentTimeMillis, zzfjnVarZzaC.zzb, str, (zZzs || z2 || z) ? 2 : 1));
    }
}
