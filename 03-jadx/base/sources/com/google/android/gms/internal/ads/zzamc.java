package com.google.android.gms.internal.ads;

import java.io.IOException;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzamc implements zzaff {
    private zzafi zza;
    private zzamj zzb;
    private boolean zzc;

    static {
        int i = zzamb.zza;
    }

    @EnsuresNonNullIf(expression = {"streamReader"}, result = true)
    private final boolean zzh(zzafg zzafgVar) throws IOException {
        zzame zzameVar = new zzame();
        if (zzameVar.zzc(zzafgVar, true) && (zzameVar.zza & 2) == 2) {
            int iMin = Math.min(zzameVar.zze, 8);
            zzes zzesVar = new zzes(iMin);
            zzafgVar.zzi(zzesVar.zzi(), 0, iMin);
            zzesVar.zzh(0);
            if (zzesVar.zzd() >= 5 && zzesVar.zzs() == 127 && zzesVar.zzz() == 1179402563) {
                this.zzb = new zzama();
            } else {
                zzesVar.zzh(0);
                try {
                    if (zzagy.zzd(1, zzesVar, true)) {
                        this.zzb = new zzaml();
                    } else {
                        zzesVar.zzh(0);
                        if (zzamg.zzd(zzesVar)) {
                            this.zzb = new zzamg();
                        }
                    }
                } catch (zzat unused) {
                }
            }
            return true;
        }
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        try {
            return zzh(zzafgVar);
        } catch (zzat unused) {
            return false;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zza = zzafiVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        this.zza.getClass();
        if (this.zzb == null) {
            if (!zzh(zzafgVar)) {
                throw zzat.zzb("Failed to determine bitstream type", null);
            }
            zzafgVar.zzl();
        }
        if (!this.zzc) {
            zzags zzagsVarZzu = this.zza.zzu(0, 1);
            this.zza.zzv();
            this.zzb.zze(this.zza, zzagsVarZzu);
            this.zzc = true;
        }
        return this.zzb.zzg(zzafgVar, zzaggVar);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        zzamj zzamjVar = this.zzb;
        if (zzamjVar != null) {
            zzamjVar.zzf(j, j2);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }
}
