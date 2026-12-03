package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcpa implements zzegu {
    private final zzcoc zza;
    private final zzcoz zzb;
    private zzefb zzc;

    /* synthetic */ zzcpa(zzcoc zzcocVar, zzcoz zzcozVar, byte[] bArr) {
        this.zza = zzcocVar;
        this.zzb = zzcozVar;
    }

    @Override // com.google.android.gms.internal.ads.zzegu
    public final zzegv zza() {
        zzimc.zzc(this.zzc, zzefb.class);
        return new zzcpb(this.zza, this.zzb, this.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzegu
    public final /* bridge */ /* synthetic */ zzegu zzb(zzefb zzefbVar) {
        this.zzc = zzefbVar;
        return this;
    }
}
