package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzagb implements zzagj {
    private final zzeg zza;
    private final zzeg zzb;
    private long zzc;

    public zzagb(long[] jArr, long[] jArr2, long j) {
        int length = jArr.length;
        int length2 = jArr2.length;
        zzgsj.zza(length == length2);
        if (length2 <= 0 || jArr2[0] <= 0) {
            this.zza = new zzeg(length2);
            this.zzb = new zzeg(length2);
        } else {
            int i = length2 + 1;
            zzeg zzegVar = new zzeg(i);
            this.zza = zzegVar;
            zzeg zzegVar2 = new zzeg(i);
            this.zzb = zzegVar2;
            zzegVar.zza(0L);
            zzegVar2.zza(0L);
        }
        this.zza.zzb(jArr);
        this.zzb.zzb(jArr2);
        this.zzc = j;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final long zza() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final boolean zzb() {
        return this.zzb.zzd() > 0;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final zzagh zzc(long j) {
        zzeg zzegVar = this.zzb;
        if (zzegVar.zzd() == 0) {
            zzagk zzagkVar = zzagk.zza;
            return new zzagh(zzagkVar, zzagkVar);
        }
        int iZzn = zzfk.zzn(zzegVar, j, true, true);
        long jZzc = zzegVar.zzc(iZzn);
        zzeg zzegVar2 = this.zza;
        zzagk zzagkVar2 = new zzagk(jZzc, zzegVar2.zzc(iZzn));
        if (zzagkVar2.zzb == j || iZzn == zzegVar.zzd() - 1) {
            return new zzagh(zzagkVar2, zzagkVar2);
        }
        int i = iZzn + 1;
        return new zzagh(zzagkVar2, new zzagk(zzegVar.zzc(i), zzegVar2.zzc(i)));
    }
}
