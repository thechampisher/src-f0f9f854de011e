package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzakr implements zzako {
    private final int zza;
    private final int zzb;
    private final zzes zzc;

    public zzakr(zzfx zzfxVar, zzv zzvVar) {
        zzes zzesVar = zzfxVar.zza;
        this.zzc = zzesVar;
        zzesVar.zzh(12);
        int iZzH = zzesVar.zzH();
        if ("audio/raw".equals(zzvVar.zzo)) {
            int iZzD = zzfk.zzD(zzvVar.zzI) * zzvVar.zzG;
            if (iZzH % iZzD != 0) {
                StringBuilder sb = new StringBuilder(String.valueOf(iZzD).length() + 66 + String.valueOf(iZzH).length());
                sb.append("Audio sample size mismatch. stsd sample size: ");
                sb.append(iZzD);
                sb.append(", stsz sample size: ");
                sb.append(iZzH);
                zzef.zzc("BoxParsers", sb.toString());
                iZzH = iZzD;
            }
        }
        this.zza = iZzH == 0 ? -1 : iZzH;
        this.zzb = zzesVar.zzH();
    }

    @Override // com.google.android.gms.internal.ads.zzako
    public final int zza() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzako
    public final int zzb() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzako
    public final int zzc() {
        int i = this.zza;
        return i == -1 ? this.zzc.zzH() : i;
    }
}
