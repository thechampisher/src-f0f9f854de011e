package com.google.android.gms.internal.ads;

import android.os.Looper;
import android.os.SystemClock;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzabo {
    public static final zzabi zza = new zzabi(2, -9223372036854775807L, null);
    public static final zzabi zzb = new zzabi(3, -9223372036854775807L, null);
    private final zzabu zzc = zzabu.zzb(zzfk.zzf("ExoPlayer:Loader:ProgressiveMediaPeriod"), zzabh.zza);
    private zzabj zzd;
    private IOException zze;

    public zzabo(String str) {
    }

    public static zzabi zza(boolean z, long j) {
        return new zzabi(z ? 1 : 0, j, null);
    }

    public final boolean zzb() {
        return this.zze != null;
    }

    public final void zzc() {
        this.zze = null;
    }

    public final long zzd(zzabk zzabkVar, zzabg zzabgVar, int i) {
        Looper looperMyLooper = Looper.myLooper();
        looperMyLooper.getClass();
        this.zze = null;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        new zzabj(this, looperMyLooper, zzabkVar, zzabgVar, i, jElapsedRealtime).zzb(0L);
        return jElapsedRealtime;
    }

    public final boolean zze() {
        return this.zzd != null;
    }

    public final void zzg(zzabl zzablVar) {
        zzabj zzabjVar = this.zzd;
        if (zzabjVar != null) {
            zzabjVar.zzc(true);
        }
        zzabu zzabuVar = this.zzc;
        zzabuVar.execute(new zzabm(zzablVar));
        zzabuVar.zza();
    }

    public final void zzh(int i) throws IOException {
        IOException iOException = this.zze;
        if (iOException != null) {
            throw iOException;
        }
        zzabj zzabjVar = this.zzd;
        if (zzabjVar != null) {
            zzabjVar.zza(i);
        }
    }

    final /* synthetic */ zzabu zzi() {
        return this.zzc;
    }

    final /* synthetic */ zzabj zzj() {
        return this.zzd;
    }

    final /* synthetic */ void zzk(zzabj zzabjVar) {
        this.zzd = zzabjVar;
    }

    final /* synthetic */ void zzl(IOException iOException) {
        this.zze = iOException;
    }

    public final void zzf() {
        zzabj zzabjVar = this.zzd;
        zzabjVar.getClass();
        zzabjVar.zzc(false);
    }
}
