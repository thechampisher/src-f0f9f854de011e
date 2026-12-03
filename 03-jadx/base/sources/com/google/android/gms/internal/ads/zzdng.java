package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzdng extends zzdbd {
    @Override // com.google.android.gms.internal.ads.zzdbd
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    zzdnh zzh();

    zzdng zzb(zzfgj zzfgjVar);

    zzdng zzc(zzfhf zzfhfVar);

    zzdng zzd(zzcun zzcunVar);

    zzdng zze(zzdnc zzdncVar);

    zzdng zzf(zzdbg zzdbgVar);

    zzdng zzg(zzdhw zzdhwVar);

    @Override // com.google.android.gms.internal.ads.zzdbd
    /* bridge */ /* synthetic */ default zzdbd zzi(zzfgj zzfgjVar) {
        zzb(zzfgjVar);
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzdbd
    /* bridge */ /* synthetic */ default zzdbd zzj(zzfhf zzfhfVar) {
        zzc(zzfhfVar);
        return this;
    }
}
