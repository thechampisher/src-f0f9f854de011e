package com.google.android.gms.internal.ads;

import android.view.View;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzequ {
    private final zzdml zza;

    public zzequ(zzdml zzdmlVar) {
        this.zza = zzdmlVar;
    }

    public final /* bridge */ /* synthetic */ Object zza(zzfjv zzfjvVar, zzfjk zzfjkVar, View view, zzeqq zzeqqVar) {
        zzeqs zzeqsVar = new zzeqs(this, new zzeqr(this, zzfjkVar));
        zzdlf zzdlfVarZzd = this.zza.zzd(new zzcxo(zzfjvVar, zzfjkVar, null), zzeqsVar);
        zzeqqVar.zzd(new zzeqt(this, zzdlfVarZzd));
        return zzdlfVarZzd.zzh();
    }
}
