package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.os.RemoteException;
import com.google.android.gms.common.internal.BaseGmsClient;
import com.google.common.util.concurrent.ListenableFuture;
import java.io.IOException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbgo implements BaseGmsClient.BaseConnectionCallbacks {
    public static final /* synthetic */ int zzd = 0;
    final /* synthetic */ zzbgg zza;
    final /* synthetic */ zzcfb zzb;
    final /* synthetic */ zzbgq zzc;

    zzbgo(zzbgq zzbgqVar, zzbgg zzbggVar, zzcfb zzcfbVar) {
        this.zza = zzbggVar;
        this.zzb = zzcfbVar;
        Objects.requireNonNull(zzbgqVar);
        this.zzc = zzbgqVar;
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseConnectionCallbacks
    public final void onConnectionSuspended(int i) {
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseConnectionCallbacks
    public final void onConnected(Bundle bundle) {
        zzbgq zzbgqVar = this.zzc;
        synchronized (zzbgqVar.zzf()) {
            if (zzbgqVar.zzd()) {
                return;
            }
            zzbgqVar.zze(true);
            final zzbgf zzbgfVarZzc = zzbgqVar.zzc();
            if (zzbgfVarZzc == null) {
                return;
            }
            zzhbf zzhbfVar = zzcew.zza;
            final zzbgg zzbggVar = this.zza;
            final zzcfb zzcfbVar = this.zzb;
            final ListenableFuture listenableFutureSubmit = zzhbfVar.submit(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbgn
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzcfb zzcfbVar2 = zzcfbVar;
                    zzbgf zzbgfVar = zzbgfVarZzc;
                    zzbgo zzbgoVar = this.zza;
                    try {
                        zzbgi zzbgiVarZzq = zzbgfVar.zzq();
                        boolean zZzp = zzbgfVar.zzp();
                        zzbgg zzbggVar2 = zzbggVar;
                        zzbgd zzbgdVarZzf = zZzp ? zzbgiVarZzq.zzf(zzbggVar2) : zzbgiVarZzq.zze(zzbggVar2);
                        if (!zzbgdVarZzf.zza()) {
                            zzcfbVar2.zzd(new RuntimeException("No entry contents."));
                            zzbgoVar.zzc.zzb();
                            return;
                        }
                        zzbgl zzbglVar = new zzbgl(zzbgoVar, zzbgdVarZzf.zzb(), 1);
                        int i = zzbglVar.read();
                        if (i == -1) {
                            throw new IOException("Unable to read from cache.");
                        }
                        zzbglVar.unread(i);
                        zzcfbVar2.zzc(zzbgs.zza(zzbglVar, zzbgdVarZzf.zzd(), zzbgdVarZzf.zzg(), zzbgdVarZzf.zzf(), zzbgdVarZzf.zze()));
                    } catch (RemoteException | IOException e) {
                        int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                        com.google.android.gms.ads.internal.util.client.zzo.zzg("Unable to obtain a cache service instance.", e);
                        zzcfbVar2.zzd(e);
                        zzbgoVar.zzc.zzb();
                    }
                }
            });
            zzcfbVar.addListener(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbgm
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    int i = zzbgo.zzd;
                    if (zzcfbVar.isCancelled()) {
                        listenableFutureSubmit.cancel(true);
                    }
                }
            }, zzcew.zzh);
        }
    }
}
