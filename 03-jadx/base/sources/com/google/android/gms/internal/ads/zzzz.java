package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzzz extends zzaab implements Comparable {
    private final int zze;
    private final boolean zzf;
    private final boolean zzg;
    private final boolean zzh;
    private final int zzi;
    private final int zzj;
    private final int zzk;
    private final int zzl;
    private final int zzm;
    private final boolean zzn;

    public zzzz(int i, zzbg zzbgVar, int i2, zzzu zzzuVar, int i3, String str, String str2) {
        int iZzj;
        int i4;
        boolean z;
        super(i, zzbgVar, i2);
        int i5 = 0;
        this.zzf = zzmv.zzac(i3, false);
        int i6 = this.zzd.zze;
        int i7 = zzzuVar.zzC;
        this.zzg = 1 == (i6 & 1);
        this.zzh = (i6 & 2) != 0;
        zzgvm zzgvmVarZzj = str2 != null ? zzgvm.zzj(str2) : zzzuVar.zzy.isEmpty() ? zzgvm.zzj("") : zzzuVar.zzy;
        int i8 = 0;
        while (true) {
            if (i8 >= zzgvmVarZzj.size()) {
                iZzj = 0;
                i8 = Integer.MAX_VALUE;
                break;
            }
            zzv zzvVar = this.zzd;
            String str3 = (String) zzgvmVarZzj.get(i8);
            boolean z2 = zzzuVar.zzD;
            iZzj = zzaaj.zzj(zzvVar, str3, false);
            if (iZzj > 0) {
                break;
            } else {
                i8++;
            }
        }
        this.zzi = i8;
        this.zzj = iZzj;
        if (str2 != null) {
            i4 = 1088;
        } else {
            int i9 = zzzuVar.zzA;
            i4 = 0;
        }
        int iZzm = zzaaj.zzm(this.zzd.zzf, i4);
        this.zzk = iZzm;
        zzv zzvVar2 = this.zzd;
        this.zzn = (1088 & zzvVar2.zzf) != 0;
        int iZzn = zzaaj.zzn(zzvVar2, zzzuVar.zzz);
        this.zzl = iZzn;
        int iZzj2 = zzaaj.zzj(this.zzd, str, zzaaj.zzi(str) == null);
        this.zzm = iZzj2;
        if (iZzj > 0 || ((zzzuVar.zzy.isEmpty() && iZzm > 0) || ((zzzuVar.zzy.isEmpty() && iZzn != Integer.MAX_VALUE) || this.zzg || (this.zzh && iZzj2 > 0)))) {
            z = true;
        } else {
            boolean z3 = zzzuVar.zzx;
            z = false;
        }
        if (zzmv.zzac(i3, zzzuVar.zzV) && z) {
            i5 = 1;
        }
        this.zze = i5;
    }

    @Override // com.google.android.gms.internal.ads.zzaab
    public final int zza() {
        return this.zze;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: zzb, reason: merged with bridge method [inline-methods] */
    public final int compareTo(zzzz zzzzVar) {
        zzguz zzguzVarZza = zzguz.zzg().zzd(this.zzf, zzzzVar.zzf).zza(Integer.valueOf(this.zzi), Integer.valueOf(zzzzVar.zzi), zzgxg.zzb().zza());
        int i = this.zzj;
        zzguz zzguzVarZzb = zzguzVarZza.zzb(i, zzzzVar.zzj);
        int i2 = this.zzk;
        zzguz zzguzVarZzb2 = zzguzVarZzb.zzb(i2, zzzzVar.zzk).zza(Integer.valueOf(this.zzl), Integer.valueOf(zzzzVar.zzl), zzgxg.zzb().zza()).zzd(this.zzg, zzzzVar.zzg).zza(Boolean.valueOf(this.zzh), Boolean.valueOf(zzzzVar.zzh), i == 0 ? zzgxg.zzb() : zzgxg.zzb().zza()).zzb(this.zzm, zzzzVar.zzm);
        if (i2 == 0) {
            zzguzVarZzb2 = zzguzVarZzb2.zzc(this.zzn, zzzzVar.zzn);
        }
        return zzguzVarZzb2.zze();
    }

    @Override // com.google.android.gms.internal.ads.zzaab
    public final /* bridge */ /* synthetic */ boolean zzc(zzaab zzaabVar) {
        return false;
    }
}
