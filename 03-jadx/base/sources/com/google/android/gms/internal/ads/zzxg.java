package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzxg extends zzaan {
    private final zzbg zza;

    public zzxg(zzaal zzaalVar, zzbg zzbgVar) {
        super(zzaalVar);
        this.zza = zzbgVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaan
    public final boolean equals(Object obj) {
        if (super.equals(obj) && (obj instanceof zzxg)) {
            return this.zza.equals(((zzxg) obj).zza);
        }
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzaan
    public final int hashCode() {
        return (super.hashCode() * 31) + this.zza.hashCode();
    }

    @Override // com.google.android.gms.internal.ads.zzaan, com.google.android.gms.internal.ads.zzaaq
    public final zzbg zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzaan, com.google.android.gms.internal.ads.zzaaq
    public final zzv zzb(int i) {
        return this.zza.zza(zzd().zzf(i));
    }

    @Override // com.google.android.gms.internal.ads.zzaan, com.google.android.gms.internal.ads.zzaal
    public final zzv zzc() {
        return this.zza.zza(zzd().zzh());
    }
}
