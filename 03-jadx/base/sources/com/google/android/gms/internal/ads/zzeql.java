package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeql implements zzekx {
    private final zzbiq zza;
    private final zzhbf zzb;
    private final zzfop zzc;
    private final zzequ zzd;

    public zzeql(zzfop zzfopVar, zzhbf zzhbfVar, zzbiq zzbiqVar, zzequ zzequVar) {
        this.zzc = zzfopVar;
        this.zzb = zzhbfVar;
        this.zza = zzbiqVar;
        this.zzd = zzequVar;
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final boolean zza(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        zzfjp zzfjpVar;
        return (this.zza == null || (zzfjpVar = zzfjkVar.zzs) == null || zzfjpVar.zza == null) ? false : true;
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final ListenableFuture zzb(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        zzcfb zzcfbVar = new zzcfb();
        zzeqq zzeqqVar = new zzeqq();
        zzeqqVar.zzd(new zzeqj(this, zzcfbVar, zzfjvVar, zzfjkVar, zzeqqVar));
        zzfjp zzfjpVar = zzfjkVar.zzs;
        final zzbil zzbilVar = new zzbil(zzeqqVar, zzfjpVar.zzb, zzfjpVar.zza);
        zzfoj zzfojVar = zzfoj.CUSTOM_RENDER_SYN;
        zzfop zzfopVar = this.zzc;
        Objects.requireNonNull(zzfopVar);
        return zzfoa.zzd(new zzfnv() { // from class: com.google.android.gms.internal.ads.zzeqk
            @Override // com.google.android.gms.internal.ads.zzfnv
            public final /* synthetic */ void zza() throws RemoteException {
                this.zza.zzc(zzbilVar);
            }
        }, this.zzb, zzfojVar, zzfopVar).zzj(zzfoj.CUSTOM_RENDER_ACK).zze(zzcfbVar).zzi();
    }

    final /* synthetic */ void zzc(zzbil zzbilVar) throws RemoteException {
        this.zza.zze(zzbilVar);
    }

    final /* synthetic */ zzequ zzd() {
        return this.zzd;
    }
}
