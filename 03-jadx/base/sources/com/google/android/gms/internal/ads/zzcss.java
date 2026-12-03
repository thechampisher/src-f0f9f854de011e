package com.google.android.gms.internal.ads;

import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcss implements zzdbz {
    private final zzfjn zza;
    private final zzfjv zzb;
    private final zzfrb zzc;
    private final zzfrf zzd;

    public zzcss(zzfjv zzfjvVar, zzfrf zzfrfVar, zzfrb zzfrbVar) {
        this.zzb = zzfjvVar;
        this.zzd = zzfrfVar;
        this.zzc = zzfrbVar;
        this.zza = zzfjvVar.zzb.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzdbz
    public final void zzdJ(com.google.android.gms.ads.internal.client.zze zzeVar) {
        List list = this.zza.zza;
        this.zzd.zza(this.zzc.zza(this.zzb, null, list), null);
    }
}
