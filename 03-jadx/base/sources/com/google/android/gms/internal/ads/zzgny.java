package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgny implements zzgnx {
    private final zzilo zza;
    private final zzgph zzb;
    private final long zzc;

    zzgny(zzilo zziloVar, zzgph zzgphVar, zzgbo zzgboVar, long j) {
        this.zza = zziloVar;
        this.zzb = zzgphVar;
        this.zzc = j;
    }

    @Override // com.google.android.gms.internal.ads.zzgnx
    public final boolean zza(zzgeu zzgeuVar) {
        if (zzgeuVar == null || zzgeuVar.equals(zzgeu.zzg())) {
            this.zzb.zzb(15104);
            return true;
        }
        if (zzgeuVar.zzc() != this.zza.zzb()) {
            this.zzb.zzb(15105);
            return true;
        }
        boolean z = (zzgeuVar.zza().zzc() * 1000) - System.currentTimeMillis() <= this.zzc;
        if (z) {
            this.zzb.zzb(15106);
        }
        return z;
    }

    @Override // com.google.android.gms.internal.ads.zzgnx
    public final boolean zzb(zzgeu zzgeuVar) {
        if (zzgeuVar == null || zzgeuVar.equals(zzgeu.zzg())) {
            this.zzb.zzb(15102);
            return false;
        }
        if (zzgeuVar.zzc() == this.zza.zzb()) {
            return true;
        }
        this.zzb.zzb(15103);
        return false;
    }
}
