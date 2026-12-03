package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbng {
    private final com.google.android.gms.ads.formats.zze zza;
    private final com.google.android.gms.ads.formats.zzd zzb;
    private zzbmb zzc;

    public zzbng(com.google.android.gms.ads.formats.zze zzeVar, com.google.android.gms.ads.formats.zzd zzdVar) {
        this.zza = zzeVar;
        this.zzb = zzdVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzf, reason: merged with bridge method [inline-methods] */
    public final synchronized zzbmb zze(zzbma zzbmaVar) {
        zzbmb zzbmbVar = this.zzc;
        if (zzbmbVar != null) {
            return zzbmbVar;
        }
        zzbmb zzbmbVar2 = new zzbmb(zzbmaVar);
        this.zzc = zzbmbVar2;
        return zzbmbVar2;
    }

    public final zzbmn zza() {
        return new zzbnf(this, null);
    }

    public final zzbmk zzb() {
        if (this.zzb == null) {
            return null;
        }
        return new zzbne(this, null);
    }

    final /* synthetic */ com.google.android.gms.ads.formats.zze zzc() {
        return this.zza;
    }

    final /* synthetic */ com.google.android.gms.ads.formats.zzd zzd() {
        return this.zzb;
    }
}
