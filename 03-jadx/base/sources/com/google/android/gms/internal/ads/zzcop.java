package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcop implements zzeaa {
    private final zzcoc zza;
    private final zzcos zzb;
    private Long zzc;
    private String zzd;

    /* synthetic */ zzcop(zzcoc zzcocVar, zzcos zzcosVar, byte[] bArr) {
        this.zza = zzcocVar;
        this.zzb = zzcosVar;
    }

    @Override // com.google.android.gms.internal.ads.zzeaa
    public final zzeab zza() {
        zzimc.zzc(this.zzc, Long.class);
        zzimc.zzc(this.zzd, String.class);
        return new zzcoq(this.zza, this.zzb, this.zzc, this.zzd);
    }

    @Override // com.google.android.gms.internal.ads.zzeaa
    public final /* bridge */ /* synthetic */ zzeaa zzc(long j) {
        this.zzc = Long.valueOf(j);
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzeaa
    public final /* bridge */ /* synthetic */ zzeaa zzb(String str) {
        str.getClass();
        this.zzd = str;
        return this;
    }
}
