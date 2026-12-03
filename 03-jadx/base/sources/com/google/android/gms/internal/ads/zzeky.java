package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeky implements zzekx {
    public final zzekx zza;
    private final zzgsa zzb;

    public zzeky(zzekx zzekxVar, zzgsa zzgsaVar) {
        this.zza = zzekxVar;
        this.zzb = zzgsaVar;
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final boolean zza(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        return this.zza.zza(zzfjvVar, zzfjkVar);
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final ListenableFuture zzb(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        return zzhav.zzk(this.zza.zzb(zzfjvVar, zzfjkVar), this.zzb, zzcew.zza);
    }
}
