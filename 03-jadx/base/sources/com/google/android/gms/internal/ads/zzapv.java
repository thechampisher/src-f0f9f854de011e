package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzapv implements zzaqd {
    private zzv zza;
    private zzfh zzb;
    private zzags zzc;

    public zzapv(String str, String str2) {
        zzt zztVar = new zzt();
        zztVar.zzm(MimeTypes.VIDEO_MP2T);
        zztVar.zzn(str);
        this.zza = zztVar.zzN();
    }

    @Override // com.google.android.gms.internal.ads.zzaqd
    public final void zza(zzfh zzfhVar, zzafi zzafiVar, zzaqr zzaqrVar) {
        this.zzb = zzfhVar;
        zzaqrVar.zza();
        zzags zzagsVarZzu = zzafiVar.zzu(zzaqrVar.zzb(), 5);
        this.zzc = zzagsVarZzu;
        zzagsVarZzu.zzz(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzaqd
    public final void zzb(zzes zzesVar) {
        this.zzb.getClass();
        String str = zzfk.zza;
        long jZzb = this.zzb.zzb();
        long jZzc = this.zzb.zzc();
        if (jZzb == -9223372036854775807L || jZzc == -9223372036854775807L) {
            return;
        }
        zzv zzvVar = this.zza;
        if (jZzc != zzvVar.zzt) {
            zzt zztVarZza = zzvVar.zza();
            zztVarZza.zzs(jZzc);
            zzv zzvVarZzN = zztVarZza.zzN();
            this.zza = zzvVarZzN;
            this.zzc.zzz(zzvVarZzN);
        }
        int iZzd = zzesVar.zzd();
        this.zzc.zzc(zzesVar, iZzd);
        this.zzc.zze(jZzb, 1, iZzd, 0, null);
    }
}
