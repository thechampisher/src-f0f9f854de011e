package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcoq implements zzeab {
    private final Long zza;
    private final String zzb;
    private final zzcoc zzc;
    private final zzcos zzd;

    zzcoq(zzcoc zzcocVar, zzcos zzcosVar, Long l, String str) {
        this.zzc = zzcocVar;
        this.zzd = zzcosVar;
        this.zza = l;
        this.zzb = str;
    }

    @Override // com.google.android.gms.internal.ads.zzeab
    public final zzeak zza() {
        long jLongValue = this.zza.longValue();
        zzcos zzcosVar = this.zzd;
        return zzeal.zza(jLongValue, zzcosVar.zzd(), zzcosVar.zza(), this.zzc, this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzeab
    public final zzeao zzb() {
        long jLongValue = this.zza.longValue();
        zzcos zzcosVar = this.zzd;
        return zzeap.zza(jLongValue, zzcosVar.zzd(), zzcosVar.zza(), this.zzc, this.zzb);
    }
}
