package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdtv implements zzhas {
    final /* synthetic */ zzfjk zza;
    final /* synthetic */ zzfjn zzb;
    final /* synthetic */ zzcso zzc;
    final /* synthetic */ zzduc zzd;

    zzdtv(zzduc zzducVar, zzfjk zzfjkVar, zzfjn zzfjnVar, zzcso zzcsoVar) {
        this.zza = zzfjkVar;
        this.zzb = zzfjnVar;
        this.zzc = zzcsoVar;
        Objects.requireNonNull(zzducVar);
        this.zzd = zzducVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzcjz zzcjzVar = (zzcjz) obj;
        zzfjk zzfjkVar = this.zza;
        zzcjzVar.zzaD(zzfjkVar, this.zzb);
        zzclx zzclxVarZzP = zzcjzVar.zzP();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzly)).booleanValue() && zzclxVarZzP != null) {
            zzcso zzcsoVar = this.zzc;
            zzduc zzducVar = this.zzd;
            zzclxVarZzP.zzd(zzcsoVar, zzducVar.zzm(), zzducVar.zzn());
            zzclxVarZzP.zze(zzcsoVar, zzducVar.zzm(), zzducVar.zzl());
        }
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzox)).booleanValue() || zzclxVarZzP == null) {
            return;
        }
        zzclxVarZzP.zzb(zzfjkVar);
    }
}
