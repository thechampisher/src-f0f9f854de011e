package com.google.android.gms.internal.ads;

import android.util.SparseArray;
import androidx.media3.common.MimeTypes;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaqc implements zzaff {
    private boolean zze;
    private boolean zzf;
    private boolean zzg;
    private long zzh;
    private zzapy zzi;
    private zzafi zzj;
    private boolean zzk;
    private final zzfh zza = new zzfh(0);
    private final zzes zzc = new zzes(4096);
    private final SparseArray zzb = new SparseArray();
    private final zzapz zzd = new zzapz();

    static {
        int i = zzaqb.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        byte[] bArr = new byte[14];
        zzaew zzaewVar = (zzaew) zzafgVar;
        zzaewVar.zzh(bArr, 0, 14, false);
        if ((((bArr[0] & 255) << 24) | ((bArr[1] & 255) << 16) | ((bArr[2] & 255) << 8) | (bArr[3] & 255)) != 442 || (bArr[4] & 196) != 68 || (bArr[6] & 4) != 4 || (bArr[8] & 4) != 4 || (bArr[9] & 1) != 1 || (bArr[12] & 3) != 3) {
            return false;
        }
        zzaewVar.zzj(bArr[13] & 7, false);
        zzaewVar.zzh(bArr, 0, 3, false);
        return ((((bArr[0] & 255) << 16) | ((bArr[1] & 255) << 8)) | (bArr[2] & 255)) == 1;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zzj = zzafiVar;
    }

    /* JADX WARN: Code duplicated, block: B:62:0x012e  */
    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        zzapd zzapfVar;
        zzafi zzafiVar = this.zzj;
        zzafiVar.getClass();
        long jZzo = zzafgVar.zzo();
        if (jZzo != -1) {
            zzapz zzapzVar = this.zzd;
            if (!zzapzVar.zza()) {
                return zzapzVar.zzc(zzafgVar, zzaggVar);
            }
        }
        if (!this.zzk) {
            this.zzk = true;
            zzapz zzapzVar2 = this.zzd;
            if (zzapzVar2.zzd() != -9223372036854775807L) {
                zzapy zzapyVar = new zzapy(zzapzVar2.zzb(), zzapzVar2.zzd(), jZzo);
                this.zzi = zzapyVar;
                this.zzj.zzw(zzapyVar.zza());
            } else {
                zzafiVar.zzw(new zzagi(zzapzVar2.zzd(), 0L));
            }
        }
        zzapy zzapyVar2 = this.zzi;
        if (zzapyVar2 != null && zzapyVar2.zzc()) {
            return zzapyVar2.zzd(zzafgVar, zzaggVar);
        }
        zzafgVar.zzl();
        long jZzm = jZzo != -1 ? jZzo - zzafgVar.zzm() : -1L;
        if (jZzm != -1 && jZzm < 4) {
            return -1;
        }
        zzes zzesVar = this.zzc;
        if (!zzafgVar.zzh(zzesVar.zzi(), 0, 4, true)) {
            return -1;
        }
        zzesVar.zzh(0);
        int iZzB = zzesVar.zzB();
        if (iZzB == 441) {
            return -1;
        }
        if (iZzB == 442) {
            zzafgVar.zzi(zzesVar.zzi(), 0, 10);
            zzesVar.zzh(9);
            zzafgVar.zzf((zzesVar.zzs() & 7) + 14);
            return 0;
        }
        if (iZzB == 443) {
            zzafgVar.zzi(zzesVar.zzi(), 0, 2);
            zzesVar.zzh(0);
            zzafgVar.zzf(zzesVar.zzt() + 6);
            return 0;
        }
        if ((iZzB >> 8) != 1) {
            zzafgVar.zzf(1);
            return 0;
        }
        int i = iZzB & 255;
        SparseArray sparseArray = this.zzb;
        zzaqa zzaqaVar = (zzaqa) sparseArray.get(i);
        if (!this.zze) {
            if (zzaqaVar == null) {
                zzapd zzapdVar = null;
                if (i == 189) {
                    zzapfVar = new zzaot(null, 0, MimeTypes.VIDEO_PS);
                    this.zzf = true;
                    this.zzh = zzafgVar.zzn();
                } else if ((iZzB & 224) == 192) {
                    zzapfVar = new zzapp(null, 0, MimeTypes.VIDEO_PS);
                    this.zzf = true;
                    this.zzh = zzafgVar.zzn();
                } else if ((iZzB & 240) == 224) {
                    zzapfVar = new zzapf(null, MimeTypes.VIDEO_PS);
                    this.zzg = true;
                    this.zzh = zzafgVar.zzn();
                } else if (zzapdVar != null) {
                    zzapdVar.zzb(this.zzj, new zzaqr(Integer.MIN_VALUE, i, 256));
                    zzaqaVar = new zzaqa(zzapdVar, this.zza);
                    sparseArray.put(i, zzaqaVar);
                }
                zzapdVar = zzapfVar;
                if (zzapdVar != null) {
                    zzapdVar.zzb(this.zzj, new zzaqr(Integer.MIN_VALUE, i, 256));
                    zzaqaVar = new zzaqa(zzapdVar, this.zza);
                    sparseArray.put(i, zzaqaVar);
                }
            }
            long j = 1048576;
            if (this.zzf && this.zzg) {
                j = 8192 + this.zzh;
            }
            if (zzafgVar.zzn() > j) {
                this.zze = true;
                this.zzj.zzv();
            }
        }
        zzafgVar.zzi(zzesVar.zzi(), 0, 2);
        zzesVar.zzh(0);
        int iZzt = zzesVar.zzt() + 6;
        if (zzaqaVar == null) {
            zzafgVar.zzf(iZzt);
        } else {
            zzesVar.zza(iZzt);
            zzafgVar.zzc(zzesVar.zzi(), 0, iZzt);
            zzesVar.zzh(6);
            zzaqaVar.zzb(zzesVar);
            zzesVar.zzf(zzesVar.zzj());
        }
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0021  */
    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        zzfh zzfhVar = this.zza;
        if (zzfhVar.zzc() != -9223372036854775807L) {
            long jZza = zzfhVar.zza();
            if (jZza != -9223372036854775807L && jZza != 0 && jZza != j2) {
                zzfhVar.zzd(j2);
            }
        } else {
            zzfhVar.zzd(j2);
        }
        zzapy zzapyVar = this.zzi;
        int i = 0;
        if (zzapyVar != null) {
            zzapyVar.zzb(j2);
        }
        while (true) {
            SparseArray sparseArray = this.zzb;
            if (i >= sparseArray.size()) {
                return;
            }
            ((zzaqa) sparseArray.valueAt(i)).zza();
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }
}
