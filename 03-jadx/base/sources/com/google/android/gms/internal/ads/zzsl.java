package com.google.android.gms.internal.ads;

import android.media.AudioDeviceInfo;
import android.media.AudioTrack;
import android.media.metrics.LogSessionId;
import android.os.Build;
import android.os.Handler;
import java.nio.ByteBuffer;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzsl implements zzqk {
    private static final Object zza = new Object();
    private static ScheduledExecutorService zzb;
    private static int zzc;
    private final AudioTrack zzd;
    private final zzqt zze;
    private zzsc zzf;
    private final zzss zzg;
    private final boolean zzh;
    private final int zzi;
    private final zzsk zzj;
    private final zzee zzk;
    private boolean zzl;
    private long zzm;
    private long zzn;
    private int zzo;
    private int zzp;
    private boolean zzq;
    private final zzsp zzr;

    /* JADX WARN: Multi-variable type inference failed */
    public zzsl(AudioTrack audioTrack, zzqt zzqtVar, zzsp zzspVar, zzdo zzdoVar) {
        this.zzd = audioTrack;
        this.zze = zzqtVar;
        this.zzr = zzspVar;
        zzee zzeeVar = new zzee(Thread.currentThread());
        this.zzk = zzeeVar;
        zzeeVar.zzg(false);
        boolean zZzA = zzfk.zzA(zzqtVar.zza);
        this.zzh = zZzA;
        if (zZzA) {
            this.zzi = zzfk.zzD(zzqtVar.zza) * Integer.bitCount(zzqtVar.zzc);
        } else {
            this.zzi = -1;
        }
        Object[] objArr = 0;
        Object[] objArr2 = 0;
        this.zzg = new zzss(new zzse(this, null), zzdoVar, audioTrack, zzqtVar.zza, this.zzi, zzqtVar.zze);
        if (zzspVar != null) {
            this.zzf = new zzsc(audioTrack, zzspVar, objArr2 == true ? 1 : 0);
        }
        this.zzj = zzg() ? new zzsk(this, objArr == true ? 1 : 0) : null;
    }

    static /* synthetic */ void zzp(AudioTrack audioTrack, Handler handler, final zzee zzeeVar) {
        try {
            audioTrack.flush();
            audioTrack.release();
            if (handler.getLooper().getThread().isAlive()) {
                handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzrw
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        zzru zzruVar = zzru.zza;
                        zzee zzeeVar2 = zzeeVar;
                        zzeeVar2.zzd(-1, zzruVar);
                        zzeeVar2.zze();
                    }
                });
            }
            synchronized (zza) {
                int i = zzc - 1;
                zzc = i;
                if (i == 0) {
                    ScheduledExecutorService scheduledExecutorService = zzb;
                    if (scheduledExecutorService == null) {
                        throw null;
                    }
                    scheduledExecutorService.shutdown();
                    zzb = null;
                }
            }
        } catch (Throwable th) {
            if (handler.getLooper().getThread().isAlive()) {
                handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzrx
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        zzru zzruVar = zzru.zza;
                        zzee zzeeVar2 = zzeeVar;
                        zzeeVar2.zzd(-1, zzruVar);
                        zzeeVar2.zze();
                    }
                });
            }
            synchronized (zza) {
                int i2 = zzc - 1;
                zzc = i2;
                if (i2 == 0) {
                    ScheduledExecutorService scheduledExecutorService2 = zzb;
                    if (scheduledExecutorService2 == null) {
                        throw null;
                    }
                    scheduledExecutorService2.shutdown();
                    zzb = null;
                }
                throw th;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzt, reason: merged with bridge method [inline-methods] */
    public final long zzq() {
        if (!this.zzh) {
            return this.zzn;
        }
        long j = this.zzm;
        int i = this.zzi;
        String str = zzfk.zza;
        long j2 = i;
        return ((j + j2) - 1) / j2;
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final void zza() {
        this.zzg.zzb();
        if (!this.zzl || zzg()) {
            this.zzd.play();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final void zzb() {
        this.zzg.zzf();
        if (!this.zzl || zzg()) {
            this.zzd.pause();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final boolean zzc(ByteBuffer byteBuffer, int i, long j) throws zzqj {
        zzsp zzspVar;
        boolean z = this.zzh;
        if (!z && this.zzo == 0) {
            this.zzo = zzte.zzD(this.zze.zza, byteBuffer);
        }
        zzq();
        int underrunCount = this.zzd.getUnderrunCount();
        int i2 = this.zzp;
        this.zzp = underrunCount;
        if (underrunCount > i2) {
            zzee zzeeVar = this.zzk;
            zzeeVar.zzd(-1, zzrv.zza);
            zzeeVar.zze();
        }
        int iRemaining = byteBuffer.remaining();
        boolean z2 = true;
        int iWrite = this.zzd.write(byteBuffer, byteBuffer.remaining(), 1);
        if (iWrite >= 0) {
            z2 = iWrite == iRemaining;
            if (z) {
                this.zzm += (long) iWrite;
                return z2;
            }
            if (z2) {
                this.zzn += ((long) this.zzo) * ((long) i);
            }
            return z2;
        }
        if (iWrite != -6 && iWrite != -32) {
            z2 = false;
        }
        if (z2 && (zzspVar = this.zzr) != null) {
            zzsq zzsqVar = zzspVar.zza;
            if (zzsqVar.zzi() != null) {
                zzqa zzqaVar = zzqa.zza;
                zzsqVar.zzh(zzqaVar);
                zzsqVar.zzi().zza(zzqaVar);
            }
        }
        throw new zzqj(iWrite, z2);
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final void zzd() {
        if (this.zzl) {
            return;
        }
        this.zzl = true;
        this.zzg.zze(zzq());
        this.zzd.stop();
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final void zze() {
        if (this.zzg.zzc()) {
            this.zzd.pause();
        }
        if (Build.VERSION.SDK_INT >= 29 && zzg()) {
            zzsk zzskVar = this.zzj;
            zzskVar.getClass();
            zzskVar.zza();
        }
        zzsc zzscVar = this.zzf;
        if (zzscVar != null) {
            zzscVar.zzd();
            this.zzf = null;
        }
        final AudioTrack audioTrack = this.zzd;
        final zzee zzeeVar = this.zzk;
        final Handler handlerZzc = zzfk.zzc(null);
        synchronized (zza) {
            if (zzb == null) {
                zzb = zzfk.zzg("ExoPlayer:AudioTrackReleaseThread");
            }
            zzc++;
            zzb.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzry
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzsl.zzp(audioTrack, handlerZzc, zzeeVar);
                }
            }, 20L, TimeUnit.MILLISECONDS);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final void zzf(float f) {
        this.zzd.setVolume(f);
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final boolean zzg() {
        return Build.VERSION.SDK_INT >= 29 && this.zzd.isOffloadedPlayback();
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final int zzh() {
        return this.zzd.getAudioSessionId();
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final int zzi() {
        return this.zzd.getSampleRate();
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final long zzj() {
        return this.zzd.getBufferSizeInFrames();
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final long zzk() {
        return this.zzg.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final boolean zzl() {
        return this.zzg.zzd(zzq());
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final void zzm(zzqi zzqiVar) {
        this.zzk.zzb(zzqiVar);
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final void zzn(zzpy zzpyVar) {
        if (Build.VERSION.SDK_INT < 31) {
            return;
        }
        LogSessionId logSessionIdZza = zzpyVar.zza();
        if (logSessionIdZza.equals(LogSessionId.LOG_SESSION_ID_NONE)) {
            return;
        }
        this.zzd.setLogSessionId(logSessionIdZza);
    }

    @Override // com.google.android.gms.internal.ads.zzqk
    public final void zzo(AudioDeviceInfo audioDeviceInfo) {
        this.zzd.setPreferredDevice(audioDeviceInfo);
    }

    final /* synthetic */ AudioTrack zzr() {
        return this.zzd;
    }

    final /* synthetic */ zzee zzs() {
        return this.zzk;
    }
}
