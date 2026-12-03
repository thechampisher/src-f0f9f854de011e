package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.os.DeadObjectException;
import android.os.HandlerThread;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.internal.BaseGmsClient;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfwn implements BaseGmsClient.BaseConnectionCallbacks, BaseGmsClient.BaseOnConnectionFailedListener {
    protected final zzfxj zza;
    private final String zzb;
    private final String zzc;
    private final LinkedBlockingQueue zzd;
    private final HandlerThread zze;

    public zzfwn(Context context, String str, String str2) {
        this.zzb = str;
        this.zzc = str2;
        HandlerThread handlerThread = new HandlerThread("GassClient");
        this.zze = handlerThread;
        handlerThread.start();
        zzfxj zzfxjVar = new zzfxj(context, handlerThread.getLooper(), this, this, 9200000);
        this.zza = zzfxjVar;
        this.zzd = new LinkedBlockingQueue();
        zzfxjVar.checkAvailabilityAndConnect();
    }

    static zzaxw zzc() {
        zzaww zzawwVarZzj = zzaxw.zzj();
        zzawwVarZzj.zzl(32768L);
        return (zzaxw) zzawwVarZzj.zzbu();
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseConnectionCallbacks
    public final void onConnected(Bundle bundle) {
        zzfxo zzfxoVarZzd = zzd();
        if (zzfxoVarZzd != null) {
            try {
                try {
                    this.zzd.put(zzfxoVarZzd.zze(new zzfxk(this.zzb, this.zzc)).zza());
                } catch (Throwable unused) {
                    this.zzd.put(zzc());
                }
            } catch (InterruptedException unused2) {
            } finally {
                zzb();
                this.zze.quit();
            }
        }
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseOnConnectionFailedListener
    public final void onConnectionFailed(ConnectionResult connectionResult) {
        try {
            this.zzd.put(zzc());
        } catch (InterruptedException unused) {
        }
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseConnectionCallbacks
    public final void onConnectionSuspended(int i) {
        try {
            this.zzd.put(zzc());
        } catch (InterruptedException unused) {
        }
    }

    public final zzaxw zza(int i) {
        zzaxw zzaxwVar;
        try {
            zzaxwVar = (zzaxw) this.zzd.poll(5000L, TimeUnit.MILLISECONDS);
        } catch (InterruptedException unused) {
            zzaxwVar = null;
        }
        return zzaxwVar == null ? zzc() : zzaxwVar;
    }

    public final void zzb() {
        zzfxj zzfxjVar = this.zza;
        if (zzfxjVar != null) {
            if (zzfxjVar.isConnected() || zzfxjVar.isConnecting()) {
                zzfxjVar.disconnect();
            }
        }
    }

    protected final zzfxo zzd() {
        try {
            return this.zza.zzp();
        } catch (DeadObjectException | IllegalStateException unused) {
            return null;
        }
    }
}
