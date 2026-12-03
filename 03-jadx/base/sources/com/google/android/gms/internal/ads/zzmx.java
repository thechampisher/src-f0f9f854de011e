package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzmx {
    private final zzmt zza;
    private final int zzb;
    private final zzmt zzc;
    private int zzd = 0;
    private boolean zze = false;
    private boolean zzf = false;

    public zzmx(zzmt zzmtVar, zzmt zzmtVar2, int i) {
        this.zza = zzmtVar;
        this.zzb = i;
        this.zzc = zzmtVar2;
    }

    private final boolean zzN() {
        int i = this.zzd;
        return i == 2 || i == 4;
    }

    private final boolean zzO() {
        return this.zzd == 3;
    }

    private final boolean zzP(zzlv zzlvVar, zzmt zzmtVar) {
        if (zzmtVar == null) {
            return true;
        }
        zzyl[] zzylVarArr = zzlvVar.zzc;
        int i = this.zzb;
        zzyl zzylVar = zzylVarArr[i];
        if (zzmtVar.zzcV() != null) {
            if (zzmtVar.zzcV() == zzylVar) {
                if (zzylVar != null && !zzmtVar.zzcW()) {
                    zzlvVar.zzp();
                    boolean z = zzlvVar.zzg.zzg;
                }
            }
            zzlv zzlvVarZzp = zzlvVar.zzp();
            return zzlvVarZzp != null && zzlvVarZzp.zzc[i] == zzmtVar.zzcV();
        }
        return true;
    }

    private final void zzR(zzmt zzmtVar, zzyl zzylVar, zzjb zzjbVar, long j, boolean z) throws zzjd {
        if (zzW(zzmtVar)) {
            if (zzylVar != zzmtVar.zzcV()) {
                zzS(zzmtVar, zzjbVar);
            } else if (z) {
                zzmtVar.zzp(j, true);
            }
        }
    }

    private final void zzS(zzmt zzmtVar, zzjb zzjbVar) {
        boolean z = true;
        if (this.zza != zzmtVar && this.zzc != zzmtVar) {
            z = false;
        }
        zzgsj.zzi(z);
        if (zzW(zzmtVar)) {
            zzjbVar.zze(zzmtVar);
            zzY(zzmtVar);
            zzmtVar.zzr();
        }
    }

    private final void zzT(boolean z) {
        if (z) {
            if (this.zze) {
                this.zza.zzs();
                this.zze = false;
                return;
            }
            return;
        }
        if (this.zzf) {
            zzmt zzmtVar = this.zzc;
            zzmtVar.getClass();
            zzmtVar.zzs();
            this.zzf = false;
        }
    }

    private final int zzU(zzmt zzmtVar, zzlv zzlvVar, zzaat zzaatVar, zzjb zzjbVar) throws zzjd {
        if (zzmtVar != null && zzW(zzmtVar)) {
            zzmt zzmtVar2 = this.zza;
            boolean z = zzmtVar != zzmtVar2;
            if ((zzmtVar != zzmtVar2 || !zzN()) && (zzmtVar != this.zzc || !zzO())) {
                zzyl zzylVarZzcV = zzmtVar.zzcV();
                zzyl[] zzylVarArr = zzlvVar.zzc;
                int i = this.zzb;
                zzyl zzylVar = zzylVarArr[i];
                boolean zZza = zzaatVar.zza(i);
                if (zZza && zzylVarZzcV == zzylVar) {
                    return 1;
                }
                if (!zzmtVar.zzm()) {
                    zzv[] zzvVarArrZzV = zzV(zzaatVar.zzc[i]);
                    zzyl zzylVar2 = zzylVarArr[i];
                    zzylVar2.getClass();
                    zzmtVar.zzcU(zzvVarArrZzV, zzylVar2, zzlvVar.zzc(), zzlvVar.zza(), zzlvVar.zzg.zza);
                    return 3;
                }
                if (!zzmtVar.zzab()) {
                    return 0;
                }
                zzS(zzmtVar, zzjbVar);
                if (!zZza || zzc()) {
                    zzT(!z);
                }
                return 1;
            }
        }
        return 1;
    }

    private static zzv[] zzV(zzaal zzaalVar) {
        int iZze = zzaalVar != null ? zzaalVar.zze() : 0;
        zzv[] zzvVarArr = new zzv[iZze];
        for (int i = 0; i < iZze; i++) {
            zzaalVar.getClass();
            zzvVarArr[i] = zzaalVar.zzb(i);
        }
        return zzvVarArr;
    }

    private static boolean zzW(zzmt zzmtVar) {
        return zzmtVar.zze() != 0;
    }

    private final zzmt zzX(zzlv zzlvVar) {
        if (zzlvVar != null) {
            int i = this.zzb;
            zzyl[] zzylVarArr = zzlvVar.zzc;
            if (zzylVarArr[i] != null) {
                zzmt zzmtVar = this.zza;
                zzyl zzylVarZzcV = zzmtVar.zzcV();
                zzyl zzylVar = zzylVarArr[i];
                if (zzylVarZzcV == zzylVar) {
                    return zzmtVar;
                }
                zzmt zzmtVar2 = this.zzc;
                if (zzmtVar2 != null && zzmtVar2.zzcV() == zzylVar) {
                    return zzmtVar2;
                }
            }
        }
        return null;
    }

    private static final void zzY(zzmt zzmtVar) {
        if (zzmtVar.zze() == 2) {
            zzmtVar.zzq();
        }
    }

    private static final void zzZ(zzmt zzmtVar, long j) {
        zzmtVar.zzl();
        if (zzmtVar instanceof zzza) {
            throw null;
        }
    }

    public final void zzA(zzjb zzjbVar) throws zzjd {
        zzS(this.zza, zzjbVar);
        zzmt zzmtVar = this.zzc;
        if (zzmtVar != null) {
            boolean z = zzW(zzmtVar) && this.zzd != 3;
            zzS(zzmtVar, zzjbVar);
            zzT(false);
            if (z) {
                zzQ(true);
            }
        }
        this.zzd = 0;
    }

    public final void zzB() throws zzjd {
        int i = this.zzd;
        if (i == 3 || i == 4) {
            zzQ(i == 4);
            this.zzd = this.zzd != 4 ? 1 : 0;
        } else if (i == 2) {
            this.zzd = 0;
        }
    }

    public final void zzD(zzyl zzylVar, zzjb zzjbVar, long j, boolean z) throws zzjd {
        zzR(this.zza, zzylVar, zzjbVar, j, z);
        zzmt zzmtVar = this.zzc;
        if (zzmtVar != null) {
            zzR(zzmtVar, zzylVar, zzjbVar, j, z);
        }
    }

    public final void zzE(zzlv zzlvVar, long j, boolean z) throws zzjd {
        zzmt zzmtVarZzX = zzX(zzlvVar);
        if (zzmtVarZzX != null) {
            zzmtVarZzX.zzp(j, z);
        }
    }

    public final boolean zzF(zzlv zzlvVar, long j) {
        zzmt zzmtVarZzX = zzX(zzlvVar);
        return zzmtVarZzX != null && zzmtVarZzX.zzW(j);
    }

    public final void zzG() {
        if (!zzW(this.zza)) {
            zzT(true);
        }
        zzmt zzmtVar = this.zzc;
        if (zzmtVar == null || zzW(zzmtVar)) {
            return;
        }
        zzT(false);
    }

    public final int zzH(zzlv zzlvVar, zzaat zzaatVar, zzjb zzjbVar) throws zzjd {
        int iZzU = zzU(this.zza, zzlvVar, zzaatVar, zzjbVar);
        return iZzU == 1 ? zzU(this.zzc, zzlvVar, zzaatVar, zzjbVar) : iZzU;
    }

    public final void zzI() {
        this.zza.zzt();
        this.zze = false;
        zzmt zzmtVar = this.zzc;
        if (zzmtVar != null) {
            zzmtVar.zzt();
            this.zzf = false;
        }
    }

    public final void zzJ(Object obj) throws zzjd {
        if (zze() != 2) {
            return;
        }
        int i = this.zzd;
        if (i != 4 && i != 1) {
            this.zza.zzx(1, obj);
            return;
        }
        zzmt zzmtVar = this.zzc;
        zzmtVar.getClass();
        zzmtVar.zzx(1, obj);
    }

    public final void zzK(zzacz zzaczVar) throws zzjd {
        if (zze() != 2) {
            zze();
            return;
        }
        this.zza.zzx(7, zzaczVar);
        zzmt zzmtVar = this.zzc;
        if (zzmtVar != null) {
            zzmtVar.zzx(7, zzaczVar);
        }
    }

    public final void zzL(float f) throws zzjd {
        if (zze() != 1) {
            return;
        }
        zzmt zzmtVar = this.zza;
        Float fValueOf = Float.valueOf(f);
        zzmtVar.zzx(2, fValueOf);
        zzmt zzmtVar2 = this.zzc;
        if (zzmtVar2 != null) {
            zzmtVar2.zzx(2, fValueOf);
        }
    }

    public final boolean zzM() {
        int i = this.zzd;
        if (i == 0 || i == 2 || i == 4) {
            return zzW(this.zza);
        }
        zzmt zzmtVar = this.zzc;
        zzmtVar.getClass();
        return zzW(zzmtVar);
    }

    public final boolean zza() {
        return this.zzc != null;
    }

    public final void zzb() {
        int i;
        zzgsj.zzi(!zzc());
        if (zzW(this.zza)) {
            i = 3;
        } else {
            zzmt zzmtVar = this.zzc;
            i = (zzmtVar == null || !zzW(zzmtVar)) ? 2 : 4;
        }
        this.zzd = i;
    }

    public final boolean zzc() {
        return zzN() || zzO();
    }

    public final int zzd() {
        zzmt zzmtVar = this.zzc;
        boolean zZzW = zzW(this.zza);
        int i = 0;
        if (zzmtVar != null && zzW(zzmtVar)) {
            i = 1;
        }
        return (zZzW ? 1 : 0) + i;
    }

    public final int zze() {
        return this.zza.zza();
    }

    public final long zzf(zzlv zzlvVar) {
        return ((zzmt) Objects.requireNonNull(zzX(zzlvVar))).zzk();
    }

    public final boolean zzg(zzlv zzlvVar) {
        zzmt zzmtVarZzX = zzX(zzlvVar);
        zzmtVarZzX.getClass();
        return zzmtVarZzX.zzcW();
    }

    public final void zzh(zzlv zzlvVar, long j) {
        zzmt zzmtVarZzX = zzX(zzlvVar);
        zzmtVarZzX.getClass();
        zzZ(zzmtVarZzX, j);
    }

    public final void zzi(zzaat zzaatVar, zzaat zzaatVar2, long j) {
        int i;
        int i2 = this.zzb;
        boolean zZza = zzaatVar.zza(i2);
        boolean zZza2 = zzaatVar2.zza(i2);
        zzmt zzmtVar = this.zzc;
        if (zzmtVar == null || (i = this.zzd) == 3 || (i == 0 && zzW(this.zza))) {
            zzmtVar = this.zza;
        }
        if (!zZza || zzmtVar.zzm()) {
            return;
        }
        zze();
        zzmw zzmwVar = zzaatVar.zzb[i2];
        zzmw zzmwVar2 = zzaatVar2.zzb[i2];
        if (zZza2 && Objects.equals(zzmwVar2, zzmwVar) && !zzc()) {
            return;
        }
        zzZ(zzmtVar, j);
    }

    public final void zzj(long j) {
        int i;
        zzmt zzmtVar = this.zza;
        if (zzW(zzmtVar) && (i = this.zzd) != 4 && i != 2) {
            zzZ(zzmtVar, j);
        }
        zzmt zzmtVar2 = this.zzc;
        if (zzmtVar2 == null || !zzW(zzmtVar2) || this.zzd == 3) {
            return;
        }
        zzZ(zzmtVar2, j);
    }

    public final long zzk(long j, long j2) {
        zzmt zzmtVar = this.zza;
        long jZzV = zzW(zzmtVar) ? zzmtVar.zzV(j, j2) : Long.MAX_VALUE;
        zzmt zzmtVar2 = this.zzc;
        return (zzmtVar2 == null || !zzW(zzmtVar2)) ? jZzV : Math.min(jZzV, zzmtVar2.zzV(j, j2));
    }

    public final void zzl() {
        zzmt zzmtVar = this.zza;
        if (zzW(zzmtVar)) {
            zzmtVar.zzY();
            return;
        }
        zzmt zzmtVar2 = this.zzc;
        if (zzmtVar2 == null || !zzW(zzmtVar2)) {
            return;
        }
        zzmtVar2.zzY();
    }

    public final void zzm(float f, float f2) throws zzjd {
        this.zza.zzX(f, f2);
        zzmt zzmtVar = this.zzc;
        if (zzmtVar != null) {
            zzmtVar.zzX(f, f2);
        }
    }

    public final void zzn(zzbf zzbfVar) {
        this.zza.zzo(zzbfVar);
        zzmt zzmtVar = this.zzc;
        if (zzmtVar != null) {
            zzmtVar.zzo(zzbfVar);
        }
    }

    public final boolean zzo() {
        zzmt zzmtVar = this.zza;
        boolean zZzab = zzW(zzmtVar) ? zzmtVar.zzab() : true;
        zzmt zzmtVar2 = this.zzc;
        return (zzmtVar2 == null || !zzW(zzmtVar2)) ? zZzab : zZzab & zzmtVar2.zzab();
    }

    public final boolean zzp(zzlv zzlvVar) {
        return zzX(zzlvVar) != null;
    }

    public final boolean zzq(zzlv zzlvVar) {
        return (zzN() && zzX(zzlvVar) == this.zza) || (zzO() && zzX(zzlvVar) == this.zzc);
    }

    public final boolean zzr(zzlv zzlvVar) {
        return zzP(zzlvVar, this.zza) && zzP(zzlvVar, this.zzc);
    }

    public final void zzs(long j, long j2) throws zzjd {
        zzmt zzmtVar = this.zza;
        if (zzW(zzmtVar)) {
            zzmtVar.zzZ(j, j2);
        }
        zzmt zzmtVar2 = this.zzc;
        if (zzmtVar2 == null || !zzW(zzmtVar2)) {
            return;
        }
        zzmtVar2.zzZ(j, j2);
    }

    public final boolean zzt(zzlv zzlvVar) {
        zzmt zzmtVarZzX = zzX(zzlvVar);
        return zzmtVarZzX == null || zzmtVarZzX.zzcW() || zzmtVarZzX.zzaa() || zzmtVarZzX.zzab();
    }

    public final void zzu(zzlv zzlvVar) throws IOException {
        zzmt zzmtVarZzX = zzX(zzlvVar);
        zzmtVarZzX.getClass();
        zzmtVarZzX.zzn();
    }

    public final void zzv() throws zzjd {
        zzmt zzmtVar = this.zza;
        if (zzmtVar.zze() == 1 && this.zzd != 4) {
            zzmtVar.zzcT();
            return;
        }
        zzmt zzmtVar2 = this.zzc;
        if (zzmtVar2 == null || zzmtVar2.zze() != 1 || this.zzd == 3) {
            return;
        }
        zzmtVar2.zzcT();
    }

    public final void zzw() {
        zzmt zzmtVar = this.zza;
        if (zzW(zzmtVar)) {
            zzY(zzmtVar);
        }
        zzmt zzmtVar2 = this.zzc;
        if (zzmtVar2 == null || !zzW(zzmtVar2)) {
            return;
        }
        zzY(zzmtVar2);
    }

    public final void zzx(zzmw zzmwVar, zzaal zzaalVar, zzyl zzylVar, long j, boolean z, boolean z2, long j2, long j3, zzwt zzwtVar, zzjb zzjbVar) throws zzjd {
        zzv[] zzvVarArrZzV = zzV(zzaalVar);
        int i = this.zzd;
        if (i == 0 || i == 2 || i == 4) {
            this.zze = true;
            zzmt zzmtVar = this.zza;
            zzmtVar.zzf(zzmwVar, zzvVarArrZzV, zzylVar, j, z, z2, j2, j3, zzwtVar);
            zzjbVar.zzd(zzmtVar);
            return;
        }
        this.zzf = true;
        zzmt zzmtVar2 = this.zzc;
        zzmtVar2.getClass();
        zzmtVar2.zzf(zzmwVar, zzvVarArrZzV, zzylVar, j, z, z2, j2, j3, zzwtVar);
        zzjbVar.zzd(zzmtVar2);
    }

    public final void zzy(int i, Object obj, zzlv zzlvVar) throws zzjd {
        zzmt zzmtVarZzX = zzX(zzlvVar);
        zzmtVarZzX.getClass();
        zzmtVarZzX.zzx(11, obj);
    }

    public final void zzz(zzna zznaVar) throws zzjd {
        this.zza.zzx(18, zznaVar);
        zzmt zzmtVar = this.zzc;
        if (zzmtVar != null) {
            zzmtVar.zzx(18, zznaVar);
        }
    }

    private final void zzQ(boolean z) throws zzjd {
        if (z) {
            zzmt zzmtVar = this.zzc;
            zzmtVar.getClass();
            zzmtVar.zzx(17, this.zza);
        } else {
            zzmt zzmtVar2 = this.zza;
            zzmt zzmtVar3 = this.zzc;
            zzmtVar3.getClass();
            zzmtVar2.zzx(17, zzmtVar3);
        }
    }

    public final void zzC(zzjb zzjbVar) {
        boolean z;
        zzmt zzmtVar;
        if (zzc()) {
            int i = this.zzd;
            if (i == 4) {
                z = true;
            } else if (i == 2) {
                i = 2;
                z = true;
            } else {
                z = false;
            }
            if (z) {
                zzmtVar = this.zza;
            } else {
                zzmtVar = this.zzc;
                zzmtVar.getClass();
            }
            zzS(zzmtVar, zzjbVar);
            zzT(z);
            this.zzd = i == 4 ? 1 : 0;
        }
    }
}
