package com.google.android.gms.ads.internal.client;

import android.os.Bundle;
import android.os.RemoteException;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.internal.ads.zzcbk;
import com.google.android.gms.internal.ads.zzcbm;
import com.google.android.gms.internal.ads.zzcbq;
import com.google.android.gms.internal.ads.zzcbu;
import com.google.android.gms.internal.ads.zzcbv;
import com.google.android.gms.internal.ads.zzccb;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfm extends zzcbm {
    private static void zzu(final zzcbu zzcbuVar) {
        com.google.android.gms.ads.internal.util.client.zzo.zzf("This app is using a lightweight version of the Google Mobile Ads SDK that requires the latest Google Play services to be installed, but Google Play services is either missing or out of date.");
        com.google.android.gms.ads.internal.util.client.zzf.zza.post(new Runnable() { // from class: com.google.android.gms.ads.internal.client.zzfl
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                zzcbu zzcbuVar2 = zzcbuVar;
                if (zzcbuVar2 != null) {
                    try {
                        zzcbuVar2.zzf(1);
                    } catch (RemoteException e) {
                        com.google.android.gms.ads.internal.util.client.zzo.zzl("#007 Could not call remote method.", e);
                    }
                }
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzb(IObjectWrapper iObjectWrapper) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzc(zzm zzmVar, zzcbu zzcbuVar) throws RemoteException {
        zzu(zzcbuVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzd(zzm zzmVar, zzcbu zzcbuVar) throws RemoteException {
        zzu(zzcbuVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zze(zzcbq zzcbqVar) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzf(zzdn zzdnVar) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final Bundle zzg() throws RemoteException {
        return new Bundle();
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzh(zzccb zzccbVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final boolean zzi() throws RemoteException {
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final String zzj() throws RemoteException {
        return "";
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzk(IObjectWrapper iObjectWrapper, boolean z) {
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final zzcbk zzl() {
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final zzdx zzm() {
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final String zzn() {
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzo(zzdq zzdqVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzp(boolean z) {
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final long zzq() {
        return 0L;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzr(long j) {
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzs(zzcbv zzcbvVar) throws RemoteException {
    }
}
