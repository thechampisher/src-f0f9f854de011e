package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzvw implements zzyl {
    public final zzyl zza;
    final /* synthetic */ zzvx zzb;
    private boolean zzc;

    public zzvw(zzvx zzvxVar, zzyl zzylVar) {
        Objects.requireNonNull(zzvxVar);
        this.zzb = zzvxVar;
        this.zza = zzylVar;
    }

    public final void zza() {
        this.zzc = false;
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final boolean zzb() {
        return !this.zzb.zzo() && this.zza.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final void zzc() throws IOException {
        this.zza.zzc();
    }

    /* JADX WARN: Code duplicated, block: B:19:0x003c  */
    @Override // com.google.android.gms.internal.ads.zzyl
    public final int zzd(zzlp zzlpVar, zzio zzioVar, int i) {
        zzvx zzvxVar = this.zzb;
        if (zzvxVar.zzo()) {
            return -3;
        }
        if (this.zzc) {
            zzioVar.zzg(4);
            return -4;
        }
        long jZzi = zzvxVar.zzi();
        int iZzd = this.zza.zzd(zzlpVar, zzioVar, i);
        if (iZzd != -5) {
            long j = zzvxVar.zzb;
            if (j == Long.MIN_VALUE || ((iZzd != -4 || zzioVar.zze < j) && !(iZzd == -3 && jZzi == Long.MIN_VALUE && !zzioVar.zzd))) {
                return iZzd;
            }
            zzioVar.zza();
            zzioVar.zzg(4);
            this.zzc = true;
            return -4;
        }
        zzv zzvVar = zzlpVar.zzb;
        zzvVar.getClass();
        int i2 = zzvVar.zzJ;
        if (i2 != 0) {
            int i3 = zzvxVar.zzb == Long.MIN_VALUE ? zzvVar.zzK : 0;
            zzt zztVarZza = zzvVar.zza();
            zztVarZza.zzI(i2);
            zztVarZza.zzJ(i3);
            zzlpVar.zzb = zztVarZza.zzN();
        } else if (zzvVar.zzK != 0) {
            i2 = 0;
            if (zzvxVar.zzb == Long.MIN_VALUE) {
            }
            zzt zztVarZza2 = zzvVar.zza();
            zztVarZza2.zzI(i2);
            zztVarZza2.zzJ(i3);
            zzlpVar.zzb = zztVarZza2.zzN();
        }
        return -5;
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final int zze(long j) {
        if (this.zzb.zzo()) {
            return -3;
        }
        return this.zza.zze(j);
    }
}
