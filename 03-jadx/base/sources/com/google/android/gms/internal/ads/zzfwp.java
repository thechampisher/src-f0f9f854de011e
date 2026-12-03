package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.os.DeadObjectException;
import android.os.HandlerThread;
import androidx.media3.common.PlaybackException;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.internal.BaseGmsClient;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfwp implements BaseGmsClient.BaseConnectionCallbacks, BaseGmsClient.BaseOnConnectionFailedListener {
    protected final zzfxj zza;
    private final String zzb;
    private final String zzc;
    private final zzbcy zzd;
    private final LinkedBlockingQueue zze;
    private final HandlerThread zzf;
    private final zzfwh zzg;
    private final long zzh;

    public zzfwp(Context context, int i, zzbcy zzbcyVar, String str, String str2, String str3, zzfwh zzfwhVar) {
        this.zzb = str;
        this.zzd = zzbcyVar;
        this.zzc = str2;
        this.zzg = zzfwhVar;
        HandlerThread handlerThread = new HandlerThread("GassDGClient");
        this.zzf = handlerThread;
        handlerThread.start();
        this.zzh = System.currentTimeMillis();
        zzfxj zzfxjVar = new zzfxj(context, handlerThread.getLooper(), this, this, 19621000);
        this.zza = zzfxjVar;
        this.zze = new LinkedBlockingQueue();
        zzfxjVar.checkAvailabilityAndConnect();
    }

    private final void zzd(int i, long j, Exception exc) {
        zzfwh zzfwhVar = this.zzg;
        if (zzfwhVar != null) {
            zzfwhVar.zzc(i, System.currentTimeMillis() - j, exc);
        }
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseConnectionCallbacks
    public final void onConnected(Bundle bundle) {
        zzfxo zzfxoVarZzc = zzc();
        if (zzfxoVarZzc != null) {
            try {
                zzfxv zzfxvVarZzg = zzfxoVarZzc.zzg(new zzfxt(1, this.zzd, this.zzb, this.zzc));
                zzd(5011, this.zzh, null);
                this.zze.put(zzfxvVarZzg);
            } catch (Throwable th) {
                try {
                    zzd(2010, this.zzh, new Exception(th));
                } finally {
                    zzb();
                    this.zzf.quit();
                }
            }
        }
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseOnConnectionFailedListener
    public final void onConnectionFailed(ConnectionResult connectionResult) {
        try {
            zzd(4012, this.zzh, null);
            this.zze.put(new zzfxv(null, 1));
        } catch (InterruptedException unused) {
        }
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseConnectionCallbacks
    public final void onConnectionSuspended(int i) {
        try {
            zzd(4011, this.zzh, null);
            this.zze.put(new zzfxv(null, 1));
        } catch (InterruptedException unused) {
        }
    }

    public final zzfxv zza(int i) {
        zzfxv zzfxvVar;
        try {
            zzfxvVar = (zzfxv) this.zze.poll(50000L, TimeUnit.MILLISECONDS);
        } catch (InterruptedException e) {
            zzd(2009, this.zzh, e);
            zzfxvVar = null;
        }
        zzd(PlaybackException.ERROR_CODE_PARSING_MANIFEST_UNSUPPORTED, this.zzh, null);
        if (zzfxvVar != null) {
            if (zzfxvVar.zzc == 7) {
                zzfwh.zzg(3);
            } else {
                zzfwh.zzg(2);
            }
        }
        return zzfxvVar == null ? new zzfxv(null, 1) : zzfxvVar;
    }

    public final void zzb() {
        zzfxj zzfxjVar = this.zza;
        if (zzfxjVar != null) {
            if (zzfxjVar.isConnected() || zzfxjVar.isConnecting()) {
                zzfxjVar.disconnect();
            }
        }
    }

    protected final zzfxo zzc() {
        try {
            return this.zza.zzp();
        } catch (DeadObjectException | IllegalStateException unused) {
            return null;
        }
    }
}
