package com.google.android.gms.internal.ads;

import androidx.collection.ArrayMap;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdqy implements zzdcq {
    private final zzdoy zza;
    private final zzdpd zzb;
    private final Executor zzc;
    private final Executor zzd;

    public zzdqy(zzdoy zzdoyVar, zzdpd zzdpdVar, Executor executor, Executor executor2) {
        this.zza = zzdoyVar;
        this.zzb = zzdpdVar;
        this.zzc = executor;
        this.zzd = executor2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzb, reason: merged with bridge method [inline-methods] */
    public final void zza(final zzcjz zzcjzVar) {
        this.zzc.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdqx
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                zzcjzVar.zze("onSdkImpression", new ArrayMap());
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final void zzdr() {
        if (this.zzb.zzd()) {
            zzdoy zzdoyVar = this.zza;
            zzeks zzeksVarZzZ = zzdoyVar.zzZ();
            if (zzeksVarZzZ == null && zzdoyVar.zzX() != null && ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgr)).booleanValue()) {
                ListenableFuture listenableFutureZzX = zzdoyVar.zzX();
                zzcfb zzcfbVarZzY = zzdoyVar.zzY();
                if (listenableFutureZzX == null || zzcfbVarZzY == null) {
                    return;
                }
                zzhav.zzr(zzhav.zzq(listenableFutureZzX, zzcfbVarZzY), new zzdqw(this), this.zzd);
                return;
            }
            if (zzeksVarZzZ != null) {
                zzcjz zzcjzVarZzW = zzdoyVar.zzW();
                zzcjz zzcjzVarZzT = zzdoyVar.zzT();
                if (zzcjzVarZzW == null) {
                    zzcjzVarZzW = zzcjzVarZzT == null ? null : zzcjzVarZzT;
                }
                if (zzcjzVarZzW != null) {
                    zza(zzcjzVarZzW);
                }
            }
        }
    }
}
