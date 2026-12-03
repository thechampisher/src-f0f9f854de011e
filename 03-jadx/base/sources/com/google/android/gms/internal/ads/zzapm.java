package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.util.Collections;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzapm implements zzapd {
    private final zzaqg zza;
    private String zzb;
    private zzags zzc;
    private zzapl zzd;
    private boolean zze;
    private long zzl;
    private final boolean[] zzf = new boolean[3];
    private final zzapu zzg = new zzapu(32, 128);
    private final zzapu zzh = new zzapu(33, 128);
    private final zzapu zzi = new zzapu(34, 128);
    private final zzapu zzj = new zzapu(39, 128);
    private final zzapu zzk = new zzapu(40, 128);
    private long zzm = -9223372036854775807L;
    private final zzes zzn = new zzes();

    public zzapm(zzaqg zzaqgVar, String str) {
        this.zza = zzaqgVar;
    }

    @RequiresNonNull({"sampleReader"})
    private final void zzf(long j, int i, int i2, long j2) {
        this.zzd.zzb(j, i, i2, j2, this.zze);
        if (!this.zze) {
            this.zzg.zzc(i2);
            this.zzh.zzc(i2);
            this.zzi.zzc(i2);
        }
        this.zzj.zzc(i2);
        this.zzk.zzc(i2);
    }

    @RequiresNonNull({"sampleReader"})
    private final void zzg(byte[] bArr, int i, int i2) {
        this.zzd.zzc(bArr, i, i2);
        if (!this.zze) {
            this.zzg.zzd(bArr, i, i2);
            this.zzh.zzd(bArr, i, i2);
            this.zzi.zzd(bArr, i, i2);
        }
        this.zzj.zzd(bArr, i, i2);
        this.zzk.zzd(bArr, i, i2);
    }

    @RequiresNonNull({"output", "sampleReader"})
    private final void zzh(long j, int i, int i2, long j2) {
        this.zzd.zzd(j, i, this.zze);
        if (!this.zze) {
            zzapu zzapuVar = this.zzg;
            zzapuVar.zze(i2);
            zzapu zzapuVar2 = this.zzh;
            zzapuVar2.zze(i2);
            zzapu zzapuVar3 = this.zzi;
            zzapuVar3.zze(i2);
            if (zzapuVar.zzb() && zzapuVar2.zzb() && zzapuVar3.zzb()) {
                String str = this.zzb;
                int i3 = zzapuVar.zzb;
                byte[] bArr = new byte[zzapuVar2.zzb + i3 + zzapuVar3.zzb];
                System.arraycopy(zzapuVar.zza, 0, bArr, 0, i3);
                System.arraycopy(zzapuVar2.zza, 0, bArr, zzapuVar.zzb, zzapuVar2.zzb);
                System.arraycopy(zzapuVar3.zza, 0, bArr, zzapuVar.zzb + zzapuVar2.zzb, zzapuVar3.zzb);
                String strZzc = null;
                zzgi zzgiVarZzg = zzgo.zzg(zzapuVar2.zza, 3, zzapuVar2.zzb, null);
                zzgd zzgdVar = zzgiVarZzg.zzb;
                if (zzgdVar != null) {
                    int i4 = zzgdVar.zzf;
                    int[] iArr = zzgdVar.zze;
                    int i5 = zzgdVar.zzd;
                    strZzc = zzdp.zzc(zzgdVar.zza, zzgdVar.zzb, zzgdVar.zzc, i5, iArr, i4);
                }
                zzt zztVar = new zzt();
                zztVar.zza(str);
                zztVar.zzm(MimeTypes.VIDEO_MP2T);
                zztVar.zzn("video/hevc");
                zztVar.zzk(strZzc);
                zztVar.zzu(zzgiVarZzg.zze);
                zztVar.zzv(zzgiVarZzg.zzf);
                zztVar.zzw(zzgiVarZzg.zzg);
                zztVar.zzx(zzgiVarZzg.zzh);
                zzh zzhVar = new zzh();
                zzhVar.zza(zzgiVarZzg.zzk);
                zzhVar.zzb(zzgiVarZzg.zzl);
                zzhVar.zzc(zzgiVarZzg.zzm);
                zzhVar.zze(zzgiVarZzg.zzc + 8);
                zzhVar.zzf(zzgiVarZzg.zzd + 8);
                zztVar.zzD(zzhVar.zzg());
                zztVar.zzA(zzgiVarZzg.zzi);
                zztVar.zzp(zzgiVarZzg.zzj);
                zztVar.zzE(zzgiVarZzg.zza + 1);
                zztVar.zzq(Collections.singletonList(bArr));
                zzv zzvVarZzN = zztVar.zzN();
                this.zzc.zzz(zzvVarZzN);
                int i6 = zzvVarZzN.zzq;
                zzgsj.zzi(i6 != -1);
                this.zza.zzb(i6);
                this.zze = true;
            }
        }
        zzapu zzapuVar4 = this.zzj;
        if (zzapuVar4.zze(i2)) {
            int iZza = zzgo.zza(zzapuVar4.zza, zzapuVar4.zzb);
            zzes zzesVar = this.zzn;
            zzesVar.zzb(zzapuVar4.zza, iZza);
            zzesVar.zzk(5);
            this.zza.zzc(j2, zzesVar);
        }
        zzapu zzapuVar5 = this.zzk;
        if (zzapuVar5.zze(i2)) {
            int iZza2 = zzgo.zza(zzapuVar5.zza, zzapuVar5.zzb);
            zzes zzesVar2 = this.zzn;
            zzesVar2.zzb(zzapuVar5.zza, iZza2);
            zzesVar2.zzk(5);
            this.zza.zzc(j2, zzesVar2);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zza() {
        this.zzl = 0L;
        this.zzm = -9223372036854775807L;
        zzgo.zzj(this.zzf);
        this.zzg.zza();
        this.zzh.zza();
        this.zzi.zza();
        this.zzj.zza();
        this.zzk.zza();
        this.zza.zze();
        zzapl zzaplVar = this.zzd;
        if (zzaplVar != null) {
            zzaplVar.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzb(zzafi zzafiVar, zzaqr zzaqrVar) {
        zzaqrVar.zza();
        this.zzb = zzaqrVar.zzc();
        this.zzc = zzafiVar.zzu(zzaqrVar.zzb(), 2);
        this.zzd = new zzapl(this.zzc);
        this.zza.zza(zzafiVar, zzaqrVar);
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzc(long j, int i) {
        this.zzm = j;
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzd(zzes zzesVar) {
        this.zzc.getClass();
        String str = zzfk.zza;
        while (zzesVar.zzd() > 0) {
            int iZzg = zzesVar.zzg();
            int iZze = zzesVar.zze();
            byte[] bArrZzi = zzesVar.zzi();
            this.zzl += (long) zzesVar.zzd();
            this.zzc.zzc(zzesVar, zzesVar.zzd());
            while (iZzg < iZze) {
                int iZzi = zzgo.zzi(bArrZzi, iZzg, iZze, this.zzf);
                if (iZzi == iZze) {
                    zzg(bArrZzi, iZzg, iZze);
                    return;
                }
                int i = bArrZzi[iZzi + 3] & 126;
                int i2 = 3;
                if (iZzi > 0) {
                    int i3 = iZzi - 1;
                    if (bArrZzi[i3] == 0) {
                        i2 = 4;
                        iZzi = i3;
                    }
                }
                int i4 = iZzi - iZzg;
                if (i4 > 0) {
                    zzg(bArrZzi, iZzg, iZzi);
                }
                int i5 = iZze - iZzi;
                long j = this.zzl - ((long) i5);
                zzh(j, i5, i4 < 0 ? -i4 : 0, this.zzm);
                zzf(j, i5, i >> 1, this.zzm);
                iZzg = iZzi + i2;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zze(boolean z) {
        this.zzc.getClass();
        String str = zzfk.zza;
        if (z) {
            this.zza.zzd();
            zzh(this.zzl, 0, 0, this.zzm);
            zzf(this.zzl, 0, 48, this.zzm);
        }
    }
}
