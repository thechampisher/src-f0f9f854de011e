package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzkw implements zzlz {
    private final Object zza;
    private zzbf zzb;

    public zzkw(Object obj, zzwo zzwoVar) {
        this.zza = obj;
        this.zzb = zzwoVar.zzz();
    }

    @Override // com.google.android.gms.internal.ads.zzlz
    public final Object zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzlz
    public final zzbf zzb() {
        return this.zzb;
    }

    public final void zzc(zzbf zzbfVar) {
        this.zzb = zzbfVar;
    }
}
