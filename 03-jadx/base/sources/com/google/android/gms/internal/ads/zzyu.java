package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzyu extends zzwh {
    private final zzak zzc;

    private zzyu(zzbf zzbfVar, zzak zzakVar) {
        super(zzbfVar);
        this.zzc = zzakVar;
    }

    public static zzyu zzp(zzbf zzbfVar, zzak zzakVar) {
        return zzbfVar instanceof zzyu ? new zzyu(((zzyu) zzbfVar).zzb, zzakVar) : new zzyu(zzbfVar, zzakVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwh, com.google.android.gms.internal.ads.zzbf
    public final zzbe zzb(int i, zzbe zzbeVar, long j) {
        this.zzb.zzb(i, zzbeVar, j);
        zzak zzakVar = this.zzc;
        zzbeVar.zzd = zzakVar;
        zzag zzagVar = zzakVar.zzb;
        zzbeVar.zzc = null;
        return zzbeVar;
    }
}
