package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzahy extends zzahx {
    private final zzes zzb;
    private final zzes zzc;
    private int zzd;
    private boolean zze;
    private boolean zzf;
    private int zzg;

    public zzahy(zzags zzagsVar) {
        super(zzagsVar);
        this.zzb = new zzes(zzgo.zza);
        this.zzc = new zzes(4);
    }

    @Override // com.google.android.gms.internal.ads.zzahx
    protected final boolean zza(zzes zzesVar) throws zzahw {
        int iZzs = zzesVar.zzs();
        int i = iZzs >> 4;
        int i2 = iZzs & 15;
        if (i2 == 7) {
            this.zzg = i;
            return i != 5;
        }
        StringBuilder sb = new StringBuilder(String.valueOf(i2).length() + 28);
        sb.append("Video format not supported: ");
        sb.append(i2);
        throw new zzahw(sb.toString());
    }

    @Override // com.google.android.gms.internal.ads.zzahx
    protected final boolean zzb(zzes zzesVar, long j) throws zzat {
        int i;
        int iZzs = zzesVar.zzs();
        long jZzy = zzesVar.zzy();
        if (iZzs == 0) {
            if (!this.zze) {
                zzes zzesVar2 = new zzes(new byte[zzesVar.zzd()]);
                zzesVar.zzm(zzesVar2.zzi(), 0, zzesVar.zzd());
                zzaek zzaekVarZza = zzaek.zza(zzesVar2);
                this.zzd = zzaekVarZza.zzb;
                zzt zztVar = new zzt();
                zztVar.zzm(MimeTypes.VIDEO_FLV);
                zztVar.zzn("video/avc");
                zztVar.zzk(zzaekVarZza.zzl);
                zztVar.zzu(zzaekVarZza.zzc);
                zztVar.zzv(zzaekVarZza.zzd);
                zztVar.zzA(zzaekVarZza.zzk);
                zztVar.zzq(zzaekVarZza.zza);
                this.zza.zzz(zztVar.zzN());
                this.zze = true;
                return false;
            }
        } else if (iZzs == 1 && this.zze) {
            int i2 = this.zzg == 1 ? 1 : 0;
            if (this.zzf) {
                i = i2;
            } else if (i2 != 0) {
                i = 1;
            }
            zzes zzesVar3 = this.zzc;
            byte[] bArrZzi = zzesVar3.zzi();
            bArrZzi[0] = 0;
            bArrZzi[1] = 0;
            bArrZzi[2] = 0;
            int i3 = 4 - this.zzd;
            int i4 = 0;
            while (zzesVar.zzd() > 0) {
                zzesVar.zzm(zzesVar3.zzi(), i3, this.zzd);
                zzesVar3.zzh(0);
                zzes zzesVar4 = this.zzb;
                int iZzH = zzesVar3.zzH();
                zzesVar4.zzh(0);
                zzags zzagsVar = this.zza;
                zzagsVar.zzc(zzesVar4, 4);
                zzagsVar.zzc(zzesVar, iZzH);
                i4 = i4 + 4 + iZzH;
            }
            this.zza.zze(j + (jZzy * 1000), i, i4, 0, null);
            this.zzf = true;
            return true;
        }
        return false;
    }
}
