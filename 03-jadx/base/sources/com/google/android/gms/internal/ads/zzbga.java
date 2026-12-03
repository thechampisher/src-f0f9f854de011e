package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.os.DeadObjectException;
import com.google.android.gms.common.internal.BaseGmsClient;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbga implements BaseGmsClient.BaseConnectionCallbacks {
    final /* synthetic */ zzbgc zza;

    zzbga(zzbgc zzbgcVar) {
        Objects.requireNonNull(zzbgcVar);
        this.zza = zzbgcVar;
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseConnectionCallbacks
    public final void onConnected(Bundle bundle) {
        zzbgc zzbgcVar = this.zza;
        synchronized (zzbgcVar.zzh()) {
            try {
                if (zzbgcVar.zzi() != null) {
                    zzbgcVar.zzk(zzbgcVar.zzi().zzq());
                }
            } catch (DeadObjectException e) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzg("Unable to obtain a cache service instance.", e);
                this.zza.zzg();
            }
            this.zza.zzh().notifyAll();
        }
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseConnectionCallbacks
    public final void onConnectionSuspended(int i) {
        zzbgc zzbgcVar = this.zza;
        synchronized (zzbgcVar.zzh()) {
            zzbgcVar.zzk(null);
            zzbgcVar.zzh().notifyAll();
        }
    }
}
