package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import com.google.common.base.Ascii;
import java.util.ArrayList;
import java.util.Arrays;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzapk implements zzapd {
    private final zzaqg zza;
    private long zzf;
    private String zzh;
    private zzags zzi;
    private zzapj zzj;
    private boolean zzk;
    private boolean zzm;
    private final String zzb = MimeTypes.VIDEO_MP2T;
    private final boolean[] zzg = new boolean[3];
    private final zzapu zzc = new zzapu(7, 128);
    private final zzapu zzd = new zzapu(8, 128);
    private final zzapu zze = new zzapu(6, 128);
    private long zzl = -9223372036854775807L;
    private final zzes zzn = new zzes();

    public zzapk(zzaqg zzaqgVar, boolean z, boolean z2, String str) {
        this.zza = zzaqgVar;
    }

    @RequiresNonNull({"sampleReader"})
    private final void zzf(long j, int i, long j2) {
        if (!this.zzk) {
            this.zzc.zzc(i);
            this.zzd.zzc(i);
        }
        this.zze.zzc(i);
        this.zzj.zzd(j, i, j2, this.zzm);
    }

    @RequiresNonNull({"sampleReader"})
    private final void zzg(byte[] bArr, int i, int i2) {
        if (!this.zzk) {
            this.zzc.zzd(bArr, i, i2);
            this.zzd.zzd(bArr, i, i2);
        }
        this.zze.zzd(bArr, i, i2);
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zza() {
        this.zzf = 0L;
        this.zzm = false;
        this.zzl = -9223372036854775807L;
        zzgo.zzj(this.zzg);
        this.zzc.zza();
        this.zzd.zza();
        this.zze.zza();
        this.zza.zze();
        zzapj zzapjVar = this.zzj;
        if (zzapjVar != null) {
            zzapjVar.zzc();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzb(zzafi zzafiVar, zzaqr zzaqrVar) {
        zzaqrVar.zza();
        this.zzh = zzaqrVar.zzc();
        this.zzi = zzafiVar.zzu(zzaqrVar.zzb(), 2);
        this.zzj = new zzapj(this.zzi, false, false);
        this.zza.zza(zzafiVar, zzaqrVar);
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzc(long j, int i) {
        this.zzl = j;
        int i2 = i & 2;
        this.zzm = (i2 != 0) | this.zzm;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0041  */
    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzd(zzes zzesVar) {
        int i;
        int i2;
        this.zzi.getClass();
        String str = zzfk.zza;
        int iZzg = zzesVar.zzg();
        int iZze = zzesVar.zze();
        byte[] bArrZzi = zzesVar.zzi();
        this.zzf += (long) zzesVar.zzd();
        this.zzi.zzc(zzesVar, zzesVar.zzd());
        while (true) {
            int iZzi = zzgo.zzi(bArrZzi, iZzg, iZze, this.zzg);
            if (iZzi == iZze) {
                zzg(bArrZzi, iZzg, iZze);
                return;
            }
            int i3 = bArrZzi[iZzi + 3] & Ascii.US;
            if (iZzi > 0) {
                int i4 = iZzi - 1;
                if (bArrZzi[i4] == 0) {
                    i2 = 4;
                    i = i4;
                } else {
                    i = iZzi;
                    i2 = 3;
                }
            } else {
                i = iZzi;
                i2 = 3;
            }
            int i5 = i - iZzg;
            if (i5 > 0) {
                zzg(bArrZzi, iZzg, i);
            }
            int i6 = iZze - i;
            long j = this.zzf - ((long) i6);
            zzh(j, i6, i5 < 0 ? -i5 : 0, this.zzl);
            zzf(j, i3, this.zzl);
            iZzg = i + i2;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zze(boolean z) {
        this.zzi.getClass();
        String str = zzfk.zza;
        if (z) {
            this.zza.zzd();
            zzh(this.zzf, 0, 0, this.zzl);
            zzf(this.zzf, 9, this.zzl);
            zzh(this.zzf, 0, 0, this.zzl);
        }
    }

    @RequiresNonNull({"output", "sampleReader"})
    private final void zzh(long j, int i, int i2, long j2) {
        if (!this.zzk) {
            zzapu zzapuVar = this.zzc;
            zzapuVar.zze(i2);
            zzapu zzapuVar2 = this.zzd;
            zzapuVar2.zze(i2);
            if (this.zzk) {
                if (zzapuVar.zzb()) {
                    zzgn zzgnVarZze = zzgo.zze(zzapuVar.zza, 4, zzapuVar.zzb);
                    this.zza.zzb(zzgnVarZze.zzm);
                    this.zzj.zza(zzgnVarZze);
                    zzapuVar.zza();
                } else if (zzapuVar2.zzb()) {
                    this.zzj.zzb(zzgo.zzh(zzapuVar2.zza, 4, zzapuVar2.zzb));
                    zzapuVar2.zza();
                }
            } else if (zzapuVar.zzb() && zzapuVar2.zzb()) {
                ArrayList arrayList = new ArrayList();
                arrayList.add(Arrays.copyOf(zzapuVar.zza, zzapuVar.zzb));
                arrayList.add(Arrays.copyOf(zzapuVar2.zza, zzapuVar2.zzb));
                zzgn zzgnVarZze2 = zzgo.zze(zzapuVar.zza, 4, zzapuVar.zzb);
                zzgm zzgmVarZzh = zzgo.zzh(zzapuVar2.zza, 4, zzapuVar2.zzb);
                String strZzb = zzdp.zzb(zzgnVarZze2.zza, zzgnVarZze2.zzb, zzgnVarZze2.zzc);
                zzags zzagsVar = this.zzi;
                zzt zztVar = new zzt();
                zztVar.zza(this.zzh);
                zztVar.zzm(this.zzb);
                zztVar.zzn("video/avc");
                zztVar.zzk(strZzb);
                zztVar.zzu(zzgnVarZze2.zze);
                zztVar.zzv(zzgnVarZze2.zzf);
                zzh zzhVar = new zzh();
                zzhVar.zza(zzgnVarZze2.zzj);
                zzhVar.zzb(zzgnVarZze2.zzk);
                zzhVar.zzc(zzgnVarZze2.zzl);
                zzhVar.zze(zzgnVarZze2.zzh + 8);
                zzhVar.zzf(zzgnVarZze2.zzi + 8);
                zztVar.zzD(zzhVar.zzg());
                zztVar.zzA(zzgnVarZze2.zzg);
                zztVar.zzq(arrayList);
                int i3 = zzgnVarZze2.zzm;
                zztVar.zzp(i3);
                zzagsVar.zzz(zztVar.zzN());
                this.zzk = true;
                this.zza.zzb(i3);
                this.zzj.zza(zzgnVarZze2);
                this.zzj.zzb(zzgmVarZzh);
                zzapuVar.zza();
                zzapuVar2.zza();
            }
        }
        zzapu zzapuVar3 = this.zze;
        if (zzapuVar3.zze(i2)) {
            int iZza = zzgo.zza(zzapuVar3.zza, zzapuVar3.zzb);
            zzes zzesVar = this.zzn;
            zzesVar.zzb(zzapuVar3.zza, iZza);
            zzesVar.zzh(4);
            this.zza.zzc(j2, zzesVar);
        }
        if (this.zzj.zze(j, i, this.zzk)) {
            this.zzm = false;
        }
    }
}
