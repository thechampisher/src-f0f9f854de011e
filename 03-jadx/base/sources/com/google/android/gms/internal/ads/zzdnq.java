package com.google.android.gms.internal.ads;

import android.view.View;
import java.lang.ref.WeakReference;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdnq implements zzbov {
    private final WeakReference zza;
    private final WeakReference zzb;

    /* synthetic */ zzdnq(zzdns zzdnsVar, View view, byte[] bArr) {
        this.zza = new WeakReference(zzdnsVar);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzor)).booleanValue()) {
            this.zzb = new WeakReference(view);
        } else {
            this.zzb = new WeakReference(null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final void zza(Object obj, Map map) {
        zzdns zzdnsVar = (zzdns) this.zza.get();
        if (zzdnsVar == null) {
            return;
        }
        zzdnsVar.zzC().zza();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzor)).booleanValue()) {
            zzdnsVar.zzB((View) this.zzb.get());
        }
    }
}
