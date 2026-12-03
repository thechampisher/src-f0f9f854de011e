package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import android.view.View;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeqg implements zzekx {
    private final Context zza;
    private final zzcvv zzb;
    private final zzbiq zzc;
    private final zzhbf zzd;
    private final zzfop zze;

    public zzeqg(Context context, zzcvv zzcvvVar, zzfop zzfopVar, zzhbf zzhbfVar, zzbiq zzbiqVar) {
        this.zza = context;
        this.zzb = zzcvvVar;
        this.zze = zzfopVar;
        this.zzd = zzhbfVar;
        this.zzc = zzbiqVar;
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final boolean zza(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        zzfjp zzfjpVar;
        return (this.zzc == null || (zzfjpVar = zzfjkVar.zzs) == null || zzfjpVar.zza == null) ? false : true;
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final ListenableFuture zzb(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        zzeqc zzeqcVar = new zzeqc(this, new View(this.zza), null, zzeqe.zza, (zzfjl) zzfjkVar.zzu.get(0));
        zzcur zzcurVarZzf = this.zzb.zzf(new zzcxo(zzfjvVar, zzfjkVar, null), zzeqcVar);
        zzeqf zzeqfVarZzl = zzcurVarZzf.zzl();
        zzfjp zzfjpVar = zzfjkVar.zzs;
        final zzbil zzbilVar = new zzbil(zzeqfVarZzl, zzfjpVar.zzb, zzfjpVar.zza);
        zzfoj zzfojVar = zzfoj.CUSTOM_RENDER_SYN;
        zzfop zzfopVar = this.zze;
        Objects.requireNonNull(zzfopVar);
        return zzfoa.zzd(new zzfnv() { // from class: com.google.android.gms.internal.ads.zzeqd
            @Override // com.google.android.gms.internal.ads.zzfnv
            public final /* synthetic */ void zza() throws RemoteException {
                this.zza.zzc(zzbilVar);
            }
        }, this.zzd, zzfojVar, zzfopVar).zzj(zzfoj.CUSTOM_RENDER_ACK).zze(zzhav.zza(zzcurVarZzf.zzi())).zzi();
    }

    final /* synthetic */ void zzc(zzbil zzbilVar) throws RemoteException {
        this.zzc.zze(zzbilVar);
    }
}
