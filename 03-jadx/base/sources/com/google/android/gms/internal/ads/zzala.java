package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzala {
    public final zzags zza;
    public zzalv zzd;
    public zzakv zze;
    public int zzf;
    public int zzg;
    public int zzh;
    public int zzi;
    private final zzv zzj;
    private boolean zzm;
    public final zzalu zzb = new zzalu();
    public final zzes zzc = new zzes();
    private final zzes zzk = new zzes(1);
    private final zzes zzl = new zzes();

    public zzala(zzags zzagsVar, zzalv zzalvVar, zzakv zzakvVar, zzv zzvVar) {
        this.zza = zzagsVar;
        this.zzd = zzalvVar;
        this.zze = zzakvVar;
        this.zzj = zzvVar;
        zza(zzalvVar, zzakvVar);
    }

    public final void zza(zzalv zzalvVar, zzakv zzakvVar) {
        this.zzd = zzalvVar;
        this.zze = zzakvVar;
        this.zza.zzz(this.zzj);
        zzc();
    }

    public final void zzb(zzq zzqVar) {
        zzals zzalsVar = this.zzd.zza;
        zzakv zzakvVar = this.zzb.zza;
        String str = zzfk.zza;
        zzalt zzaltVarZza = zzalsVar.zza(zzakvVar.zza);
        zzq zzqVarZzb = zzqVar.zzb(zzaltVarZza != null ? zzaltVarZza.zzb : null);
        zzt zztVarZza = this.zzj.zza();
        zztVarZza.zzr(zzqVarZzb);
        this.zza.zzz(zztVarZza.zzN());
    }

    public final void zzc() {
        zzalu zzaluVar = this.zzb;
        zzaluVar.zzd = 0;
        zzaluVar.zzp = 0L;
        zzaluVar.zzq = false;
        zzaluVar.zzk = false;
        zzaluVar.zzo = false;
        zzaluVar.zzm = null;
        this.zzf = 0;
        this.zzh = 0;
        this.zzg = 0;
        this.zzi = 0;
        this.zzm = false;
    }

    public final long zzd() {
        if (!this.zzm) {
            return this.zzd.zzf[this.zzf];
        }
        zzalu zzaluVar = this.zzb;
        return zzaluVar.zzi[this.zzf];
    }

    public final long zze() {
        return !this.zzm ? this.zzd.zzc[this.zzf] : this.zzb.zzf[this.zzh];
    }

    public final int zzf() {
        return !this.zzm ? this.zzd.zzd[this.zzf] : this.zzb.zzh[this.zzf];
    }

    public final int zzg() {
        int i;
        if (this.zzm) {
            i = this.zzb.zzj[this.zzf] ? 1 : 0;
        } else {
            i = this.zzd.zzg[this.zzf];
        }
        return zzj() != null ? i | 1073741824 : i;
    }

    public final boolean zzh() {
        this.zzf++;
        if (!this.zzm) {
            return false;
        }
        int i = this.zzg + 1;
        this.zzg = i;
        int[] iArr = this.zzb.zzg;
        int i2 = this.zzh;
        if (i != iArr[i2]) {
            return true;
        }
        this.zzh = i2 + 1;
        this.zzg = 0;
        return false;
    }

    public final int zzi(int i, int i2) {
        zzes zzesVar;
        zzalt zzaltVarZzj = zzj();
        if (zzaltVarZzj == null) {
            return 0;
        }
        int i3 = zzaltVarZzj.zzd;
        if (i3 != 0) {
            zzesVar = this.zzb.zzn;
        } else {
            byte[] bArr = zzaltVarZzj.zze;
            String str = zzfk.zza;
            zzes zzesVar2 = this.zzl;
            byte[] bArr2 = bArr;
            int length = bArr2.length;
            zzesVar2.zzb(bArr2, length);
            zzesVar = zzesVar2;
            i3 = length;
        }
        zzalu zzaluVar = this.zzb;
        boolean zZzb = zzaluVar.zzb(this.zzf);
        boolean z = zZzb || i2 != 0;
        zzes zzesVar3 = this.zzk;
        zzesVar3.zzi()[0] = (byte) ((true != z ? 0 : 128) | i3);
        zzesVar3.zzh(0);
        zzags zzagsVar = this.zza;
        zzagsVar.zzd(zzesVar3, 1, 1);
        zzagsVar.zzd(zzesVar, i3, 1);
        if (!z) {
            return i3 + 1;
        }
        if (!zZzb) {
            zzes zzesVar4 = this.zzc;
            zzesVar4.zza(8);
            byte[] bArrZzi = zzesVar4.zzi();
            bArrZzi[0] = 0;
            bArrZzi[1] = 1;
            bArrZzi[2] = 0;
            bArrZzi[3] = (byte) i2;
            bArrZzi[4] = (byte) ((i >> 24) & 255);
            bArrZzi[5] = (byte) ((i >> 16) & 255);
            bArrZzi[6] = (byte) ((i >> 8) & 255);
            bArrZzi[7] = (byte) (i & 255);
            zzagsVar.zzd(zzesVar4, 8, 1);
            return i3 + 9;
        }
        int i4 = i3 + 1;
        zzes zzesVar5 = zzaluVar.zzn;
        int iZzt = zzesVar5.zzt();
        zzesVar5.zzk(-2);
        int i5 = (iZzt * 6) + 2;
        if (i2 != 0) {
            zzes zzesVar6 = this.zzc;
            zzesVar6.zza(i5);
            byte[] bArrZzi2 = zzesVar6.zzi();
            zzesVar5.zzm(bArrZzi2, 0, i5);
            int i6 = (((bArrZzi2[2] & 255) << 8) | (bArrZzi2[3] & 255)) + i2;
            bArrZzi2[2] = (byte) ((i6 >> 8) & 255);
            bArrZzi2[3] = (byte) (i6 & 255);
            zzesVar5 = zzesVar6;
        }
        zzagsVar.zzd(zzesVar5, i5, 1);
        return i4 + i5;
    }

    public final zzalt zzj() {
        if (!this.zzm) {
            return null;
        }
        zzalu zzaluVar = this.zzb;
        zzakv zzakvVar = zzaluVar.zza;
        String str = zzfk.zza;
        int i = zzakvVar.zza;
        zzalt zzaltVarZza = zzaluVar.zzm;
        if (zzaltVarZza == null) {
            zzaltVarZza = this.zzd.zza.zza(i);
        }
        if (zzaltVarZza == null || !zzaltVarZza.zza) {
            return null;
        }
        return zzaltVarZza;
    }

    final /* synthetic */ boolean zzk() {
        return this.zzm;
    }

    final /* synthetic */ void zzl(boolean z) {
        this.zzm = true;
    }
}
