package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.util.DisplayMetrics;
import android.view.MotionEvent;
import android.view.View;
import androidx.media3.common.PlaybackException;
import java.util.Arrays;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzazr implements zzazu {
    private static zzazr zzb;
    private final Context zzc;
    private final zzfxr zzd;
    private final zzfxy zze;
    private final zzfya zzf;
    private final zzbaw zzg;
    private final zzfwh zzh;
    private final Executor zzi;
    private final zzbcy zzj;
    private final zzfxx zzk;
    private final zzbbl zzm;
    private final zzbbd zzn;
    private final zzbau zzo;
    private volatile boolean zzq;
    private volatile boolean zzr;
    volatile long zza = 0;
    private final Object zzp = new Object();
    private final CountDownLatch zzl = new CountDownLatch(1);

    zzazr(Context context, zzfwh zzfwhVar, zzfxr zzfxrVar, zzfxy zzfxyVar, zzfya zzfyaVar, zzbaw zzbawVar, Executor executor, zzfwc zzfwcVar, zzbcy zzbcyVar, zzbbl zzbblVar, zzbbd zzbbdVar, zzbau zzbauVar) {
        this.zzr = false;
        this.zzc = context;
        this.zzh = zzfwhVar;
        this.zzd = zzfxrVar;
        this.zze = zzfxyVar;
        this.zzf = zzfyaVar;
        this.zzg = zzbawVar;
        this.zzi = executor;
        this.zzj = zzbcyVar;
        this.zzm = zzbblVar;
        this.zzn = zzbbdVar;
        this.zzo = zzbauVar;
        this.zzr = false;
        this.zzk = new zzazp(this, zzfwcVar);
    }

    public static synchronized zzazr zza(Context context, zzavy zzavyVar, boolean z) {
        zzfwi zzfwiVarZzh;
        zzfwiVarZzh = zzfwj.zzh();
        zzfwiVarZzh.zza(zzavyVar.zza());
        zzfwiVarZzh.zzb(zzavyVar.zzb());
        return zzs(context, Executors.newCachedThreadPool(), zzfwiVarZzh.zzh(), z);
    }

    private static synchronized zzazr zzs(Context context, Executor executor, zzfwj zzfwjVar, boolean z) {
        if (zzb == null) {
            zzfwh zzfwhVarZza = zzfwh.zza(context, executor, z);
            zzbaf zzbafVarZza = zzbaf.zza(context);
            zzbbl zzbblVarZza = zzbbl.zza(context, executor);
            zzbbd zzbbdVar = new zzbbd();
            zzbau zzbauVar = new zzbau();
            zzfwx zzfwxVarZza = zzfwx.zza(context, executor, zzfwhVarZza, zzfwjVar);
            zzbav zzbavVar = new zzbav(context);
            zzbaw zzbawVar = new zzbaw(zzfwjVar, zzfwxVarZza, new zzbbj(context, zzbavVar), zzbavVar, zzbafVarZza, zzbblVarZza, zzbbdVar, zzbauVar);
            zzbcy zzbcyVarZzb = zzfxe.zzb(context, zzfwhVarZza);
            zzfwc zzfwcVar = new zzfwc();
            zzazr zzazrVar = new zzazr(context, zzfwhVarZza, new zzfxr(context, zzbcyVarZzb), new zzfxy(context, zzbcyVarZzb, new zzazo(zzfwhVarZza), ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdl)).booleanValue()), new zzfya(context, zzbawVar, zzfwhVarZza, zzfwcVar, false), zzbawVar, executor, zzfwcVar, zzbcyVarZzb, zzbblVarZza, zzbbdVar, zzbauVar);
            zzb = zzazrVar;
            zzazrVar.zzc();
            zzb.zzm();
        }
        return zzb;
    }

    private final zzfxq zzt(int i) {
        if (zzfxe.zza(this.zzj)) {
            return ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdj)).booleanValue() ? this.zze.zzc(1) : this.zzd.zzb(1);
        }
        return null;
    }

    public final synchronized boolean zzb() {
        return this.zzr;
    }

    final synchronized void zzc() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        zzfxq zzfxqVarZzt = zzt(1);
        if (zzfxqVarZzt == null) {
            this.zzh.zzb(4013, System.currentTimeMillis() - jCurrentTimeMillis);
        } else if (this.zzf.zza(zzfxqVarZzt)) {
            this.zzr = true;
            this.zzl.countDown();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zzd(MotionEvent motionEvent) {
        zzfwk zzfwkVarZzb = this.zzf.zzb();
        if (zzfwkVarZzb != null) {
            try {
                zzfwkVarZzb.zzd(null, motionEvent);
            } catch (zzfxz e) {
                this.zzh.zzc(e.zza(), -1L, e);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zze(int i, int i2, int i3) {
        DisplayMetrics displayMetrics;
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznt)).booleanValue() || (displayMetrics = this.zzc.getResources().getDisplayMetrics()) == null) {
            return;
        }
        float f = i;
        float f2 = i2;
        MotionEvent motionEventObtain = MotionEvent.obtain(0L, 0L, 0, f * displayMetrics.density, f2 * displayMetrics.density, 0.0f, 0.0f, 0, 0.0f, 0.0f, 0, 0);
        zzd(motionEventObtain);
        motionEventObtain.recycle();
        MotionEvent motionEventObtain2 = MotionEvent.obtain(0L, 0L, 2, f * displayMetrics.density, f2 * displayMetrics.density, 0.0f, 0.0f, 0, 0.0f, 0.0f, 0, 0);
        zzd(motionEventObtain2);
        motionEventObtain2.recycle();
        MotionEvent motionEventObtain3 = MotionEvent.obtain(0L, i3, 1, f * displayMetrics.density, f2 * displayMetrics.density, 0.0f, 0.0f, 0, 0.0f, 0.0f, 0, 0);
        zzd(motionEventObtain3);
        motionEventObtain3.recycle();
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzf(Context context, String str, View view, Activity activity) {
        this.zzm.zzb();
        this.zzn.zzc();
        zzm();
        zzfwk zzfwkVarZzb = this.zzf.zzb();
        if (zzfwkVarZzb == null) {
            return "";
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        String strZzc = zzfwkVarZzb.zzc(context, null, str, view, activity);
        this.zzh.zzd(5000, System.currentTimeMillis() - jCurrentTimeMillis, strZzc, null);
        return strZzc;
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzg(Context context, String str, View view) {
        return zzf(context, str, view, null);
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zzh(View view) {
        this.zzg.zza(view);
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zzi(StackTraceElement[] stackTraceElementArr) {
        this.zzo.zza(Arrays.asList(stackTraceElementArr));
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzj(Context context, View view, Activity activity) {
        this.zzm.zzb();
        this.zzn.zzb(context, view);
        zzm();
        zzfwk zzfwkVarZzb = this.zzf.zzb();
        if (zzfwkVarZzb == null) {
            return "";
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        String strZzb = zzfwkVarZzb.zzb(context, null, view, activity);
        this.zzh.zzd(PlaybackException.ERROR_CODE_AUDIO_TRACK_WRITE_FAILED, System.currentTimeMillis() - jCurrentTimeMillis, strZzb, null);
        return strZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzk(Context context) {
        return "19";
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzl(Context context) {
        this.zzm.zzb();
        this.zzn.zza();
        zzm();
        zzfwk zzfwkVarZzb = this.zzf.zzb();
        if (zzfwkVarZzb == null) {
            return "";
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        String strZza = zzfwkVarZzb.zza(context, null);
        this.zzh.zzd(PlaybackException.ERROR_CODE_AUDIO_TRACK_INIT_FAILED, System.currentTimeMillis() - jCurrentTimeMillis, strZza, null);
        return strZza;
    }

    public final void zzm() {
        if (this.zzq) {
            return;
        }
        synchronized (this.zzp) {
            if (!this.zzq) {
                if ((System.currentTimeMillis() / 1000) - this.zza < 3600) {
                    return;
                }
                zzfxq zzfxqVarZzc = this.zzf.zzc();
                if ((zzfxqVarZzc == null || zzfxqVarZzc.zze(3600L)) && zzfxe.zza(this.zzj)) {
                    this.zzi.execute(new zzazq(this));
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00d0 A[Catch: all -> 0x011c, zzids -> 0x011e, TryCatch #1 {zzids -> 0x011e, blocks: (B:6:0x0021, B:8:0x0032, B:12:0x0038, B:13:0x0044, B:15:0x0052, B:17:0x0060, B:20:0x006d, B:29:0x009e, B:33:0x00b7, B:39:0x00d0, B:40:0x00dd, B:42:0x00e3, B:44:0x00eb, B:45:0x00ed, B:36:0x00c1, B:37:0x00c8, B:23:0x0074, B:25:0x007a, B:27:0x008c, B:46:0x00f7, B:47:0x0104, B:48:0x0111), top: B:60:0x0021, outer: #2 }] */
    final /* synthetic */ void zzn() {
        String str;
        String strZzb;
        int length;
        zzfxq zzfxqVarZzt;
        zzbdg zzbdgVarZza;
        boolean zZza;
        long jCurrentTimeMillis = System.currentTimeMillis();
        zzfxq zzfxqVarZzt2 = zzt(1);
        if (zzfxqVarZzt2 != null) {
            String strZza = zzfxqVarZzt2.zza().zza();
            strZzb = zzfxqVarZzt2.zza().zzb();
            str = strZza;
        } else {
            str = null;
            strZzb = null;
        }
        try {
            try {
                Context context = this.zzc;
                zzbcy zzbcyVar = this.zzj;
                zzfwh zzfwhVar = this.zzh;
                zzfxv zzfxvVarZza = zzfwq.zza(context, 1, zzbcyVar, str, strZzb, "1", zzfwhVar);
                byte[] bArr = zzfxvVarZza.zzb;
                if (bArr == null || (length = bArr.length) == 0) {
                    zzfwhVar.zzb(5009, System.currentTimeMillis() - jCurrentTimeMillis);
                } else {
                    try {
                        zzbda zzbdaVarZzd = zzbda.zzd(zzibz.zzs(bArr, 0, length), zzicn.zza());
                        if (zzbdaVarZzd.zza().zza().isEmpty() || zzbdaVarZzd.zza().zzb().isEmpty() || zzbdaVarZzd.zzc().zzz().length == 0 || ((zzfxqVarZzt = zzt(1)) != null && (zzbdgVarZza = zzfxqVarZzt.zza()) != null && zzbdaVarZzd.zza().zza().equals(zzbdgVarZza.zza()) && zzbdaVarZzd.zza().zzb().equals(zzbdgVarZza.zzb()))) {
                            this.zzh.zzb(5010, System.currentTimeMillis() - jCurrentTimeMillis);
                        } else {
                            zzfxx zzfxxVar = this.zzk;
                            int i = zzfxvVarZza.zzc;
                            if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdj)).booleanValue()) {
                                zZza = this.zzd.zza(zzbdaVarZzd, zzfxxVar);
                            } else if (i == 3) {
                                zZza = this.zze.zzb(zzbdaVarZzd);
                            } else if (i == 4) {
                                zZza = this.zze.zza(zzbdaVarZzd, zzfxxVar);
                            } else {
                                this.zzh.zzb(4009, System.currentTimeMillis() - jCurrentTimeMillis);
                            }
                            if (zZza) {
                                zzfxq zzfxqVarZzt3 = zzt(1);
                                if (zzfxqVarZzt3 != null) {
                                    if (this.zzf.zza(zzfxqVarZzt3)) {
                                        this.zzr = true;
                                    }
                                    this.zza = System.currentTimeMillis() / 1000;
                                }
                            } else {
                                this.zzh.zzb(4009, System.currentTimeMillis() - jCurrentTimeMillis);
                            }
                        }
                    } catch (NullPointerException unused) {
                        this.zzh.zzb(2030, System.currentTimeMillis() - jCurrentTimeMillis);
                    }
                }
            } catch (zzids e) {
                this.zzh.zzc(PlaybackException.ERROR_CODE_DECODER_QUERY_FAILED, System.currentTimeMillis() - jCurrentTimeMillis, e);
            }
        } finally {
            this.zzl.countDown();
        }
    }

    final /* synthetic */ zzfwh zzo() {
        return this.zzh;
    }

    final /* synthetic */ Object zzp() {
        return this.zzp;
    }

    final /* synthetic */ boolean zzq() {
        return this.zzq;
    }

    final /* synthetic */ void zzr(boolean z) {
        this.zzq = z;
    }
}
