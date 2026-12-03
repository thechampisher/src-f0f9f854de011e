package com.google.android.gms.internal.ads;

import android.content.res.Resources;
import android.text.TextUtils;
import androidx.media3.common.MimeTypes;
import androidx.media3.exoplayer.RendererCapabilities;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzzg extends zzaab implements Comparable {
    private final int zze;
    private final boolean zzf;
    private final String zzg;
    private final zzzu zzh;
    private final boolean zzi;
    private final int zzj;
    private final int zzk;
    private final int zzl;
    private final int zzm;
    private final boolean zzn;
    private final int zzo;
    private final int zzp;
    private final boolean zzq;
    private final int zzr;
    private final int zzs;
    private final int zzt;
    private final int zzu;
    private final boolean zzv;
    private final boolean zzw;
    private final boolean zzx;

    public zzzg(int i, zzbg zzbgVar, int i2, zzzu zzzuVar, int i3, boolean z, zzgsk zzgskVar, int i4) {
        int i5;
        int iZzj;
        int iHashCode;
        int i6;
        int iZzj2;
        boolean z2;
        super(i, zzbgVar, i2);
        this.zzh = zzzuVar;
        int i7 = 1;
        int i8 = true != zzzuVar.zzT ? 16 : 24;
        boolean z3 = zzzuVar.zzP;
        this.zzg = zzaaj.zzi(this.zzd.zzd);
        this.zzi = zzmv.zzac(i3, false);
        int i9 = 0;
        while (true) {
            i5 = Integer.MAX_VALUE;
            if (i9 >= zzzuVar.zzq.size()) {
                iZzj = 0;
                i9 = Integer.MAX_VALUE;
                break;
            } else {
                iZzj = zzaaj.zzj(this.zzd, (String) zzzuVar.zzq.get(i9), false);
                if (iZzj > 0) {
                    break;
                } else {
                    i9++;
                }
            }
        }
        this.zzk = i9;
        this.zzj = iZzj;
        int i10 = this.zzd.zzf;
        int i11 = zzzuVar.zzs;
        this.zzl = zzaaj.zzm(i10, 0);
        this.zzm = zzaaj.zzn(this.zzd, zzzuVar.zzr);
        zzv zzvVar = this.zzd;
        int i12 = zzvVar.zzf;
        this.zzn = i12 == 0 || (i12 & 1) != 0;
        this.zzq = 1 == (zzvVar.zze & 1);
        String str = zzvVar.zzo;
        this.zzx = str != null && ((iHashCode = str.hashCode()) == -2123537834 ? str.equals("audio/eac3-joc") : !(iHashCode == 187078297 ? !str.equals("audio/ac4") : !(iHashCode == 1504698186 && str.equals(MimeTypes.AUDIO_IAMF))));
        this.zzr = zzvVar.zzG;
        this.zzs = zzvVar.zzH;
        this.zzt = zzvVar.zzj;
        int i13 = zzvVar.zzj;
        this.zzf = (i13 == -1 || i13 <= zzzuVar.zzu) && ((i6 = zzvVar.zzG) == -1 || i6 <= zzzuVar.zzt) && zzgskVar.zza(zzvVar);
        String str2 = zzfk.zza;
        String[] strArrSplit = Resources.getSystem().getConfiguration().getLocales().toLanguageTags().split(",", -1);
        for (int i14 = 0; i14 < strArrSplit.length; i14++) {
            strArrSplit[i14] = zzfk.zzh(strArrSplit[i14]);
        }
        int i15 = 0;
        while (true) {
            if (i15 >= strArrSplit.length) {
                iZzj2 = 0;
                i15 = Integer.MAX_VALUE;
                break;
            } else {
                iZzj2 = zzaaj.zzj(this.zzd, strArrSplit[i15], false);
                if (iZzj2 > 0) {
                    break;
                } else {
                    i15++;
                }
            }
        }
        this.zzo = i15;
        this.zzp = iZzj2;
        for (int i16 = 0; i16 < zzzuVar.zzv.size(); i16++) {
            String str3 = this.zzd.zzo;
            if (str3 != null && str3.equals(zzzuVar.zzv.get(i16))) {
                i5 = i16;
                break;
            }
        }
        this.zzu = i5;
        this.zzv = (i3 & RendererCapabilities.DECODER_SUPPORT_MASK) == 128;
        this.zzw = (i3 & 64) == 64;
        zzzu zzzuVar2 = this.zzh;
        if (zzmv.zzac(i3, zzzuVar2.zzV) && ((z2 = this.zzf) || zzzuVar2.zzO)) {
            int i17 = zzzuVar2.zzw.zzb;
            if (zzmv.zzac(i3, false) && z2 && this.zzd.zzj != -1) {
                boolean z4 = zzzuVar2.zzG;
                boolean z5 = zzzuVar2.zzF;
                if ((zzzuVar2.zzX || !z) && (i8 & i3) != 0) {
                    i7 = 2;
                }
            }
        } else {
            i7 = 0;
        }
        this.zze = i7;
    }

    @Override // com.google.android.gms.internal.ads.zzaab
    public final int zza() {
        return this.zze;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: zzb, reason: merged with bridge method [inline-methods] */
    public final int compareTo(zzzg zzzgVar) {
        boolean z = this.zzf;
        zzgxg zzgxgVarZza = (z && this.zzi) ? zzaaj.zzc : zzaaj.zzc.zza();
        zzguz zzguzVarZza = zzguz.zzg().zzd(this.zzi, zzzgVar.zzi).zza(Integer.valueOf(this.zzk), Integer.valueOf(zzzgVar.zzk), zzgxg.zzb().zza()).zzb(this.zzj, zzzgVar.zzj).zzb(this.zzl, zzzgVar.zzl).zza(Integer.valueOf(this.zzm), Integer.valueOf(zzzgVar.zzm), zzgxg.zzb().zza()).zzd(this.zzq, zzzgVar.zzq).zzd(this.zzn, zzzgVar.zzn).zza(Integer.valueOf(this.zzo), Integer.valueOf(zzzgVar.zzo), zzgxg.zzb().zza()).zzb(this.zzp, zzzgVar.zzp).zzd(z, zzzgVar.zzf).zza(Integer.valueOf(this.zzu), Integer.valueOf(zzzgVar.zzu), zzgxg.zzb().zza());
        boolean z2 = this.zzh.zzF;
        zzguz zzguzVarZza2 = zzguzVarZza.zzd(this.zzv, zzzgVar.zzv).zzd(this.zzw, zzzgVar.zzw).zzd(this.zzx, zzzgVar.zzx).zza(Integer.valueOf(this.zzr), Integer.valueOf(zzzgVar.zzr), zzgxgVarZza).zza(Integer.valueOf(this.zzs), Integer.valueOf(zzzgVar.zzs), zzgxgVarZza);
        if (Objects.equals(this.zzg, zzzgVar.zzg)) {
            zzguzVarZza2 = zzguzVarZza2.zza(Integer.valueOf(this.zzt), Integer.valueOf(zzzgVar.zzt), zzgxgVarZza);
        }
        return zzguzVarZza2.zze();
    }

    @Override // com.google.android.gms.internal.ads.zzaab
    public final /* bridge */ /* synthetic */ boolean zzc(zzaab zzaabVar) {
        String str;
        zzzu zzzuVar = this.zzh;
        zzzg zzzgVar = (zzzg) zzaabVar;
        boolean z = zzzuVar.zzR;
        zzv zzvVar = this.zzd;
        int i = zzvVar.zzG;
        if (i == -1) {
            return false;
        }
        zzv zzvVar2 = zzzgVar.zzd;
        if (i != zzvVar2.zzG || (str = zzvVar.zzo) == null || !TextUtils.equals(str, zzvVar2.zzo)) {
            return false;
        }
        boolean z2 = zzzuVar.zzQ;
        int i2 = zzvVar.zzH;
        if (i2 == -1 || i2 != zzvVar2.zzH) {
            return false;
        }
        boolean z3 = zzzuVar.zzS;
        return this.zzv == zzzgVar.zzv && this.zzw == zzzgVar.zzw;
    }
}
